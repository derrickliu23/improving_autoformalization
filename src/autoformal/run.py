"""Run the IndiMathBench FORMALIZE harness over a benchmark and record everything under a run directory.

    python -m autoformal.run --benchmark indimathbench --model <bedrock model id> [<more ids>] --region us-east-2 --limit 5

Writes to results/<benchmark>_<model>_<timestamp>/ (see autoformal.runlog for the layout): the
config, a log, every attempt of every problem, and results.jsonl with one summary line per problem.
Pass `--run-dir` with an existing run's directory to resume it; finished problems are skipped.
With several `--model` ids the models run one after another, each in its own run directory
(`<run-dir>/<model>`), sharing one Lean process.

Lean: `--lean-env` picks the Lean + Mathlib to compile in (see autoformal.lean.environments).
Auth: set AWS_BEARER_TOKEN_BEDROCK (a Bedrock API key) or use normal AWS credentials. Model ids starting with
`claude-` (e.g. `claude-sonnet-4-6`) go to the Anthropic API instead (`--provider` to override): set
ANTHROPIC_API_KEY or run `ant auth login`; there `--reasoning-effort` turns on adaptive thinking at that effort. `--context-dir DIR`
supplies per-category documentation from `DIR/<category>.md` (category lowercased, non-alphanumerics as
`_`, e.g. `number_theory.md`); without it the model gets no documentation (the paper's zero-shot
setting). `--max-rounds 0` turns compiler feedback off.

Each results.jsonl line holds the final `code` plus `header` and `statement` (the file split the way the
loaders split reference files), ready for BEq+ and GTED.
"""

from __future__ import annotations

import argparse
import json
import logging
from pathlib import Path

from autoformal.benchmarks import BENCHMARKS, load_benchmark
from autoformal.benchmarks.problem import split_lean_file
from autoformal.context import context_category
from autoformal.lean import DEFAULT_ENV, ENVIRONMENTS, LeanValidator, repl_config
from autoformal.models import BedrockModel, ClaudeModel
from autoformal.prompting import formalize
from autoformal.prompting.indimath import MAX_ROUNDS
from autoformal.runlog import RunLogger, default_run_dir, slug


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--benchmark", choices=BENCHMARKS, default="indimathbench")
    ap.add_argument("--split", default=None)
    ap.add_argument("--model", nargs="+", required=True, dest="models", metavar="MODEL",
                    help="Bedrock model id(s) or inference profile id(s), or Anthropic ids (claude-...); several are run one after another")
    ap.add_argument("--provider", choices=["auto", "bedrock", "anthropic"], default="auto",
                    help="auto: Anthropic API for ids starting with claude-, Bedrock otherwise")
    ap.add_argument("--region", default=None)
    ap.add_argument("--max-tokens", type=int, default=8192)
    ap.add_argument("--temperature", type=float, default=None)
    ap.add_argument("--reasoning-effort", default=None, help="sent as reasoning_effort to models that take it (DeepSeek V3.2: high/none)")
    ap.add_argument("--max-rounds", type=int, default=MAX_ROUNDS)
    ap.add_argument("--budget-usd", type=float, default=None,
                    help="stop the run (before starting another problem) once its estimated cost reaches this; needs --price")
    ap.add_argument("--price", type=float, nargs=2, default=None, metavar=("IN", "OUT"),
                    help="USD per million input and output tokens, for --budget-usd")
    ap.add_argument("--lean-env", choices=list(ENVIRONMENTS), default=DEFAULT_ENV, help="Lean + Mathlib to compile in")
    ap.add_argument("--context-dir", type=Path, default=None)
    ap.add_argument("--limit", type=int, default=None, help="only the first N problems")
    ap.add_argument("--problem-ids", nargs="+", default=None, metavar="ID", help="only these problems")
    ap.add_argument("--problem-set", type=Path, default=None, help="JSON file listing problems, e.g. configs/probe_indimathbench.json")
    ap.add_argument("--run-dir", type=Path, default=None,
                    help="default: results/<benchmark>_<model>_<timestamp>. With several models, each gets "
                         "<run-dir>/<model> (and the default is results/<benchmark>_<timestamp>/<model>)")
    args = ap.parse_args()
    args.solution_ids = []
    if args.budget_usd is not None and not args.price:
        ap.error("--budget-usd needs --price IN OUT")

    console = logging.StreamHandler()
    console.setFormatter(logging.Formatter("%(message)s"))
    logging.getLogger("autoformal").addHandler(console)

    if args.problem_set:
        spec = json.loads(args.problem_set.read_text())
        if spec["benchmark"] != args.benchmark:
            raise SystemExit(f"{args.problem_set} is for {spec['benchmark']}; pass --benchmark {spec['benchmark']}")
        args.problem_ids = (args.problem_ids or []) + [p["id"] for p in spec["problems"]]
        # Problems marked "with_solution" are given their first informal solution in the prompt (the paper does
        # this for problems that ask for an answer, so the formalization can state it).
        args.solution_ids = [p["id"] for p in spec["problems"] if p.get("with_solution")]
    problems = load_benchmark(args.benchmark, split=args.split)
    if args.problem_ids:
        by_id = {p.id: p for p in problems}
        missing = [i for i in args.problem_ids if i not in by_id]
        if missing:
            raise SystemExit(f"unknown problem id(s) for {args.benchmark}: {missing}")
        problems = [by_id[i] for i in args.problem_ids]
    problems = problems[: args.limit]

    # One run directory per model. Lean is started once and shared by all of them.
    if len(args.models) == 1:
        run_dirs = [args.run_dir or default_run_dir(Path("results"), args.benchmark, args.models[0])]
    else:
        root = args.run_dir or default_run_dir(Path("results"), args.benchmark, "models")
        run_dirs = [root / slug(m) for m in args.models]
    with LeanValidator(config=repl_config(args.lean_env)) as validator:
        for model_id, run_dir in zip(args.models, run_dirs):
            run_model(args, model_id, run_dir, problems, validator)


def run_model(args: argparse.Namespace, model_id: str, run_dir: Path, problems: list, validator: LeanValidator) -> None:
    log = RunLogger(run_dir)
    try:
        settings = {k: str(v) if isinstance(v, Path) else v for k, v in vars(args).items() if k != "models"}
        log.write_config({**settings, "model": model_id, "run_dir": str(run_dir)})
        print(f"\n=== {model_id} -> {run_dir}")
        done = log.done_ids()
        model = make_model(args, model_id)
        for p in problems:
            if p.id in done:
                continue
            if args.budget_usd is not None:
                spent = run_cost(log.dir / "results.jsonl", args.price)
                if spent >= args.budget_usd:
                    print(f"budget reached: ~${spent:.2f} of ${args.budget_usd:.2f}; stopping before {p.id}")
                    break
            ctx = None
            if args.context_dir and p.category:
                f = args.context_dir / f"{slug(context_category(p.category).lower())}.md"
                ctx = f.read_text() if f.exists() else None
            solution = None
            if p.id in (args.solution_ids or ()):
                solutions = p.meta.get("informal_solutions") or []
                solution = solutions[0] if solutions else None
            r = formalize(p.id, p.informal, model, validator, context=ctx, solution=solution, max_rounds=args.max_rounds,
                          on_attempt=lambda a, pid=p.id: log.attempt(pid, a))
            row = {
                "problem_id": p.id, "benchmark": p.benchmark, "model": r.model, "code": r.code,
                "compiled": r.compiled, "rounds": r.rounds, "errors": r.errors,
                "input_tokens": sum(a.input_tokens or 0 for a in r.history),
                "output_tokens": sum(a.output_tokens or 0 for a in r.history),
                "model_seconds": round(sum(a.model_seconds for a in r.history), 2),
            }
            if r.code:
                row["header"], row["statement"], row["flags"] = split_lean_file(r.code)
            log.result(p.id, row)
        print(json.dumps(log.summary()))
    finally:
        log.close()




def run_cost(results: Path, price: list[float]) -> float:
    """Estimated USD spent by the finished problems in a run's results.jsonl (problems in progress not counted)."""
    if not results.exists():
        return 0.0
    rows = [json.loads(l) for l in results.read_text().splitlines() if l.strip()]
    tokens_in = sum(r.get("input_tokens") or 0 for r in rows)
    tokens_out = sum(r.get("output_tokens") or 0 for r in rows)
    return (tokens_in * price[0] + tokens_out * price[1]) / 1e6


def make_model(args: argparse.Namespace, model_id: str):
    provider = args.provider
    if provider == "auto":
        provider = "anthropic" if model_id.startswith("claude-") else "bedrock"
    if provider == "anthropic":
        return ClaudeModel(model_id, max_tokens=args.max_tokens, temperature=args.temperature,
                           reasoning_effort=args.reasoning_effort)
    return BedrockModel(model_id, region=args.region, max_tokens=args.max_tokens, temperature=args.temperature,
                        reasoning_effort=args.reasoning_effort)


if __name__ == "__main__":
    main()

"""Run the IndiMathBench FORMALIZE harness over a benchmark and write one JSON line per problem.

    python -m autoformal.run --benchmark indimathbench --model <bedrock model id> --region us-east-1 \\
        --limit 5 --out results/indimath_test.jsonl

Auth: set AWS_BEARER_TOKEN_BEDROCK (a Bedrock API key) or use normal AWS credentials. Re-running with
the same --out skips problems already in the file. `--context-dir DIR` supplies per-category
documentation from `DIR/<category>.md` (category lowercased, non-alphanumerics as `_`, e.g.
`number_theory.md`); without it the model gets no documentation (the paper's zero-shot setting).
`--max-rounds 0` turns compiler feedback off.

Each line holds the final `code` plus `header` and `statement` (the file split the way the loaders
split reference files), ready for BEq+ and GTED, along with the full attempt `history`.
"""

from __future__ import annotations

import argparse
import dataclasses
import json
import re
from pathlib import Path

from autoformal.benchmarks import BENCHMARKS, load_benchmark
from autoformal.benchmarks.problem import split_lean_file
from autoformal.lean import LeanValidator
from autoformal.models import BedrockModel
from autoformal.prompting import formalize
from autoformal.prompting.indimath import MAX_ROUNDS


def _slug(category: str) -> str:
    return re.sub(r"[^a-z0-9]+", "_", category.lower()).strip("_")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--benchmark", choices=BENCHMARKS, default="indimathbench")
    ap.add_argument("--split", default=None)
    ap.add_argument("--model", required=True, help="Bedrock model id or inference profile id")
    ap.add_argument("--region", default=None)
    ap.add_argument("--max-tokens", type=int, default=8192)
    ap.add_argument("--temperature", type=float, default=None)
    ap.add_argument("--max-rounds", type=int, default=MAX_ROUNDS)
    ap.add_argument("--context-dir", type=Path, default=None)
    ap.add_argument("--limit", type=int, default=None, help="only the first N problems")
    ap.add_argument("--out", type=Path, required=True)
    args = ap.parse_args()

    problems = load_benchmark(args.benchmark, split=args.split)[: args.limit]
    done = set()
    if args.out.exists():
        done = {json.loads(line)["problem_id"] for line in args.out.read_text().splitlines() if line.strip()}
    args.out.parent.mkdir(parents=True, exist_ok=True)

    model = BedrockModel(args.model, region=args.region, max_tokens=args.max_tokens, temperature=args.temperature)
    with LeanValidator() as validator, args.out.open("a") as out:
        for n, p in enumerate(problems, 1):
            if p.id in done:
                continue
            ctx = None
            if args.context_dir and p.category:
                f = args.context_dir / f"{_slug(p.category)}.md"
                ctx = f.read_text() if f.exists() else None
            r = formalize(p.id, p.informal, model, validator, context=ctx, max_rounds=args.max_rounds)
            row = dataclasses.asdict(r) | {"problem_id": p.id, "benchmark": p.benchmark}
            if r.code:
                row["header"], row["statement"], row["flags"] = split_lean_file(r.code)
            out.write(json.dumps(row, ensure_ascii=False) + "\n")
            out.flush()
            print(f"[{n}/{len(problems)}] {p.id}: {'compiled' if r.compiled else 'FAILED'} after {r.rounds} refinement(s)")


if __name__ == "__main__":
    main()

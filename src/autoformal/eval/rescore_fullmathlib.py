"""Rescore saved runs with BEq+ and GTED under `import Mathlib` (no model calls).

    python -m autoformal.eval.rescore_fullmathlib check-refs                 # which references compile with import Mathlib
    python -m autoformal.eval.rescore_fullmathlib score results/<run dir>    # writes <run dir>/eval_fullmathlib.jsonl
    python -m autoformal.eval.rescore_fullmathlib compare results/<run> ...  # old vs new tables

Why: `run_eval` checks each (reference, prediction) pair under the reference file's own imports, and
59 of the 80 eval80 references import only parts of Mathlib (e.g. `Mathlib.Data.Int.Basic`). A model
statement that uses anything outside them (`Real.sqrt`, `#{..}`, `Nat.digits`, ...) does not type-check
there, so BEq+ returns False before trying a proof, although the model compiled it under `import Mathlib`.

What changes: only the imports. Each problem's header has its `import` lines replaced by `import Mathlib`;
its other lines (`open`, `set_option`), both files' helper parts and the model's `open` lines are kept as
`run_eval` keeps them. BEq+ and GTED themselves are the existing code, unchanged. A reference that does not
compile under `import Mathlib` (see `check-refs`) keeps its original header; every score line records
which header it used (`header`: "full_mathlib" or "original").

Nothing existing is written: scores go to `eval_fullmathlib.jsonl` in the run directory (resumable), and
`check-refs` / `compare` write only under results/analysis_eval80_fullmathlib/.
"""

from __future__ import annotations

import argparse
import csv
import dataclasses
import json
import time
from pathlib import Path

from autoformal.benchmarks import load_benchmark
from autoformal.benchmarks.problem import Problem, split_theorems

OUT_NAME = "eval_fullmathlib.jsonl"
ANALYSIS_DIR = Path("results/analysis_eval80_fullmathlib")
REF_CHECK = ANALYSIS_DIR / "reference_check.json"


def full_mathlib_header(header: str) -> str:
    """`header` with its import lines replaced by a single `import Mathlib`; other lines kept in order."""
    rest = [l for l in header.splitlines() if not l.strip().startswith("import ")]
    return "import Mathlib\n" + "\n".join(rest).strip("\n") + "\n"


def with_full_mathlib(problem: Problem) -> Problem:
    """A copy of `problem` whose header imports all of Mathlib (`shared`/`theorems` are recomputed, unchanged)."""
    return dataclasses.replace(problem, header=full_mathlib_header(problem.header))


def _reference_source(problem: Problem) -> str:
    body = "\n\n".join(t.rstrip() + " := by sorry" for t in problem.theorems)
    shared = problem.shared.strip()
    return f"{problem.header.rstrip()}\n\n" + (f"{shared}\n\n" if shared else "") + body + "\n"


def check_refs(problem_set: Path, lean_env: str) -> dict:
    """Compile each reference of the problem set under `import Mathlib`; write and return the outcome."""
    from autoformal.lean import LeanValidator, repl_config

    spec = json.loads(problem_set.read_text())
    problems = {p.id: p for p in load_benchmark(spec["benchmark"], include_unusable=True)}
    ok, failed = [], {}
    with LeanValidator(config=repl_config(lean_env)) as validator:
        for entry in spec["problems"]:
            pid = entry["id"]
            errors = validator.validate(_reference_source(with_full_mathlib(problems[pid])))
            if errors:
                failed[pid] = errors[0][:400]
            else:
                ok.append(pid)
            print(f"{pid}: {'ok' if not errors else 'FAILS: ' + errors[0][:120]}", flush=True)
    out = {"problem_set": str(problem_set), "lean_env": lean_env, "compile_with_full_mathlib": ok,
           "keep_original_header": failed}
    ANALYSIS_DIR.mkdir(parents=True, exist_ok=True)
    REF_CHECK.write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
    print(f"{len(ok)} compile with import Mathlib, {len(failed)} keep their original header -> {REF_CHECK}")
    return out


def score(run_dir: Path, timeout: int, workers: int) -> None:
    """Like `run_eval`, but pairs are checked under `import Mathlib`; writes only `<run_dir>/eval_fullmathlib.jsonl`."""
    from lean_interact import AutoLeanServer

    from autoformal.lean import repl_config

    from .beq import beq_plus_problem
    from .gted import GTEDScorer

    if not REF_CHECK.exists():
        raise SystemExit(f"run `check-refs` first ({REF_CHECK} is missing)")
    keep_original = set(json.loads(REF_CHECK.read_text())["keep_original_header"])
    settings = json.loads((run_dir / "config.json").read_text())["settings"]
    env = settings.get("lean_env") or "lean-4.22"
    problems = {p.id: p for p in load_benchmark(settings["benchmark"], split=settings.get("split"), include_unusable=True)}
    rows = [json.loads(l) for l in (run_dir / "results.jsonl").read_text().splitlines() if l.strip()]
    out_path = run_dir / OUT_NAME
    done = {json.loads(l)["problem_id"] for l in out_path.read_text().splitlines() if l.strip()} if out_path.exists() else set()
    todo = [r for r in rows if r["compiled"] and r.get("statement") and r["problem_id"] not in done]
    print(f"{run_dir}: {sum(r['compiled'] for r in rows)} compiled, {len(todo)} to score -> {out_path}", flush=True)

    server = AutoLeanServer(config=repl_config(env))
    scorer = GTEDScorer(num_workers=workers, lean_env=env).__enter__()
    try:
        with out_path.open("a") as out:
            for r in todo:
                original = problems[r["problem_id"]]
                header_mode = "original" if original.id in keep_original else "full_mathlib"
                p = original if header_mode == "original" else with_full_mathlib(original)
                rec = {"problem_id": p.id, "category": p.category, "header": header_mode,
                       "n_ref_theorems": len(p.theorems), "n_pred_theorems": len(split_theorems(r["statement"])[1])}
                t0 = time.perf_counter()
                try:
                    rec["beq_plus"] = beq_plus_problem(p, r["statement"], server=server, timeout_per_proof=timeout,
                                                       prediction_header=r.get("header", ""))
                except Exception as e:
                    rec["beq_plus"], rec["beq_error"] = None, f"{type(e).__name__}: {e}"[:300]
                rec["beq_seconds"] = round(time.perf_counter() - t0, 1)
                try:
                    rec["gted"] = scorer.problem_similarity(p, r["statement"], r.get("header", ""))
                except Exception as e:
                    rec["gted"], rec["gted_error"] = None, f"{type(e).__name__}: {e}"[:300]
                out.write(json.dumps(rec, ensure_ascii=False) + "\n")
                out.flush()
                g = rec.get("gted")
                print(f"{p.id}: beq+={rec.get('beq_plus')} gted={None if g is None else round(g, 3)} [{header_mode}]"
                      f" ({round(time.perf_counter() - t0)}s)", flush=True)
    finally:
        scorer.__exit__(None, None, None)
        server.kill()


def _read(path: Path) -> dict[str, dict]:
    if not path.exists():
        return {}
    return {r["problem_id"]: r for r in (json.loads(l) for l in path.read_text().splitlines() if l.strip())}


def compare(run_dirs: list[Path], out_dir: Path = ANALYSIS_DIR) -> None:
    """Old (`eval.jsonl`) vs new (`eval_fullmathlib.jsonl`) scores: a summary and a per-problem table."""
    import numpy as np

    summary, per_problem = [], []
    for d in run_dirs:
        results = _read(d / "results.jsonl")
        old, new = _read(d / "eval.jsonl"), _read(d / OUT_NAME)
        n_compiled = sum(bool(r.get("compiled")) for r in results.values())

        def gmean(ev):
            v = [e["gted"] for e in ev.values() if e.get("gted") is not None]
            return round(float(np.mean(v)), 4) if v else None

        both = [i for i in new if i in old]
        summary.append({
            "run": d.name, "problems": len(results), "compiled": n_compiled, "rescored": len(new),
            "beq_plus_old": sum(bool(old[i].get("beq_plus")) for i in old),
            "beq_plus_new": sum(bool(new[i].get("beq_plus")) for i in new),
            "became_true": sum(bool(new[i].get("beq_plus")) and not old[i].get("beq_plus") for i in both),
            "became_false": sum(bool(old[i].get("beq_plus")) and not new[i].get("beq_plus") for i in both),
            "gted_mean_old": gmean(old), "gted_mean_new": gmean(new),
            "kept_original_header": sum(new[i].get("header") == "original" for i in new),
        })
        for i in sorted(set(old) | set(new)):
            o, n = old.get(i, {}), new.get(i, {})
            per_problem.append({"run": d.name, "problem_id": i, "header": n.get("header", ""),
                                "beq_plus_old": o.get("beq_plus"), "beq_plus_new": n.get("beq_plus"),
                                "gted_old": o.get("gted"), "gted_new": n.get("gted")})
    if not any(s["rescored"] for s in summary):
        raise SystemExit("nothing rescored yet in " + ", ".join(str(d) for d in run_dirs))
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, rows in (("summary.csv", summary), ("per_problem.csv", per_problem)):
        with (out_dir / name).open("w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=list(rows[0]))
            w.writeheader()
            w.writerows(rows)
    for s in summary:
        print(json.dumps(s))
    print(f"wrote summary.csv and per_problem.csv to {out_dir}")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd", required=True)
    c = sub.add_parser("check-refs")
    c.add_argument("--problem-set", type=Path, default=Path("configs/indimathbench_eval80.json"))
    c.add_argument("--lean-env", default="lean-4.22")
    s = sub.add_parser("score")
    s.add_argument("run_dir", type=Path)
    s.add_argument("--timeout", type=int, default=60, help="seconds per BEq+ proof attempt (run_eval's default)")
    s.add_argument("--workers", type=int, default=1, help="GTED Lean workers")
    m = sub.add_parser("compare")
    m.add_argument("run_dirs", type=Path, nargs="+")
    m.add_argument("--out", type=Path, default=ANALYSIS_DIR, help="where summary.csv and per_problem.csv go")
    args = ap.parse_args()
    if args.cmd == "check-refs":
        check_refs(args.problem_set, args.lean_env)
    elif args.cmd == "score":
        score(args.run_dir, args.timeout, args.workers)
    else:
        compare(args.run_dirs, args.out)


if __name__ == "__main__":
    main()

"""Score the compiled formalizations of a harness run with BEq+ and GTED.

    python -m autoformal.eval.run_eval results/<run dir> [--metrics beq gted] [--timeout 60]

Reads `<run dir>/results.jsonl` (written by `autoformal.run`), scores every row that compiled against the
benchmark's reference, and writes `<run dir>/eval.jsonl` (one line per problem, resumable) and prints a
summary. BEq+ is True/False; GTED is a similarity (1 = identical trees). Rows that did not compile are
skipped, since both metrics need a well-typed statement. Multi-theorem problems are paired by position
(see `autoformal.eval.pairs`). Lean runs in the environment the run used (`config.json`).
"""

from __future__ import annotations

import argparse
import json
import time
from pathlib import Path

from lean_interact import AutoLeanServer

from autoformal.benchmarks import load_benchmark
from autoformal.lean import repl_config

from autoformal.benchmarks.problem import split_theorems

from .beq import DEFAULT_TIMEOUT, beq_plus_problem


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("run_dir", type=Path)
    ap.add_argument("--metrics", nargs="+", choices=["beq", "gted"], default=["beq", "gted"])
    ap.add_argument("--timeout", type=int, default=DEFAULT_TIMEOUT, help="seconds per BEq+ proof attempt")
    ap.add_argument("--workers", type=int, default=1, help="GTED Lean workers")
    args = ap.parse_args()

    settings = json.loads((args.run_dir / "config.json").read_text())["settings"]
    env = settings.get("lean_env") or "lean-4.22"
    problems = {p.id: p for p in load_benchmark(settings["benchmark"], split=settings.get("split"), include_unusable=True)}
    rows = [json.loads(l) for l in (args.run_dir / "results.jsonl").read_text().splitlines() if l.strip()]
    out_path = args.run_dir / "eval.jsonl"
    done = {json.loads(l)["problem_id"]: json.loads(l) for l in out_path.read_text().splitlines()} if out_path.exists() else {}
    todo = [r for r in rows if r["compiled"] and r.get("statement") and r["problem_id"] not in done]
    print(f"{len(rows)} rows, {sum(r['compiled'] for r in rows)} compiled, {len(todo)} to score ({', '.join(args.metrics)}) in {env}")

    server = AutoLeanServer(config=repl_config(env)) if "beq" in args.metrics else None
    scorer = None
    if "gted" in args.metrics:
        from .gted import GTEDScorer

        scorer = GTEDScorer(num_workers=args.workers, lean_env=env).__enter__()
    try:
        with out_path.open("a") as out:
            for r in todo:
                p = problems[r["problem_id"]]
                rec = {"problem_id": p.id, "category": p.category}
                # Theorem counts: a model that splits a one-theorem reference into parts is compared on its
                # last part only (see eval/pairs.py), so flag it for the analysis.
                rec["n_ref_theorems"], rec["n_pred_theorems"] = len(p.theorems), len(split_theorems(r["statement"])[1])
                rec["part_split"] = rec["n_pred_theorems"] > 1 and rec["n_ref_theorems"] == 1
                t0 = time.perf_counter()
                if server is not None:
                    try:
                        rec["beq_plus"] = beq_plus_problem(p, r["statement"], server=server, timeout_per_proof=args.timeout,
                                                           prediction_header=r.get("header", ""))
                    except Exception as e:  # a statement Lean could not process
                        rec["beq_plus"], rec["beq_error"] = None, f"{type(e).__name__}: {e}"[:300]
                    rec["beq_seconds"] = round(time.perf_counter() - t0, 1)
                if scorer is not None:
                    try:
                        rec["gted"] = scorer.problem_similarity(p, r["statement"], r.get("header", ""))
                    except Exception as e:
                        rec["gted"], rec["gted_error"] = None, f"{type(e).__name__}: {e}"[:300]
                done[p.id] = rec
                out.write(json.dumps(rec, ensure_ascii=False) + "\n")
                out.flush()
                print(f"{p.id}: beq+={rec.get('beq_plus')} gted={rec.get('gted') if rec.get('gted') is None else round(rec['gted'], 3)}"
                      f" ({round(time.perf_counter() - t0)}s)", flush=True)
    finally:
        if scorer is not None:
            scorer.__exit__(None, None, None)
        if server is not None:
            server.kill()

    scored = [done[r["problem_id"]] for r in rows if r["problem_id"] in done]
    beq = [x["beq_plus"] for x in scored if x.get("beq_plus") is not None]
    gted = [x["gted"] for x in scored if x.get("gted") is not None]
    print(json.dumps({
        "problems": len(rows), "compiled": sum(r["compiled"] for r in rows),
        "beq_plus_true": sum(beq), "beq_plus_scored": len(beq),
        "part_split": sum(bool(x.get("part_split")) for x in scored),
        "gted_mean": round(sum(gted) / len(gted), 3) if gted else None, "gted_scored": len(gted),
    }))


if __name__ == "__main__":
    main()

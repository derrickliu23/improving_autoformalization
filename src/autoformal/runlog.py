"""On-disk record of a harness run: what was asked, every attempt, and the final results.

    results/<run_id>/
        config.json              settings, environment, start time
        run.log                  human-readable log of the run
        results.jsonl            one summary line per finished problem (what evaluators read)
        summary.json             aggregate counts; rewritten as problems finish
        problems/<problem>/
            attempt_0.json       the initial generation: prompt, raw reply, code, errors, tokens, timings
            attempt_0.lean       the extracted Lean code of that attempt (if the model gave any)
            attempt_1.json ...   one pair per refinement
            result.json          the problem's final result, with its header/statement split

`results.jsonl` is written last for each problem, so a problem listed there is complete; a run is
resumed by pointing at the same directory.
"""

from __future__ import annotations

import dataclasses
import json
import logging
import platform
import re
import subprocess
import sys
from datetime import datetime, timezone
from importlib import metadata
from pathlib import Path

logger = logging.getLogger("autoformal")


def slug(text: str) -> str:
    return re.sub(r"[^A-Za-z0-9._-]+", "_", text).strip("_") or "x"


def default_run_dir(root: Path, benchmark: str, model: str) -> Path:
    return root / f"{benchmark}_{slug(model)}_{datetime.now().strftime('%Y%m%d-%H%M%S')}"


def _git_commit() -> str | None:
    try:
        out = subprocess.run(["git", "rev-parse", "--short", "HEAD"], capture_output=True, text=True, cwd=Path(__file__).parent)
        dirty = subprocess.run(["git", "status", "--porcelain"], capture_output=True, text=True, cwd=Path(__file__).parent)
        return out.stdout.strip() + ("+uncommitted" if dirty.stdout.strip() else "") if out.returncode == 0 else None
    except OSError:
        return None


def _version(pkg: str) -> str | None:
    try:
        return metadata.version(pkg)
    except metadata.PackageNotFoundError:
        return None


class RunLogger:
    def __init__(self, run_dir: Path):
        self.dir = run_dir
        self.dir.mkdir(parents=True, exist_ok=True)
        self._stats = {"problems": 0, "compiled": 0, "refinements": 0, "input_tokens": 0, "output_tokens": 0, "model_seconds": 0.0}
        for row in self._rows():  # pick up an earlier, interrupted run
            self._count(row)
        handler = logging.FileHandler(self.dir / "run.log")
        handler.setFormatter(logging.Formatter("%(asctime)s %(levelname)s %(message)s"))
        logger.addHandler(handler)
        logger.setLevel(logging.INFO)
        self._handler = handler

    def close(self) -> None:
        logger.removeHandler(self._handler)
        self._handler.close()

    # -- config ---------------------------------------------------------------
    def write_config(self, settings: dict) -> None:
        """Record settings and environment. On a resume, refuse to mix runs with different settings."""
        path = self.dir / "config.json"
        if path.exists():
            old = json.loads(path.read_text())["settings"]
            # `or None`: settings added later (reasoning_effort, solution_ids) are absent from old configs.
            keys = ("model", "benchmark", "split", "max_rounds", "temperature", "max_tokens", "context_dir", "lean_env",
                    "reasoning_effort", "solution_ids")
            diff = {k: (old.get(k), v) for k, v in settings.items() if k in keys and (old.get(k) or None) != (v or None)}
            if diff:
                raise SystemExit(f"{self.dir} was started with different settings: {diff}")
            return
        path.write_text(json.dumps({
            "started": datetime.now(timezone.utc).isoformat(),
            "settings": settings,
            "environment": {
                "git_commit": _git_commit(),
                "python": sys.version.split()[0],
                "platform": platform.platform(),
                "packages": {p: _version(p) for p in ("autoformal", "lean-interact", "boto3")},
            },
        }, indent=2, ensure_ascii=False) + "\n")

    # -- per problem ----------------------------------------------------------
    def problem_dir(self, problem_id: str) -> Path:
        d = self.dir / "problems" / slug(problem_id)
        d.mkdir(parents=True, exist_ok=True)
        return d

    def attempt(self, problem_id: str, attempt) -> None:
        d = self.problem_dir(problem_id)
        record = dataclasses.asdict(attempt) | {"problem_id": problem_id}
        (d / f"attempt_{attempt.index}.json").write_text(json.dumps(record, indent=2, ensure_ascii=False) + "\n")
        if attempt.code:
            (d / f"attempt_{attempt.index}.lean").write_text(attempt.code + "\n")
        logger.info("%s attempt %d: %s (%s in / %s out tokens, model %.1fs, lean %.1fs)", problem_id, attempt.index,
                    "compiled" if not attempt.errors else f"{len(attempt.errors)} error(s)", attempt.input_tokens,
                    attempt.output_tokens, attempt.model_seconds, attempt.validate_seconds)

    def result(self, problem_id: str, row: dict) -> None:
        """`row` is the final summary. It is saved under the problem, then appended to results.jsonl."""
        (self.problem_dir(problem_id) / "result.json").write_text(json.dumps(row, indent=2, ensure_ascii=False) + "\n")
        with (self.dir / "results.jsonl").open("a") as f:
            f.write(json.dumps(row, ensure_ascii=False) + "\n")
        self._count(row)
        (self.dir / "summary.json").write_text(json.dumps(self.summary(), indent=2) + "\n")
        logger.info("%s done: %s after %d refinement(s)", problem_id, "compiled" if row["compiled"] else "FAILED", row["rounds"])

    # -- reading back ---------------------------------------------------------
    def _rows(self) -> list[dict]:
        path = self.dir / "results.jsonl"
        return [json.loads(l) for l in path.read_text().splitlines() if l.strip()] if path.exists() else []

    def done_ids(self) -> set[str]:
        return {r["problem_id"] for r in self._rows()}

    def _count(self, row: dict) -> None:
        s = self._stats
        s["problems"] += 1
        s["compiled"] += bool(row["compiled"])
        s["refinements"] += row["rounds"]
        s["input_tokens"] += row.get("input_tokens") or 0
        s["output_tokens"] += row.get("output_tokens") or 0
        s["model_seconds"] += row.get("model_seconds") or 0.0

    def summary(self) -> dict:
        s = dict(self._stats)
        n = s["problems"]
        s["compile_rate"] = s["compiled"] / n if n else None
        s["mean_refinements"] = s["refinements"] / n if n else None
        s["model_seconds"] = round(s["model_seconds"], 1)
        return s

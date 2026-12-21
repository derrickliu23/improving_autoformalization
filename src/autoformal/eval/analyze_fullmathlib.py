"""Steven's analysis (analyze.py) on the full-Mathlib scores.

Runs `autoformal.eval.analyze` unchanged, except that each run's scores are read from
`eval_fullmathlib.jsonl` (written by rescore_fullmathlib) instead of `eval.jsonl`, and the
tables and plots go to results/analysis_eval80_fullmathlib_all/analyze/ unless --out is given.
Writes nothing else.

    python -m autoformal.eval.analyze_fullmathlib
"""

from __future__ import annotations

import sys
from pathlib import Path

from . import analyze
from .rescore_fullmathlib import OUT_NAME

DEFAULT_OUT = "results/analysis_eval80_fullmathlib_all/analyze"
_read = analyze.read_jsonl


def _read_fullmathlib(path: Path) -> list[dict]:
    return _read(path.with_name(OUT_NAME) if path.name == "eval.jsonl" else path)


def main() -> None:
    analyze.read_jsonl = _read_fullmathlib
    if "--out" not in sys.argv:
        sys.argv += ["--out", DEFAULT_OUT]
    analyze.main()


if __name__ == "__main__":
    main()

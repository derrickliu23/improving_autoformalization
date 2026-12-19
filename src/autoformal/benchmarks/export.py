"""Write each problem's reference formalization to its own `.lean` file, for browsing.

    python -m autoformal.benchmarks.export indimathbench --out data/indimathbench_references

Each file starts with a comment holding the problem id, category, flags and the natural-language
statement, followed by the reference Lean file. Where the loader kept the original file
(IndiMathBench: `meta["raw_formal"]`) it is written unchanged, otherwise header + statement
with `sorry`. Comments may precede `import` lines in Lean, so the files compile as they are.
"""

from __future__ import annotations

import argparse
from pathlib import Path

from . import BENCHMARKS, load_benchmark
from .problem import Problem


def _comment_safe(text: str) -> str:
    # Lean block comments nest, so a stray `/-` or `-/` in the text would unbalance ours.
    return text.replace("/-", "/ -").replace("-/", "- /")


def render(problem: Problem) -> str:
    lines = [f"{problem.benchmark} problem: {problem.id}"]
    if problem.category:
        lines.append(f"Category: {problem.category}")
    if problem.flags:
        lines.append(f"Loader flags: {', '.join(problem.flags)}")
    lines += ["", "Natural-language statement:", _comment_safe(problem.informal.strip())]
    header = "/-\n" + "\n".join(lines) + "\n-/\n\n"
    code = problem.meta.get("raw_formal") or problem.lean_source()
    return header + code.rstrip() + "\n"


def export(problems: list[Problem], out: Path) -> int:
    out.mkdir(parents=True, exist_ok=True)
    for p in problems:
        (out / f"{p.id}.lean").write_text(render(p), encoding="utf-8")
    return len(problems)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("benchmark", choices=BENCHMARKS)
    ap.add_argument("--out", type=Path, required=True, help="directory to write <problem id>.lean files into")
    ap.add_argument("--split", default=None)
    ap.add_argument("--usable-only", action="store_true", help="skip problems the loader excludes (no theorem etc.)")
    args = ap.parse_args()
    problems = load_benchmark(args.benchmark, split=args.split, include_unusable=not args.usable_only)
    print(f"wrote {export(problems, args.out)} files to {args.out}")


if __name__ == "__main__":
    main()

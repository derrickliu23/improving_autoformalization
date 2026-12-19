"""Set up the one-time job that writes the per-category Mathlib documentation (IndiMathBench Step 1).

    python -m autoformal.context.prepare [--out context_generation] [--seed 0]

Samples 25% of the problems per category (seeded), and for each category creates a folder with the
paper's system prompt, the user prompt filled with the sampled problems, and a read-only copy of the
Mathlib source at the commit the Lean environment uses. An agent session started in that folder
writes `<category>.md` there (see context_generation/README.md).
"""

from __future__ import annotations

import argparse
import json
import math
import random
import re
import shutil
import subprocess
from pathlib import Path

from autoformal.benchmarks import load_benchmark
from autoformal.lean import DEFAULT_ENV, ENVIRONMENTS, repl_config
from autoformal.runlog import slug

from .categories import context_category
from .prompts import SYSTEM_PROMPT, USER_PROMPT

FRACTION = 0.25  # "We sample 25% of problems per category"
def sample_ids(problems, seed: int = 0, fraction: float = FRACTION) -> dict[str, list[str]]:
    """Category -> sampled problem ids (in benchmark order), `round(fraction * n)` per category."""
    by_cat: dict[str, list[str]] = {}
    for p in problems:
        by_cat.setdefault(context_category(p.category), []).append(p.id)
    rng = random.Random(seed)
    out = {}
    for cat in sorted(by_cat):
        ids = by_cat[cat]
        k = max(1, math.floor(fraction * len(ids) + 0.5))
        chosen = set(rng.sample(ids, k))
        out[cat] = [i for i in ids if i in chosen]
    return out


def render_prompts(category: str, examples: list[str], working_directory: Path) -> tuple[str, str]:
    output_file = working_directory / f"{slug(category.lower())}.md"
    bullets = "\n".join("- " + re.sub(r"\s+", " ", e).strip() for e in examples)
    fill = dict(working_directory=working_directory, output_file=output_file, category=category)
    return SYSTEM_PROMPT.format(**fill), USER_PROMPT.format(examples=bullets, **fill)


def mathlib_source() -> Path:
    return Path(repl_config(DEFAULT_ENV).working_dir) / ".lake" / "packages" / "mathlib"


def copy_mathlib(dest: Path) -> None:
    """Copy-on-write copy of just the `Mathlib/` sources (not the build), made read-only."""
    src = mathlib_source()
    dest.mkdir(parents=True, exist_ok=True)
    for name in ("Mathlib", "Mathlib.lean"):
        target = dest / name
        if target.exists():
            continue
        # `cp -c` clones on APFS (no extra disk); fall back to a normal copy elsewhere.
        if subprocess.run(["cp", "-cR", str(src / name), str(target)], capture_output=True).returncode != 0:
            shutil.copytree(src / name, target) if (src / name).is_dir() else shutil.copy2(src / name, target)
    subprocess.run(["chmod", "-R", "a-w", str(dest)], check=True)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--out", type=Path, default=Path("context_generation"))
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--no-mathlib", action="store_true", help="skip copying the Mathlib source")
    args = ap.parse_args()

    problems = load_benchmark("indimathbench", include_unusable=True)
    informal = {p.id: p.informal for p in problems}
    sample = sample_ids(problems, args.seed)
    env = ENVIRONMENTS[DEFAULT_ENV]
    args.out.mkdir(exist_ok=True)
    (args.out / "sample.json").write_text(json.dumps(
        {"seed": args.seed, "fraction": FRACTION, "benchmark": "indimathbench",
         "lean_env": DEFAULT_ENV, "mathlib_rev": env.mathlib_rev, "sample": sample}, indent=1, ensure_ascii=False) + "\n")
    for cat, ids in sample.items():
        folder = (args.out / slug(cat.lower())).resolve()
        folder.mkdir(exist_ok=True)
        system, user = render_prompts(cat, [informal[i] for i in ids], folder)
        (folder / "system_prompt.md").write_text(system)
        (folder / "user_prompt.md").write_text(user)
        if not args.no_mathlib:
            copy_mathlib(folder / "mathlib")
        print(f"{cat}: {len(ids)} problems -> {folder}")


if __name__ == "__main__":
    main()

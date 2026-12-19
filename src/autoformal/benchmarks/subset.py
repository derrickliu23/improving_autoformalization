"""Build a category-balanced evaluation subset of IndiMathBench and write it as a problem-set JSON.

    python -m autoformal.benchmarks.subset --per-category 20 --seed 0 --answer-free --fill-with-solutions \\
        --out configs/indimathbench_eval80.json

Problems come from a pool that avoids the ones used to write the Mathlib documentation
(`context_generation/sample.json`) and keeps only problems whose reference compiles in lean-4.22
(`configs/indimathbench_compiling_references.json`). The result lists problems interleaved by category, so
any prefix is roughly balanced and the set can be run in part.
"""

from __future__ import annotations

import argparse
import itertools
import json
import random
import re
from pathlib import Path

from autoformal.context import context_category

from . import load_benchmark
from .problem import Problem

CATEGORIES = ("Algebra", "Geometry", "Number Theory", "Set Theory & Combinatorics")


# Questions whose answer the reference formalization has to state ("Find all f", "Is it possible ...").
# A model cannot know that answer when it formalizes, so such problems are not a fair test of faithfulness.
_ASKS_FOR_ANSWER = re.compile(
    r"\b(find|determine|compute|evaluate|calculate|what|how many|how much|solve|in terms of|"
    r"do there exist|does there exist|is it possible|is there|are there|can you|can we)\b",
    re.IGNORECASE,
)


def asks_for_answer(informal: str) -> bool:
    """Heuristic: does the natural-language problem ask for a value, a set or a yes/no that a proof-free
    formalization would have to contain? Keyword-based, so it can be wrong in both directions."""
    return bool(_ASKS_FOR_ANSWER.search(informal))


def stratified_subset(
    pool: list[Problem],
    per_category: int,
    seed: int = 0,
    allow_short: bool = False,
    fallback: list[Problem] | None = None,
) -> list[Problem]:
    """`per_category` random problems from each category, interleaved (Algebra, Geometry, ...).

    A category with fewer than `per_category` problems in `pool` is topped up with random problems from
    `fallback` (if given). If it is still short it is an error, unless `allow_short`: then all of its
    problems are taken.
    """
    rng = random.Random(seed)
    picked: list[list[Problem]] = []
    for cat in CATEGORIES:
        members = [p for p in pool if context_category(p.category) == cat]
        chosen = rng.sample(members, min(per_category, len(members)))
        if len(chosen) < per_category and fallback:
            spare = [p for p in fallback if context_category(p.category) == cat]
            chosen += rng.sample(spare, min(per_category - len(chosen), len(spare)))
        if len(chosen) < per_category and not allow_short:
            raise ValueError(f"only {len(chosen)} {cat} problems in the pool, need {per_category}")
        picked.append(chosen)
    return [p for row in itertools.zip_longest(*picked) for p in row if p is not None]


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--per-category", type=int, default=20)
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--out", type=Path, required=True)
    ap.add_argument("--context-sample", type=Path, default=Path("context_generation/sample.json"))
    ap.add_argument("--compiling", type=Path, default=Path("configs/indimathbench_compiling_references.json"))
    ap.add_argument("--answer-free", action="store_true",
                    help="leave out problems that ask for an answer (find/determine/...); categories with too few "
                         "left contribute all they have")
    ap.add_argument("--fill-with-solutions", action="store_true",
                    help="with --answer-free: top a short category up to --per-category with answer-seeking problems, "
                         "marked \"with_solution\" so the harness gives the model their first informal solution")
    args = ap.parse_args()
    if args.fill_with_solutions and not args.answer_free:
        ap.error("--fill-with-solutions needs --answer-free")

    used = {i for ids in json.loads(args.context_sample.read_text())["sample"].values() for i in ids}
    compiling = {p["id"] for p in json.loads(args.compiling.read_text())["problems"]}
    pool = [p for p in load_benchmark("indimathbench") if p.id in compiling and p.id not in used]
    fallback = None
    if args.answer_free:
        if args.fill_with_solutions:
            fallback = [p for p in pool if asks_for_answer(p.informal)]
        pool = [p for p in pool if not asks_for_answer(p.informal)]
    chosen = stratified_subset(pool, args.per_category, args.seed, allow_short=args.answer_free, fallback=fallback)
    with_solution = {p.id for p in chosen if p.id in {q.id for q in fallback or []}}
    counts = {c: sum(context_category(p.category) == c for p in chosen) for c in CATEGORIES}
    spec = {
        "name": args.out.stem,
        "benchmark": "indimathbench",
        "description": (
            f"Up to {args.per_category} problems per category ({len(chosen)} total: {counts}), seed {args.seed}, listed "
            "interleaved by category. Drawn from problems whose reference compiles in lean-4.22 and that were not used "
            "to write the Mathlib documentation."
            + (" Problems whose statement asks for an answer (find/determine/is it possible, by keyword) are left out, "
               "because the reference formalization has to contain an answer the model cannot know." if args.answer_free else "")
            + (f" {len(with_solution)} answer-seeking problems fill the categories that run short; they are marked "
               "\"with_solution\" and get their first informal solution in the prompt." if with_solution else "")
            + " Categories are balanced, not proportional to the benchmark (Algebra 92, Geometry 98, Number Theory 77, "
            "Set Theory & Combinatorics 45), so weight by category for a benchmark-wide rate."
        ),
        "problems": [
            {"id": p.id, "category": context_category(p.category), "reference_chars": len(p.formal_statement), "flags": list(p.flags),
             **({"with_solution": True} if p.id in with_solution else {})}
            for p in chosen
        ],
    }
    args.out.write_text(json.dumps(spec, indent=1, ensure_ascii=False) + "\n")
    print(f"wrote {len(chosen)} problems to {args.out}")


if __name__ == "__main__":
    main()

"""Compare two Lean theorem statements with BEq+ and print why it did or didn't succeed.

    python -m autoformal.eval.run_beq "theorem a (x : ℕ) : x + 0 = x" "theorem b (n : ℕ) : n + 0 = n"
    python -m autoformal.eval.run_beq --file-a ref.lean --file-b pred.lean
    python -m autoformal.eval.run_beq --header "import Mathlib" "theorem ..." "theorem ..."

Prints, for each direction, which proof strategy worked (exact / apply / have / convert),
or why the pair was skipped (ill-typed, unparsable). Exit code 0 if BEq+ proved the two
equivalent, 1 if not. The first run downloads Lean and builds Mathlib (several GB, many minutes).
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from autoformal.eval import beq_plus, beql
from autoformal.eval.beq import DEFAULT_TIMEOUT
from autoformal.lean import DEFAULT_ENV, ENVIRONMENTS, repl_config

DEFAULT_HEADER = "import Mathlib\nimport Aesop\n\nset_option maxHeartbeats 400000\n\nopen BigOperators Real Nat Rat Finset\n"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("statements", nargs="*", metavar="STATEMENT", help="two theorem statements")
    parser.add_argument("--file-a", type=Path, help="read the first statement from a file")
    parser.add_argument("--file-b", type=Path, help="read the second statement from a file")
    parser.add_argument("--header", default=DEFAULT_HEADER, help="Lean header shared by both (imports, opens)")
    parser.add_argument("--metric", choices=["beq_plus", "beql"], default="beq_plus")
    parser.add_argument("--lean-env", choices=list(ENVIRONMENTS), default=DEFAULT_ENV, help="Lean + Mathlib environment")
    parser.add_argument("--timeout", type=int, default=DEFAULT_TIMEOUT, help="seconds per proof attempt")
    args = parser.parse_args()

    texts = list(args.statements)
    if args.file_a:
        texts.insert(0, args.file_a.read_text())
    if args.file_b:
        texts.append(args.file_b.read_text())
    if len(texts) != 2:
        parser.error("give exactly two statements (as arguments and/or via --file-a/--file-b)")

    metric = beq_plus if args.metric == "beq_plus" else beql
    equivalent = metric(
        texts[0], texts[1], args.header,
        repl_config=repl_config(args.lean_env),
        timeout_per_proof=args.timeout,
        verbose=True,
    )
    print(f"\n{args.metric}: {'EQUIVALENT (both directions proved)' if equivalent else 'not proven equivalent'}")
    return 0 if equivalent else 1


if __name__ == "__main__":
    sys.exit(main())

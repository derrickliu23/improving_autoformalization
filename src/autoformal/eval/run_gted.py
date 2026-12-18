"""Compare two Lean theorem statements with GTED and print the tree-edit-distance score.

    python -m autoformal.eval.run_gted "theorem a (x : ℕ) : x + 0 = x" "theorem b (n : ℕ) : n + 0 = n"
    python -m autoformal.eval.run_gted --file-a ref.lean --file-b pred.lean
    python -m autoformal.eval.run_gted --header "import Mathlib" "theorem ..." "theorem ..."

The first statement is the reference, the second the prediction. Prints the similarity
(1.0 = identical operator trees; can go negative), the tree edit distance and the two tree sizes.
GTED does not check that statements compile; use run_beq or a compile check for that.
Needs the Lean project BEq+ builds on first use (several GB, many minutes the first time).
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

from autoformal.eval.gted import GTEDError, gted_similarity
from autoformal.lean import DEFAULT_ENV, ENVIRONMENTS

DEFAULT_HEADER = "import Mathlib\nimport Aesop\n\nset_option maxHeartbeats 400000\n\nopen BigOperators Real Nat Rat Finset\n"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("statements", nargs="*", metavar="STATEMENT", help="reference and prediction statements")
    parser.add_argument("--file-a", type=Path, help="read the reference statement from a file")
    parser.add_argument("--file-b", type=Path, help="read the prediction statement from a file")
    parser.add_argument("--header", default=DEFAULT_HEADER, help="Lean header shared by both (imports, opens)")
    parser.add_argument("--no-alpha-rename", action="store_true", help="make variable/hypothesis renaming cost edits")
    parser.add_argument("--lean-env", choices=list(ENVIRONMENTS), default=DEFAULT_ENV, help="Lean + Mathlib environment")
    parser.add_argument("--project-dir", type=Path, help="Lean+Mathlib project (default: the one BEq+ uses)")
    args = parser.parse_args()

    texts = list(args.statements)
    if args.file_a:
        texts.insert(0, args.file_a.read_text())
    if args.file_b:
        texts.append(args.file_b.read_text())
    if len(texts) != 2:
        parser.error("give exactly two statements (as arguments and/or via --file-a/--file-b)")

    try:
        r = gted_similarity(args.header, texts[0], args.header, texts[1], project_dir=args.project_dir, alpha_rename=not args.no_alpha_rename,
                            lean_env=args.lean_env)
    except GTEDError as e:
        print(f"GTED failed: {e}", file=sys.stderr)
        return 1
    print(f"GTED similarity: {r.similarity:.3f}  (TED={r.ted}, tree sizes {r.size_a} vs {r.size_b}, "
          f"subtree Jaccard {r.subtree_jaccard:.3f})")
    return 0


if __name__ == "__main__":
    sys.exit(main())

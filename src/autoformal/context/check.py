"""Check a generated documentation file: every `Mathlib.*` module it names exists, and every Lean code
block compiles in the Lean environment.

    python -m autoformal.context.check context_generation/algebra/algebra.md

Blocks that have no `import` line are compiled after `import Mathlib` + `open Polynomial`, the header the
algebra document recommends; use `--header` to change it. Code blocks are expected to be complete
statements, so a failing block usually means a wrong name, notation or import in the document.
"""

from __future__ import annotations

import argparse
import re
from pathlib import Path

from autoformal.lean import LeanValidator

from .prepare import mathlib_source

_BLOCK = re.compile(r"^```lean4?[ \t]*\n(.*?)^```[ \t]*$", re.MULTILINE | re.DOTALL)
_MODULE = re.compile(r"\bMathlib(?:\.[A-Za-z0-9_]+)+")


def modules(text: str) -> list[str]:
    return sorted({m for m in _MODULE.findall(text)})


def missing_modules(text: str, root: Path) -> list[str]:
    """Modules named in `text` with no matching file or directory under the Mathlib source `root`."""
    out = []
    for m in modules(text):
        path = root / m.replace(".", "/")
        if not (path.with_suffix(".lean").exists() or path.is_dir()):
            out.append(m)
    return out


def check_blocks(text: str, header: str, validator: LeanValidator) -> list[tuple[int, str, list[str]]]:
    """(index, code, errors) for each lean block that fails to compile. Blocks without a theorem or lemma
    (headers, bare `def`s) are compiled with `theorem doc_check_placeholder : True := trivial` so only their own errors show."""
    failures = []
    for i, m in enumerate(_BLOCK.finditer(text)):
        code = m.group(1)
        if code.strip() in {"import Mathlib", ""}:
            continue
        full = code if re.search(r"^import\s", code, re.MULTILINE) else f"{header}\n{code}"
        if not re.search(r"^\s*(?:theorem|lemma)\s", full, re.MULTILINE):
            full += "\n\ntheorem doc_check_placeholder : True := trivial\n"
        errors = validator.validate(full)
        if errors:
            failures.append((i, code, errors))
    return failures


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("document", type=Path)
    ap.add_argument("--header", default="import Mathlib\nopen Polynomial\n")
    args = ap.parse_args()
    text = args.document.read_text()
    bad = missing_modules(text, mathlib_source())
    print(f"{len(modules(text))} Mathlib modules named, {len(bad)} do not exist: {bad}")
    with LeanValidator() as v:
        failures = check_blocks(text, args.header, v)
    n = len(_BLOCK.findall(text))
    print(f"{n} lean blocks, {len(failures)} fail to compile")
    for i, code, errors in failures:
        print(f"\n--- block {i} ---\n{code.strip()[:500]}\n>>> {errors[0][:300]}")


if __name__ == "__main__":
    main()

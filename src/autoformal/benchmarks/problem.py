"""The common problem record every benchmark loader produces, plus Lean text helpers."""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from typing import Any

# Flags that mean the reference cannot be used as a single (header, theorem) pair.
# Problems carrying one of these are dropped unless a caller asks for them.
EXCLUDING_FLAGS = frozenset({"multi_theorem", "no_theorem", "unparsed_proof"})
# Informational flags: "aux_defs" (statement defines helpers before its theorem),
# "added_import" (source had no imports, so `import Mathlib` was prepended).


@dataclass(frozen=True)
class Problem:
    """One informal/formal statement pair.

    `formal_statement` is the reference formalization with its proof removed (no
    trailing `:=`), e.g. `theorem foo (x : ℕ) (h : 0 < x) : x ≠ 0`. It is everything
    a model must produce, so it can include helper defs before the main theorem.
    `header` is the setup a model is given: imports, `open`s, `set_option`s.
    """

    id: str
    benchmark: str
    split: str
    informal: str
    header: str
    formal_statement: str
    category: str | None = None
    flags: tuple[str, ...] = ()
    meta: dict[str, Any] = field(default_factory=dict, compare=False, hash=False)

    @property
    def usable(self) -> bool:
        return not EXCLUDING_FLAGS.intersection(self.flags)

    def lean_source(self, statement: str | None = None, proof: str = "by sorry") -> str:
        """A complete Lean file: this problem's header followed by `statement := proof`.

        With no `statement`, uses the reference formalization.
        """
        stmt = self.formal_statement if statement is None else statement
        return f"{self.header.rstrip()}\n\n{stmt.rstrip()} := {proof}\n"


_PROOF_SUFFIX = re.compile(r"\s*:=\s*(?:by\b)?(?:\s|--[^\n]*)*(?:sorry)?\s*$")
_THEOREM = re.compile(r"^(?:theorem|lemma)\s", re.MULTILINE)
_AUX_DECL = re.compile(
    r"^(?:noncomputable\s+)?(?:def|abbrev|structure|inductive|class|instance|variable|variables|axiom|opaque)\b",
    re.MULTILINE,
)
# Setup lines that belong in the header rather than in what the model must produce.
_PREAMBLE_LINE = re.compile(
    r"^\s*(?:$|--|import\s|open\s|set_option\s|universe\s|noncomputable\s+section\b|section\b|namespace\s)"
)


def strip_proof(statement: str) -> str | None:
    """Remove a trailing `:=`, `:= by`, or `:= by sorry` (any whitespace or `--` comments).

    Returns None if the text does not end in one of those forms.
    """
    stripped, n = _PROOF_SUFFIX.subn("", statement)
    return stripped.rstrip() if n else None


def normalize_statement(text: str) -> tuple[str, tuple[str, ...]]:
    """Strip the proof from a formalization and flag shapes we cannot use as-is.

    A formalization may define helpers (defs, abbrevs, variables) before its main
    theorem; those stay in the statement, since the model has to produce them too.
    """
    flags: list[str] = []
    n_theorems = len(_THEOREM.findall(text))
    if n_theorems == 0:
        return text.strip(), ("no_theorem",)
    if n_theorems > 1:
        flags.append("multi_theorem")
    if _AUX_DECL.search(text):
        flags.append("aux_defs")
    statement = strip_proof(text)
    if statement is None:
        flags.append("unparsed_proof")
        statement = text.strip()
    return statement, tuple(flags)


def split_lean_file(text: str) -> tuple[str, str, tuple[str, ...]]:
    """Split a whole Lean file into (header, statement-without-proof, flags).

    The header is the leading run of setup lines (imports, `open`, `set_option`,
    blank lines, `--` comments); everything after it is the statement.
    """
    lines = text.splitlines(keepends=True)
    i = 0
    while i < len(lines) and _PREAMBLE_LINE.match(lines[i]):
        i += 1
    header, body = "".join(lines[:i]), "".join(lines[i:])
    statement, flags = normalize_statement(body)
    if not header.lstrip().startswith("import"):
        header = "import Mathlib\n\n" + header
        flags = (*flags, "added_import")
    return header, statement, flags

"""The common problem record every benchmark loader produces, plus Lean text helpers."""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from typing import Any

# Flags that mean the reference cannot be used as (header, theorem) pairs.
# Problems carrying one of these are dropped unless a caller asks for them.
EXCLUDING_FLAGS = frozenset({"no_theorem", "unparsed_proof"})
# Informational flags: "aux_defs" (statement defines helpers before its theorem),
# "added_import" (source had no imports, so `import Mathlib` was prepended),
# "multi_theorem" (several theorems; see `Problem.parts` and `split_theorems`).


@dataclass(frozen=True)
class Problem:
    """One informal/formal statement pair.

    `formal_statement` is the reference formalization with its proof removed (no
    trailing `:=`), e.g. `theorem foo (x : ℕ) (h : 0 < x) : x ≠ 0`. It is everything
    a model must produce, so it can include helper defs before the main theorem.
    `header` is the setup a model is given: imports, `open`s, `set_option`s.

    `theorems` holds each reference theorem's statement, proof removed, in order, and `shared` the
    non-theorem parts of the reference (helper defs, `variable` lines); both are filled in from
    `formal_statement` when the problem is created, so `formal_statement` itself is `shared` plus the
    theorems, minus the last proof. The metrics compare theorems only, with `shared` moved into the header.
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
    shared: str = field(init=False, default="", repr=False, compare=False)
    theorems: tuple[str, ...] = field(init=False, default=(), repr=False, compare=False)

    def __post_init__(self) -> None:
        shared, theorems = split_theorems(self.formal_statement)
        if not theorems:  # unusable problems (no theorem found)
            shared, theorems = "", [self.formal_statement]
        object.__setattr__(self, "shared", shared)
        object.__setattr__(self, "theorems", tuple(theorems))

    @property
    def usable(self) -> bool:
        return not EXCLUDING_FLAGS.intersection(self.flags)

    def parts(self) -> list[tuple[str, str]]:
        """The (header, theorem statement) pairs to evaluate, in order of the reference.

        One pair per reference theorem, each with every non-theorem part of the reference
        (`shared`: helper defs, `variable` lines) appended to the header, since each theorem is
        checked on its own.
        """
        return [(join_header(self.header, self.shared), t) for t in self.theorems]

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


def join_header(header: str, shared: str) -> str:
    return f"{header.rstrip()}\n\n{shared.strip()}\n" if shared.strip() else header


_COMMAND = re.compile(
    r"(?:@\[|private\b|protected\b|noncomputable\b|theorem\b|lemma\b|def\b|abbrev\b|variables?\b|"
    r"structure\b|inductive\b|class\b|instance\b|axiom\b|opaque\b|example\b|open\b|section\b|"
    r"namespace\b|end\b|set_option\b|universe\b|attribute\b|local\b|macro\b|notation\b|syntax\b)"
)
_THEOREM_START = re.compile(r"(?:(?:@\[[^\]]*\]|private|protected|nonrec)\s*)*(?:theorem|lemma)\b")
_ATTRIBUTE_ONLY = re.compile(r"@\[[^\]]*\]\s*$")


def split_theorems(code: str) -> tuple[str, list[str]]:
    """Split Lean code (no imports) into its non-theorem parts and its theorems.

    Returns `(shared, theorems)`: `shared` is every top-level command that is not a
    `theorem`/`lemma` (helper defs, `variable` lines, ...), in order and with its own doc
    comment; `theorems` are the theorem statements in order, each without its proof or its
    doc comment. A top-level command is a line starting in column 0 with a Lean keyword, so
    this is a heuristic that fits the benchmark files; it does not parse Lean.
    """
    blocks: list[dict] = []
    cur: dict | None = None
    depth = 0  # block-comment nesting
    for line in code.splitlines(keepends=True):
        top = depth == 0 and bool(line.strip()) and not line[0].isspace()
        is_comment = top and (line.startswith("/-") or line.startswith("--"))
        is_command = top and not is_comment and bool(_COMMAND.match(line))
        if cur is None:
            cur = {"lines": [], "start": None, "theorem": False}
        if (is_comment or is_command) and cur["start"] is not None and not _ATTRIBUTE_ONLY.match(cur["lines"][cur["start"]]):
            blocks.append(cur)
            cur = {"lines": [], "start": None, "theorem": False}
        if is_command and cur["start"] is None:
            cur["start"] = len(cur["lines"])
        if is_command and _THEOREM_START.match(line):
            cur["theorem"] = True
        cur["lines"].append(line)
        depth = max(0, depth + line.count("/-") - line.count("-/"))
    if cur is not None:
        blocks.append(cur)

    shared, theorems = [], []
    for b in blocks:
        if b["start"] is None:  # comments only
            continue
        if b["theorem"]:
            text = "".join(b["lines"][b["start"]:])
            theorems.append(strip_proof(text) or text.strip())
        else:
            shared.append("".join(b["lines"]).strip())
    return "\n\n".join(shared), theorems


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

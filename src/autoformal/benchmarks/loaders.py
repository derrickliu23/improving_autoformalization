"""One loader per benchmark, each mapping raw files to `Problem` records."""

from __future__ import annotations

import json
import re
from pathlib import Path

from .problem import Problem, normalize_statement, split_lean_file


def _require(path: Path) -> Path:
    if not path.exists():
        raise FileNotFoundError(
            f"{path} not found. Run `python -m autoformal.benchmarks download` first."
        )
    return path


def load_minif2f_v2(root: Path, variant: str) -> list[Problem]:
    """miniF2F-v2, variant `c` (competition) or `s` (simplified). 244 valid + 244 test."""
    path = _require(root / "minif2f_v2" / f"miniF2F_v2{variant}.jsonl")
    problems = []
    for line in path.read_text().splitlines():
        if not line.strip():
            continue
        row = json.loads(line)
        # v2s spells this key with a space.
        informal = row.get("informal_statement", row.get("informal statement"))
        statement, flags = normalize_statement(row["formal_statement"])
        problems.append(Problem(
            id=row["name"],
            benchmark=f"minif2f_v2{variant}",
            split=row["split"],
            informal=informal,
            header=row["header"],
            formal_statement=statement,
            category=row["name"].split("_")[0],  # mathd, amc12a, imo, aime, ...
            flags=flags,
        ))
    return problems


def load_proofnet_sharp(root: Path) -> list[Problem]:
    """ProofNet# (Poiroux et al., 2025). 185 valid + 186 test, undergraduate math."""
    import pyarrow.parquet as pq

    problems = []
    for split in ("valid", "test"):
        table = pq.read_table(_require(root / "proofnet_sharp" / f"{split}.parquet"))
        for row in table.to_pylist():
            statement, flags = normalize_statement(row["lean4_formalization"])
            problems.append(Problem(
                id=row["id"],
                benchmark="proofnet_sharp",
                split=split,
                informal=row["nl_statement"],
                header=row["lean4_src_header"],
                formal_statement=statement,
                category=row["id"].split("|")[0],  # source textbook
                flags=flags,
            ))
    return problems


_THEOREM_LINE = re.compile(r"^\s*(?:theorem|lemma)\s", re.MULTILINE)
_PROP_DEF = re.compile(r"^def (\w+) : Prop :=[ \t]*\n", re.MULTILINE)


def def_statement_to_theorem(text: str) -> str | None:
    """Turn a file whose statement is a final `def Name : Prop := body` into `theorem Name : body`.

    Some references state the problem as a `Prop`-valued def instead of a theorem. The meaning
    is the same; only the keyword and the missing proof differ. Returns None if the file already
    has a theorem or has no such final def. A trailing `end` (of a `noncomputable section`) is
    dropped, since Lean accepts a section that is open at the end of the file.
    """
    matches = list(_PROP_DEF.finditer(text))
    if _THEOREM_LINE.search(text) or not matches:
        return None
    m = matches[-1]
    body = re.sub(r"\n\s*end\s*$", "", text[m.end():].rstrip())
    return f"{text[:m.start()]}theorem {m.group(1)} :\n{body}\n  := by\n  sorry\n"


def load_indimathbench(root: Path) -> list[Problem]:
    """IndiMathBench (Biyani et al., 2025). 312 problems, no official split.

    Each reference is a whole Lean file, so it is split here into header (imports,
    opens) and statement (variables, helper defs, theorem). All problems get split="test".
    """
    rows = json.loads(_require(root / "indimathbench" / "indimathbench.json").read_text())
    problems = []
    for row in rows:
        raw, meta = row["formal_statement"], {}
        patched = def_statement_to_theorem(raw)
        if patched is not None:
            meta["original_formal"], raw = raw, patched
        header, statement, flags = split_lean_file(raw)
        if patched is not None:
            flags = (*flags, "def_to_theorem")
        problems.append(Problem(
            id=row["problem_id"],
            benchmark="indimathbench",
            split="test",
            informal=row["informal_statement"],
            header=header,
            formal_statement=statement,
            category=row["problem_category"],
            flags=flags,
            meta={"raw_formal": raw, "informal_solutions": row.get("informal_solutions", []), **meta},
        ))
    return problems

"""Pair a model's theorems with a problem's reference theorems, in order.

Ordinary problems have one reference theorem and give one pair. A multi-theorem reference
(flag `multi_theorem`) gives one pair per theorem; the model's theorems are matched to them by
position, so this assumes the model wrote them in the same order as the reference. If the
count differs the problem cannot be paired (`None`), which the metrics treat as a failure.

The non-theorem parts of each file (helper defs, `variable` lines) are copied into the header
used for every theorem of that file (see `Problem.parts` and `split_theorems`).
"""

from __future__ import annotations

import re
from typing import NamedTuple

from autoformal.benchmarks.problem import Problem, join_header, split_theorems


class TheoremPair(NamedTuple):
    header: str  # the problem's own header (imports, opens)
    ref_shared: str  # non-theorem parts of the reference
    ref_statement: str
    pred_shared: str  # non-theorem parts of the prediction
    pred_statement: str
    pred_opens: str = ""  # the prediction's own `open`/`set_option` lines, which its statement may depend on

    @property
    def ref_header(self) -> str:
        return join_header(self.header, self.ref_shared)

    @property
    def pred_header(self) -> str:
        return join_header(self.header, f"{self.pred_opens}\n\n{self.pred_shared}")

    @property
    def joint_header(self) -> str:
        """Both sides' parts in one header, for BEq+, which checks both statements in one Lean session."""
        return join_header(self.header, f"{self.ref_shared}\n\n{self.pred_opens}\n\n{self.pred_shared}")


def _own_setup_lines(prediction_header: str, problem_header: str) -> str:
    """Lines of the prediction's header that are not imports and not already in the problem's header."""
    have = {l.strip() for l in problem_header.splitlines()}
    return "\n".join(
        l for l in prediction_header.splitlines()
        if l.strip() and not l.lstrip().startswith("import") and l.strip() not in have
    )


def paired_theorems(problem: Problem, prediction: str, prediction_header: str = "") -> list[TheoremPair] | None:
    """The reference/prediction theorem pairs, or None if they cannot be paired.

    Both files are split into helper parts and theorems (`split_theorems`); helpers go into the headers, so
    the metrics see the theorem statements and not the definitions before them. A multi-theorem reference
    needs the prediction to have the same number of theorems (paired by position). For a single-theorem
    reference the prediction's last theorem is used, as the metrics always did.

    `prediction_header` is the part of the model's file before its statement (imports, `open`s). Its
    imports are ignored (the problem's header decides those) but its `open`/`set_option` lines are kept,
    since the model's statement may rely on them (e.g. `open EuclideanGeometry` for `∠`).
    """
    opens = _own_setup_lines(prediction_header, problem.header)
    pred_shared, pred_theorems = split_theorems(prediction)
    if not pred_theorems:
        return None
    if len(problem.theorems) == 1:
        pred_theorems = pred_theorems[-1:]
    elif len(pred_theorems) != len(problem.theorems):
        return None
    return [
        TheoremPair(problem.header, problem.shared, r, pred_shared, p, opens) for r, p in zip(problem.theorems, pred_theorems)
    ]


# --- helper-name collisions ---------------------------------------------------------------------

REF_SUFFIX = "__ref"  # appended to a reference helper that the model's file declares as well

_DECLARATION = re.compile(
    r"^[ \t]*(?:@\[[^\]]*\][ \t]*)?(?:(?:private|protected|noncomputable|partial|unsafe)[ \t]+)*"
    r"(?:def|abbrev|structure|inductive|class(?:[ \t]+inductive)?|axiom|opaque)[ \t]+([^\s:({\[]+)",
    re.MULTILINE,
)


def declared_names(shared: str) -> set[str]:
    """Names declared by the helper commands in `shared` (def, abbrev, structure, inductive, class, axiom,
    opaque). Anonymous instances and namespaces declare nothing that can clash."""
    return {m.group(1) for m in _DECLARATION.finditer(shared)}


def rename_identifier(code: str, old: str, new: str) -> str:
    """Rename the identifier `old` to `new`, wherever it is a whole Lean identifier: not part of a longer
    name (`f1`, `f'`) and not a member of another namespace (`Nat.f`, `x.f`). `old.mk` and `old.rec`
    (members of a renamed structure) are renamed too."""
    pattern = r"(?<![\w'!?.])" + re.escape(old) + r"(?![\w'!?])"
    return re.sub(pattern, new, code)


def without_collisions(pair: TheoremPair) -> TheoremPair:
    """`pair` with the reference's helpers renamed where the model's file declares the same name.

    BEq+ checks both statements in one Lean session with both sides' helpers in the header, so two
    declarations with the same name are a redeclaration error (and a failure for a faithful statement).
    Only the colliding reference helpers are renamed (with `REF_SUFFIX`), in the reference's helpers and
    statement; nothing else changes. GTED compares two separate files and does not need this.
    """
    clashes = declared_names(pair.ref_shared) & declared_names(pair.pred_shared)
    shared, statement = pair.ref_shared, pair.ref_statement
    for name in sorted(clashes, key=len, reverse=True):
        shared = rename_identifier(shared, name, name + REF_SUFFIX)
        statement = rename_identifier(statement, name, name + REF_SUFFIX)
    return pair._replace(ref_shared=shared, ref_statement=statement)

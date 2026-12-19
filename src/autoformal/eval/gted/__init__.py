"""GTED: Generalized Tree Edit Distance between two Lean theorem statements.

    from autoformal.eval.gted import gted_similarity
    gted_similarity(ref_header, ref_statement, pred_header, pred_statement).similarity   # 0..1

Each statement is elaborated by Lean (through the language server's hover information),
turned into an operator tree, and the two trees are compared with tree edit distance.
`similarity = 1 - TED / max(tree sizes)`, so 1.0 means identical trees. It can be negative when
the trees share almost nothing. Unlike BEq+, this is a graded structural heuristic, not a proof of
equivalence. By default, renaming variables or hypotheses is free (`alpha_rename=True`, the paper's
alpha-conversion, not scope-aware). GTED's released code ships with this off; pass
`alpha_rename=False` for plain tree edit distance. Other rewrites, like `x + y` vs `y + x`, still cost.

GTED does not check that a statement compiles: Lean's hover output exists even for broken code,
so a non-typechecking prediction still gets a (low) score. Filter on compilation first.

The core (`hover.py`, `parser.py`, `opter.py`) is vendored from the GTED repository; see
those files and LICENSE. This module is the thin wrapper around it.
"""

from __future__ import annotations

import logging
import re
import shutil
from dataclasses import dataclass
from pathlib import Path

from autoformal.benchmarks.problem import Problem, strip_proof
from autoformal.lean.environments import DEFAULT_ENV

from .hover import ExtractorPool, HoverProcessor, HoverRewriter
from .opter import OPTBuilder, OPTSimilarer, mark_freecost_nodes
from .parser import NameExtractor, Reorganizer

logger = logging.getLogger(__name__)

__all__ = ["GTEDError", "GTEDResult", "GTEDScorer", "gted_similarity"]


class GTEDError(RuntimeError):
    """A statement could not be turned into a tree at all (e.g. Lean produced no hover output)."""


@dataclass(frozen=True)
class GTEDResult:
    similarity: float  # 1 - ted / max(size_a, size_b); 1.0 = identical trees, can be negative
    ted: int  # tree edit distance
    size_a: int  # nodes in the first (reference) tree
    size_b: int  # nodes in the second (prediction) tree
    subtree_jaccard: float  # GTED's auxiliary subtree-overlap score


def _default_lean_bin() -> str:
    return shutil.which("lean") or str(Path.home() / ".elan" / "bin" / "lean")


def _default_project_dir(lean_env: str) -> str:
    """The Lean+Mathlib project of a named environment (built on first use by LeanInteract)."""
    from autoformal.lean import repl_config

    return str(repl_config(lean_env).working_dir)


def _prepare(header: str, statement: str) -> tuple[str, str]:
    """GTED's input conventions: no `import Mathlib` in the header (the extractor adds it),
    a one-line statement ending in `:= by sorry`."""
    header = re.sub(r"\n+", "\n", header).replace("import Mathlib\n", "").replace("import Mathlib", "")
    statement = (strip_proof(statement) or statement).strip() + " := by sorry"
    statement = re.sub(r"\n+", "\n", statement).replace("\n", " ")
    return header, statement


class GTEDScorer:
    """Holds a pool of Lean servers so many pairs can be scored without reimporting Mathlib.

        with GTEDScorer() as scorer:
            result = scorer.similarity(ref_header, ref, pred_header, pred)

    Each worker is a Lean process with Mathlib loaded (several GB of RAM), so keep
    `num_workers` small on a laptop.
    """

    def __init__(
        self,
        project_dir: str | Path | None = None,
        lean_bin: str | None = None,
        num_workers: int = 2,
        alpha_rename: bool = True,
        lean_env: str = DEFAULT_ENV,
    ):
        self.lean_env = lean_env  # named Lean environment (autoformal.lean.environments)
        self.alpha_rename = alpha_rename  # free-cost variable/hypothesis renaming (paper 4.1)
        self._lean = None  # LeanInteract server, started on first use, for NameExtractor
        self.project_dir = str(project_dir) if project_dir else _default_project_dir(lean_env)
        self.lean_bin = lean_bin or _default_lean_bin()
        self.num_workers = num_workers
        self._pool: ExtractorPool | None = None

    def __enter__(self) -> "GTEDScorer":
        self._pool = ExtractorPool(self.num_workers, self.lean_bin, self.project_dir, desc="GTED")
        self._pool.__enter__()
        return self

    def _verify(self, code: str) -> dict:
        """Run Lean on `code`; return its info messages in the shape GTED's NameExtractor expects."""
        from lean_interact import AutoLeanServer, Command
        from lean_interact.interface import CommandResponse

        from autoformal.lean import repl_config

        if self._lean is None:
            self._lean = AutoLeanServer(config=repl_config(self.lean_env))
        out = self._lean.run(Command(cmd=code), timeout=120)
        infos = [{"data": m.data} for m in out.messages if m.severity == "info"] if isinstance(out, CommandResponse) else []
        return {"infos": infos}

    def __exit__(self, *exc) -> None:
        if self._lean is not None:
            self._lean.kill()
            self._lean = None
        if self._pool is not None:
            self._pool.__exit__(*exc)
            self._pool = None

    def trees(self, items: list[tuple[str, str]]) -> list[dict | None]:
        """Operator trees for (header, statement) pairs; None where one could not be built."""
        if self._pool is None:
            raise RuntimeError("use GTEDScorer as a context manager")
        prepared = [_prepare(h, s) for h, s in items]
        rewriter, reorganizer, processor, builder = HoverRewriter(), Reorganizer(), HoverProcessor(), OPTBuilder()

        # Pass 1: standardize each statement to the form Lean prints for it.
        extracts = self._pool.process_all([h + "\n" + s for h, s in prepared])
        reorganized: list[str | None] = []
        for ex in extracts:
            try:
                reorganized.append(reorganizer.reorganize_statement(rewriter.rewrite(ex)) if ex else None)
            except Exception as e:  # malformed or non-typechecking input
                logger.warning("standardization failed: %s", e)
                reorganized.append(None)

        # Pass 2: hover over the standardized statement and build the tree.
        ok = [i for i, r in enumerate(reorganized) if r is not None]
        extracts2 = self._pool.process_all([prepared[i][0] + "\n" + reorganized[i] for i in ok])
        trees: list[dict | None] = [None] * len(items)
        for i, ex in zip(ok, extracts2):
            try:
                if ex:
                    trees[i] = builder.build(processor.process(ex), None, "", prepared[i][1], reorganized[i])
                    if self.alpha_rename:
                        mark_freecost_nodes(NameExtractor(self._verify).name_extractor(prepared[i][0], reorganized[i]), trees[i])
            except Exception as e:
                logger.warning("tree construction failed: %s", e)
        return trees

    def similarities(self, pairs: list[tuple[str, str, str, str]]) -> list[GTEDResult | None]:
        """Score (ref_header, ref_statement, pred_header, pred_statement) pairs. None = unscorable."""
        flat = [x for rh, rs, ph, ps in pairs for x in ((rh, rs), (ph, ps))]
        trees = self.trees(flat)
        results: list[GTEDResult | None] = []
        for ref, pred in zip(trees[0::2], trees[1::2]):
            if ref is None or pred is None:
                results.append(None)
                continue
            r = OPTSimilarer().similarer(data_a=ref, data_b=pred)
            results.append(GTEDResult(r["ted_similarity"], r["ted"], r["size_a"], r["size_b"], r["subtree_jaccard"]))
        return results

    def similarity(self, ref_header: str, ref_statement: str, pred_header: str, pred_statement: str) -> GTEDResult:
        (result,) = self.similarities([(ref_header, ref_statement, pred_header, pred_statement)])
        if result is None:
            raise GTEDError("could not build a tree for one of the statements")
        return result

    def problem_similarity(self, problem: Problem, prediction: str, prediction_header: str = "") -> float | None:
        """Mean GTED similarity of a prediction against a benchmark problem's reference.

        For a multi-theorem reference the theorems are matched in order (see
        `autoformal.eval.pairs`) and the similarities averaged. None if the prediction has a
        different number of theorems or a tree could not be built for some theorem.
        """
        from autoformal.eval.pairs import paired_theorems

        pairs = paired_theorems(problem, prediction, prediction_header)
        if pairs is None:
            return None
        results = self.similarities([(p.ref_header, p.ref_statement, p.pred_header, p.pred_statement) for p in pairs])
        if any(r is None for r in results):
            return None
        return sum(r.similarity for r in results) / len(results)


def gted_similarity(
    ref_header: str,
    ref_statement: str,
    pred_header: str,
    pred_statement: str,
    *,
    project_dir: str | Path | None = None,
    num_workers: int = 1,
    alpha_rename: bool = True,
    lean_env: str = DEFAULT_ENV,
) -> GTEDResult:
    """One-shot GTED. Starts and stops its own Lean servers, so use `GTEDScorer` for batches."""
    with GTEDScorer(project_dir=project_dir, num_workers=num_workers, alpha_rename=alpha_rename, lean_env=lean_env) as scorer:
        return scorer.similarity(ref_header, ref_statement, pred_header, pred_statement)

"""Benchmark loading: `load_benchmark("minif2f_v2c", split="test")`."""

from __future__ import annotations

from pathlib import Path
from typing import Callable

from . import loaders
from .problem import EXCLUDING_FLAGS, Problem
from .sources import data_dir, download

_LOADERS: dict[str, Callable[[Path], list[Problem]]] = {
    "minif2f_v2c": lambda root: loaders.load_minif2f_v2(root, "c"),
    "minif2f_v2s": lambda root: loaders.load_minif2f_v2(root, "s"),
    "proofnet_sharp": loaders.load_proofnet_sharp,
    "indimathbench": loaders.load_indimathbench,
}

BENCHMARKS = tuple(_LOADERS)


def load_benchmark(
    name: str,
    split: str | None = None,
    *,
    include_unusable: bool = False,
    root: Path | None = None,
) -> list[Problem]:
    """Load a benchmark as a list of `Problem`s, in file order.

    split: "valid", "test", or None for both. IndiMathBench has only "test".
    include_unusable: keep problems whose reference has no theorem or whose proof could not be
        stripped (see `EXCLUDING_FLAGS`). Off by default so metrics never see them. Multi-theorem
        references are kept (flag `multi_theorem`; see `Problem.parts`).
    """
    if name not in _LOADERS:
        raise KeyError(f"unknown benchmark {name!r}; choose from {', '.join(BENCHMARKS)}")
    problems = _LOADERS[name](root or data_dir())
    if split is not None:
        problems = [p for p in problems if p.split == split]
    if not include_unusable:
        problems = [p for p in problems if p.usable]
    return problems


__all__ = ["BENCHMARKS", "EXCLUDING_FLAGS", "Problem", "data_dir", "download", "load_benchmark"]

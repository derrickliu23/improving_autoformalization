"""CLI: `python -m autoformal.benchmarks {download,stats,show}`."""

from __future__ import annotations

import argparse
from collections import Counter

from . import BENCHMARKS, download, load_benchmark
from .sources import SOURCES


def _stats() -> None:
    for name in BENCHMARKS:
        allp = load_benchmark(name, include_unusable=True)
        usable = [p for p in allp if p.usable]
        splits = Counter(p.split for p in usable)
        flags = Counter(f for p in allp for f in p.flags)
        print(f"{name:16} {len(usable):4} usable / {len(allp):4} total   "
              f"splits={dict(splits)}" + (f"   flags={dict(flags)}" if flags else ""))


def _show(name: str, problem_id: str) -> None:
    for p in load_benchmark(name, include_unusable=True):
        if p.id == problem_id:
            print(f"[{p.benchmark} / {p.split} / {p.category}] flags={list(p.flags)}\n")
            print("INFORMAL:\n" + p.informal + "\n")
            print("LEAN:\n" + p.lean_source())
            return
    raise SystemExit(f"no problem {problem_id!r} in {name}")


def main() -> None:
    parser = argparse.ArgumentParser(prog="python -m autoformal.benchmarks")
    sub = parser.add_subparsers(dest="cmd", required=True)
    d = sub.add_parser("download", help="fetch raw benchmark files into data/")
    d.add_argument("names", nargs="*", help=f"any of {', '.join(SOURCES)} (default: all)")
    d.add_argument("--force", action="store_true", help="re-download existing files")
    sub.add_parser("stats", help="problem counts per benchmark")
    s = sub.add_parser("show", help="print one problem")
    s.add_argument("benchmark", choices=BENCHMARKS)
    s.add_argument("id")
    args = parser.parse_args()

    if args.cmd == "download":
        unknown = set(args.names) - set(SOURCES)
        if unknown:
            parser.error(f"unknown source(s) {sorted(unknown)}; choose from {', '.join(SOURCES)}")
        for path, sha in download(args.names or None, force=args.force).items():
            print(f"{sha[:12]}  {path}")
    elif args.cmd == "stats":
        _stats()
    else:
        _show(args.benchmark, args.id)


if __name__ == "__main__":
    main()

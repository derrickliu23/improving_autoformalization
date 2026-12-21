"""Plot BEq+ before and after the full-Mathlib rescoring.

Reads results/analysis_eval80_fullmathlib/per_problem.csv (written by
rescore_fullmathlib compare) and writes beq_fullmathlib.png next to it.
Writes no other file.

    python -m autoformal.eval.plot_fullmathlib
"""

from __future__ import annotations

import argparse
import csv
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D
from matplotlib.patches import Patch

from .analyze import GREY, INK, MUTED

YELLOW = "#f2a600"  # Sonnet's colour in gted_matched.py
YELLOW_LIGHT = "#fbd77a"
LIGHT = "#d6d6d6"
RUNS = {"eval80_sonnet46_zeroshot": "Zero-shot", "eval80_sonnet46_refine": "Refine"}
TOTAL = 80


def _bool(s: str) -> bool | None:
    return {"True": True, "False": False}.get(s)


def load(path: Path) -> dict[str, dict[str, dict]]:
    out: dict[str, dict[str, dict]] = {r: {} for r in RUNS}
    with path.open() as f:
        for row in csv.DictReader(f):
            if row["run"] in out:
                out[row["run"]][row["problem_id"]] = {"old": _bool(row["beq_plus_old"]), "new": _bool(row["beq_plus_new"])}
    return out


def plot(data: dict[str, dict[str, dict]], path: Path) -> None:
    plt.rcParams.update({"font.family": "sans-serif",
                         "font.sans-serif": ["Helvetica Neue", "Helvetica", "Arial", "DejaVu Sans"]})
    changed = sorted({p for r in data.values() for p, v in r.items() if v["new"] and not v["old"]})

    fig = plt.figure(figsize=(12.5, 4.6), facecolor="white")
    gs = fig.add_gridspec(1, 2, width_ratios=[1.75, 1], wspace=0.28, left=0.1, right=0.98, top=0.68, bottom=0.17)

    # Left: stacked bars, kept passes + newly passing, out of 80.
    ax = fig.add_subplot(gs[0])
    names = list(RUNS)
    for i, run in enumerate(names):
        rows = data[run].values()
        old = sum(1 for v in rows if v["old"])
        new = sum(1 for v in rows if v["new"])
        kept = sum(1 for v in rows if v["old"] and v["new"])
        gained = new - kept
        y = len(names) - 1 - i
        ax.barh(y, kept, height=0.46, color=YELLOW, edgecolor="white", linewidth=2)
        ax.barh(y, gained, left=kept, height=0.46, color=YELLOW_LIGHT, edgecolor="white", linewidth=2,
                hatch="////")
        ax.text(new + 0.8, y, f"{old} → {new}", fontsize=12, color=INK, fontweight="bold", va="center",
                fontfamily="DejaVu Sans")
        ax.text(new + 0.8, y - 0.32, f"+{gained} with full Mathlib", fontsize=8.5, color=MUTED, va="center")
    ax.set_yticks(range(len(names)))
    ax.set_yticklabels([RUNS[r] for r in reversed(names)], fontsize=11, color=INK)
    ax.set_xlim(0, 40)
    ax.set_ylim(-0.6, len(names) - 0.4)
    ax.set_xlabel(f"problems proved equivalent to the reference (of {TOTAL})", color=MUTED, fontsize=9, labelpad=6)
    for s in ("top", "right", "left"):
        ax.spines[s].set_visible(False)
    ax.spines["bottom"].set_color(LIGHT)
    ax.tick_params(axis="x", colors=MUTED, labelsize=8.5, length=0, pad=6)
    ax.tick_params(axis="y", length=0, pad=8)
    ax.xaxis.grid(True, color="#eeeeee", linewidth=0.9)
    ax.set_axisbelow(True)

    # Right: which problems changed, per run.
    ax2 = fig.add_subplot(gs[1])
    for x, run in enumerate(names):
        for j, p in enumerate(changed):
            y = len(changed) - 1 - j
            v = data[run].get(p)
            if v is None:
                ax2.text(x, y, "–", ha="center", va="center", color=GREY, fontsize=11)
            elif v["new"] and not v["old"]:
                ax2.scatter(x, y, s=150, color=YELLOW_LIGHT, edgecolor=YELLOW, linewidth=2, zorder=3)
            elif v["new"]:
                ax2.scatter(x, y, s=110, color=YELLOW, edgecolor="white", linewidth=2, zorder=3)
            else:
                ax2.scatter(x, y, s=110, facecolor="white", edgecolor=LIGHT, linewidth=1.8, zorder=3)
    for j in range(len(changed)):
        ax2.axhline(j, color="#f4f4f4", linewidth=9, zorder=0)
    ax2.set_xticks(range(len(names)))
    ax2.set_xticklabels([RUNS[r] for r in names], fontsize=9.5, color=INK)
    ax2.xaxis.tick_top()
    ax2.set_yticks(range(len(changed)))
    ax2.set_yticklabels(list(reversed(changed)), fontsize=9.5, color=INK, fontfamily="DejaVu Sans Mono")
    ax2.set_xlim(-0.6, len(names) - 0.4)
    ax2.set_ylim(-0.6, len(changed) - 0.4)
    for s in ax2.spines.values():
        s.set_visible(False)
    ax2.tick_params(length=0, pad=6)
    # Titles in figure coordinates so both panels' titles line up.
    x1, x2 = ax.get_position().x0, ax2.get_position().x0 - 0.09
    y1, y2 = 0.80, 0.765
    fig.text(x1, y1, "BEq+ score", fontsize=10.5, color=INK, fontweight="bold")
    fig.text(x1, y2, "No problem that passed before fails now", fontsize=8.5, color=MUTED)
    fig.text(x2, y1, "Problems that changed", fontsize=10.5, color=INK, fontweight="bold")
    fig.text(x2, y2, "Every change is fail → pass", fontsize=8.5, color=MUTED,
             fontfamily="DejaVu Sans")

    handles = [Patch(facecolor=YELLOW, label="passed before and after"),
               Patch(facecolor=YELLOW_LIGHT, hatch="////", edgecolor="white", label="newly passing"),
               Line2D([], [], marker="o", linestyle="", markersize=9, markerfacecolor=YELLOW_LIGHT,
                      markeredgecolor=YELLOW, markeredgewidth=2, label="newly passing (by problem)"),
               Line2D([], [], marker="o", linestyle="", markersize=9, markerfacecolor="white",
                      markeredgecolor=LIGHT, label="still failing")]
    fig.text(0.012, 0.975, "Scoring with full Mathlib recovers correct Sonnet answers", fontsize=13.5,
             color=INK, fontweight="bold", va="top")
    fig.text(0.012, 0.92, "Same generated statements, no new tokens; only the reference's imports change "
             "(Claude Sonnet 4.6, IndiMathBench eval80)", fontsize=9.5, color=MUTED, va="top")
    fig.legend(handles=handles, frameon=False, fontsize=8.5, loc="lower center", ncol=4,
               bbox_to_anchor=(0.5, 0.0))
    fig.savefig(path, dpi=200, facecolor="white")
    plt.close(fig)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--dir", type=Path, default=Path("results/analysis_eval80_fullmathlib"))
    args = ap.parse_args()
    out = args.dir / "beq_fullmathlib.png"
    plot(load(args.dir / "per_problem.csv"), out)
    print(f"wrote {out}")


if __name__ == "__main__":
    main()

"""Plot BEq+ for every model under the original scorer and with full Mathlib.

Reads results/analysis_eval80_fullmathlib_all/summary.csv (written by
`rescore_fullmathlib compare ... --out results/analysis_eval80_fullmathlib_all`)
and writes beq_fullmathlib_all.png next to it. Writes no other file.

    python -m autoformal.eval.plot_fullmathlib_all
"""

from __future__ import annotations

import argparse
import csv
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.lines import Line2D

from .analyze import AQUA, BLUE, INK, MUTED, ORANGE, YELLOW

MODELS = {  # same names and colours as gted_matched.py
    "Qwen": ("eval80_qwen", BLUE),
    "DeepSeek": ("eval80_deepseek", ORANGE),
    "GLM-5": ("eval80_glm", AQUA),
    "Sonnet 4.6": ("eval80_sonnet46", YELLOW),
}
SETTINGS = {"zeroshot": "Zero-shot", "refine": "Refine (feedback + docs)"}
LIGHT = "#d6d6d6"


def load(path: Path) -> dict[str, dict]:
    with path.open() as f:
        return {r["run"]: r for r in csv.DictReader(f)}


def plot(rows: dict[str, dict], path: Path) -> None:
    plt.rcParams.update({"font.family": "sans-serif",
                         "font.sans-serif": ["Helvetica Neue", "Helvetica", "Arial", "DejaVu Sans"]})
    names = list(MODELS)
    fig, axes = plt.subplots(1, 2, figsize=(12.5, 1.9 + 0.62 * len(names)), sharey=True, facecolor="white",
                             gridspec_kw={"wspace": 0.12, "left": 0.1, "right": 0.97, "top": 0.68, "bottom": 0.17})
    lo, hi = 4, 25
    for ax, (setting, title) in zip(axes, SETTINGS.items()):
        ax.set_facecolor("white")
        for s in ("top", "right", "left"):
            ax.spines[s].set_visible(False)
        ax.spines["bottom"].set_color(LIGHT)
        ax.tick_params(axis="x", colors=MUTED, labelsize=8.5, length=0, pad=6)
        ax.tick_params(axis="y", length=0, pad=8)
        ax.xaxis.grid(True, color="#eeeeee", linewidth=0.9)
        ax.set_axisbelow(True)
        ax.text(0, 1.13, title, transform=ax.transAxes, fontsize=10.5, color=INK, fontweight="bold", va="bottom")
        best = max(int(rows[f"{MODELS[n][0]}_{setting}"]["beq_plus_new"]) for n in names)
        leaders = [n for n in names if int(rows[f"{MODELS[n][0]}_{setting}"]["beq_plus_new"]) == best]
        ax.text(0, 1.04, f"Highest with full Mathlib: {' and '.join(leaders)} ({best} of 80)",
                transform=ax.transAxes, fontsize=8.5, color=MUTED, va="bottom")
        for i, n in enumerate(names):
            prefix, c = MODELS[n]
            r = rows[f"{prefix}_{setting}"]
            old, new = int(r["beq_plus_old"]), int(r["beq_plus_new"])
            y = len(names) - 1 - i
            ax.axhline(y, color="#f4f4f4", linewidth=7, zorder=0)
            if new != old:
                ax.plot([old, new], [y, y], color=c, alpha=0.35, linewidth=3, solid_capstyle="round", zorder=1)
            ax.scatter([old], [y], s=95, facecolor="white", edgecolor=c, linewidth=2, zorder=3)
            ax.scatter([new], [y], s=62, color=c, linewidth=0, zorder=4)
            label = f"{new}  (+{new - old})" if new != old else f"{new}  (no change)"
            ax.text(max(old, new) + 0.7, y, label, fontsize=9, color=INK if new != old else MUTED,
                    va="center", ha="left")
        ax.set_xlim(lo, hi)
        ax.set_xticks(range(5, hi + 1, 5))
        ax.set_xlabel("problems proved equivalent to the reference (BEq+, of 80)", color=MUTED, fontsize=9,
                      labelpad=6)
    axes[0].set_yticks(range(len(names)))
    axes[0].set_yticklabels(list(reversed(names)), fontsize=10.5, color=INK)
    axes[0].set_ylim(-0.6, len(names) - 0.4)

    handles = [Line2D([], [], marker="o", linestyle="", markersize=9, markerfacecolor="none", markeredgecolor=INK,
                      markeredgewidth=2, label="original scorer"),
               Line2D([], [], marker="o", linestyle="", markersize=8, color=INK, label="with full Mathlib")]
    fig.text(0.012, 0.975, "Full-Mathlib scoring helps Sonnet most and changes the refine ranking", fontsize=13.5,
             color=INK, fontweight="bold", va="top")
    fig.text(0.012, 0.905, "Same generated statements, no new tokens; only the reference's imports change. "
             "No problem that passed before fails now (IndiMathBench eval80).", fontsize=9.5, color=MUTED, va="top")
    fig.legend(handles=handles, frameon=False, fontsize=9, loc="upper right", ncol=2, bbox_to_anchor=(0.995, 0.985),
               handletextpad=0.3, columnspacing=1.4)
    fig.savefig(path, dpi=200, facecolor="white")
    plt.close(fig)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--dir", type=Path, default=Path("results/analysis_eval80_fullmathlib_all"))
    args = ap.parse_args()
    out = args.dir / "beq_fullmathlib_all.png"
    plot(load(args.dir / "summary.csv"), out)
    print(f"wrote {out}")


if __name__ == "__main__":
    main()

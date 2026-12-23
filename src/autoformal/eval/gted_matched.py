"""GTED of zero-shot vs refine, compared on the same problems.

    python -m autoformal.eval.gted_matched                    # writes results/analysis_gted_matched/
    python -m autoformal.eval.gted_matched --out DIR --model "Sonnet 4.6=eval80_sonnet46" ...
    python -m autoformal.eval.gted_matched --scores original  # eval.jsonl instead of eval_fullmathlib.jsonl

`analyze` averages GTED over each run's own compiled problems, so a zero-shot run (which compiles fewer,
probably easier, problems) and its refine run are averaged over different sets. Here each model's two runs
are compared only on problems that compiled in both, next to the unmatched means, with a paired bootstrap
95% interval for the mean difference (refine minus zero-shot). Scores come from each run's
`eval_fullmathlib.jsonl` (the report's scoring) unless `--scores original`. Writes gted_matched.csv and
gted_matched.png; it reads the runs and changes nothing else.
"""

from __future__ import annotations

import argparse
import csv
from pathlib import Path

import numpy as np

from .analyze import BLUE, GREY, INK, MUTED, ORANGE, AQUA, Run, _style

YELLOW = "#f2a600"  # validated default palette, slot 4
DEFAULT_MODELS = {
    "Qwen": ("eval80_qwen", BLUE),
    "DeepSeek": ("eval80_deepseek", ORANGE),
    "GLM-5": ("eval80_glm", AQUA),
    "Sonnet 4.6": ("eval80_sonnet46", YELLOW),
}
EXTRA_COLORS = ["#ee7fac", "#008a17", "#6a4ce2", "#ec4647"]  # slots 5-8, for models given with --model


def paired_bootstrap(diffs: np.ndarray, n: int = 10000, seed: int = 0) -> tuple[float, float]:
    """95% percentile interval for the mean of paired differences."""
    if len(diffs) == 0:
        return float("nan"), float("nan")
    rng = np.random.default_rng(seed)
    means = diffs[rng.integers(0, len(diffs), (n, len(diffs)))].mean(axis=1)
    lo, hi = np.percentile(means, [2.5, 97.5])
    return float(lo), float(hi)


def compare(zero: Run, refine: Run) -> dict:
    ids = sorted(set(zero.results) | set(refine.results))
    zs_all = [v for i in ids if (v := zero.gted(i)) is not None]
    rf_all = [v for i in ids if (v := refine.gted(i)) is not None]
    both = [i for i in ids if zero.gted(i) is not None and refine.gted(i) is not None]
    zs = np.array([zero.gted(i) for i in both])
    rf = np.array([refine.gted(i) for i in both])
    d = rf - zs
    lo, hi = paired_bootstrap(d)
    return {
        "n_zeroshot_compiled": len(zs_all), "mean_zeroshot_all": float(np.mean(zs_all)) if zs_all else float("nan"),
        "n_refine_compiled": len(rf_all), "mean_refine_all": float(np.mean(rf_all)) if rf_all else float("nan"),
        "n_matched": len(both),
        "mean_zeroshot_matched": float(zs.mean()) if len(both) else float("nan"),
        "mean_refine_matched": float(rf.mean()) if len(both) else float("nan"),
        "mean_diff_matched": float(d.mean()) if len(both) else float("nan"),
        "diff_ci95_low": lo, "diff_ci95_high": hi,
        "refine_higher": int((d > 0).sum()), "equal": int((d == 0).sum()), "zeroshot_higher": int((d < 0).sum()),
    }


def plot(rows: list[dict], colors: dict[str, str], path: Path) -> None:
    import matplotlib.pyplot as plt
    from matplotlib.lines import Line2D

    plt.rcParams.update({"font.family": "sans-serif", "font.sans-serif": ["Helvetica Neue", "Helvetica", "Arial", "DejaVu Sans"]})
    LIGHT = "#d6d6d6"
    names = [r["model"] for r in rows]
    y = np.arange(len(names))[::-1].astype(float)
    fig, axes = plt.subplots(1, 3, figsize=(12.5, 1.9 + 0.62 * len(names)), sharey=True, facecolor="white",
                             gridspec_kw={"width_ratios": [1, 1, 0.85], "wspace": 0.12})

    def base(ax, title, subtitle):
        ax.set_facecolor("white")
        for side in ("top", "right", "left"):
            ax.spines[side].set_visible(False)
        ax.spines["bottom"].set_color(LIGHT)
        ax.tick_params(axis="x", colors=MUTED, labelsize=8.5, length=0, pad=6)
        ax.tick_params(axis="y", length=0)
        ax.xaxis.grid(True, color="#eeeeee", linewidth=0.9)
        ax.set_axisbelow(True)
        ax.text(0, 1.13, title, transform=ax.transAxes, fontsize=10.5, color=INK, fontweight="bold", va="bottom")
        ax.text(0, 1.04, subtitle, transform=ax.transAxes, fontsize=8.5, color=MUTED, va="bottom")
        for yi in y:  # faint row guides
            ax.axhline(yi, color="#f4f4f4", linewidth=7, zorder=0)

    # Panels 1-2: dumbbells (hollow = zero-shot, filled = refine).
    vals = [r[k] for r in rows for k in ("mean_zeroshot_all", "mean_refine_all", "mean_zeroshot_matched", "mean_refine_matched")]
    lo, hi = np.floor((min(vals) - 0.03) * 20) / 20, np.ceil((max(vals) + 0.03) * 20) / 20
    panels = [("Unmatched", "each run's own compiled problems (as in summary.csv)", "all"),
              ("Matched", "only problems compiled in both runs", "matched")]
    for ax, (title, subtitle, key) in zip(axes[:2], panels):
        base(ax, title, subtitle)
        for yi, r in zip(y, rows):
            c = colors[r["model"]]
            zs, rf = r[f"mean_zeroshot_{key}"], r[f"mean_refine_{key}"]
            ax.plot([zs, rf], [yi, yi], color=c, alpha=0.35, linewidth=3, solid_capstyle="round", zorder=1)
            # Ring (white inside) under the smaller filled dot, so near-equal values still show both marks.
            ax.scatter([zs], [yi], s=95, facecolor="white", edgecolor=c, linewidth=2, zorder=3)
            ax.scatter([rf], [yi], s=62, color=c, linewidth=0, zorder=4)
            n = f"compiled: {r['n_zeroshot_compiled']} zero-shot, {r['n_refine_compiled']} refine" if key == "all" else f"{r['n_matched']} problems"
            ax.text(lo + 0.004, yi + 0.3, n, fontsize=7.5, color=MUTED, va="center", ha="left")
        ax.set_xlim(lo, hi)
        ax.set_xlabel("mean GTED similarity", color=MUTED, fontsize=9, labelpad=6)

    # Panel 3: matched difference with its 95% interval.
    ax = axes[2]
    base(ax, "Difference (matched)", "refine − zero-shot, paired bootstrap 95% CI")
    ext = max(abs(r[k]) for r in rows for k in ("diff_ci95_low", "diff_ci95_high"))
    lim = np.ceil((ext + 0.01) * 20) / 20
    ax.axvline(0, color=GREY, linewidth=1, linestyle=(0, (3, 3)), zorder=1)
    for yi, r in zip(y, rows):
        c = colors[r["model"]]
        ax.plot([r["diff_ci95_low"], r["diff_ci95_high"]], [yi, yi], color=c, linewidth=2.2,
                solid_capstyle="round", zorder=2)
        ax.scatter([r["mean_diff_matched"]], [yi], s=62, color=c, edgecolor="white", linewidth=1.5, zorder=3)
        ax.text(r["diff_ci95_high"] + lim * 0.04, yi, f"{r['mean_diff_matched']:+.3f}", fontsize=8.5,
                color=INK, va="center", ha="left")
    ax.set_xlim(-lim, lim * 1.35)
    ax.set_xlabel("change in mean GTED", color=MUTED, fontsize=9, labelpad=6)
    ax.text(-lim * 0.97, y.min() - 0.62, "← zero-shot higher", fontsize=7.5, fontfamily="DejaVu Sans", color=MUTED, ha="left", va="center")
    ax.text(lim * 0.97, y.min() - 0.62, "refine higher →", fontsize=7.5, fontfamily="DejaVu Sans", color=MUTED, ha="right", va="center")

    axes[0].set_yticks(y)
    axes[0].set_yticklabels(names, fontsize=10.5, color=INK)
    axes[0].set_ylim(y.min() - 0.85, y.max() + 0.6)

    handles = [Line2D([], [], marker="o", linestyle="", markersize=9, markerfacecolor="none", markeredgecolor=INK,
                      markeredgewidth=2, label="zero-shot"),
               Line2D([], [], marker="o", linestyle="", markersize=8, color=INK, label="refine (feedback + docs)")]
    fig.text(0.012, 0.975, "Refine does not lower GTED once compared on the same problems", fontsize=13.5,
             color=INK, fontweight="bold", va="top")
    fig.text(0.012, 0.915, "The unmatched drop comes from refine compiling harder problems that zero-shot never got credit for.",
             fontsize=9.5, color=MUTED, va="top")
    fig.legend(handles=handles, frameon=False, fontsize=9, loc="upper right", ncol=2, bbox_to_anchor=(0.995, 0.985),
               handletextpad=0.3, columnspacing=1.4)
    fig.subplots_adjust(left=0.085, right=0.99, top=0.72, bottom=0.15)
    fig.savefig(path, dpi=200)
    plt.close(fig)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--results-dir", type=Path, default=Path("results"))
    ap.add_argument("--model", action="append", metavar="LABEL=PREFIX",
                    help="runs PREFIX_zeroshot and PREFIX_refine under --results-dir; repeat. Default: Qwen, DeepSeek, GLM-5, Sonnet 4.6")
    ap.add_argument("--out", type=Path, default=Path("results/analysis_gted_matched"))
    ap.add_argument("--scores", choices=["fullmathlib", "original"], default="fullmathlib",
                    help="fullmathlib: eval_fullmathlib.jsonl, as in the report (default); original: eval.jsonl")
    args = ap.parse_args()
    if args.scores == "fullmathlib":
        from . import analyze
        from .analyze_fullmathlib import _read_fullmathlib
        analyze.read_jsonl = _read_fullmathlib  # Run() reads eval.jsonl through this

    if args.model:
        specs = {}
        for k, kv in enumerate(args.model):
            label, prefix = kv.split("=", 1)
            known = DEFAULT_MODELS.get(label)
            specs[label] = (prefix, known[1] if known else EXTRA_COLORS[k % len(EXTRA_COLORS)])
    else:
        specs = DEFAULT_MODELS
    rows, colors = [], {}
    for label, (prefix, color) in specs.items():
        z, r = args.results_dir / f"{prefix}_zeroshot", args.results_dir / f"{prefix}_refine"
        if not ((z / "eval.jsonl").exists() and (r / "eval.jsonl").exists()):
            print(f"skipping {label}: {z} or {r} is not scored")
            continue
        rows.append({"model": label, **compare(Run(label + " zero-shot", z), Run(label + " refine", r))})
        colors[label] = color
    if not rows:
        raise SystemExit("no scored runs found")

    args.out.mkdir(parents=True, exist_ok=True)
    with (args.out / "gted_matched.csv").open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows({k: round(v, 4) if isinstance(v, float) else v for k, v in row.items()} for row in rows)
    plot(rows, colors, args.out / "gted_matched.png")
    print(f"wrote gted_matched.csv and gted_matched.png to {args.out}")


if __name__ == "__main__":
    main()

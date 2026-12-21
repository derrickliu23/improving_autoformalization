"""Tables and plots for scored runs (`results/<run>/results.jsonl` + `eval.jsonl`).

    python -m autoformal.eval.analyze                       # the eval80 runs, writes results/analysis_eval80/
    python -m autoformal.eval.analyze --out DIR --problem-set configs/indimathbench_eval80.json

Needs matplotlib (`pip install -e ".[analysis]"`). It reads what `autoformal.run` and `autoformal.eval.run_eval`
wrote and calls no model or Lean.

Problem groups: the four categories and all problems. (The 9 problems that were given their solution are
counted in their category, not reported separately.) GTED is only defined for problems that compiled, so
GTED statistics are over compiled problems; BEq+ counts are out of every problem in the group.

Outputs (in --out):
  beq_by_group.png, gted_by_group.png   the main plots, per run and problem group
  beq_upset_refine.png                  BEq+ successes of the refinement runs: which runs solved exactly which problems (UpSet-style)
  beq_venn_refine.png                   the same as a Venn diagram (only drawn for exactly three refinement runs)
  summary.csv                           one row per run: BEq+, mean GTED, GTED > 0.9 count, compile count (like the paper's Table 2)
  gted_stats.csv                        GTED count/mean/std/quartiles per run x group, and over all compiled problems
  beq_counts.csv                        BEq+ true / compiled / group size per run x group
  correlation.csv                       GTED Pearson and Spearman correlation between two models under the same setting
  beq_upset_refine.csv                  each combination of runs with its problem count and ids
  beq_venn_refine.csv                   the seven Venn regions with their problem ids (three refinement runs only)
  gted_scatter_<pair>.png               only with --scatter
"""

from __future__ import annotations

import argparse
import csv
import json
from pathlib import Path

import numpy as np

from autoformal.benchmarks import load_benchmark
from autoformal.context import context_category

CATEGORIES = ("Algebra", "Geometry", "Number Theory", "Set Theory & Combinatorics")
DEFAULT_RUNS = {
    "Qwen zero-shot": "eval80_qwen_zeroshot",
    "Qwen refine": "eval80_qwen_refine",
    "DeepSeek zero-shot": "eval80_deepseek_zeroshot",
    "DeepSeek refine": "eval80_deepseek_refine",
    "GLM-5 zero-shot": "eval80_glm_zeroshot",
    "GLM-5 refine": "eval80_glm_refine",
    "Sonnet 4.6 zero-shot": "eval80_sonnet46_zeroshot",
    "Sonnet 4.6 refine": "eval80_sonnet46_refine",
}

# Validated default palette, slots 1 and 2 (adjacent pair): the model is the hue, the setting is the fill.
BLUE, ORANGE, AQUA, YELLOW = "#257de0", "#f47230", "#00b894", "#f2a600"  # slots 1-4; model = hue
MODEL_COLOR = {"Qwen": BLUE, "DeepSeek": ORANGE, "GLM": AQUA, "Sonnet": YELLOW}
GREEN = "#008a17"
INK, MUTED, GRID, GREY = "#191919", "#666666", "#e3e3e3", "#9c9c9c"


# --- loading -------------------------------------------------------------------------------------

def read_jsonl(path: Path) -> list[dict]:
    return [json.loads(l) for l in path.read_text().splitlines() if l.strip()]


class Run:
    def __init__(self, label: str, directory: Path):
        self.label = label
        self.results = {r["problem_id"]: r for r in read_jsonl(directory / "results.jsonl")}
        self.eval = {r["problem_id"]: r for r in read_jsonl(directory / "eval.jsonl")}

    def compiled(self, pid: str) -> bool:
        return bool(self.results.get(pid, {}).get("compiled"))

    def gted(self, pid: str) -> float | None:
        v = self.eval.get(pid, {}).get("gted")
        return None if v is None else float(v)

    def beq(self, pid: str) -> bool:
        return bool(self.eval.get(pid, {}).get("beq_plus"))


def load_groups(problem_set: Path) -> tuple[dict[str, list[str]], dict[str, str]]:
    """Group name -> problem ids, and id -> category. Groups: 4 categories, all."""
    spec = json.loads(problem_set.read_text())["problems"]
    category = {p["id"]: context_category(p["category"]) for p in spec}
    groups = {c: [p["id"] for p in spec if category[p["id"]] == c] for c in CATEGORIES}
    groups["All"] = [p["id"] for p in spec]
    return groups, category


def helper_groups(ids: list[str]) -> dict[str, list[str]]:
    """Extra groups by what the reference has before its theorem: nothing, only `variable` lines, or named definitions."""
    from autoformal.eval.pairs import declared_names

    by_id = {p.id: p for p in load_benchmark("indimathbench")}
    out: dict[str, list[str]] = {"Reference: no helpers": [], "Reference: variable lines only": [], "Reference: named definitions": []}
    for i in ids:
        shared = by_id[i].shared
        key = ("Reference: named definitions" if declared_names(shared)
               else "Reference: variable lines only" if shared.strip() else "Reference: no helpers")
        out[key].append(i)
    return out


# --- statistics ----------------------------------------------------------------------------------

def describe(values: list[float]) -> dict:
    if not values:
        return {"n": 0, "mean": "", "std": "", "min": "", "q1": "", "median": "", "q3": "", "max": ""}
    a = np.array(values, dtype=float)
    q1, med, q3 = np.percentile(a, [25, 50, 75])
    return {"n": len(a), "mean": a.mean(), "std": a.std(ddof=1) if len(a) > 1 else 0.0,
            "min": a.min(), "q1": q1, "median": med, "q3": q3, "max": a.max()}


def ranks(a: np.ndarray) -> np.ndarray:
    """Ranks starting at 1, ties get their average rank."""
    order = a.argsort(kind="mergesort")
    r = np.empty(len(a))
    r[order] = np.arange(1, len(a) + 1)
    for v in np.unique(a):
        mask = a == v
        if mask.sum() > 1:
            r[mask] = r[mask].mean()
    return r


def correlations(x: list[float], y: list[float]) -> dict:
    n = len(x)
    if n < 3 or np.std(x) == 0 or np.std(y) == 0:
        return {"n": n, "pearson": "", "spearman": ""}
    xa, ya = np.array(x), np.array(y)
    return {"n": n, "pearson": float(np.corrcoef(xa, ya)[0, 1]),
            "spearman": float(np.corrcoef(ranks(xa), ranks(ya))[0, 1])}


def gted_stats(runs: list[Run], groups: dict[str, list[str]]) -> list[dict]:
    rows = []
    for run in runs:
        for name, ids in groups.items():
            vals = [g for i in ids if (g := run.gted(i)) is not None]
            rows.append({"run": run.label, "group": name, "group_size": len(ids), **describe(vals)})
    return rows


def beq_counts(runs: list[Run], groups: dict[str, list[str]]) -> list[dict]:
    rows = []
    for run in runs:
        for name, ids in groups.items():
            beq = sum(run.beq(i) for i in ids)
            comp = sum(run.compiled(i) for i in ids)
            rows.append({"run": run.label, "group": name, "group_size": len(ids), "compiled": comp, "beq_plus_true": beq,
                         "beq_of_group": beq / len(ids) if ids else "", "beq_of_compiled": beq / comp if comp else ""})
    return rows


def summary_table(runs: list[Run], ids: list[str]) -> list[dict]:
    """One row per run, laid out like Table 2 of the IndiMathBench paper (BEq, GTED mean, compile counts)."""
    rows = []
    for run in runs:
        gted = [g for i in ids if (g := run.gted(i)) is not None]
        rows.append({"run": run.label, f"BEq+ ({len(ids)})": sum(run.beq(i) for i in ids),
                     "GTED mean (over compiled)": round(sum(gted) / len(gted), 3) if gted else "",
                     "GTED > 0.9": sum(g > 0.9 for g in gted),
                     f"Compile ({len(ids)})": sum(run.compiled(i) for i in ids)})
    return rows


def correlation_rows(a: Run, b: Run, groups: dict[str, list[str]]) -> list[dict]:
    rows = []
    for name, ids in groups.items():
        both = [i for i in ids if a.gted(i) is not None and b.gted(i) is not None]
        rows.append({"pair": f"{a.label} vs {b.label}", "group": name, "group_size": len(ids),
                     **correlations([a.gted(i) for i in both], [b.gted(i) for i in both])})
    return rows


def venn_regions(runs: list[Run], ids: list[str]) -> list[dict]:
    """For three runs: the problems whose BEq+ succeeded in exactly each combination of runs (7 regions)."""
    assert len(runs) == 3
    sets = [{i for i in ids if r.beq(i)} for r in runs]
    rows = []
    for mask in range(7, 0, -1):
        members = [k for k in range(3) if mask >> k & 1]
        region = {i for i in ids if all((i in sets[k]) == (k in members) for k in range(3))}
        name = " + ".join(runs[k].label for k in members)
        rows.append({"region": ("only " + name) if len(members) == 1 else name,
                     "mask": "".join(str(mask >> k & 1) for k in range(3)),
                     "n": len(region), "ids": " ".join(sorted(region))})
    return rows


def intersections(runs: list[Run], ids: list[str]) -> list[dict]:
    """Every combination of runs that has problems only they solved (BEq+), largest first."""
    sets = [{i for i in ids if r.beq(i)} for r in runs]
    groups: dict[tuple[int, ...], list[str]] = {}
    for i in ids:
        members = tuple(k for k in range(len(runs)) if i in sets[k])
        if members:
            groups.setdefault(members, []).append(i)
    rows = [{"runs": " + ".join(runs[k].label for k in m), "n_runs": len(m), "n": len(v), "ids": " ".join(sorted(v))}
            for m, v in groups.items()]
    return sorted(rows, key=lambda r: (-r["n"], r["n_runs"], r["runs"]))


# --- output --------------------------------------------------------------------------------------

def write_table(rows: list[dict], path: Path) -> None:
    if not rows:
        return
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)


# --- plots ---------------------------------------------------------------------------------------

def _style(ax):
    ax.set_facecolor("white")
    for side in ("top", "right"):
        ax.spines[side].set_visible(False)
    for side in ("left", "bottom"):
        ax.spines[side].set_color(GREY)
    ax.tick_params(colors=MUTED, labelsize=9)
    ax.yaxis.grid(True, color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)


def _run_look(label: str) -> dict:
    """Model = hue; zero-shot = hatched and lighter, refine = solid."""
    color = next((c for m, c in MODEL_COLOR.items() if label.startswith(m)), GREY)
    zero = "zero-shot" in label
    return {"color": color, "alpha": 0.55 if zero else 1.0, "hatch": "////" if zero else None}


def plot_beq_by_group(runs, groups, path):
    import matplotlib.pyplot as plt
    from matplotlib.patches import Patch

    names = list(groups)
    fig, ax = plt.subplots(figsize=(10, 4.6), facecolor="white")
    _style(ax)
    width = min(0.2, 0.8 / len(runs))
    for k, run in enumerate(runs):
        look = _run_look(run.label)
        xs = np.arange(len(names)) + (k - (len(runs) - 1) / 2) * width
        vals = [sum(run.beq(i) for i in groups[g]) for g in names]
        ax.bar(xs, vals, width * 0.92, color=look["color"], alpha=look["alpha"], hatch=look["hatch"],
               edgecolor="white", linewidth=1.5)
        for x, v in zip(xs, vals):
            ax.text(x, v + 0.25, str(v), ha="center", va="bottom", fontsize=8, color=INK)
    ax.set_xticks(np.arange(len(names)))
    ax.set_xticklabels([g.replace(" & ", " &\n") + f"\n(n={len(groups[g])})" for g in names], fontsize=9, color=INK)
    ax.set_ylabel("problems with BEq+ true", color=INK)
    ax.set_title("BEq+ successes by problem group", loc="left", color=INK, fontsize=12)
    ax.legend(handles=[Patch(facecolor=_run_look(r.label)["color"], alpha=_run_look(r.label)["alpha"],
                             hatch=_run_look(r.label)["hatch"], edgecolor="white", label=r.label) for r in runs],
              frameon=False, fontsize=9, loc="upper left", ncol=3)
    fig.tight_layout()
    fig.savefig(path, dpi=160)
    plt.close(fig)


def plot_gted_by_group(runs, groups, path):
    import matplotlib.pyplot as plt
    from matplotlib.patches import Patch

    names = list(groups)
    fig, ax = plt.subplots(figsize=(13, 5.8), facecolor="white")
    _style(ax)
    width = min(0.2, 0.8 / len(runs))
    rng = np.random.default_rng(0)
    for k, run in enumerate(runs):
        look = _run_look(run.label)
        for j, g in enumerate(names):
            vals = [v for i in groups[g] if (v := run.gted(i)) is not None]
            if not vals:
                continue
            x = j + (k - (len(runs) - 1) / 2) * width
            bp = ax.boxplot(vals, positions=[x], widths=width * 0.85, showfliers=False, patch_artist=True,
                            medianprops={"color": INK, "linewidth": 1.5}, whiskerprops={"color": GREY},
                            capprops={"color": GREY}, boxprops={"edgecolor": GREY})
            for patch in bp["boxes"]:
                patch.set_facecolor(look["color"])
                patch.set_alpha(0.35 if look["hatch"] else 0.55)
                patch.set_hatch(look["hatch"])
            ax.scatter(x + rng.uniform(-width * 0.3, width * 0.3, len(vals)), vals, s=7, color=look["color"],
                       edgecolor="white", linewidth=0.4, zorder=3, alpha=0.9)
            ax.text(x, -0.42, f"{len(vals)}", ha="center", va="top", fontsize=7, color=MUTED)
    ax.set_xticks(np.arange(len(names)))
    ax.set_xticklabels([g.replace(" & ", " &\n") for g in names], fontsize=9, color=INK)
    ax.tick_params(axis="x", pad=14)
    ax.set_ylabel("GTED similarity (compiled problems)", color=INK)
    ax.set_ylim(-0.4, 1.05)
    ax.axhline(0, color=GREY, linewidth=0.8)
    ax.set_title("GTED by problem group (small numbers: compiled problems per box)", loc="left", color=INK, fontsize=12)
    ax.legend(handles=[Patch(facecolor=_run_look(r.label)["color"], alpha=_run_look(r.label)["alpha"],
                             hatch=_run_look(r.label)["hatch"], edgecolor=GREY, label=r.label) for r in runs],
              frameon=False, fontsize=9, loc="upper center", bbox_to_anchor=(0.5, -0.17), ncol=(len(runs) + 1) // 2)
    fig.tight_layout()
    fig.savefig(path, dpi=160)
    plt.close(fig)


def plot_scatter(a: Run, b: Run, ids: list[str], category: dict[str, str], path: Path):
    """GTED of `a` (x) against `b` (y) on problems both compiled. Colour = who got BEq+; shape = category."""
    import matplotlib.pyplot as plt
    from matplotlib.lines import Line2D

    shapes = dict(zip(CATEGORIES, ("o", "s", "^", "D")))
    status = {  # (a, b) -> (label, colour)
        (True, True): ("BEq+ in both", BLUE), (True, False): (f"BEq+ only {a.label}", ORANGE),
        (False, True): (f"BEq+ only {b.label}", GREEN), (False, False): ("BEq+ in neither", GREY),
    }
    pts = [(i, a.gted(i), b.gted(i)) for i in ids if a.gted(i) is not None and b.gted(i) is not None]
    fig, ax = plt.subplots(figsize=(8.6, 6.0), facecolor="white")
    _style(ax)
    ax.xaxis.grid(True, color=GRID, linewidth=0.8)
    lo, hi = -0.2, 1.05
    ax.plot([lo, hi], [lo, hi], color=GREY, linewidth=1, linestyle=(0, (4, 3)), zorder=1)
    for i, x, y in pts:
        label, color = status[(a.beq(i), b.beq(i))]
        ax.scatter(x, y, s=46, marker=shapes[category[i]], color=color, edgecolor="white", linewidth=1, zorder=3,
                   alpha=0.95)
    r = correlations([p[1] for p in pts], [p[2] for p in pts])
    ax.set_xlim(lo, hi); ax.set_ylim(lo, hi)
    ax.set_xlabel(f"GTED, {a.label}", color=INK); ax.set_ylabel(f"GTED, {b.label}", color=INK)
    ax.set_title(f"GTED, {a.label} vs {b.label}\n{r['n']} problems compiled by both; Pearson r = {fmt(r['pearson'])}, "
                 f"Spearman ρ = {fmt(r['spearman'])}", loc="left", color=INK, fontsize=10)
    handles = [Line2D([], [], marker="o", linestyle="", color=c, markeredgecolor="white", label=l) for l, c in status.values()]
    handles += [Line2D([], [], marker=m, linestyle="", color=MUTED, label=c.replace(" & ", " & ")) for c, m in shapes.items()]
    ax.legend(handles=handles, frameon=False, fontsize=8.5, loc="center left", bbox_to_anchor=(1.02, 0.5))
    fig.tight_layout()
    fig.savefig(path, dpi=160)
    plt.close(fig)


def plot_venn(runs: list[Run], ids: list[str], path: Path):
    """Three-set Venn of BEq+ successes, one circle per run, the number of problems in each region."""
    import matplotlib.pyplot as plt
    from matplotlib.patches import Circle

    rows = {r["mask"]: r["n"] for r in venn_regions(runs, ids)}
    centers = [(-0.5, 0.3), (0.5, 0.3), (0.0, -0.57)]  # circle k <-> bit k of the mask
    # label positions for each mask (bit k set = inside circle k)
    spots = {"100": (-1.0, 0.55), "010": (1.0, 0.55), "001": (0.0, -1.2), "110": (0.0, 0.62),
             "101": (-0.55, -0.35), "011": (0.55, -0.35), "111": (0.0, 0.05)}
    fig, ax = plt.subplots(figsize=(6.4, 5.6), facecolor="white")
    for (x, y), r in zip(centers, runs):
        color = _run_look(r.label)["color"]
        ax.add_patch(Circle((x, y), 1.0, facecolor=color, alpha=0.30, edgecolor=color, linewidth=2))
    for mask, (x, y) in spots.items():
        ax.text(x, y, str(rows[mask]), ha="center", va="center", fontsize=15, fontweight="bold", color=INK)
    names = [(-1.25, 1.45), (1.25, 1.45), (0.0, -1.85)]  # run names outside the circles
    for k, (r, (x, y)) in enumerate(zip(runs, names)):
        total = sum(n for m, n in rows.items() if m[k] == "1")
        ax.text(x, y, f"{r.label}\n{total} BEq+", ha="center", va="center", fontsize=10, color=INK)
    ax.set_xlim(-2.2, 2.2); ax.set_ylim(-2.1, 1.9); ax.set_aspect("equal"); ax.axis("off")
    union = sum(rows.values())
    ax.set_title(f"BEq+ successes of the refinement runs ({union} of {len(ids)} problems solved by at least one)",
                 loc="center", color=INK, fontsize=10.5)
    fig.tight_layout()
    fig.savefig(path, dpi=160)
    plt.close(fig)


def plot_upset(runs: list[Run], ids: list[str], path: Path):
    """UpSet-style chart: a column per combination of runs (bar = problems only those runs solved with BEq+,
    dots = the runs in the combination), and a bar per run for its total."""
    import matplotlib.pyplot as plt

    rows = intersections(runs, ids)
    k, n = len(runs), len(rows)
    by_label = {r.label: i for i, r in enumerate(runs)}
    members = [[by_label[l] for l in row["runs"].split(" + ")] for row in rows]
    totals = [sum(r.beq(i) for i in ids) for r in runs]
    fig = plt.figure(figsize=(max(7.0, 0.62 * n + 4.6), 0.55 * k + 4.2), facecolor="white")
    gs = fig.add_gridspec(2, 3, width_ratios=[1.0, 1.9, max(n, 1) * 0.62], height_ratios=[3.2, 0.55 * k],
                          hspace=0.04, wspace=0.03)
    ax_bar = fig.add_subplot(gs[0, 2])
    ax_mat = fig.add_subplot(gs[1, 2], sharex=ax_bar)
    ax_names = fig.add_subplot(gs[1, 1], sharey=ax_mat)
    ax_tot = fig.add_subplot(gs[1, 0], sharey=ax_mat)

    colors = [_run_look(r.label)["color"] for r in runs]
    ax_bar.bar(range(n), [r["n"] for r in rows], color=MUTED, width=0.62)
    for x, r in enumerate(rows):
        ax_bar.text(x, r["n"] + 0.15, str(r["n"]), ha="center", va="bottom", fontsize=9, color=INK)
    _style(ax_bar)
    ax_bar.set_ylim(0, max([r["n"] for r in rows] + [1]) * 1.15)
    ax_bar.tick_params(axis="x", bottom=False, labelbottom=False)
    ax_bar.set_ylabel("problems solved by exactly\nthese runs (BEq+)", color=INK, fontsize=9)
    ax_bar.set_title(f"BEq+ successes of the refinement runs ({len(ids)} problems; {sum(r['n'] for r in rows)} solved by at least one)",
                     loc="left", color=INK, fontsize=11)

    for x, m in enumerate(members):
        ax_mat.scatter([x] * k, range(k), s=70, color=GRID, zorder=2)
        ax_mat.plot([x, x], [min(m), max(m)], color=MUTED, linewidth=2, zorder=2)
        ax_mat.scatter([x] * len(m), m, s=95, color=[colors[i] for i in m], edgecolor="white", linewidth=0.8, zorder=3)
    ax_mat.set_ylim(k - 0.5, -0.5)
    ax_mat.set_xlim(-0.6, n - 0.4)
    ax_mat.axis("off")

    ax_names.axis("off")
    for i, r in enumerate(runs):
        ax_names.text(0.97, i, r.label, ha="right", va="center", fontsize=9.5, color=INK, transform=ax_names.get_yaxis_transform())
    ax_tot.barh(range(k), totals, color=colors, height=0.6)
    for i, t in enumerate(totals):
        ax_tot.text(t + 0.3, i, str(t), ha="right", va="center", fontsize=9, color=INK)  # the axis runs right to left
    ax_tot.invert_xaxis()
    ax_tot.set_xlim(max(totals + [1]) * 1.25, 0)
    ax_tot.axis("off")
    ax_tot.text(1.0, -0.04, "BEq+ total", ha="right", va="top", fontsize=8.5, color=MUTED, transform=ax_tot.transAxes)
    fig.savefig(path, dpi=160, bbox_inches="tight")
    plt.close(fig)


# --- main ----------------------------------------------------------------------------------------

def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--results-dir", type=Path, default=Path("results"))
    ap.add_argument("--run", action="append", metavar="LABEL=DIR",
                    help="a scored run (DIR under --results-dir); repeat. Default: the eval80 runs (Qwen, DeepSeek, GLM-5, Sonnet 4.6; those scored)")
    ap.add_argument("--problem-set", type=Path, default=Path("configs/indimathbench_eval80.json"))
    ap.add_argument("--pair", nargs=2, action="append", metavar=("A", "B"),
                    help="two run labels to compare; repeat. Default: every two models under the same setting")
    ap.add_argument("--out", type=Path, default=Path("results/analysis_eval80"))
    ap.add_argument("--scatter", action="store_true", help="also write a GTED scatter plot for each pair")
    args = ap.parse_args()

    specs = dict(kv.split("=", 1) for kv in args.run) if args.run else DEFAULT_RUNS
    runs = [Run(label, args.results_dir / d) for label, d in specs.items() if (args.results_dir / d / "eval.jsonl").exists()]
    by_label = {r.label: r for r in runs}
    if args.pair:
        pairs = [tuple(p) for p in args.pair]
    else:  # every two models under the same setting (refine with refine, zero-shot with zero-shot)
        pairs = [(a.label, b.label) for i, a in enumerate(runs) for b in runs[i + 1:]
                 if a.label.split(" ", 1)[1] == b.label.split(" ", 1)[1]]
    groups, category = load_groups(args.problem_set)
    all_ids = groups["All"]
    args.out.mkdir(parents=True, exist_ok=True)

    extra = helper_groups(all_ids)
    table_groups = {**groups, **{k: v for k, v in extra.items() if v}}
    write_table(summary_table(runs, all_ids), args.out / "summary.csv")
    write_table(gted_stats(runs, table_groups), args.out / "gted_stats.csv")
    write_table(beq_counts(runs, table_groups), args.out / "beq_counts.csv")
    corr = []
    for a_label, b_label in pairs:
        a, b = by_label[a_label], by_label[b_label]
        corr += correlation_rows(a, b, groups)
        if args.scatter:
            stem = f"{a_label}_{b_label}".lower().replace(" ", "-")
            plot_scatter(a, b, all_ids, category, args.out / f"gted_scatter_{stem}.png")
    write_table(corr, args.out / "correlation.csv")
    plot_beq_by_group(runs, groups, args.out / "beq_by_group.png")
    plot_gted_by_group(runs, groups, args.out / "gted_by_group.png")
    refine = [r for r in runs if r.label.endswith("refine")]
    if len(refine) >= 2:
        write_table(intersections(refine, all_ids), args.out / "beq_upset_refine.csv")
        plot_upset(refine, all_ids, args.out / "beq_upset_refine.png")
    if len(refine) != 3:
        print(f"no Venn diagram: it is drawn for exactly three refinement runs, found {len(refine)}")
    else:
        write_table(venn_regions(refine, all_ids), args.out / "beq_venn_refine.csv")
        plot_venn(refine, all_ids, args.out / "beq_venn_refine.png")
    print(f"wrote tables and plots to {args.out}")


if __name__ == "__main__":
    main()

"""Tables and plots for scored runs (`results/<run>/results.jsonl` + `eval.jsonl`).

    python -m autoformal.eval.analyze                       # the four eval80 runs, writes results/analysis_eval80/
    python -m autoformal.eval.analyze --out DIR --problem-set configs/indimathbench_eval80_answerfree.json

Needs matplotlib (`pip install -e ".[analysis]"`). It reads what `autoformal.run` and `autoformal.eval.run_eval`
wrote and calls no model or Lean.

Problem groups: the four categories (without the problems that were given their solution), the problems
given their solution ("with solution"), and all problems. GTED is only defined for problems that compiled, so
GTED statistics are over compiled problems; BEq+ counts are out of every problem in the group.

Outputs (CSV and Markdown tables, PNG plots):
  gted_stats        GTED count/mean/std/quartiles per run x group, and over all compiled problems
  beq_counts        BEq+ true / compiled / group size per run x group
  correlation       GTED Pearson and Spearman correlation between two runs, on problems both compiled
  beq_overlap       BEq+ successes of two runs: both / only one / only the other (problem ids listed)
  beq_by_group.png, gted_by_group.png, gted_scatter_<pair>.png, beq_overlap_<pair>.png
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
}

# Validated default palette, slots 1 and 2 (adjacent pair): the model is the hue, the setting is the fill.
BLUE, ORANGE, AQUA = "#257de0", "#f47230", "#00b894"  # slots 1-3; model = hue
MODEL_COLOR = {"Qwen": BLUE, "DeepSeek": ORANGE, "GLM": AQUA}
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
    """Group name -> problem ids, and id -> category. Groups: 4 categories, with solution, all."""
    spec = json.loads(problem_set.read_text())["problems"]
    category = {p["id"]: context_category(p["category"]) for p in spec}
    with_solution = [p["id"] for p in spec if p.get("with_solution")]
    groups = {c: [p["id"] for p in spec if category[p["id"]] == c and not p.get("with_solution")] for c in CATEGORIES}
    if with_solution:
        groups["With solution"] = with_solution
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


def correlation_rows(a: Run, b: Run, groups: dict[str, list[str]]) -> list[dict]:
    rows = []
    for name, ids in groups.items():
        both = [i for i in ids if a.gted(i) is not None and b.gted(i) is not None]
        rows.append({"pair": f"{a.label} vs {b.label}", "group": name, "group_size": len(ids),
                     **correlations([a.gted(i) for i in both], [b.gted(i) for i in both])})
    return rows


def overlap(a: Run, b: Run, ids: list[str]) -> dict:
    sa, sb = {i for i in ids if a.beq(i)}, {i for i in ids if b.beq(i)}
    both, only_a, only_b = sa & sb, sa - sb, sb - sa
    union = sa | sb
    return {"pair": f"{a.label} vs {b.label}", f"{a.label} total": len(sa), f"{b.label} total": len(sb),
            "both": len(both), f"only {a.label}": len(only_a), f"only {b.label}": len(only_b),
            "jaccard": len(both) / len(union) if union else "",
            "both_ids": " ".join(sorted(both)), f"only_{a.label}_ids": " ".join(sorted(only_a)),
            f"only_{b.label}_ids": " ".join(sorted(only_b))}


# --- output --------------------------------------------------------------------------------------

def fmt(v) -> str:
    return f"{v:.3f}" if isinstance(v, float) else str(v)


def write_table(rows: list[dict], path: Path) -> None:
    """Write `path` (.csv) and a `.md` copy."""
    if not rows:
        return
    cols = list(rows[0])
    with path.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=cols)
        w.writeheader()
        w.writerows(rows)
    md = ["| " + " | ".join(cols) + " |", "|" + "---|" * len(cols)]
    md += ["| " + " | ".join(fmt(r.get(c, "")) for c in cols) + " |" for r in rows]
    path.with_suffix(".md").write_text("\n".join(md) + "\n")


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
    ax.set_xticklabels([f"{g.replace(' & ', ' &\n')}\n(n={len(groups[g])})" for g in names], fontsize=9, color=INK)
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
    fig, ax = plt.subplots(figsize=(13, 5.0), facecolor="white")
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
              frameon=False, fontsize=9, loc="lower left", ncol=len(runs))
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


def plot_overlap(a: Run, b: Run, ids: list[str], path: Path):
    import matplotlib.pyplot as plt

    o = overlap(a, b, ids)
    parts = [(f"only {a.label}", o[f"only {a.label}"], ORANGE), ("both", o["both"], BLUE),
             (f"only {b.label}", o[f"only {b.label}"], GREEN)]
    fig, ax = plt.subplots(figsize=(7.5, 2.0), facecolor="white")
    left = 0
    for name, n, color in parts:
        ax.barh([0], [n], left=left, color=color, edgecolor="white", linewidth=2, height=0.55)
        if n:
            ax.text(left + n / 2, 0, str(n), ha="center", va="center", color="white", fontsize=11, fontweight="bold")
        ax.text(left + n / 2, 0.45, name, ha="center", va="bottom", fontsize=8.5, color=INK)
        left += n
    ax.set_xlim(0, max(left, 1)); ax.set_ylim(-0.5, 1.0)
    ax.axis("off")
    ax.set_title(f"BEq+ successes: {a.label} vs {b.label} (union {left} problems)", loc="left", color=INK, fontsize=11)
    fig.tight_layout()
    fig.savefig(path, dpi=160)
    plt.close(fig)


# --- main ----------------------------------------------------------------------------------------

def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--results-dir", type=Path, default=Path("results"))
    ap.add_argument("--run", action="append", metavar="LABEL=DIR",
                    help="a scored run (DIR under --results-dir); repeat. Default: the eval80 runs (Qwen, DeepSeek, GLM-5; those scored)")
    ap.add_argument("--problem-set", type=Path, default=Path("configs/indimathbench_eval80_answerfree.json"))
    ap.add_argument("--pair", nargs=2, action="append", metavar=("A", "B"),
                    help="two run labels to compare; repeat. Default: every two models under the same setting")
    ap.add_argument("--out", type=Path, default=Path("results/analysis_eval80"))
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
    write_table(gted_stats(runs, table_groups), args.out / "gted_stats.csv")
    write_table(beq_counts(runs, table_groups), args.out / "beq_counts.csv")
    corr = []
    for a_label, b_label in pairs:
        a, b = by_label[a_label], by_label[b_label]
        corr += correlation_rows(a, b, groups)
        stem = f"{a_label}_{b_label}".lower().replace(" ", "-")
        write_table([overlap(a, b, all_ids)], args.out / f"beq_overlap_{stem}.csv")
        plot_scatter(a, b, all_ids, category, args.out / f"gted_scatter_{stem}.png")
        plot_overlap(a, b, all_ids, args.out / f"beq_overlap_{stem}.png")
    write_table(corr, args.out / "correlation.csv")
    plot_beq_by_group(runs, groups, args.out / "beq_by_group.png")
    plot_gted_by_group(runs, groups, args.out / "gted_by_group.png")
    print(f"wrote tables and plots to {args.out}")


if __name__ == "__main__":
    main()

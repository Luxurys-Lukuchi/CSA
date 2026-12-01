import csv
import numpy as np
import matplotlib.pyplot as plt

rows_f = list(csv.DictReader(open("data/part_f.csv", encoding="ascii")))
val_f = {(r["build"], r["workload"], r["func"]): float(r["ns_per_elem"]) for r in rows_f}

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.5, 4.5), dpi=150)
builds = [("base", "без PGO", "#7f7f7f"),
          ("pgo_skew", "PGO (skewed)", "#009e73"),
          ("pgo_rand", "PGO (random)", "#0072b2")]
wls = [("skewed", "Нагрузка: skewed\n(P=98 / 95% case 0)"),
       ("random", "Нагрузка: random\n(P=50 / равновероятно)")]
fx = np.arange(len(wls))
fw = 0.25

for ax, (fn, title) in zip((ax1, ax2), [("sum", "pgo_sum"), ("switch", "pgo_switch")]):
    ymax = 0.0
    for i, (bk, bl, col) in enumerate(builds):
        ys = [val_f[(bk, wl, fn)] for wl, _ in wls]
        ymax = max(ymax, max(ys))
        bars = ax.bar(fx + (i - 1) * fw, ys, fw, label=bl, color=col)
        for b in bars:
            ax.text(b.get_x() + b.get_width()/2, b.get_height() + ymax * 0.02, f"{b.get_height():.2f}",
                    ha="center", va="bottom", fontsize=8.5)
    ax.set_ylim(0, ymax * 1.2)
    ax.set_xticks(fx)
    ax.set_xticklabels([l for _, l in wls])
    ax.set_ylabel("Время, нс / элемент")
    ax.set_title(title)
    ax.grid(axis="y", alpha=0.35)

ax1.legend(frameon=False)
fig.suptitle("Часть F: Влияние представительного и непредставительного PGO")
plt.tight_layout()
plt.savefig("plots/part-f-pgo.png")
print("Saved plots/part-f-pgo.png")

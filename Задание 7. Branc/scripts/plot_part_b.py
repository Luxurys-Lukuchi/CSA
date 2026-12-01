import csv
import numpy as np
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("data/part_b.csv", encoding="ascii")))
val = {(r["func"], r["variant"], r["pattern"]): float(r["ns_per_call"]) for r in rows}

funcs = [("absdiff", "absdiff(x, y)"), ("relu", "relu(x)"), ("max", "max(x, y)")]
patterns = [("random", "случайные"), ("const", "постоянные"), ("alt", "чередование")]
variants = [("if", "if (ветка)", "#d55e00"),
            ("ternary", "?: (cmov)", "#0072b2"),
            ("mask", "маска", "#009e73")]

fig, axes = plt.subplots(1, 3, figsize=(13, 4.4), dpi=150, sharey=True)
x = np.arange(len(patterns))
w = 0.25

for ax, (fn, title) in zip(axes, funcs):
    for i, (vkey, vlabel, color) in enumerate(variants):
        ys = [val[(fn, vkey, p)] for p, _ in patterns]
        bars = ax.bar(x + (i - 1) * w, ys, w, label=vlabel, color=color)
        for b, y in zip(bars, ys):
            ax.text(b.get_x() + b.get_width()/2, y + 0.05, f"{y:.2f}",
                    ha="center", va="bottom", fontsize=7.5)
    ax.set_title(title)
    ax.set_xticks(x)
    ax.set_xticklabels([pl for _, pl in patterns])
    ax.grid(axis="y", alpha=0.35)

axes[0].set_ylabel("Время, нс / вызов")
axes[0].legend(frameon=False, loc="upper right")
fig.suptitle("Часть B: Маленькие функции (N = 65536, Ryzen 5 4600H, GCC 16.2.0)")
plt.tight_layout()
plt.savefig("plots/small-branches.png")
print("Saved plots/small-branches.png")

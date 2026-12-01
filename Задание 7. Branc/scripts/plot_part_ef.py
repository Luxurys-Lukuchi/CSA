import csv
import numpy as np
import matplotlib.pyplot as plt

# --- График Части E: switch vs fn_table vs direct ---
rows_e = list(csv.DictReader(open("data/part_e.csv", encoding="ascii")))
val_e = {(r["variant"], r["pattern"]): float(r["ns_per_call"]) for r in rows_e}

pats = [("const", "константа"), ("cycle", "цикл (i & 7)"), ("random", "случайные")]
x = np.arange(len(pats))
w = 0.32

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12, 4.5), dpi=150)

sw_y = [val_e[("switch_8", p)] for p, _ in pats]
tb_y = [val_e[("fn_table_8", p)] for p, _ in pats]
b1 = ax1.bar(x - w/2, sw_y, w, label="switch (8 веток)", color="#d55e00")
b2 = ax1.bar(x + w/2, tb_y, w, label="таблица указателей", color="#0072b2")
ax1.axhline(val_e[("direct_noinline", "const")], color="#009e73", ls="--", lw=1.6, label="прямой (noinline)")
ax1.axhline(val_e[("direct_inline", "const")], color="black", ls=":", lw=1.6, label="прямой (inline)")
for bars in (b1, b2):
    for b in bars:
        ax1.text(b.get_x() + b.get_width()/2, b.get_height() + 0.15, f"{b.get_height():.2f}",
                 ha="center", va="bottom", fontsize=8)
ax1.set_xticks(x)
ax1.set_xticklabels([l for _, l in pats])
ax1.set_ylabel("Время, нс / вызов")
ax1.set_title("Диспетчеризация (8 функций)")
ax1.grid(axis="y", alpha=0.35)
ax1.legend(frameon=False, fontsize=8.5)

oop_items = [
    ("virtual_polymorphic", "random", "virtual\n(poly, rand)", "#d55e00"),
    ("virtual_monomorphic", "const",  "virtual\n(mono)",       "#e69f00"),
    ("final_devirt",        "const",  "final\n(devirt)",       "#0072b2"),
    ("crtp_static",         "const",  "CRTP\n(static)",        "#009e73"),
]
ox = np.arange(len(oop_items))
oy = [val_e[(v, p)] for v, p, _, _ in oop_items]
bars = ax2.bar(ox, oy, 0.55, color=[c for _, _, _, c in oop_items])
for b in bars:
    ax2.text(b.get_x() + b.get_width()/2, b.get_height() + 0.05, f"{b.get_height():.2f}",
             ha="center", va="bottom", fontsize=8.5)
ax2.set_xticks(ox)
ax2.set_xticklabels([l for _, _, l, _ in oop_items])
ax2.set_ylabel("Время, нс / вызов")
ax2.set_title("C++: virtual vs final vs CRTP")
ax2.grid(axis="y", alpha=0.35)

fig.suptitle("Часть E: Косвенные вызовы (Ryzen 5 4600H, GCC 16.2.0)")
plt.tight_layout()
plt.savefig("plots/part-e-indirect.png")
print("Saved plots/part-e-indirect.png")

# --- График Части F: PGO ---
rows_f = list(csv.DictReader(open("data/part_f.csv", encoding="ascii")))
val_f = {(r["build"], r["workload"], r["func"]): float(r["ns_per_elem"]) for r in rows_f}

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.5, 4.4), dpi=150)
builds = [("base", "без PGO", "#7f7f7f"),
          ("pgo_skew", "PGO (skewed)", "#009e73"),
          ("pgo_rand", "PGO (random)", "#0072b2")]
wls = [("skewed", "Нагрузка: skewed\n(P=95 / 90% case 0)"),
       ("random", "Нагрузка: random\n(P=50 / равновероятно)")]
fx = np.arange(len(wls))
fw = 0.25

for ax, (fn, title) in zip((ax1, ax2), [("sum", "pgo_sum"), ("switch", "pgo_switch")]):
    for i, (bk, bl, col) in enumerate(builds):
        ys = [val_f[(bk, wl, fn)] for wl, _ in wls]
        bars = ax.bar(fx + (i - 1) * fw, ys, fw, label=bl, color=col)
        for b in bars:
            ax.text(b.get_x() + b.get_width()/2, b.get_height() + 0.05, f"{b.get_height():.2f}",
                    ha="center", va="bottom", fontsize=8)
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

import csv
import numpy as np
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("data/part_c.csv", encoding="ascii")))
val = {(r["experiment"], r["variant"]): float(r["ns_per_elem"]) for r in rows}

fig, (ax1, ax2, ax3) = plt.subplots(1, 3, figsize=(13.5, 4.5), dpi=150)

# 1. ASCII таблица vs сравнения
lbl1 = ["сравнения\n('a'..'z')", "таблица\n256 байт"]
y1 = [val[("ascii_islower", "comparisons")], val[("ascii_islower", "table_256B")]]
b1 = ax1.bar(lbl1, y1, width=0.5, color=["#d55e00", "#009e73"])
for b in b1:
    ax1.text(b.get_x() + b.get_width()/2, b.get_height() + 0.02, f"{b.get_height():.3f}",
             ha="center", va="bottom", fontsize=9)
ax1.set_title("1. Проверка ASCII")
ax1.set_ylabel("Время, нс / элемент")
ax1.set_ylim(0, max(y1) * 1.2)
ax1.grid(axis="y", alpha=0.35)

# 2. Разделение заказов buy/sell
lbl2 = ["if в одном\nцикле", "разбиение +\nобработка", "только\nобработка"]
y2 = [
    val[("partition_orders", "branchy_single_pass")],
    val[("partition_orders", "split_total_with_part")],
    val[("partition_orders", "split_work_only")],
]
b2 = ax2.bar(lbl2, y2, width=0.55, color=["#d55e00", "#e69f00", "#009e73"])
for b in b2:
    ax2.text(b.get_x() + b.get_width()/2, b.get_height() + 0.12, f"{b.get_height():.2f}",
             ha="center", va="bottom", fontsize=9)
ax2.set_title("2. Разделение данных (buy/sell)")
ax2.set_ylim(0, max(y2) * 1.18)
ax2.grid(axis="y", alpha=0.35)

# 3. Булевы флаги 0/1
lbl3 = ["inc:\nif", "inc:\n+= flag", "clear:\nif", "clear:\n*= !flag", "clear:\n?: (ветка)"]
y3 = [
    val[("flags_inc", "if_branchy")],
    val[("flags_inc", "arith_01")],
    val[("flags_clear", "if_branchy")],
    val[("flags_clear", "mul_not_flag")],
    val[("flags_clear", "ternary_cmov")],
]
b3 = ax3.bar(lbl3, y3, width=0.6, color=["#d55e00", "#009e73", "#d55e00", "#0072b2", "#cc79a7"])
for b in b3:
    ax3.text(b.get_x() + b.get_width()/2, b.get_height() + 0.08, f"{b.get_height():.2f}",
             ha="center", va="bottom", fontsize=8.5)
ax3.set_title("3. Булевы флаги 0/1")
ax3.set_ylim(0, max(y3) * 1.18)
ax3.grid(axis="y", alpha=0.35)

fig.suptitle("Часть C: Приемы branchless (N = 10^6, Ryzen 5 4600H, GCC 16.2.0)")
plt.tight_layout()
plt.savefig("plots/part-c-tricks.png")
print("Saved plots/part-c-tricks.png")

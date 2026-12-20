import csv
import math
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("data/memlat.csv", encoding="ascii")))
bytes_v = [int(r["bytes"]) for r in rows]
rnd_ns  = [float(r["rnd_ns"]) for r in rows]
seq_ns  = [float(r["seq_ns"]) for r in rows]

fig, ax = plt.subplots(figsize=(9.5, 5.4), dpi=150)
ax.plot(bytes_v, rnd_ns, "o-", lw=2, ms=5, color="#d55e00", label="Случайный обход (Саттоло)")
ax.plot(bytes_v, seq_ns, "s--", lw=1.6, ms=4.5, color="#0072b2", label="Последовательный обход (с префетчером)")

ax.set_xscale("log", base=2)
ticks = [2**e for e in range(12, 29, 2)]
labels = ["4 КБ", "16 КБ", "64 КБ", "256 КБ", "1 МБ", "4 МБ", "16 МБ", "64 МБ", "256 МБ"]
ax.set_xticks(ticks)
ax.set_xticklabels(labels)

ymax = max(rnd_ns) * 1.12
ax.set_ylim(0, ymax)

for b, lbl in [(32*1024, "L1d (32 КБ)"), (512*1024, "L2 (512 КБ)"),
               (4*1024*1024, "L3 / CCX (4 МБ)"), (8*1024*1024, "L3 total (8 МБ)")]:
    ax.axvline(b, color="gray", ls=":", lw=1.1, alpha=0.8)
    ax.text(b * 1.07, ymax * 0.95, lbl, fontsize=8.5, color="#444444", rotation=90, va="top")

ax.set_xlabel("Размер массива (логарифмическая шкала)")
ax.set_ylabel("Латентность, нс / обращение")
ax.set_title("Часть A: Латентность памяти — pointer chasing (Ryzen 5 4600H, GCC 16.2.0)")
ax.grid(True, which="both", alpha=0.3)
ax.legend(frameon=False, loc="upper left")
plt.tight_layout()
plt.savefig("plots/memory-latency.png")
print("Saved plots/memory-latency.png")

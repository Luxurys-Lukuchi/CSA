import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("data/part_d.csv", encoding="ascii")))
N = [int(r["N"]) for r in rows]

plt.figure(figsize=(9, 5.4), dpi=150)
plt.plot(N, [float(r["branchy_ns"]) for r in rows],    "o-", lw=2, label="branchy (обычный)", color="#d55e00")
plt.plot(N, [float(r["branchless_ns"]) for r in rows], "s-", lw=2, label="branchless (cmov)", color="#0072b2")
plt.plot(N, [float(r["prefetch_ns"]) for r in rows],   "^-", lw=2, label="branchless + prefetch", color="#009e73")
plt.plot(N, [float(r["eytzinger_ns"]) for r in rows],  "D-", lw=2, label="Eytzinger + prefetch", color="#cc79a7")

# Границы кэшей Ryzen 5 4600H (в количестве int32_t = байт / 4)
for bytes_sz, label in [(32*1024, "L1 (32 КБ)"), (512*1024, "L2 (512 КБ)"), (8*1024*1024, "L3 (8 МБ)")]:
    elems = bytes_sz / 4
    plt.axvline(elems, color="gray", ls="--", lw=1, alpha=0.7)
    plt.text(elems * 1.08, plt.ylim()[1] * 0.92, label, fontsize=8.5, color="#555555", rotation=90, va="top")

plt.xscale("log", base=2)
plt.xlabel("Размер массива N (элементов int32_t, логарифмическая шкала)")
plt.ylabel("Время, нс / запрос")
plt.title("Часть D: Бинарный поиск (10^6 запросов, Ryzen 5 4600H, GCC 16.2.0)")
plt.grid(True, which="both", alpha=0.3)
plt.legend(frameon=False, loc="upper left")
plt.tight_layout()
plt.savefig("plots/binary-search.png")
print("Saved plots/binary-search.png")

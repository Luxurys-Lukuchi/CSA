import csv
import matplotlib.pyplot as plt

# 1. stride.png
rows = list(csv.DictReader(open("stride.csv", encoding="ascii")))
ss = [int(r["stride"]) for r in rows]
ns = [float(r["ns_per_access"]) for r in rows]

fig, ax = plt.subplots(figsize=(8.8, 4.8), dpi=150)
ax.plot(ss, ns, "o-", lw=2, ms=6, color="#d55e00")
ax.set_xscale("log", base=2)
ax.set_xticks(ss)
ax.set_xticklabels([str(s) for s in ss])
ax.axvline(64, color="gray", ls="--", lw=1.2)
ax.text(64 * 1.1, max(ns) * 0.92, "Кэш-линия (64 Б)", fontsize=9, color="#444444", rotation=90, va="top")
ax.set_xlabel("Шаг обхода s, байт (логарифмическая шкала)")
ax.set_ylabel("Время, нс / обращение")
ax.set_title("Часть 1: Определение размера кэш-линии (256 МБ, Ryzen 5 4600H)")
ax.grid(True, which="both", alpha=0.3)
plt.tight_layout()
plt.savefig("stride.png")
print("Saved stride.png")

# 2. assoc.png
rows2 = list(csv.DictReader(open("assoc.csv", encoding="ascii")))
ks = [int(r["k"]) for r in rows2]
t4096 = [float(r["ns_4096"]) for r in rows2]
t4160 = [float(r["ns_4160"]) for r in rows2]

fig, ax = plt.subplots(figsize=(8.8, 4.8), dpi=150)
ax.plot(ks, t4096, "o-", lw=2, ms=6, color="#d55e00", label="Шаг 4096 Б (один набор L1d)")
ax.plot(ks, t4160, "s--", lw=2, ms=5.5, color="#0072b2", label="Шаг 4096 + 64 Б (разные наборы L1d)")
ax.axvline(8, color="gray", ls="--", lw=1.2)
ax.text(8.2, max(t4096) * 0.92, "k = 8 (8-way L1d)", fontsize=9, color="#444444", va="top")
ax.set_xticks(ks)
ax.set_xlabel("Число адресов в цикле k")
ax.set_ylabel("Латентность, нс / обращение")
ax.set_title("Часть 2: Ассоциативность L1d (Ryzen 5 4600H, GCC 16.2.0)")
ax.grid(True, alpha=0.3)
ax.legend(frameon=False)
plt.tight_layout()
plt.savefig("assoc.png")
print("Saved assoc.png")

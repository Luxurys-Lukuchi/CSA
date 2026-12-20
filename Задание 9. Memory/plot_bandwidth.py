import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("data/bandwidth.csv", encoding="ascii")))
bytes_v = [int(r["bytes"]) for r in rows]
rd = [float(r["read_gbs"]) for r in rows]
wr = [float(r["write_gbs"]) for r in rows]

fig, ax = plt.subplots(figsize=(9.5, 5.4), dpi=150)
ax.plot(bytes_v, rd, "o-", lw=2, ms=5, color="#0072b2", label="Чтение (AVX2, 4 вект. аккумулятора)")
ax.plot(bytes_v, wr, "s-", lw=2, ms=5, color="#d55e00", label="Запись (AVX2, vmovdqu)")

ax.set_xscale("log", base=2)
ticks = [2**e for e in range(12, 29, 2)]
labels = ["4 КБ", "16 КБ", "64 КБ", "256 КБ", "1 МБ", "4 МБ", "16 МБ", "64 МБ", "256 МБ"]
ax.set_xticks(ticks)
ax.set_xticklabels(labels)

ymax = max(max(rd), max(wr)) * 1.14
ax.set_ylim(0, ymax)

for b, lbl in [(32*1024, "L1d (32 КБ)"), (512*1024, "L2 (512 КБ)"),
               (4*1024*1024, "L3 / CCX (4 МБ)"), (8*1024*1024, "L3 total (8 МБ)")]:
    ax.axvline(b, color="gray", ls=":", lw=1.1, alpha=0.8)
    ax.text(b * 1.07, ymax * 0.96, lbl, fontsize=8.5, color="#444444", rotation=90, va="top")

ax.set_xlabel("Размер массива (логарифмическая шкала)")
ax.set_ylabel("Пропускная способность, ГБ/с (1 ядро)")
ax.set_title("Часть B: Пропускная способность памяти (Ryzen 5 4600H, GCC 16.2.0, -O3 -march=native)")
ax.grid(True, which="both", alpha=0.3)
ax.legend(frameon=False, loc="upper right")
plt.tight_layout()
plt.savefig("plots/memory-bandwidth.png")
print("Saved plots/memory-bandwidth.png")

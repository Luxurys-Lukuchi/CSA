import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("transpose.csv", encoding="ascii")))
naive_row = [r for r in rows if r["method"] == "naive"][0]
rec_row   = [r for r in rows if r["method"] == "rec"][0]
blk_rows  = [r for r in rows if r["method"] == "block"]

bs   = [int(r["b"]) for r in blk_rows]
tms  = [float(r["time_ms"]) for r in blk_rows]
pow2 = [b & (b - 1) == 0 for b in bs]

fig, ax = plt.subplots(figsize=(9.5, 5.2), dpi=150)
ax.plot(bs, tms, "-", lw=1.8, color="#0072b2", alpha=0.8)

# Отдельно выделим степени двойки / кратные 16 и «случайные» некратные b
bs_good = [b for b, r in zip(bs, blk_rows) if b % 8 == 0]
ts_good = [float(r["time_ms"]) for b, r in zip(bs, blk_rows) if b % 8 == 0]
bs_rnd  = [b for b, r in zip(bs, blk_rows) if b % 8 != 0]
ts_rnd  = [float(r["time_ms"]) for b, r in zip(bs, blk_rows) if b % 8 != 0]

ax.scatter(bs_good, ts_good, s=55, color="#0072b2", zorder=4, label="Блочное (b кратно 8 / 16)")
ax.scatter(bs_rnd, ts_rnd, s=65, marker="D", color="#cc79a7", zorder=5, label="Блочное (случайные b: 13, 37, 100, 300)")

ax.axhline(float(naive_row["time_ms"]), color="#d55e00", ls="--", lw=1.8,
           label=f"naive ({float(naive_row['time_ms']):.1f} мс)")
ax.axhline(float(rec_row["time_ms"]), color="#009e73", ls="-.", lw=1.8,
           label=f"rec, база 32 ({float(rec_row['time_ms']):.1f} мс)")

for b, lbl in [(64, "L1d: b=64"), (256, "L2: b=256")]:
    ax.axvline(b, color="gray", ls=":", lw=1.2)
    ax.text(b * 1.06, float(naive_row["time_ms"]) * 0.88, lbl, fontsize=8.5, color="#444444", rotation=90, va="top")

ax.set_xscale("log", base=2)
ax.set_xticks([4, 8, 16, 32, 64, 128, 256, 512])
ax.set_xticklabels(["4", "8", "16", "32", "64", "128", "256", "512"])
ax.set_ylim(0, float(naive_row["time_ms"]) * 1.15)
ax.set_xlabel("Размер блока b (логарифмическая шкала)")
ax.set_ylabel("Время транспонирования, мс")
ax.set_title("Часть 1: Транспонирование матрицы 4096×4096 float (Ryzen 5 4600H, GCC 16.2.0)")
ax.grid(True, which="both", alpha=0.3)
ax.legend(frameon=False, loc="center right")
plt.tight_layout()
plt.savefig("transpose.png")
print("Saved transpose.png")

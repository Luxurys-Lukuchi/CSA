import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("mlp.csv", encoding="ascii")))
ms  = [int(r["m"]) for r in rows]
bw  = [float(r["bw_gbs"]) for r in rows]
mlp = [float(r["mlp_speedup"]) for r in rows]

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.5, 4.6), dpi=150)

ax1.plot(ms, bw, "o-", lw=2, ms=6, color="#0072b2")
for m, y in zip(ms, bw):
    if m in (1, 2, 4, 8, 12, 16, 24, 32):
        ax1.text(m, y + max(bw)*0.03, f"{y:.1f}", ha="center", fontsize=8)
ax1.set_xticks([1, 2, 4, 8, 12, 16, 24, 32])
ax1.set_ylim(0, max(bw) * 1.18)
ax1.set_xlabel("Число независимых цепочек m")
ax1.set_ylabel("Пропускная способность, ГБ/с")
ax1.set_title("Пропускная способность (64 Б / промах)")
ax1.grid(True, alpha=0.3)

ax2.plot(ms, mlp, "s-", lw=2, ms=6, color="#d55e00", label="Измеренный MLP (L(1) / L_eff(m))")
ax2.plot([1, max(mlp)*1.1], [1, max(mlp)*1.1], ":", color="gray", lw=1.3, label="Идеальное линейное масштабирование")
for m, y in zip(ms, mlp):
    if m in (1, 2, 4, 8, 12, 16, 24, 32):
        ax2.text(m, y + max(mlp)*0.03, f"{y:.1f}x", ha="center", fontsize=8)
ax2.set_xticks([1, 2, 4, 8, 12, 16, 24, 32])
ax2.set_ylim(0, max(mlp) * 1.2)
ax2.set_xlabel("Число независимых цепочек m")
ax2.set_ylabel("Эффективный MLP (ускорение к m = 1)")
ax2.set_title("Число одновременных промахов (MLP)")
ax2.grid(True, alpha=0.3)
ax2.legend(frameon=False, loc="lower right", fontsize=8.5)

fig.suptitle("Часть 3: Memory-Level Parallelism — pointer chasing (256 МБ, Ryzen 5 4600H)")
plt.tight_layout()
plt.savefig("mlp.png")
print("Saved mlp.png")

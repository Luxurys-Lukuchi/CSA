import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("tlb.csv", encoding="ascii")))
sizes = sorted({int(r["size_mb"]) for r in rows})
d4k = {int(r["size_mb"]): float(r["ns_per_access"]) for r in rows if r["page_mode"] == "4k"}
d2m = {int(r["size_mb"]): float(r["ns_per_access"]) for r in rows if r["page_mode"] == "2m"}

y4k = [d4k[s] for s in sizes]
y2m = [d2m[s] for s in sizes]

fig, ax = plt.subplots(figsize=(9.2, 5.0), dpi=150)
ax.plot(sizes, y4k, "o-", lw=2, ms=6.5, color="#d55e00", label="Страницы 4 КБ (MADV_NOHUGEPAGE)")
ax.plot(sizes, y2m, "s-", lw=2, ms=6.5, color="#009e73", label="Огромные страницы 2 МБ (MADV_HUGEPAGE)")

for s, a, b in zip(sizes, y4k, y2m):
    ax.text(s, a + 3.5, f"{a:.1f}", ha="center", va="bottom", fontsize=8.5, color="#b34d00")
    ax.text(s, b - 4.0, f"{b:.1f}", ha="center", va="top", fontsize=8.5, color="#007a59")

ax.set_xscale("log", base=2)
ax.set_xticks(sizes)
ax.set_xticklabels([f"{s} МБ" if s < 1024 else "1 ГБ" for s in sizes])
ax.axvline(8, color="gray", ls=":", lw=1.2)
ax.text(8 * 1.07, max(y4k) * 0.94, "Покрытие L2 DTLB\nдля 4 КБ (8 МБ)", fontsize=8.5, color="#444444", va="top")

ax.set_ylim(0, max(y4k) * 1.18)
ax.set_xlabel("Размер массива (логарифмическая шкала)")
ax.set_ylabel("Латентность, нс / обращение")
ax.set_title("Часть 4: Влияние TLB и огромных страниц 2 МБ (Ryzen 5 4600H, WSL 2 Linux 6.18)")
ax.grid(True, which="both", alpha=0.3)
ax.legend(frameon=False, loc="upper left")
plt.tight_layout()
plt.savefig("tlb.png")
print("Saved tlb.png")

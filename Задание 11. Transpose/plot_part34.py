import csv
import matplotlib.pyplot as plt

# --- aos_soa.png ---
rows = list(csv.DictReader(open("aos_soa.csv", encoding="ascii")))
d = {(r["case"], r["layout"]): float(r["time_ms"]) for r in rows}

fig, ax = plt.subplots(figsize=(8.2, 4.6), dpi=150)
labels = ["Только поле x\n(sum_x)", "Все три поля x, y, z\n(sum_xyz)"]
aos_vals = [d[("sum_x", "AoS")], d[("sum_xyz", "AoS")]]
soa_vals = [d[("sum_x", "SoA")], d[("sum_xyz", "SoA")]]

x = [0, 1]
w = 0.34
b1 = ax.bar([i - w/2 for i in x], aos_vals, w, color="#d55e00", label="AoS (PointAoS[N])")
b2 = ax.bar([i + w/2 for i in x], soa_vals, w, color="#0072b2", label="SoA (x[N], y[N], z[N])")

for bars in (b1, b2):
    for bar in bars:
        h = bar.get_height()
        ax.text(bar.get_x() + bar.get_width()/2, h + 0.2, f"{h:.2f} мс", ha="center", va="bottom", fontsize=9)

ax.set_xticks(x)
ax.set_xticklabels(labels)
ax.set_ylim(0, max(aos_vals) * 1.2)
ax.set_ylabel("Время выполнения, мс (меньше — лучше)")
ax.set_title("Часть 3: AoS vs SoA на 10^7 точках (Ryzen 5 4600H, GCC 16.2.0)")
ax.grid(True, axis="y", alpha=0.3)
ax.legend(frameon=False)
plt.tight_layout()
plt.savefig("aos_soa.png")
print("Saved aos_soa.png")

# --- align.png ---
lines = [l.strip() for l in open("align_out.txt", encoding="ascii") if l.strip()]
idx = lines.index("=== ALIGNMENT BENCH ===")
arows = list(csv.DictReader(lines[idx+1:]))

levels = ["L1d", "L2", "DRAM"]
colors = {"L1d": "#0072b2", "L2": "#009e73", "DRAM": "#d55e00"}
fig, axes = plt.subplots(1, 3, figsize=(12.2, 4.2), dpi=150)
for ax, lvl in zip(axes, levels):
    sub = [r for r in arows if r["level"] == lvl]
    offs = [int(r["offset_bytes"]) for r in sub]
    bws  = [float(r["bw_gbs"]) for r in sub]
    bars = ax.bar([str(o) for o in offs], bws, color=colors[lvl], alpha=0.88)
    for bar, v in zip(bars, bws):
        ax.text(bar.get_x() + bar.get_width()/2, v + max(bws)*0.02, f"{v:.1f}", ha="center", va="bottom", fontsize=8)
    ax.set_ylim(0, max(bws) * 1.18)
    ax.set_xlabel("Смещение от 64 Б, байт")
    ax.set_ylabel("Скорость, ГБ/с")
    size_kb = int(sub[0]["size_kb"])
    lbl_sz = f"{size_kb} КБ" if size_kb < 1024 else f"{size_kb // 1024} МБ"
    ax.set_title(f"{lvl} ({lbl_sz})")
    ax.grid(True, axis="y", alpha=0.3)

fig.suptitle("Часть 4: Влияние выравнивания буфера (AVX2 vmovups, Ryzen 5 4600H)")
plt.tight_layout()
plt.savefig("align.png")
print("Saved align.png")

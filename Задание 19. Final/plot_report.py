import csv
import numpy as np
import matplotlib.pyplot as plt

plt.rcParams["font.family"] = "DejaVu Sans"
plt.rcParams["axes.edgecolor"] = "#444444"
plt.rcParams["grid.alpha"] = 0.35

with open("results/benchmarks.csv", encoding="utf-8") as f:
    bench = list(csv.DictReader(f))

with open("results/stream_bw.csv", encoding="utf-8") as f:
    stream = list(csv.DictReader(f))


def get_row(group, version, n, threads):
    for r in bench:
        if (r["group"] == group and r["version"] == version
                and int(r["n"]) == n and int(r["threads"]) == threads):
            return r
    return None


# ==============================================================================
# Рисунок 1: Эволюция версий v0 -> v6 (N=1024 и N=1920)
# ==============================================================================
fig, axes = plt.subplots(1, 2, figsize=(13.5, 5.2), dpi=160)
labels = [
    "v0\nijk (1T)",
    "v1\nikj (1T)",
    "v2\nblock (1T)",
    "v3a\nAVX2\nnopack (1T)",
    "v3\nAVX2\npack (1T)",
    "v5*\ntuned\n(1T, откл.)",
    "v6\nAVX2+pack\n(1T)",
    "v6\nOpenMP\n(6T)",
]

for ax, n_val, evo_grp, sc_grp in [
    (axes[0], 1024, "evo_1024", "scale_1024"),
    (axes[1], 1920, "evo_1920", "scale_1920"),
]:
    entries = [
        get_row(evo_grp, "v0_ijk", n_val, 1),
        get_row(evo_grp, "v1_ikj", n_val, 1),
        get_row(evo_grp, "v2_blocked", n_val, 1),
        get_row(evo_grp, "v3a_avx2_nopack", n_val, 1),
        get_row(evo_grp, "v3_avx2_pack", n_val, 1),
        get_row(evo_grp, "v5_omp_tuned", n_val, 1),
        get_row(evo_grp, "v6_omp_private_packA", n_val, 1),
        get_row(sc_grp,  "v6_omp_private_packA", n_val, 6),
    ]
    vals = [float(e["gflops_med"]) for e in entries]
    base_t = float(entries[0]["median_s"])
    speedups = [base_t / float(e["median_s"]) for e in entries]

    colors = ["#7f7f7f", "#4c78a8", "#54a24b", "#f58518", "#0072b2", "#d62728", "#2ca02c", "#1b7837"]
    x = np.arange(len(labels))
    bars = ax.bar(x, vals, color=colors, width=0.68, edgecolor="#222222", linewidth=0.7)
    ax.set_yscale("log")
    ax.set_ylim(0.15, 700)
    ax.set_xticks(x)
    ax.set_xticklabels(labels, fontsize=8)
    ax.set_ylabel("Производительность, GFLOPS (лог. шкала)")
    ax.set_title(f"Эволюция SGEMM на N = {n_val} (медиана, WSL gcc 15.2)")
    ax.grid(axis="y", which="both", linestyle="--")

    for bar, v, sp in zip(bars, vals, speedups):
        txt = f"{v:.1f}\n({sp:.0f}x)" if sp >= 10 else f"{v:.2f}\n(1x)"
        ax.text(bar.get_x() + bar.get_width() / 2, v * 1.13, txt,
                ha="center", va="bottom", fontsize=7.5, fontweight="bold")

fig.tight_layout()
fig.savefig("results/fig1_evolution.png")
plt.close(fig)


# ==============================================================================
# Рисунок 2: Масштабирование OpenMP (1, 2, 4, 6, 12 потоков)
# ==============================================================================
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(13, 5.0), dpi=160)
threads_list = [1, 2, 4, 6, 12]
styles = [
    ("v4_omp_avx2",          "v4 (общий packA, 2 барьера/MC)", "#0072b2", "o-"),
    ("v5_omp_tuned",         "v5 (развёртка x4 + prefetch, откл.)", "#d62728", "s--"),
    ("v6_omp_private_packA", "v6 (приватный packA в L2, финал)", "#009e73", "D-"),
]

for ver, lbl, col, fmt in styles:
    gflops = [float(get_row("scale_1920", ver, 1920, t)["gflops_med"]) for t in threads_list]
    t1 = float(get_row("scale_1920", ver, 1920, 1)["median_s"])
    sp = [t1 / float(get_row("scale_1920", ver, 1920, t)["median_s"]) for t in threads_list]
    ax1.plot(threads_list, gflops, fmt, color=col, linewidth=2.0, markersize=6, label=lbl)
    ax2.plot(threads_list, sp, fmt, color=col, linewidth=2.0, markersize=6, label=lbl)

ax1.axvline(6, color="#666666", linestyle=":", linewidth=1.2)
ax1.text(6.2, 75, "6 физ. ядер\n(далее SMT)", fontsize=8.5, color="#444444")
ax1.set_xticks(threads_list)
ax1.set_xlabel("Число потоков OpenMP")
ax1.set_ylabel("Медиана, GFLOPS")
ax1.set_title("Масштабирование SGEMM (N = 1920)")
ax1.set_ylim(0, 290)
ax1.grid(True, linestyle="--")
ax1.legend(fontsize=8.5, loc="lower right")

ax2.plot([1, 2, 4, 6], [1, 2, 4, 6], ":", color="#888888", linewidth=1.3, label="Идеальное S(p) = p")
ax2.axvline(6, color="#666666", linestyle=":", linewidth=1.2)
ax2.set_xticks(threads_list)
ax2.set_xlabel("Число потоков OpenMP")
ax2.set_ylabel("Ускорение S(p) = T(1) / T(p)")
ax2.set_title("Ускорение к 1 потоку (N = 1920)")
ax2.set_ylim(0.5, 6.3)
ax2.grid(True, linestyle="--")
ax2.legend(fontsize=8.5, loc="upper left")

fig.tight_layout()
fig.savefig("results/fig2_scaling.png")
plt.close(fig)


# ==============================================================================
# Рисунок 3: Зависимость производительности от размера матрицы N
# ==============================================================================
fig, ax = plt.subplots(figsize=(10.5, 5.2), dpi=160)
ns = [64, 257, 512, 1000, 1023, 1024, 1025, 1920]
series = [
    ("v1_ikj",               1, "v1_ikj (1 поток)",              "#4c78a8", "o-"),
    ("v2_blocked",           1, "v2_blocked 64x64x64 (1 поток)", "#f58518", "s-"),
    ("v3_avx2_pack",         1, "v3_avx2_pack 6x16 (1 поток)",   "#0072b2", "^-"),
    ("v6_omp_private_packA", 6, "v6_omp_private_packA (6 пот.)", "#009e73", "D-"),
]

xpos = np.arange(len(ns))
for ver, th, lbl, col, fmt in series:
    ys = [float(get_row("sizes", ver, n, th)["gflops_med"]) for n in ns]
    ax.plot(xpos, ys, fmt, color=col, linewidth=2.1, markersize=6.5, label=lbl)

ax.set_xticks(xpos)
ax.set_xticklabels([str(n) for n in ns])
ax.set_xlabel("Размер матрицы N (включая некратные 257, 1023, 1025)")
ax.set_ylabel("Производительность, GFLOPS (медиана)")
ax.set_title("Производительность SGEMM в зависимости от размера матрицы N")
ax.set_ylim(0, 325)
ax.grid(True, linestyle="--")
ax.legend(fontsize=9, loc="center right")

fig.tight_layout()
fig.savefig("results/fig3_sizes.png")
plt.close(fig)


# ==============================================================================
# Рисунок 4: Модель Roofline (Ryzen 5 4600H, 1 ядро и 6 ядер)
# ==============================================================================
fig, ax = plt.subplots(figsize=(10.5, 5.6), dpi=160)

bw_app = max(float(r["BW_app_GBs"]) for r in stream)  # 18.05 ГБ/с (2T STREAM)
p_peak_1c_base  = 3.0 * 32.0   # 96 GFLOPS @ 3.0 ГГц (base)
p_peak_1c_boost = 4.0 * 32.0   # 128 GFLOPS @ 4.0 ГГц (boost)
p_peak_6c_base  = 6 * 3.0 * 32.0  # 576 GFLOPS @ 3.0 ГГц (all-core theoretical)

oi = np.logspace(-2, 3, 500)
roof_1c = np.minimum(p_peak_1c_base, oi * bw_app)
roof_6c = np.minimum(p_peak_6c_base, oi * bw_app)

ax.loglog(oi, roof_6c, color="#1b7837", linewidth=2.3,
          label=f"Roofline 6 ядер (пик {p_peak_6c_base:.0f} GFLOPS @ 3.0 ГГц, BW={bw_app:.1f} ГБ/с)")
ax.loglog(oi, roof_1c, color="#0072b2", linewidth=2.0, linestyle="--",
          label=f"Roofline 1 ядро (пик {p_peak_1c_base:.0f} GFLOPS @ 3.0 ГГц)")
ax.axhline(p_peak_1c_boost, color="#0072b2", linestyle=":", linewidth=1.1, alpha=0.7,
           label=f"Пик 1 ядра в Turbo ({p_peak_1c_boost:.0f} GFLOPS @ 4.0 ГГц)")

# Точки наших реализаций на N = 1920 (оценка эффективной интенсивности DRAM/кэша)
pts = [
    (0.06,  float(get_row("evo_1920", "v0_ijk", 1920, 1)["gflops_med"]),
     "v0_ijk (1T)\n0.75 GFLOPS", "#7f7f7f", (8, -14)),
    (0.50,  float(get_row("evo_1920", "v1_ikj", 1920, 1)["gflops_med"]),
     "v1_ikj (1T)\n9.56 GFLOPS", "#4c78a8", (8, -12)),
    (4.0,   float(get_row("evo_1920", "v2_blocked", 1920, 1)["gflops_med"]),
     "v2_blocked (1T)\n32.1 GFLOPS", "#f58518", (8, -12)),
    (45.0,  float(get_row("evo_1920", "v3_avx2_pack", 1920, 1)["gflops_med"]),
     "v3_avx2_pack (1T)\n82.7 GFLOPS", "#0072b2", (-10, -28)),
    (60.0,  float(get_row("scale_1920", "v6_omp_private_packA", 1920, 6)["gflops_med"]),
     "v6_omp_private_packA (6T)\n242.7 GFLOPS (N=1920)", "#009e73", (-15, 12)),
    (320.0, float(get_row("scale_1920", "v6_omp_private_packA", 1920, 12)["gflops_med"]),
     "Идеал. OI(1920)=320\n246.0 GFLOPS (12T)", "#1b7837", (-95, -28)),
]

for x_oi, y_gf, text, col, offset in pts:
    ax.scatter([x_oi], [y_gf], s=75, color=col, edgecolor="black", zorder=5)
    ax.annotate(text, (x_oi, y_gf), xytext=offset, textcoords="offset points",
                fontsize=8, fontweight="bold", color=col)

ax.set_xlim(0.02, 700)
ax.set_ylim(0.3, 900)
ax.set_xlabel("Арифметическая интенсивность, FLOP / байт (лог. шкала)")
ax.set_ylabel("Производительность, GFLOPS (лог. шкала)")
ax.set_title("Roofline-анализ SGEMM на AMD Ryzen 5 4600H (N = 1920)")
ax.grid(True, which="both", linestyle="--")
ax.legend(fontsize=8.5, loc="upper left")

fig.tight_layout()
fig.savefig("results/fig4_roofline.png")
plt.close(fig)

print("Графики успешно сохранены в results/fig1_evolution.png .. fig4_roofline.png")
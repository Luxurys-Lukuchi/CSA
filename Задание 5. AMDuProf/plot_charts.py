import numpy as np
import matplotlib.pyplot as plt
import matplotlib.ticker as ticker

plt.rcParams["font.family"] = "DejaVu Sans"
plt.rcParams["axes.edgecolor"] = "#CBD5E1"
plt.rcParams["axes.linewidth"] = 0.9


def plot_baseline_distribution(out_path: str = "baseline_distribution.png") -> None:
    # 10 запусков heat_v1_baseline.exe (--n 2048 --steps 200, ядро #2, пауза 1 с)
    baseline_raw = [
        51.1155, 50.3466, 51.0806, 49.1830, 49.5062,
        53.1140, 52.8086, 51.5764, 51.2813, 48.0074,
    ]
    runs = np.arange(1, len(baseline_raw) + 1)

    med = 51.0980
    mean = float(np.mean(baseline_raw))
    iqr_val = 2.4591
    cv_val = 3.13
    q1_val = 49.4254
    q3_val = 51.8845

    fig, ax = plt.subplots(figsize=(10.5, 5.2))
    fig.patch.set_facecolor("white")

    ax.axhspan(
        q1_val,
        q3_val,
        color="#E0F2FE",
        alpha=0.65,
        label=f"Межквартильный размах IQR ({q1_val:.2f}–{q3_val:.2f} с, IQR = {iqr_val:.4f} с)",
    )
    ax.axhline(
        med,
        color="#0369A1",
        linestyle="--",
        linewidth=1.9,
        label=f"Медиана = {med:.4f} с",
    )
    ax.axhline(
        mean,
        color="#64748B",
        linestyle=":",
        linewidth=1.4,
        label=f"Среднее = {mean:.4f} с",
    )
    ax.plot(
        runs,
        baseline_raw,
        color="#1D4ED8",
        marker="o",
        markersize=8,
        linewidth=2.0,
        markerfacecolor="#2563EB",
        markeredgecolor="white",
        markeredgewidth=1.3,
        zorder=4,
        label="Время отдельного запуска",
    )

    offsets = {
        1: (0, 10),
        2: (0, -16),
        3: (0, 10),
        4: (0, -16),
        5: (0, -16),
        6: (0, 10),
        7: (0, 10),
        8: (0, 10),
        9: (0, 10),
        10: (0, -16),
    }
    for r, val in zip(runs, baseline_raw):
        ox, oy = offsets[r]
        ax.annotate(
            f"{val:.2f}",
            (r, val),
            textcoords="offset points",
            xytext=(ox, oy),
            ha="center",
            fontsize=8.8,
            color="#0F172A",
            fontweight="bold",
        )

    stats_box = (
        f"N = 10 запусков (2048x200, ядро #2)\n"
        f"Min:    {min(baseline_raw):.4f} с\n"
        f"Median: {med:.4f} с\n"
        f"Max:    {max(baseline_raw):.4f} с\n"
        f"IQR:    {iqr_val:.4f} с\n"
        f"CV:     {cv_val:.2f} %"
    )
    ax.text(
        0.985,
        0.04,
        stats_box,
        transform=ax.transAxes,
        fontsize=8.6,
        verticalalignment="bottom",
        horizontalalignment="right",
        family="monospace",
        zorder=5,
        bbox=dict(boxstyle="round,pad=0.5", facecolor="#F8FAFC", edgecolor="#CBD5E1"),
    )

    ax.set_title(
        "Этап 1 (Baseline): распределение времени 10 запусков heat_v1_baseline.exe",
        fontsize=12.5,
        fontweight="bold",
        color="#0F172A",
        pad=12,
    )
    ax.set_xlabel(
        "Номер запуска (пауза 1 с между запусками, привязка к ядру CPU #2)",
        fontsize=10,
        color="#334155",
    )
    ax.set_ylabel("Время выполнения, с", fontsize=10, color="#334155")
    ax.set_xticks(runs)
    ax.set_ylim(46.0, 54.4)
    ax.grid(True, linestyle="--", alpha=0.4, color="#94A3B8")
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)
    ax.legend(
        loc="lower left",
        frameon=True,
        facecolor="white",
        edgecolor="#CBD5E1",
        fontsize=8.8,
    )

    plt.tight_layout()
    plt.savefig(out_path, dpi=200, facecolor="white")
    plt.close()


def plot_optimization_dynamics(out_path: str = "optimization_dynamics.png") -> None:
    versions = [
        "v1\nBaseline",
        "v2\nRow-major",
        "v3\nAlpha",
        "v4\nSwap",
        "v5\nPrecomp\n(Финал)",
        "v6\nTiling 32x32\n(Отклон.)",
    ]
    x = np.arange(len(versions))

    medians = [51.0980, 11.7825, 3.0675, 2.5870, 2.0867, 5.1281]
    speedups = [1.0, 4.34, 16.66, 19.75, 24.49, 9.96]
    ipc = [0.2343, 0.8477, 2.1441, 2.7203, 2.2193, 1.2173]
    inst_b = [13.527, 10.208, 6.674, 6.374, 4.457, 5.483]
    br_misp = [16.44, 21.27, 0.58, 0.59, 0.49, 0.59]
    l1_miss = [18.31, 3.22, 6.06, 4.49, 5.03, 6.08]
    l2_pti = [148.81, 4.64, 7.79, 5.35, 0.27, 5.63]
    l3_pti = [2.42, 0.09, 0.08, 0.05, 0.07, 2.48]
    dram_pti = [32.54, 1.19, 1.77, 0.0157, 0.0785, 0.3602]

    fig, axes = plt.subplots(2, 2, figsize=(14.5, 9.8))
    fig.patch.set_facecolor("white")

    bar_colors = ["#64748B", "#2563EB", "#0284C7", "#0D9488", "#15803D", "#DC2626"]

    # A. Медиана времени (логарифмическая шкала)
    ax = axes[0, 0]
    bars = ax.bar(x, medians, color=bar_colors, width=0.58, edgecolor="white", linewidth=1.2, zorder=3)
    ax.set_yscale("log")
    ax.set_ylim(1.0, 95)
    ax.yaxis.set_major_formatter(ticker.FuncFormatter(lambda y, _: f"{y:g} с"))
    ax.set_title("A. Медиана времени выполнения (лог. шкала)", fontsize=11.5, fontweight="bold", color="#0F172A", pad=10)
    ax.set_ylabel("Время, с", fontsize=9.8, color="#334155")
    ax.set_xticks(x)
    ax.set_xticklabels(versions, fontsize=8.8)
    ax.grid(True, axis="y", which="both", linestyle="--", alpha=0.35, color="#94A3B8")
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)

    for idx, (bar, val, sp) in enumerate(zip(bars, medians, speedups)):
        lbl = f"{val:.2f} с\n({sp:.1f}x)" if idx > 0 else f"{val:.2f} с\n(1.0x)"
        ax.text(
            bar.get_x() + bar.get_width() / 2,
            val * 1.12,
            lbl,
            ha="center",
            va="bottom",
            fontsize=8.5,
            fontweight="bold",
            color="#DC2626" if idx == 5 else ("#15803D" if idx == 4 else "#1E293B"),
        )

    # B. IPC и число выполненных инструкций
    ax = axes[0, 1]
    width = 0.36
    b1 = ax.bar(x - width / 2, ipc, width=width, color="#2563EB", label="IPC (инстр./такт)", zorder=3)
    ax.set_ylabel("IPC (инструкций за такт)", fontsize=9.8, color="#1D4ED8")
    ax.set_ylim(0, 3.3)
    ax.set_xticks(x)
    ax.set_xticklabels(versions, fontsize=8.8)
    ax.grid(True, axis="y", linestyle="--", alpha=0.35, color="#94A3B8")
    ax.spines["top"].set_visible(False)

    ax_r = ax.twinx()
    b2 = ax_r.bar(x + width / 2, inst_b, width=width, color="#F59E0B", alpha=0.85, label="RETIRED_INST (млрд)", zorder=3)
    ax_r.set_ylabel("Выполненные инструкции, млрд", fontsize=9.8, color="#B45309")
    ax_r.set_ylim(0, 16.5)
    ax_r.spines["top"].set_visible(False)

    for bar, val in zip(b1, ipc):
        ax.text(bar.get_x() + bar.get_width() / 2, val + 0.06, f"{val:.2f}", ha="center", va="bottom", fontsize=8, color="#1D4ED8", fontweight="bold")
    for bar, val in zip(b2, inst_b):
        ax_r.text(bar.get_x() + bar.get_width() / 2, val + 0.3, f"{val:.1f}", ha="center", va="bottom", fontsize=8, color="#B45309", fontweight="bold")

    ax.set_title("B. Эффективность конвейера (IPC) и объём инструкций", fontsize=11.5, fontweight="bold", color="#0F172A", pad=10)
    lines1, labels1 = ax.get_legend_handles_labels()
    lines2, labels2 = ax_r.get_legend_handles_labels()
    ax.legend(lines1 + lines2, labels1 + labels2, loc="upper right", fontsize=8.5, frameon=True, facecolor="white")

    # C. Промахи ветвлений и кэша L1D
    ax = axes[1, 0]
    w = 0.36
    c1 = ax.bar(x - w / 2, br_misp, width=w, color="#E11D48", label="%RETIRED_BR_INST_MISP (ветвления)", zorder=3)
    c2 = ax.bar(x + w / 2, l1_miss, width=w, color="#7C3AED", label="%L1_DC_MISSES (промахи L1D)", zorder=3)
    ax.set_title("C. Промахи предсказателя ветвлений и кэша L1D", fontsize=11.5, fontweight="bold", color="#0F172A", pad=10)
    ax.set_ylabel("Доля промахов, %", fontsize=9.8, color="#334155")
    ax.set_ylim(0, 26)
    ax.set_xticks(x)
    ax.set_xticklabels(versions, fontsize=8.8)
    ax.grid(True, axis="y", linestyle="--", alpha=0.35, color="#94A3B8")
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)

    for bar, val in zip(c1, br_misp):
        ax.text(bar.get_x() + bar.get_width() / 2, val + 0.4, f"{val:.1f}%", ha="center", va="bottom", fontsize=7.8, color="#BE123C", fontweight="bold")
    for bar, val in zip(c2, l1_miss):
        ax.text(bar.get_x() + bar.get_width() / 2, val + 0.4, f"{val:.1f}%", ha="center", va="bottom", fontsize=7.8, color="#6D28D9", fontweight="bold")
    ax.legend(loc="upper right", fontsize=8.5, frameon=True, facecolor="white")

    # D. Подгрузки в L1D по уровням памяти (PTI, логарифмическая шкала)
    ax = axes[1, 1]
    w3 = 0.25
    d1 = ax.bar(x - w3, l2_pti, width=w3, color="#0EA5E9", label="Из L2 (LOCAL_L2 PTI)", zorder=3)
    ax.bar(x, l3_pti, width=w3, color="#8B5CF6", label="Из L3 (LOCAL_CACHE PTI)", zorder=3)
    d3 = ax.bar(x + w3, dram_pti, width=w3, color="#EA580C", label="Из ОЗУ (LOCAL_DRAM PTI)", zorder=3)
    ax.set_yscale("log")
    ax.set_ylim(0.01, 450)
    ax.set_title("D. Подгрузки в L1D по уровням иерархии памяти (PTI, лог.)", fontsize=11.5, fontweight="bold", color="#0F172A", pad=10)
    ax.set_ylabel("Событий на 1000 инструкций (PTI)", fontsize=9.8, color="#334155")
    ax.set_xticks(x)
    ax.set_xticklabels(versions, fontsize=8.8)
    ax.grid(True, axis="y", which="both", linestyle="--", alpha=0.35, color="#94A3B8")
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)

    for bar, val in zip(d1, l2_pti):
        ax.text(bar.get_x() + bar.get_width() / 2, val * 1.18, f"{val:.2f}" if val < 1 else f"{val:.1f}", ha="center", va="bottom", fontsize=6.8, color="#0369A1", rotation=90)
    for bar, val in zip(d3, dram_pti):
        lbl = f"{val:.3f}" if val < 0.1 else f"{val:.2f}"
        ax.text(bar.get_x() + bar.get_width() / 2, val * 1.18, lbl, ha="center", va="bottom", fontsize=6.8, color="#C2410C", rotation=90)

    ax.legend(loc="upper right", fontsize=8.5, frameon=True, facecolor="white")

    fig.suptitle(
        "Динамика производительности и аппаратных счётчиков AMD uProf по версиям heat.c (v1–v6)",
        fontsize=14,
        fontweight="bold",
        color="#0F172A",
        y=0.98,
    )
    plt.tight_layout(rect=[0, 0, 1, 0.95])
    plt.savefig(out_path, dpi=200, facecolor="white")
    plt.close()


if __name__ == "__main__":
    plot_baseline_distribution()
    plot_optimization_dynamics()
    print("Готово: созданы baseline_distribution.png и optimization_dynamics.png")
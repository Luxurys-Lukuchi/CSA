import matplotlib.pyplot as plt

tools = ["Обычная\n(-O2)", "ASan\n(-O2)", "UBSan\n(-O2)", "Valgrind\nMemcheck"]
medians = [49.55, 81.26, 93.31, 435.59]
ratios = [m / medians[0] for m in medians]
colors = ["#5cb85c", "#f0ad4e", "#428bca", "#d9534f"]

fig, ax = plt.subplots(figsize=(8.2, 4.5), dpi=150)
bars = ax.bar(tools, medians, color=colors, width=0.55, edgecolor="#222", linewidth=0.8)
for bar, val, r in zip(bars, medians, ratios):
    ax.text(bar.get_x() + bar.get_width() / 2, val + 10, f"{val:.2f} мс\n({r:.2f}x)",
            ha="center", va="bottom", fontsize=9, fontweight="bold")

ax.set_title("Цена инструментов анализа (сумма массива N = 10^8 int32, медиана из 5 прогонов)")
ax.set_xlabel("Инструмент (GCC 15.2 / Valgrind 3.26, Ryzen 5 4600H)")
ax.set_ylabel("Медианное время выполнения, мс")
ax.set_ylim(0, 505)
ax.grid(axis="y", linestyle="--", alpha=0.45)

plt.tight_layout()
plt.savefig("overhead_comparison.png", dpi=150)
print("Saved overhead_comparison.png")

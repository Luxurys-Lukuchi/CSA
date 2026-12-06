import matplotlib.pyplot as plt

flags = ["-O0", "-O1", "-O2", "-O3", "-O3\n-march=native"]
medians = [2.5178, 0.8683, 0.9522, 0.9728, 0.7112]
mins = [1.9553, 0.7766, 0.8073, 0.8386, 0.6852]
text_sizes = [2682, 2407, 2596, 3172, 3256]
colors = ["#d9534f", "#5bc0de", "#428bca", "#f0ad4e", "#5cb85c"]

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.5, 4.6), dpi=150)

bars = ax1.bar(flags, medians, color=colors, width=0.58, edgecolor="#222", linewidth=0.8, label="Медиана (5 прогонов)")
ax1.scatter(flags, mins, color="#111", zorder=5, s=36, label="Минимум")
for bar, val in zip(bars, medians):
    ax1.text(bar.get_x() + bar.get_width() / 2, val + 0.06, f"{val:.3f}",
             ha="center", va="bottom", fontsize=9, fontweight="bold")
ax1.set_title("Время сложения массивов (N = 1 000 000, int32)")
ax1.set_xlabel("Флаги компиляции GCC 15.2")
ax1.set_ylabel("Время на элемент, нс/эл")
ax1.set_ylim(0, 2.95)
ax1.grid(axis="y", linestyle="--", alpha=0.45)
ax1.legend(loc="upper right", fontsize=8.5)

bars2 = ax2.bar(flags, text_sizes, color=colors, width=0.58, edgecolor="#222", linewidth=0.8)
for bar, val in zip(bars2, text_sizes):
    ax2.text(bar.get_x() + bar.get_width() / 2, val + 55, f"{val} Б",
             ha="center", va="bottom", fontsize=9, fontweight="bold")
ax2.set_title("Размер секции кода (.text)")
ax2.set_xlabel("Флаги компиляции GCC 15.2")
ax2.set_ylabel("Размер секции .text, байты")
ax2.set_ylim(0, 3750)
ax2.grid(axis="y", linestyle="--", alpha=0.45)

plt.tight_layout()
plt.savefig("flags_perf.png", dpi=150)
print("Saved flags_perf.png")

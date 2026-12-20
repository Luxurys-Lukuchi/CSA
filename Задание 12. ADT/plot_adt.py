import csv
import matplotlib.pyplot as plt

# 1. vec_list.png
rows = list(csv.DictReader(open("vec_list.csv", encoding="ascii")))
sum_rows = [r for r in rows if r["bench"] == "sum"]
pf_vec   = [r for r in rows if r["bench"] == "push_front" and r["structure"] == "vec"]
pf_list  = [r for r in rows if r["bench"] == "push_front" and r["structure"] == "list" and int(r["n"]) <= 100000]

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(11.8, 4.7), dpi=150)

# Левый график: сумма 10^6 элементов
labels_s = ["vec\n(массив, 4 МБ)", "list\n(последовательно)", "list\n(фрагментирован)"]
vals_s   = [float(r["time_ms"]) for r in sum_rows]
cols_s   = ["#0072b2", "#e69f00", "#d55e00"]
bars = ax1.bar(labels_s, vals_s, color=cols_s, width=0.55)
for bar, v in zip(bars, vals_s):
    ax1.text(bar.get_x() + bar.get_width()/2, v + max(vals_s)*0.025, f"{v:.2f} мс", ha="center", va="bottom", fontsize=9)
ax1.set_ylim(0, max(vals_s) * 1.18)
ax1.set_ylabel("Время суммирования, мс")
ax1.set_title("Сумма 10^6 элементов (меньше — лучше)")
ax1.grid(True, axis="y", alpha=0.3)

# Правый график: вставка в начало (push_front)
ns_v = [int(r["n"]) / 1000.0 for r in pf_vec]
ts_v = [float(r["time_ms"]) for r in pf_vec]
ns_l = [int(r["n"]) / 1000.0 for r in pf_list]
ts_l = [float(r["time_ms"]) for r in pf_list]

ax2.plot(ns_v, ts_v, "o-", lw=2, ms=6, color="#d55e00", label="vec_push_front — O(N^2)")
ax2.plot(ns_l, ts_l, "s-", lw=2, ms=6, color="#009e73", label="list_push_front — O(N)")
ax2.set_yscale("log")
ax2.set_xlabel("Число вставок N, тысяч")
ax2.set_ylabel("Время, мс (лог. шкала)")
ax2.set_title("Вставка в начало: массив vs список")
ax2.grid(True, which="both", alpha=0.3)
ax2.legend(frameon=False, loc="upper left")

fig.suptitle("Задание 12: Сравнение динамического массива и связного списка (Ryzen 5 4600H, GCC 16.2.0 -O3)")
plt.tight_layout()
plt.savefig("vec_list.png")
print("Saved vec_list.png")

# 2. hmap_bench.png
hrows = list(csv.DictReader(open("hmap_bench.csv", encoding="ascii")))
fixed = [r for r in hrows if r["mode"].startswith("fixed_")]
auto  = [r for r in hrows if r["mode"] == "auto_0.7"][0]

buckets = [int(r["nbuckets_final"]) for r in fixed]
alphas  = [float(r["load_factor"]) for r in fixed]
t_put   = [float(r["put_ms"]) for r in fixed]
t_hit   = [float(r["get_hit_ms"]) for r in fixed]
t_miss  = [float(r["get_miss_ms"]) for r in fixed]
colls   = [int(r["collisions"]) / 1000.0 for r in fixed]
maxch   = [int(r["max_chain"]) for r in fixed]

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(12.0, 4.8), dpi=150)

ax1.plot(buckets, t_put,  "o-", lw=2, ms=6, color="#0072b2", label="put (вставка 100k)")
ax1.plot(buckets, t_hit,  "s-", lw=2, ms=6, color="#009e73", label="get hit (поиск 100k)")
ax1.plot(buckets, t_miss, "^-", lw=2, ms=6, color="#d55e00", label="get miss (100k)")
ax1.axhline(float(auto["put_ms"]), color="#0072b2", ls=":", lw=1.3, alpha=0.8,
            label=f"auto rehash 0.7: put={float(auto['put_ms']):.1f} мс")
ax1.set_xscale("log", base=2)
ax1.set_xticks([16384, 32768, 65536, 131072, 262144, 524288])
ax1.set_xticklabels(["16K\n(6.1)", "32K\n(3.1)", "64K\n(1.5)", "128K\n(0.76)", "256K\n(0.38)", "512K\n(0.19)"])
ax1.set_xlabel("Число бакетов nbuckets (в скобках — load factor α)")
ax1.set_ylabel("Время, мс")
ax1.set_title("Время операций на 100 000 ключей")
ax1.grid(True, which="both", alpha=0.3)
ax1.legend(frameon=False, fontsize=8.5)

ax2.bar([str(b // 1024) + "K" if b % 1024 == 0 else "111K" for b in buckets],
        colls, color="#cc79a7", alpha=0.85, label="Коллизии (тысяч)")
for idx, (c, mc) in enumerate(zip(colls, maxch)):
    ax2.text(idx, c + max(colls)*0.02, f"{c:.1f}K\n(max={mc})", ha="center", va="bottom", fontsize=7.8)
ax2.set_ylim(0, max(colls) * 1.22)
ax2.set_xlabel("Число бакетов nbuckets")
ax2.set_ylabel("Число коллизий, тысяч (из 100K ключей)")
ax2.set_title("Коллизии и максимальная длина цепочки")
ax2.grid(True, axis="y", alpha=0.3)

fig.suptitle("Задание 12: Хеш-таблица с цепочками на 100 000 ключей (Ryzen 5 4600H, GCC 16.2.0 -O3)")
plt.tight_layout()
plt.savefig("hmap_bench.png")
print("Saved hmap_bench.png")

import csv
import matplotlib.pyplot as plt

rows = list(csv.DictReader(open("data/part_a.csv", encoding="ascii")))
rnd = [r for r in rows if r["order"] == "random"]
srt = [r for r in rows if r["order"] == "sorted"]

P = [int(r["P"]) for r in rnd]

plt.figure(figsize=(8.5, 5.2), dpi=150)
plt.plot(P, [float(r["branchy_ns"]) for r in rnd], "o-", lw=2, label="branchy (random)", color="#d55e00")
plt.plot(P, [float(r["branchy_ns"]) for r in srt], "s-", lw=2, label="branchy (sorted)", color="#009e73")
plt.plot(P, [float(r["cmov_ns"]) for r in rnd], "^--", lw=1.8, label="cmov (?:, random)", color="#0072b2")
plt.plot(P, [float(r["arith_ns"]) for r in rnd], "v--", lw=1.8, label="arith (0/1*, random)", color="#cc79a7")
plt.plot(P, [float(r["all_ns"]) for r in rnd], "k:", lw=1.5, label="sum_all (baseline)")

plt.xlabel("Порог P (элементы в диапазоне 0..99)")
plt.ylabel("Время, нс / элемент")
plt.title("Часть A: Сумма a[i] < P (N = 10^6, Ryzen 5 4600H, GCC 16.2.0)")
plt.xlim(0, 100)
plt.ylim(0, max(float(r["branchy_ns"]) for r in rnd) * 1.1)
plt.grid(True, alpha=0.35)
plt.legend(frameon=False)
plt.tight_layout()
plt.savefig("plots/branch-time.png")
print("Saved plots/branch-time.png")

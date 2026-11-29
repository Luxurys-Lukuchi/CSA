import argparse
import ctypes
import os
import statistics
import subprocess
import sys
import time

parser = argparse.ArgumentParser()
parser.add_argument("--exe", default="./heat.exe" if sys.platform == "win32" else "./heat")
parser.add_argument("--runs", type=int, default=10)
parser.add_argument("--core", type=int, default=2)
parser.add_argument("--pause", type=float, default=1.0)
args = parser.parse_args()

if sys.platform == "win32":
    k32 = ctypes.windll.kernel32
    k32.GetCurrentProcess.restype = ctypes.c_void_p
    k32.SetProcessAffinityMask.argtypes = [ctypes.c_void_p, ctypes.c_size_t]
    k32.SetProcessAffinityMask.restype = ctypes.c_int
    if not k32.SetProcessAffinityMask(k32.GetCurrentProcess(), 1 << args.core):
        raise SystemExit(f"Не удалось привязать процесс к ядру {args.core}")
else:
    os.sched_setaffinity(0, {args.core})

times = []
for r in range(1, args.runs + 1):
    t0 = time.perf_counter()
    subprocess.run(
        [args.exe, "--n", "2048", "--steps", "200", "--out", "build/bench_out.txt"],
        check=True,
    )
    dt = time.perf_counter() - t0
    times.append(dt)
    print(f"Run {r:2d}: {dt:.4f} s", flush=True)
    if r < args.runs:
        time.sleep(args.pause)

med = statistics.median(times)
mean = statistics.mean(times)
stdev = statistics.stdev(times) if len(times) > 1 else 0.0
q1, _, q3 = statistics.quantiles(times, n=4) if len(times) >= 4 else (min(times), med, max(times))
iqr = q3 - q1
cv = (stdev / mean) * 100.0 if mean else 0.0

print("\n--- Summary ---")
print(f"Raw:    {[round(x, 4) for x in times]}")
print(f"Min:    {min(times):.4f} s")
print(f"Median: {med:.4f} s")
print(f"Max:    {max(times):.4f} s")
print(f"IQR:    {iqr:.4f} s")
print(f"CV:     {cv:.2f} %")

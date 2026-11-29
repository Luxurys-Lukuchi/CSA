import argparse
import ctypes
import os
import statistics
import subprocess
import sys
import time

parser = argparse.ArgumentParser()
parser.add_argument("--a", required=True)
parser.add_argument("--b", required=True)
parser.add_argument("--pairs", type=int, default=5)
parser.add_argument("--core", type=int, default=2)
parser.add_argument("--pause", type=float, default=1.0)
args = parser.parse_args()

if sys.platform == "win32":
    k32 = ctypes.windll.kernel32
    k32.GetCurrentProcess.restype = ctypes.c_void_p
    k32.SetProcessAffinityMask.argtypes = [ctypes.c_void_p, ctypes.c_size_t]
    k32.SetProcessAffinityMask.restype = ctypes.c_int
    if not k32.SetProcessAffinityMask(k32.GetCurrentProcess(), 1 << args.core):
        raise SystemExit(f"Не удалось привязать к ядру {args.core}")
else:
    os.sched_setaffinity(0, {args.core})

def run_once(exe):
    t0 = time.perf_counter()
    subprocess.run([exe, "--n", "2048", "--steps", "200", "--out", "build/ab_out.txt"], check=True)
    return time.perf_counter() - t0

def stats(label, data):
    med = statistics.median(data)
    mean = statistics.mean(data)
    sd = statistics.stdev(data) if len(data) > 1 else 0.0
    q1, _, q3 = statistics.quantiles(data, n=4) if len(data) >= 4 else (min(data), med, max(data))
    print(f"{label}: median={med:.4f}s | min={min(data):.4f}s | max={max(data):.4f}s | IQR={q3-q1:.4f}s | CV={(sd/mean)*100:.2f}%")
    print(f"  raw={[round(x, 4) for x in data]}")
    return med

a_times, b_times = [], []
for p in range(1, args.pairs + 1):
    order = [("A", args.a, a_times), ("B", args.b, b_times)] if p % 2 == 1 else [("B", args.b, b_times), ("A", args.a, a_times)]
    for tag, exe, bucket in order:
        dt = run_once(exe)
        bucket.append(dt)
        print(f"Pair {p} [{tag}] {exe}: {dt:.4f} s", flush=True)
        time.sleep(args.pause)

print("\n--- A/B Summary ---")
med_a = stats(f"A ({args.a})", a_times)
med_b = stats(f"B ({args.b})", b_times)
print(f"Speedup A -> B: {med_a / med_b:.2f}x")

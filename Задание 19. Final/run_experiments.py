import csv
import os
import re
import subprocess
import sys
import time
import numpy as np

os.makedirs("results", exist_ok=True)
os.makedirs("data", exist_ok=True)


def parse_kv(line: str) -> dict[str, str]:
    out = {}
    for tok in line.strip().split():
        if "=" in tok:
            k, v = tok.split("=", 1)
            out[k] = v
    return out


def run_wsl_bench(binary: str, n: int, threads: int, warmup: int, runs: int,
                  group: str) -> dict:
    cmd = [
        "wsl", "env",
        f"OMP_NUM_THREADS={threads}",
        "OMP_PROC_BIND=close",
        "OMP_PLACES=cores",
        binary, "--bench", str(n), str(warmup), str(runs), "12345"
    ]
    proc = subprocess.run(cmd, capture_output=True, text=True, check=True)
    lines = [ln.strip() for ln in proc.stdout.splitlines() if ln.strip()]
    kv = parse_kv(lines[0])
    raw = lines[1].split("=", 1)[1] if len(lines) > 1 and lines[1].startswith("raw_s=") else ""
    row = {
        "group": group,
        "version": kv["version"],
        "n": int(kv["n"]),
        "threads": int(kv["threads"]),
        "warmup": int(kv["warmup"]),
        "runs": int(kv["runs"]),
        "median_s": float(kv["median_s"]),
        "min_s": float(kv["min_s"]),
        "max_s": float(kv["max_s"]),
        "iqr_s": float(kv["iqr_s"]),
        "cv_pct": float(kv["cv_pct"]),
        "gflops_med": float(kv["gflops_med"]),
        "gflops_max": float(kv["gflops_max"]),
        "checksum": kv["checksum"],
        "raw_s": raw,
    }
    print(f"[{group:10s}] {row['version']:20s} N={row['n']:<4d} T={row['threads']:<2d} "
          f"med={row['median_s']:.6f}s  GFLOPS={row['gflops_med']:7.2f} (max {row['gflops_max']:6.2f})  CV={row['cv_pct']:5.2f}%")
    sys.stdout.flush()
    return row


def run_correctness_table() -> list[dict]:
    print("\n=== 1. Проверка корректности финальной ./run.sh (v6, 6 потоков) ===")
    rng = np.random.default_rng(12345)
    tests = []

    n_sp = 67
    Z = np.zeros((n_sp, n_sp), dtype="<f4")
    I = np.eye(n_sp, dtype="<f4")
    R = rng.uniform(-5.0, 5.0, size=(n_sp, n_sp)).astype("<f4")
    NegA = rng.uniform(-10.0, -1.0, size=(n_sp, n_sp)).astype("<f4")
    NegB = rng.uniform(-10.0, -1.0, size=(n_sp, n_sp)).astype("<f4")
    tests.extend([
        ("zero_Ax0", R, Z),
        ("zero_0xB", Z, R),
        ("ident_AxI", R, I),
        ("ident_IxB", I, R),
        ("negative", NegA, NegB),
    ])
    for n in [1, 7, 64, 257, 1000, 1023, 1025, 1920]:
        A = rng.uniform(-1.0, 1.0, size=(n, n)).astype("<f4")
        B = rng.uniform(-1.0, 1.0, size=(n, n)).astype("<f4")
        tests.append((f"rand_{n}", A, B))

    rows = []
    for name, A, B in tests:
        n = A.shape[0]
        A.tofile("data/A.bin")
        B.tofile("data/B.bin")
        np.full(n * n + 13, np.nan, dtype="<f4").tofile("data/C.bin")

        t0 = time.perf_counter()
        proc = subprocess.run(
            ["wsl", "env", "OMP_NUM_THREADS=6", "OMP_PROC_BIND=close", "OMP_PLACES=cores",
             "bash", "./run.sh", str(n), "data/A.bin", "data/B.bin", "data/C.bin"],
            capture_output=True, text=True
        )
        wall = time.perf_counter() - t0
        assert proc.returncode == 0, f"run.sh failed on {name}: {proc.stderr}"

        C = np.fromfile("data/C.bin", dtype="<f4").reshape(n, n)
        finite = bool(np.all(np.isfinite(C)))
        C_ref = A.astype(np.float64) @ B.astype(np.float64)
        diff_norm = float(np.linalg.norm(C.astype(np.float64) - C_ref, ord="fro"))
        ref_norm = float(np.linalg.norm(C_ref, ord="fro"))
        rel_fro = diff_norm if ref_norm == 0.0 else diff_norm / ref_norm
        max_abs = float(np.max(np.abs(C.astype(np.float64) - C_ref)))
        ok = finite and ((rel_fro <= 1e-4) if ref_norm > 0.0 else (diff_norm == 0.0))

        row = {
            "case": name,
            "n": n,
            "rel_fro": f"{rel_fro:.3e}",
            "max_abs": f"{max_abs:.3e}",
            "finite": finite,
            "wall_s": f"{wall:.4f}",
            "status": "PASS" if ok else "FAIL",
        }
        rows.append(row)
        print(f"{row['status']} [{name:10s}] N={n:<4d} rel_fro={row['rel_fro']} max_abs={row['max_abs']} wall={wall:.4f}s")
        sys.stdout.flush()

    with open("results/correctness.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=["case", "n", "rel_fro", "max_abs", "finite", "wall_s", "status"])
        w.writeheader()
        w.writerows(rows)
    return rows


def main():
    run_correctness_table()
    rows = []

    print("\n=== 2. Эволюция версий на N=1024 (1 поток) ===")
    rows.append(run_wsl_bench("./build/sgemm_v0",  1024, 1, 1, 3, "evo_1024"))
    for b in ["./build/sgemm_v1", "./build/sgemm_v2", "./build/sgemm_v3a",
              "./build/sgemm_v3", "./build/sgemm_v4", "./build/sgemm_v5", "./build/sgemm_v6"]:
        rows.append(run_wsl_bench(b, 1024, 1, 2, 7, "evo_1024"))

    print("\n=== 3. Эволюция версий на N=1920 (1 поток) ===")
    rows.append(run_wsl_bench("./build/sgemm_v0",  1920, 1, 0, 1, "evo_1920"))
    for b in ["./build/sgemm_v1", "./build/sgemm_v2", "./build/sgemm_v3a",
              "./build/sgemm_v3", "./build/sgemm_v4", "./build/sgemm_v5", "./build/sgemm_v6"]:
        rows.append(run_wsl_bench(b, 1920, 1, 2, 7, "evo_1920"))

    print("\n=== 4. Масштабирование по потокам (N=1024 и N=1920) ===")
    for n in [1024, 1920]:
        for b in ["./build/sgemm_v4", "./build/sgemm_v5", "./build/sgemm_v6"]:
            for t in [1, 2, 4, 6, 12]:
                rows.append(run_wsl_bench(b, n, t, 2, 7, f"scale_{n}"))

    print("\n=== 5. Зависимость от размера N (v1 1T, v2 1T, v3 1T, v6 6T) ===")
    for n in [64, 257, 512, 1000, 1023, 1024, 1025, 1920]:
        r_cnt = 9 if n <= 512 else 7
        rows.append(run_wsl_bench("./build/sgemm_v1", n, 1, 2, r_cnt, "sizes"))
        rows.append(run_wsl_bench("./build/sgemm_v2", n, 1, 2, r_cnt, "sizes"))
        rows.append(run_wsl_bench("./build/sgemm_v3", n, 1, 2, r_cnt, "sizes"))
        rows.append(run_wsl_bench("./build/sgemm_v6", n, 6, 2, r_cnt, "sizes"))

    fieldnames = [
        "group", "version", "n", "threads", "warmup", "runs",
        "median_s", "min_s", "max_s", "iqr_s", "cv_pct",
        "gflops_med", "gflops_max", "checksum", "raw_s"
    ]
    with open("results/benchmarks.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=fieldnames)
        w.writeheader()
        w.writerows(rows)

    print("\n=== 6. Полоса памяти STREAM Triad ===")
    bw_rows = []
    for t in [1, 2, 4, 6]:
        proc = subprocess.run(
            ["wsl", "env", f"OMP_NUM_THREADS={t}", "OMP_PROC_BIND=close", "OMP_PLACES=cores",
             "./build/bw_bench"],
            capture_output=True, text=True, check=True
        )
        line = proc.stdout.strip()
        print(line)
        kv = parse_kv(line)
        bw_rows.append(kv)

    with open("results/stream_bw.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(bw_rows[0].keys()))
        w.writeheader()
        w.writerows(bw_rows)

    print("\nСохранены файлы: results/correctness.csv, results/benchmarks.csv, results/stream_bw.csv")


if __name__ == "__main__":
    main()
import argparse
import hashlib
import os
import shlex
import subprocess
import sys
import time
import numpy as np


def sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def run_case(cmd_prefix: list[str], name: str, A: np.ndarray, B: np.ndarray,
             data_dir: str, tol: float = 1e-4) -> bool:
    n = A.shape[0]
    a_path = os.path.join(data_dir, "A.bin")
    b_path = os.path.join(data_dir, "B.bin")
    c_path = os.path.join(data_dir, "C.bin")

    A.astype("<f4", copy=False).tofile(a_path)
    B.astype("<f4", copy=False).tofile(b_path)

    # Предварительно записываем мусор и NaN в C.bin для проверки перезаписи
    garbage = np.full(n * n + 17, np.nan, dtype="<f4")
    garbage.tofile(c_path)

    hash_a_before = sha256_file(a_path)
    hash_b_before = sha256_file(b_path)

    cmd = cmd_prefix + [str(n), "data/A.bin", "data/B.bin", "data/C.bin"]
    t0 = time.perf_counter()
    proc = subprocess.run(cmd, capture_output=True, text=True)
    dt = time.perf_counter() - t0

    if proc.returncode != 0:
        print(f"FAIL [{name:14s}] N={n:<4d} exit={proc.returncode} stderr={proc.stderr.strip()}")
        return False

    if sha256_file(a_path) != hash_a_before or sha256_file(b_path) != hash_b_before:
        print(f"FAIL [{name:14s}] N={n:<4d} input files A.bin or B.bin were modified!")
        return False

    expected_bytes = n * n * 4
    actual_bytes = os.path.getsize(c_path)
    if actual_bytes != expected_bytes:
        print(f"FAIL [{name:14s}] N={n:<4d} C.bin size={actual_bytes}, expected={expected_bytes}")
        return False

    C = np.fromfile(c_path, dtype="<f4").reshape(n, n)
    if not np.all(np.isfinite(C)):
        print(f"FAIL [{name:14s}] N={n:<4d} C contains NaN or Inf!")
        return False

    C_ref = A.astype(np.float64) @ B.astype(np.float64)
    diff_norm = float(np.linalg.norm(C.astype(np.float64) - C_ref, ord="fro"))
    ref_norm = float(np.linalg.norm(C_ref, ord="fro"))
    rel_err = diff_norm if ref_norm == 0.0 else diff_norm / ref_norm
    max_abs = float(np.max(np.abs(C.astype(np.float64) - C_ref)))

    ok = (rel_err <= tol) if ref_norm > 0.0 else (diff_norm == 0.0)
    status = "PASS" if ok else "FAIL"
    print(f"{status} [{name:14s}] N={n:<4d} rel_fro={rel_err:.3e} max_abs={max_abs:.3e} wall={dt:.4f}s")
    return ok


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--cmd", default="build/sgemm_v0.exe",
                        help="Команда запуска, напр. 'build/sgemm_v0.exe' или 'wsl bash ./run.sh'")
    parser.add_argument("--sizes", default="1,7,64,257,1000,1023,1025,1920",
                        help="Список размеров N через запятую")
    parser.add_argument("--seed", type=int, default=12345)
    parser.add_argument("--no-special", action="store_true")
    args = parser.parse_args()

    cmd_prefix = shlex.split(args.cmd)
    os.makedirs("data", exist_ok=True)
    rng = np.random.default_rng(args.seed)
    all_ok = True

    if not args.no_special:
        n_sp = 67
        Z = np.zeros((n_sp, n_sp), dtype="<f4")
        I = np.eye(n_sp, dtype="<f4")
        R = rng.uniform(-5.0, 5.0, size=(n_sp, n_sp)).astype("<f4")
        NegA = rng.uniform(-10.0, -1.0, size=(n_sp, n_sp)).astype("<f4")
        NegB = rng.uniform(-10.0, -1.0, size=(n_sp, n_sp)).astype("<f4")

        all_ok &= run_case(cmd_prefix, "zero_Ax0", R, Z, "data")
        all_ok &= run_case(cmd_prefix, "zero_0xB", Z, R, "data")
        all_ok &= run_case(cmd_prefix, "ident_AxI", R, I, "data")
        all_ok &= run_case(cmd_prefix, "ident_IxB", I, R, "data")
        all_ok &= run_case(cmd_prefix, "negative", NegA, NegB, "data")

    sizes = [int(s.strip()) for s in args.sizes.split(",") if s.strip()]
    for n in sizes:
        A = rng.uniform(-1.0, 1.0, size=(n, n)).astype("<f4")
        B = rng.uniform(-1.0, 1.0, size=(n, n)).astype("<f4")
        all_ok &= run_case(cmd_prefix, f"rand_{n}", A, B, "data")

    print("\nSUMMARY:", "ALL PASSED" if all_ok else "SOME FAILED")
    return 0 if all_ok else 1


if __name__ == "__main__":
    sys.exit(main())
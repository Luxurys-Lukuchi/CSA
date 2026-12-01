import glob, sys

pattern = sys.argv[1] if len(sys.argv) > 1 else "data/uprof_part_a_*.csv"
for path in sorted(glob.glob(pattern)):
    print(f"\n=== {path} ===")
    lines = open(path, encoding="utf-8", errors="ignore").read().splitlines()
    for i, line in enumerate(lines):
        if "HOTTEST FUNCTIONS" in line or "HOTTEST MODULES" in line:
            for row in lines[i:i+8]:
                if row.strip():
                    print(row)
            break

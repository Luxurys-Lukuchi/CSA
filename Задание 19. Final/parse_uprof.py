import glob
import os

files = sorted(glob.glob("results/uprof/*_report.csv"))
if not files:
    print("CSV-отчёты uProf не найдены.")
else:
    for path in files:
        name = os.path.basename(path).replace("_report.csv", "")
        print(f"\n==================== {name} ====================")
        with open(path, encoding="utf-8", errors="ignore") as f:
            lines = [ln.rstrip("\r\n") for ln in f]
        mode = None
        shown = 0
        for ln in lines:
            s = ln.strip()
            if not s:
                continue
            if "PROCESS SUMMARY" in s or "HOTTEST FUNCTIONS" in s:
                mode = s
                shown = 0
                print(f"\n[{mode}]")
                continue
            if "PROFILE SUMMARY" in s or "MODULE SUMMARY" in s or "THREAD SUMMARY" in s:
                mode = None
                continue
            if mode and shown < 10:
                print(s[:220])
                shown += 1
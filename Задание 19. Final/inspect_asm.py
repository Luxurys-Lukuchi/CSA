import re

with open("build/v6.s", encoding="utf-8", errors="ignore") as f:
    lines = [ln.rstrip("\r\n") for ln in f]

# Ищем горячий цикл с максимальным числом vfmadd
blocks = []
cur_label = None
cur_lines = []
for ln in lines:
    m = re.match(r"^(\.L\d+):", ln)
    if m:
        if cur_label:
            blocks.append((cur_label, cur_lines))
        cur_label = m.group(1)
        cur_lines = [ln]
    elif cur_label:
        cur_lines.append(ln)
if cur_label:
    blocks.append((cur_label, cur_lines))

best = max(blocks, key=lambda b: sum("vfmadd" in x for x in b[1]), default=(None, []))
label, body = best
print(f"=== Горячий цикл микроядра в build/v6.s (метка {label}) ===")
for x in body[:35]:
    print(x)

vfmadd_cnt = sum("vfmadd" in x for x in body)
vbcast_cnt = sum("vbroadcastss" in x for x in body)
vload_cnt  = sum(("vmovaps" in x or "vmovups" in x) for x in body)
rsp_cnt    = sum("%rsp" in x for x in body)
print(f"\nИтого в горячем цикле {label}: vfmadd={vfmadd_cnt}, vbroadcastss={vbcast_cnt}, vmovaps/ups={vload_cnt}, обращений к стеку (%rsp)={rsp_cnt}")
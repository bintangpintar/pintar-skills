"""Show column names and up to 5 masked rows of a CSV. Usage: peek.py <file.csv>"""
import sys, csv, re
def mask(v):
    v = str(v)
    return re.sub(r"\d{6,}", lambda m: "*" * (len(m.group()) - 4) + m.group()[-4:], re.sub(r"[\w.+-]+@[\w-]+\.[\w.]+", "***@***", v))
with open(sys.argv[1], newline="", encoding="utf-8-sig") as f:
    rows = list(csv.reader(f))
print("columns:", rows[0]); print("rows:", len(rows) - 1)
for r in rows[1:6]: print([mask(x) for x in r])

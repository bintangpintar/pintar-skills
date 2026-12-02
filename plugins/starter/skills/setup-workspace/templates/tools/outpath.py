"""Print the next free versioned output path. Usage: outpath.py <dir> <workflow> <entity> <YYYY-MM> <ext>
Example: outpath.py data/emas/reconcile-bank/output/2026-11 reconcile-bank emas 2026-11 xlsx
-> data/emas/reconcile-bank/output/2026-11/reconcile-bank_emas_2026-11_v02.xlsx (if v01 exists)"""
import sys
from pathlib import Path
d, wf, ent, month, ext = sys.argv[1:6]
Path(d).mkdir(parents=True, exist_ok=True)
v = 1
while (Path(d) / f"{wf}_{ent}_{month}_v{v:02d}.{ext}").exists():
    v += 1
print(Path(d) / f"{wf}_{ent}_{month}_v{v:02d}.{ext}")

"""Move one raw file from inbox/ into its data folder. Never overwrites. Usage: move.py <src> <dest_dir> <new_name>"""
import sys, shutil
from pathlib import Path
src, dest_dir, name = Path(sys.argv[1]), Path(sys.argv[2]), sys.argv[3]
dest_dir.mkdir(parents=True, exist_ok=True)
dst = dest_dir / name
if dst.exists():
    sys.exit(f"refused: {dst} already exists")
shutil.move(str(src), str(dst))
print(f"moved {src} -> {dst}")

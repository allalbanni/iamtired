import os
from pathlib import Path
root = Path('c:/Users/AHMED/ilovecoffee')
files = []
for p in root.rglob('*'):
    try:
        if p.is_file():
            files.append((p.stat().st_size, str(p)))
    except Exception:
        pass
files.sort(reverse=True)
for size,path in files[:60]:
    print(f"{path}\t{size/1024/1024:.2f} MB")

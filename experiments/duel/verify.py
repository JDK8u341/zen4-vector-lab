"""Check the archived raw readings and rebuild all four tables in a temporary directory."""
import csv
import hashlib
import math
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
from run import schedule

def same(a, b):
    if a == b:
        return True
    try:
        return math.isclose(float(a), float(b), rel_tol=1e-10, abs_tol=1e-10)
    except (TypeError, ValueError):
        return False

def compare(old, rebuilt):
    with old.open(encoding='utf8', newline='') as f, rebuilt.open(encoding='utf8', newline='') as g:
        a, b = list(csv.reader(f)), list(csv.reader(g))
    if len(a) != len(b):
        raise ValueError(f'{old.name}: row count changed')
    for i, (left, right) in enumerate(zip(a, b), 1):
        if len(left) != len(right) or any(not same(x,y) for x,y in zip(left,right)):
            raise ValueError(f'{old.name}: mismatch at row {i}')
    print(f'{old.name}: {len(a)-1} data rows OK')

def main():
    root = Path(__file__).resolve().parent
    raw = root / 'results'
    checks = (root / 'RAW.sha256').read_text(encoding='ascii').splitlines()
    files = {row[0] + '.csv' for row in schedule()}
    if set(line.split('  ')[1] for line in checks) != {'results/' + name for name in files}:
        raise ValueError('Incomplete or unexpected manifest')
    for line in checks:
        digest, name = line.split('  ')
        if hashlib.sha256((root / name).read_bytes()).hexdigest() != digest:
            raise ValueError(f'{name}: checksum mismatch')
    print(f'{len(files)} input files verified', flush=True)
    with tempfile.TemporaryDirectory() as folder:
        fresh = Path(folder)
        for name in files:
            shutil.copyfile(raw / name, fresh / name)
        for script in ('check_inputs.py', 'report.py'):
            subprocess.run([sys.executable, '-B', str(root / script), str(fresh)], check=True,
                           stdout=subprocess.DEVNULL if script == 'report.py' else None)
        for name in ('summary.csv', 'blocks.csv', 'bycpu.csv', 'sensitivity.csv'):
            compare(raw / name, fresh / name)
    print('All four published tables verified. No benchmark was run.')

if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Please run without -O.')
    main()

"""Recompute the paired ratios in GUIDE.md. No packages or SIMD hardware needed."""
from collections import defaultdict
from pathlib import Path
from statistics import median
import csv
import sys

ROOT = Path(__file__).resolve().parents[1]
SAMPLES = ROOT / "experiments/initial/outputs/samples.csv"
SIZES = ["8KiB", "256KiB", "4MiB", "64MiB"]


def paired():
    groups = defaultdict(dict)
    with SAMPLES.open(encoding="utf-8", newline="") as f:
        for r in csv.DictReader(f):
            if r["test"] not in ["byte_" + size for size in SIZES]:
                continue
            key = r["compiler"], r["test"][5:], int(r["run"]), int(r["round"])
            if r["variant"] in groups[key]:
                raise ValueError(f"duplicate {key}")
            groups[key][r["variant"]] = float(r["giga_units_per_s"])
    ratios = defaultdict(list)
    for (cc, size, run, rnd), v in groups.items():
        # Pair before aggregating. Use the same compiler, size, run and round.
        ratios[cc, size].append((v["YMM"] / v["AVX2"], v["ZMM"] / v["YMM"]))
    if len(ratios) != 8 or any(len(row) != 108 for row in ratios.values()):
        raise ValueError("unexpected number of observations")
    return {k: (median(a for a, b in rows), median(b for a, b in rows))
            for k, rows in ratios.items()}


if __name__ == "__main__":
    table = paired()
    print("Compiler       Size     YMM/AVX2   ZMM/YMM    ZMM change")
    for size in SIZES:
        for cc in sorted({c for c, s in table}, reverse=True):
            y, z = table[cc, size]
            print(f"{cc:14} {size:8} {y:8.4f}   {z:8.4f}    {100*(z-1):+7.2f}%")

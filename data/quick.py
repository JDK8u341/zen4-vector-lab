"""Read three comparisons from the published tables using only the standard library."""
import csv
from pathlib import Path

def select(file, **keys):
    with (Path(__file__).parent / "result" / file).open(encoding="utf8", newline="") as f:
        row, = (r for r in csv.DictReader(f) if all(r[k] == str(v) for k, v in keys.items()))
    return float(row["speed"]), int(row["n"])

if __name__ == "__main__":
    for compiler in ("gcc", "clang"):
        for kib in (256, 65536):
            ratio, n = select(f"fair{compiler}-detail-win.csv", shape="r", vs="buop", rank=128, kib=kib)
            print(f"{compiler:5} {kib:5} KiB  ZMM / AVX2 suffix     {ratio:.3f}x  n={n}")
        for offset in (0, 4, 32, 36):
            ratio, n = select(f"grid-{compiler}-win.csv", k=8, offset=offset)
            print(f"{compiler:5} +{offset:2} bytes    ZMM / aligned output {ratio:.3f}x  n={n}")

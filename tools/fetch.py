"""Download and verify a selected v1.0.0 experiment. Python 3.10+, stdlib only."""
import argparse
import hashlib
from pathlib import Path
import shutil
import tempfile
import urllib.request
import zipfile

ROOT = Path(__file__).resolve().parents[1]
BASE = "https://github.com/JDK8u341/zen4-vector-lab/releases/download/v1.0.0/"
PACKS = {
    "guide": ("Zen4-Guide-Lab.zip",),
    "pmc": ("Zen4-PMC-Lab.zip",),
    "pmc-full": ("Zen4-PMC-Lab.zip", "Zen4-PMC-Raw.zip"),
    "width": ("Zen4-lab.zip",),
    "initial": ("Zen4-Initial.zip",),
    "life": ("Zen4-Life-Lab.zip",),
    "gol": ("Zen4-vs-gol-search.zip",),
}
SUBDIR = {"guide": "Zen4-Guide-Lab", "width": "Zen4-lab", "initial": "Zen4-Initial"}


def verify(archive, expected):
    digest = hashlib.sha256()
    with archive.open("rb") as f:
        for data in iter(lambda: f.read(1024 * 1024), b""):
            digest.update(data)
    if digest.hexdigest() != expected:
        raise SystemExit(f"SHA-256 mismatch: {archive}")
    print("OK", archive.name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("lab", choices=PACKS)
    parser.add_argument("--from-dir", type=Path, help="Use existing ZIP files offline")
    parser.add_argument("--out", type=Path, help="New destination directory")
    args = parser.parse_args()
    dest = (args.out or ROOT / "datasets" / args.lab).resolve()
    if dest.exists():
        raise SystemExit(f"{dest} already exists. Choose a new directory with --out.")
    hashes = {n: h for h, n in (line.split("  ", 1) for line in
              (ROOT / "SHA256SUMS.txt").read_text(encoding="ascii").splitlines())}
    dest.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=dest.parent) as temp:
        tmp = Path(temp)
        data = tmp / "data"
        data.mkdir()
        for name in PACKS[args.lab]:
            if args.from_dir:
                archive = args.from_dir / name
            else:
                archive = tmp / name
                print("Downloading", name, flush=True)
                with urllib.request.urlopen(BASE + name, timeout=120) as r, archive.open("xb") as f:
                    shutil.copyfileobj(r, f)
            verify(archive, hashes[name])
            with zipfile.ZipFile(archive) as z:
                for item in z.infolist():
                    path = (data / item.filename).resolve()
                    if not path.is_relative_to(data) or (path.exists() and not item.is_dir()):
                        raise SystemExit(f"Unexpected archive member: {item.filename}")
                z.extractall(data)
        folder = data / SUBDIR.get(args.lab, "")
        if not (folder / "README.md").is_file():
            raise SystemExit("Missing experiment README")
        folder.rename(dest)
    print("Ready:", dest)


if __name__ == "__main__":
    main()

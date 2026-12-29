"""Download and verify a selected experiment. Python 3.10+, stdlib only."""
import argparse
import hashlib
from pathlib import Path
import json
import http.client
import shutil
import tempfile
import urllib.request
import urllib.error
import zipfile

ROOT = Path(__file__).resolve().parents[1]
BASE = "https://github.com/JDK8u341/zen4-vector-lab/releases/download/"
VERSIONS = {"duel": "v1.2.0", "traits": "v1.1.0"}
PACKS = {
    "duel": ("Zen4-Life-Duel.zip",),
    "traits": ("Zen4-Traits-Lab.zip",),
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


def download(url, target):
    with urllib.request.urlopen(url, timeout=120) as r, target.open("wb") as f:
        shutil.copyfileobj(r, f)


def extract_snapshot(archive, meta, dest):
    # GitHub creates a different ZIP wrapper for tag downloads. Check every
    # file inside data/ against a digest made from the original release ZIP.
    with zipfile.ZipFile(archive) as z:
        checks = []
        for entry in z.infolist():
            fields = entry.filename.split("/", 2)
            if entry.is_dir() or len(fields) != 3 or fields[1] != "data":
                continue
            name = fields[2]
            path = (dest / name).resolve()
            if not path.is_relative_to(dest) or path.exists() or entry.file_size > 64 * 1024**2:
                raise SystemExit(f"Unexpected snapshot member: {name}")
            payload = z.read(entry)
            checks.append((name, hashlib.sha256(payload).hexdigest()))
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(payload)
        manifest = "".join(f"{h}  {n}\n" for n, h in sorted(checks))
        if (len(checks) != meta["files"] or
                hashlib.sha256(manifest.encode()).hexdigest() != meta["manifest"]):
            raise SystemExit("Snapshot content differs from the published dataset")
        print("OK", meta["tag"], len(checks), "files")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("lab", choices=PACKS)
    source = parser.add_mutually_exclusive_group()
    source.add_argument("--snapshot", action="store_true", help="Use GitHub tag snapshots directly")
    source.add_argument("--from-dir", type=Path, help="Use existing ZIP files offline")
    parser.add_argument("--out", type=Path, help="New destination directory")
    args = parser.parse_args()
    dest = (args.out or ROOT / "datasets" / args.lab).resolve()
    if dest.exists():
        raise SystemExit(f"{dest} already exists. Choose a new directory with --out.")
    hashes = {n: h for h, n in (line.split("  ", 1) for line in
              (ROOT / "SHA256SUMS.txt").read_text(encoding="ascii").splitlines())}
    dest.parent.mkdir(parents=True, exist_ok=True)
    datasets = json.loads((ROOT / "tools" / "datasets.json").read_text(encoding="utf-8"))
    with tempfile.TemporaryDirectory(dir=dest.parent) as temp:
        tmp = Path(temp)
        data = tmp / "data"
        data.mkdir()
        for name in PACKS[args.lab]:
            if args.from_dir:
                archive = args.from_dir / name
            else:
                archive = tmp / name
                snapshot = args.snapshot
                if not snapshot:
                    print("Downloading", name, flush=True)
                    try:
                        version = VERSIONS.get(args.lab, "v1.0.0")
                        download(BASE + version + "/" + name, archive)
                    except (urllib.error.URLError, TimeoutError, ConnectionError, http.client.HTTPException):
                        print("Release download unavailable. Trying the verified GitHub snapshot.")
                        snapshot = True
                if snapshot:
                    meta = datasets[name]
                    url = "https://codeload.github.com/JDK8u341/zen4-vector-lab/zip/refs/tags/" + meta["tag"]
                    print("Downloading", meta["tag"], flush=True)
                    try:
                        download(url, archive)
                    except (urllib.error.URLError, TimeoutError, ConnectionError, http.client.HTTPException) as exc:
                        raise SystemExit("Download failed. See REPRODUCE.md for --from-dir.") from exc
                    extract_snapshot(archive, meta, data)
                    continue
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

"""Where each benchmark's raw files come from, pinned to a fixed revision."""

from __future__ import annotations

import hashlib
import json
import os
import ssl
import urllib.request
from dataclasses import dataclass
from pathlib import Path

import certifi

_HF = "https://huggingface.co/datasets"
_GH_RAW = "https://raw.githubusercontent.com"

MINIF2F_REV = "065cb8057ccfc6e70f4afdd4d8542306c0f7cdb2"
PROOFNET_SHARP_REV = "a8da405fbd1e348a87445c2e562c747b7e26dc8f"
INDIMATHBENCH_REV = "0eac2a55a09e1e891e4a0a562e5b8ec17a0bd64f"


@dataclass(frozen=True)
class RawFile:
    url: str
    path: str  # relative to the data directory


SOURCES: dict[str, list[RawFile]] = {
    "minif2f_v2": [
        RawFile(f"{_HF}/roozbeh-yz/miniF2F_v2/resolve/{MINIF2F_REV}/miniF2F_v2c.jsonl",
                "minif2f_v2/miniF2F_v2c.jsonl"),
        RawFile(f"{_HF}/roozbeh-yz/miniF2F_v2/resolve/{MINIF2F_REV}/miniF2F_v2s.jsonl",
                "minif2f_v2/miniF2F_v2s.jsonl"),
    ],
    "proofnet_sharp": [
        RawFile(f"{_HF}/PAug/ProofNetSharp/resolve/{PROOFNET_SHARP_REV}/data/{split}-00000-of-00001.parquet",
                f"proofnet_sharp/{split}.parquet")
        for split in ("valid", "test")
    ],
    "indimathbench": [
        RawFile(f"{_GH_RAW}/prmbiy/IndiMathBench/{INDIMATHBENCH_REV}/indimathbench.json",
                "indimathbench/indimathbench.json"),
    ],
}


def data_dir() -> Path:
    """`$AUTOFORMAL_DATA` if set, else `data/` at the repository root."""
    env = os.environ.get("AUTOFORMAL_DATA")
    if env:
        return Path(env)
    return Path(__file__).resolve().parents[3] / "data"


def download(names: list[str] | None = None, force: bool = False) -> dict[str, str]:
    """Fetch raw files into the data directory. Returns {relative path: sha256}.

    Checksums are also merged into `data/MANIFEST.json`, so a teammate can confirm
    they are running on identical bytes.
    """
    root = data_dir()
    ctx = ssl.create_default_context(cafile=certifi.where())
    hashes: dict[str, str] = {}
    for name in names or list(SOURCES):
        for f in SOURCES[name]:
            dest = root / f.path
            if force or not dest.exists():
                dest.parent.mkdir(parents=True, exist_ok=True)
                tmp = dest.with_suffix(dest.suffix + ".part")
                with urllib.request.urlopen(f.url, timeout=60, context=ctx) as resp, open(tmp, "wb") as out:
                    out.write(resp.read())
                tmp.replace(dest)
            hashes[f.path] = hashlib.sha256(dest.read_bytes()).hexdigest()

    manifest = root / "MANIFEST.json"
    existing = json.loads(manifest.read_text()) if manifest.exists() else {}
    existing.update(hashes)
    manifest.write_text(json.dumps(dict(sorted(existing.items())), indent=2) + "\n")
    return hashes

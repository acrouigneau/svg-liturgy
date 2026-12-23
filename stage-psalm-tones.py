#!/usr/bin/env python3
"""Stage a deduplicated distribution of generated psalm tones.

This is opt-in. The legacy build and installation layout stay unchanged.
Use only when the consumer resolves logical names through aliases.json.
"""
from __future__ import annotations

import argparse
import hashlib
import io
import json
from pathlib import Path
import re
import xml.etree.ElementTree as ET
import zipfile


NAME = re.compile(r"[A-Za-z0-9_]+")


def zipped_size(files: dict[str, bytes]) -> int:
    stream = io.BytesIO()
    with zipfile.ZipFile(stream, "w", compression=zipfile.ZIP_DEFLATED,
                         compresslevel=9) as archive:
        for name, data in sorted(files.items()):
            # Fixed ZIP metadata for a reproducible comparative measurement.
            info = zipfile.ZipInfo(name)
            info.compress_type = zipfile.ZIP_DEFLATED
            archive.writestr(info, data, compresslevel=9)
    return len(stream.getvalue())


def deduplicate(files: dict[str, bytes]) -> tuple[dict[str, bytes], dict]:
    """Group identical whole SVGs, including any embedded MIDI metadata."""
    canonical: dict[str, bytes] = {}
    aliases: dict[str, str] = {}
    by_digest: dict[str, str] = {}
    for filename, data in sorted(files.items()):
        if Path(filename).suffix != ".svg" or not NAME.fullmatch(Path(filename).stem):
            raise ValueError(f"Invalid SVG filename: {filename}")
        if Path(filename).name != filename:
            raise ValueError(f"Not a flat filename: {filename}")
        root = ET.fromstring(data)
        if root.tag != "{http://www.w3.org/2000/svg}svg":
            raise ValueError(f"Not an SVG: {filename}")
        digest = hashlib.sha256(data).hexdigest()
        target = by_digest.setdefault(digest, filename)
        if target == filename:
            canonical[target] = data
        elif canonical[target] != data:
            # Defensive: never deduplicate unequal documents on hash alone.
            raise ValueError("SHA-256 collision")
        aliases[Path(filename).stem] = Path(target).stem
    if not canonical:
        raise ValueError("No SVGs found")
    manifest = {
        "version": 1,
        "aliases": aliases,
        "sha256": {Path(name).stem: hashlib.sha256(data).hexdigest()
                   for name, data in canonical.items()},
    }
    return canonical, manifest


def stage(source: Path, destination: Path) -> dict:
    if destination.exists() or destination.is_symlink():
        raise FileExistsError(f"Destination already exists: {destination}")
    if not source.is_dir():
        raise ValueError(f"Source is not a directory: {source}")
    files = {path.name: path.read_bytes() for path in source.glob("*.svg")}
    canonical, manifest = deduplicate(files)
    payload = (json.dumps(manifest, ensure_ascii=False, indent=2) + "\n").encode()
    destination.mkdir(parents=True, exist_ok=False)
    for name, data in canonical.items():
        (destination / name).write_bytes(data)
    (destination / "aliases.json").write_bytes(payload)
    metrics = {
        "logical_scores": len(files),
        "unique_scores": len(canonical),
        "original_svg_bytes": sum(map(len, files.values())),
        "unique_svg_bytes": sum(map(len, canonical.values())),
        "manifest_bytes": len(payload),
        "original_zip_bytes": zipped_size(files),
        "compact_zip_bytes": zipped_size({**canonical, "aliases.json": payload}),
    }
    return metrics


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="directory of generated SVGs")
    parser.add_argument("destination", type=Path, help="new directory only")
    args = parser.parse_args()
    print(json.dumps(stage(args.source, args.destination), indent=2))


if __name__ == "__main__":
    main()

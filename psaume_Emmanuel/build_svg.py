#!/usr/bin/env python3
"""
Build SVG files for psaume_Emmanuel from LilyPond sources.

Usage:
    python3 build_svg.py             # process all offices
    python3 build_svg.py laudes      # process a single office
"""

import sys
import subprocess
import re
import xml.etree.ElementTree as ET
from io import StringIO
from pathlib import Path

SCRIPT_DIR = Path(__file__).parent
OFFICES = ['invitatoires', 'laudes', 'vepres']
SVGO_CONFIG = SCRIPT_DIR / 'svgo.config.js'

LILYPOND_OPTS = [
    '--loglevel=ERROR',
    '-dcrop',
    '-dbackend=svg',
    '-dno-point-and-click',
]

SVG_NS = 'http://www.w3.org/2000/svg'
XLINK_NS = 'http://www.w3.org/1999/xlink'
ET.register_namespace('', SVG_NS)
ET.register_namespace('xlink', XLINK_NS)


# ── SVG simplification ──────────────────────────────────────────────────────


def _run_svgo(content: str) -> str:
    result = subprocess.run(
        ['svgo', '--config', str(SVGO_CONFIG), '-i', '-', '-o', '-'],
        input=content,
        capture_output=True,
        text=True,
    )
    if result.returncode != 0:
        raise RuntimeError(f'svgo failed: {result.stderr.strip()}')
    return result.stdout


def _add_root_attrs(content: str) -> str:
    """Strip redundant fill/font-family from body elements, set them on root."""
    root = ET.fromstring(content)
    root.attrib.pop('version', None)
    for elem in root.iter():
        elem.attrib.pop('font-family', None)
        if elem.attrib.get('fill') == 'currentColor':
            del elem.attrib['fill']
    root.set('fill', 'currentColor')
    root.set('font-family', 'Linux Libertine')
    buf = StringIO()
    ET.ElementTree(root).write(buf, encoding='unicode', xml_declaration=False)
    return buf.getvalue()


def _simplify_svg(content: str) -> str:
    content = re.sub(r'<!\[CDATA\[(.*?)]]>', r'\1', content, flags=re.DOTALL)
    content = _run_svgo(content)
    return _add_root_attrs(content)


# ── Build pipeline ───────────────────────────────────────────────────────────


def _build_one(ly_path: Path, out_path: Path) -> bool:
    """Compile one .ly file, simplify the SVG in memory, write to out_path."""
    out_path.parent.mkdir(parents=True, exist_ok=True)

    out_stem = out_path.parent / out_path.stem
    cropped = Path(str(out_stem) + '.cropped.svg')
    full_svg = Path(str(out_stem) + '.svg')

    result = subprocess.run(
        ['lilypond', *LILYPOND_OPTS, '-o', str(out_stem), str(ly_path)],
        capture_output=True,
        text=True,
    )
    if result.returncode != 0:
        print(f'[ERROR] {ly_path.name}: {result.stderr.strip()}')
        return False

    if not cropped.exists():
        print(f'[ERROR] {ly_path.name}: expected {cropped.name} but not found')
        return False

    content = cropped.read_text(encoding='utf-8')
    out_path.write_text(_simplify_svg(content), encoding='utf-8')

    cropped.unlink(missing_ok=True)
    if full_svg != out_path:
        full_svg.unlink(missing_ok=True)

    return True


def _build_office(office: str) -> tuple[int, int]:
    src_dir = SCRIPT_DIR / office
    out_dir = SCRIPT_DIR / 'build' / office / 'svg'

    if not src_dir.exists():
        print(f'{office}: directory not found, skipping')
        return 0, 0

    ly_files = sorted(src_dir.glob('*.ly'))
    print(f'\n{office} ({len(ly_files)} files)')

    ok = errors = 0
    for ly_path in ly_files:
        out_path = out_dir / f'{ly_path.stem}.svg'
        print(f'  {ly_path.stem}...', end=' ', flush=True)
        if _build_one(ly_path, out_path):
            print('OK')
            ok += 1
        else:
            errors += 1

    return ok, errors


def main():
    if len(sys.argv) > 1:
        arg = Path(sys.argv[1])
        # Single file: python3 build_svg.py vepres/NT_1.ly  or  NT_1.ly
        if arg.suffix == '.ly':
            ly_path = arg if arg.is_absolute() else SCRIPT_DIR / arg
            if not ly_path.exists():
                print(f'[ERROR] file not found: {ly_path}')
                sys.exit(1)
            office = ly_path.parent.name
            out_dir = SCRIPT_DIR / 'build' / office / 'svg'
            out_path = out_dir / f'{ly_path.stem}.svg'
            print(f'{ly_path.stem}...', end=' ', flush=True)
            ok = _build_one(ly_path, out_path)
            print('OK' if ok else 'ERROR')
            sys.exit(0 if ok else 1)
        offices = [sys.argv[1]]
    else:
        offices = OFFICES

    total_ok = total_err = 0
    for office in offices:
        ok, err = _build_office(office)
        total_ok += ok
        total_err += err

    print(f'\nDone: {total_ok} SVG generated, {total_err} errors')
    if total_err:
        sys.exit(1)


if __name__ == '__main__':
    main()

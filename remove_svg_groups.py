#!/usr/bin/env python3
"""
Removes unnecessary <g> wrapper elements from LilyPond-generated SVG files.

Each <g> containing exactly one child element has its transform moved
directly to the child (combining with any existing child transform),
then the <g> wrapper is removed. Visual output is unchanged.

No external dependencies — uses stdlib only.

Usage:
    python3 scripts/remove_svg_groups.py www/partitions/
    python3 scripts/remove_svg_groups.py www/partitions/seminaire-Emmanuel/
"""

import sys
import re
import xml.etree.ElementTree as ET
from pathlib import Path

SVG_NS = 'http://www.w3.org/2000/svg'
XLINK_NS = 'http://www.w3.org/1999/xlink'

ET.register_namespace('', SVG_NS)
ET.register_namespace('xlink', XLINK_NS)

G_TAG = f'{{{SVG_NS}}}g'


def merge_transforms(outer: str, inner: str) -> str:
    outer, inner = outer.strip(), inner.strip()
    if outer and inner:
        return f"{outer} {inner}"
    return outer or inner


def unwrap_single_child_groups(root) -> int:
    """Remove <g> elements that wrap exactly one child, merging transforms."""
    removed = 0
    changed = True
    while changed:
        changed = False
        for parent in root.iter():
            for i, elem in enumerate(list(parent)):
                if elem.tag != G_TAG:
                    continue
                children = list(elem)
                if len(children) != 1:
                    continue
                if (elem.text or '').strip():
                    continue

                child = children[0]
                merged = merge_transforms(elem.get('transform', ''), child.get('transform', ''))
                if merged:
                    child.set('transform', merged)

                child.tail = elem.tail
                parent.remove(elem)
                parent.insert(i, child)
                removed += 1
                changed = True
                break
            if changed:
                break
    return removed


def process_svg(path: Path) -> int:
    # ElementTree doesn't handle CDATA natively — strip markers before parsing
    content = path.read_text(encoding='utf-8')
    content = re.sub(r'<!\[CDATA\[(.*?)]]>', r'\1', content, flags=re.DOTALL)

    try:
        root = ET.fromstring(content)
    except ET.ParseError as e:
        print(f"  [SKIP] parse error: {e}")
        return -1

    removed = unwrap_single_child_groups(root)
    if removed > 0:
        tree = ET.ElementTree(root)
        tree.write(str(path), encoding='unicode', xml_declaration=False)
    return removed


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)

    directory = Path(sys.argv[1])
    if not directory.is_dir():
        sys.exit(f"Not a directory: {directory}")

    svg_files = sorted(directory.rglob('*.svg'))
    if not svg_files:
        print("No SVG files found.")
        return

    print(f"Processing {len(svg_files)} SVG files in {directory}...")
    total_removed = 0
    skipped = 0
    for f in svg_files:
        n = process_svg(f)
        if n < 0:
            skipped += 1
        else:
            rel = f.relative_to(directory)
            print(f"  {rel}: {n} <g> removed")
            total_removed += n

    print(f"\nDone. {len(svg_files) - skipped} files processed, "
          f"{skipped} skipped. Total <g> removed: {total_removed}")


if __name__ == '__main__':
    main()

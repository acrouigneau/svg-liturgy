#!/usr/bin/env python3
"""Stage compact hymnal assets, keeping the engraved originals untouched."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import re
from xml.etree import ElementTree

DEFINITION = re.compile(rb'<path id="(font_[A-Za-z0-9_]+)" d="([^"]+)" */>')
DRAWING = re.compile(rb'<path d="([^"]+)"( transform="matrix\([0-9, .eE+-]+\)") */>')
NAMESPACE = b' xmlns:xlink="http://www.w3.org/1999/xlink"'


def compact(svg):
    # Narrowly recognize the flattened output of the engraver, not arbitrary
    # SVG. Do not combine paths across scores, change a coordinate or touch
    # a file with CSS (where a path and a use can match different selectors).
    if any(marker in svg for marker in (b'<use', b'<style', b'<?xml-stylesheet')):
        return svg
    shapes = {path: name for name, path in DEFINITION.findall(svg)}

    def reuse(match):
        if match[1] not in shapes:
            return match[0]
        return b'<use xlink:href="#' + shapes[match[1]] + b'"' + match[2] + b'/>'

    # Leave long multi-strophe engravings unchanged. The Flutter graphics
    # renderer limits reference expansion; never trade compatibility for size.
    candidates = sum(match[1] in shapes for match in DRAWING.finditer(svg))
    if candidates > 800:
        return svg
    result = DRAWING.sub(reuse, svg)
    if result != svg and b'xmlns:xlink=' not in result:
        result = result.replace(b'<svg ', b'<svg' + NAMESPACE + b' ', 1)
    if result != svg:
        ElementTree.fromstring(result)
    return result


def stage(source, destination):
    catalogue = json.loads((source / 'catalogue.json').read_text(encoding='utf-8'))
    updates = {}
    raw_total = compact_total = 0
    for name in ('partitions', 'partitionsAdaptees', 'modelesPhotos'):
        for row in catalogue[name].values():
            path = row['svg']
            if not re.fullmatch(r'scores/[a-z0-9-]+\.svg', path):
                raise ValueError(f'Unsupported score path: {path}')
            raw = (source / path).read_bytes()
            if sha256(raw).hexdigest() != row['sha256']:
                raise ValueError(f'Original hash differs: {path}')
            output = compact(raw)
            row['sha256'] = sha256(output).hexdigest()
            if path not in updates:
                raw_total += len(raw)
                compact_total += len(output)
            updates[path] = output
    expected = {p.relative_to(source).as_posix() for p in (source / 'scores').glob('*.svg')}
    if set(updates) != expected:
        raise ValueError('The catalogue and the SVG directory do not match')

    # A new directory only. Never replace originals or an existing build.
    (destination / 'scores').mkdir(parents=True, exist_ok=False)
    for path, output in updates.items():
        (destination / path).write_bytes(output)
    (destination / 'catalogue.json').write_text(
        json.dumps(catalogue, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    (destination / 'traductions-fr.json').write_bytes(
        (source / 'traductions-fr.json').read_bytes())
    print(f'{len(updates)} SVG : {raw_total:,} → {compact_total:,} octets')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source', type=Path, help='original assets/hymnaire directory')
    parser.add_argument('destination', type=Path, help='new output directory')
    args = parser.parse_args()
    stage(args.source, args.destination)

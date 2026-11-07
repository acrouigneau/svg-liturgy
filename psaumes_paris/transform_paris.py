#!/usr/bin/env python3
"""
Transform psaumes_paris .ly files to psaume_Emmanuel conventions.

Run from psaumes_paris/ to process all files:
    python3 transform_paris.py

Or on a single file:
    python3 transform_paris.py laudes/psaume89.ly

Dry-run (print result, don't write):
    python3 transform_paris.py --dry-run laudes/psaume89.ly
"""

import re
import sys
from pathlib import Path

SUBDIRS = ['invitatoires', 'laudes', 'vepres']

# Matches a line whose first non-space content is a note name (solfège italiano)
NOTE_LINE_RE = re.compile(r'^(\s+)(do|re|mi|fa|sol|la|si)(d|b)?[^\s=]')


def _expand_bar_lines(line: str) -> list[str]:
    """Insert a newline before each \\bar "|" that follows non-whitespace content.

    Leaves \\bar "|." and \\flexBar untouched. Already-isolated \\bar "|" lines
    (starting with optional whitespace) are also left as-is.
    """
    expanded = re.sub(r'(?<=\S)\s+\\bar\s*"\|"', lambda m: '\n\\bar "|"', line)
    return expanded.split('\n')


def transform(content: str) -> str:
    lines = content.split('\n')
    out = []

    state = 'NORMAL'   # NORMAL | AFTER_RELATIVE | IN_RELATIVE
    brace_depth = 0
    after_flex = False

    for line in lines:
        stripped = line.strip()

        # ── Header-level line removal / replacement ──────────────────────────

        if re.match(r'\\version\s+', stripped):
            out.append('\\include "../../include/paramGen.ily"')
            continue

        if re.match(r'stemOff\s*=', stripped):
            continue

        if re.match(r'stemOn\s*=', stripped):
            continue

        # ── Inline substitutions (always applied) ────────────────────────────

        line = re.sub(r'\\stemOff\s*', '', line)
        line = re.sub(r'\\stemOn\s*', '', line)
        line = re.sub(r'\s*\^\s*\\markup\s*\{\s*\+\s*\}', '', line)
        line = re.sub(r'\\bar\s*"\|\|"', r'\\flexBar', line)

        # ── Expand inline \bar "|" into separate lines ───────────────────────

        for line in _expand_bar_lines(line):
            sub = line.strip()

            # ── State machine ─────────────────────────────────────────────────

            if state == 'NORMAL':
                if '\\relative' in line:
                    rel_idx = line.index('\\relative')
                    after_rel = line[rel_idx + len('\\relative'):]
                    brace_pos = after_rel.find('{')
                    if brace_pos >= 0:
                        # Inline: \relative { ... }  — insert \global after {
                        insert_at = rel_idx + len('\\relative') + brace_pos + 1
                        line = line[:insert_at] + ' \\global' + line[insert_at:]
                        seg = line[rel_idx:]
                        net = seg.count('{') - seg.count('}')
                        if net > 0:
                            state = 'IN_RELATIVE'
                            brace_depth = net
                            after_flex = False
                    else:
                        # \relative on its own line, { expected on next line
                        state = 'AFTER_RELATIVE'
                out.append(line)

            elif state == 'AFTER_RELATIVE':
                if sub.startswith('{'):
                    indent = len(line) - len(line.lstrip())
                    out.append(line)
                    out.append(' ' * (indent + 2) + '\\global')
                    state = 'IN_RELATIVE'
                    brace_depth = 1
                    after_flex = False
                else:
                    out.append(line)

            elif state == 'IN_RELATIVE':
                if '\\flexBar' in line:
                    after_flex = True

                if not after_flex and NOTE_LINE_RE.match(line):
                    m = NOTE_LINE_RE.match(line)
                    line = m.group(1) + '\\exportOK ' + line.lstrip()

                out.append(line)

                brace_depth += line.count('{') - line.count('}')
                if brace_depth <= 0:
                    state = 'NORMAL'

    # Collapse runs of blank lines into a single blank line
    result = []
    prev_blank = False
    for line in out:
        blank = line.strip() == ''
        if blank and prev_blank:
            continue
        result.append(line)
        prev_blank = blank

    return '\n'.join(result)


def process_file(path: Path, dry_run: bool = False) -> bool:
    try:
        original = path.read_text(encoding='utf-8')
        transformed = transform(original)
        if dry_run:
            print(transformed)
            return True
        if transformed != original:
            path.write_text(transformed, encoding='utf-8')
            return True
        return False
    except Exception as e:
        print(f'[ERROR] {path}: {e}', file=sys.stderr)
        return False


def process_dir(base: Path) -> None:
    files = []
    for sub in SUBDIRS:
        d = base / sub
        if d.exists():
            files.extend(sorted(d.glob('*.ly')))

    updated = errors = 0
    for path in files:
        original = path.read_text(encoding='utf-8')
        transformed = transform(original)
        if transformed != original:
            path.write_text(transformed, encoding='utf-8')
            print(f'  updated  {path.relative_to(base)}')
            updated += 1
        else:
            print(f'  unchanged {path.relative_to(base)}')

    print(f'\nDone: {updated} updated, {len(files) - updated} unchanged, {errors} errors')


def main():
    args = sys.argv[1:]
    dry_run = '--dry-run' in args
    args = [a for a in args if a != '--dry-run']

    base = Path(__file__).parent

    if args:
        path = Path(args[0])
        if not path.is_absolute():
            path = base / path
        process_file(path, dry_run=dry_run)
    else:
        process_dir(base)


if __name__ == '__main__':
    main()

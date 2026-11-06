#!/usr/bin/env python3
"""Builds the psalm tone scores: one SVG per LilyPond source, with the MIDI of
its psalmody embedded in a <metadata id="midi"> element (base64).

Usage:
    python3 build.py                                   # every office
    python3 build.py psaume_Emmanuel/vepres/PSALM_109.ly
    python3 build.py --install ../offline-liturgy/assets/svg/seminaire-emmanuel

Requires `lilypond` and `svgo` on the PATH. The output goes, flat, to
build/<output>/NAME.svg (build/ is not versioned). All intermediate files live
in a temporary directory removed at the end; a file is only rewritten when its
content changes.
"""

from __future__ import annotations

import argparse
import base64
import os
import re
import shutil
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from io import StringIO
from pathlib import Path

ROOT = Path(__file__).resolve().parent
SVGO_CONFIG = ROOT / 'svgo.config.js'
MIDI_SETTINGS = ROOT / 'include' / 'psalmody_midi.ily'
BUILD_DIR = ROOT / 'build'


@dataclass(frozen=True)
class Source:
    """A set of LilyPond sources (one folder per office) and its output."""

    directory: str
    output: str
    offices: tuple[str, ...] = ('invitatoires', 'laudes', 'vepres')


# Paris (psaumes_paris/) is left aside for now: its sources still use the old
# names. Adding it is a matter of one more entry here.
SOURCES = (Source(directory='psaume_Emmanuel', output='seminaire-emmanuel'),)

LILYPOND_OPTIONS = (
    '--loglevel=ERROR',
    f'-dinclude-settings={MIDI_SETTINGS}',
    '-dcrop',
    '-dno-print-pages',
    '-dbackend=svg',
    '-dno-point-and-click',
)

SVG_NS = 'http://www.w3.org/2000/svg'
XLINK_NS = 'http://www.w3.org/1999/xlink'
ET.register_namespace('', SVG_NS)
ET.register_namespace('xlink', XLINK_NS)


class BuildError(Exception):
    """A source could not be turned into a score."""


# ── MIDI ─────────────────────────────────────────────────────────────────────


def _read_varlen(data: bytes, pos: int) -> tuple[int, int]:
    value = 0
    while True:
        byte = data[pos]
        pos += 1
        value = (value << 7) | (byte & 0x7F)
        if byte < 0x80:
            return value, pos


def midi_notes(data: bytes) -> list[tuple[int, int, int]]:
    """Returns the notes of a standard MIDI file as (start, end, key), in ticks."""
    if data[:4] != b'MThd':
        raise BuildError('not a MIDI file')
    track_count = int.from_bytes(data[10:12], 'big')
    pos = 8 + int.from_bytes(data[4:8], 'big')
    notes = []
    for _ in range(track_count):
        if data[pos:pos + 4] != b'MTrk':
            raise BuildError('malformed MIDI track')
        end = pos + 8 + int.from_bytes(data[pos + 4:pos + 8], 'big')
        pos += 8
        tick = 0
        status = 0
        started: dict[tuple[int, int], int] = {}
        while pos < end:
            delta, pos = _read_varlen(data, pos)
            tick += delta
            if data[pos] == 0xFF:  # meta event
                length, pos = _read_varlen(data, pos + 2)
                pos += length
                continue
            if data[pos] in (0xF0, 0xF7):  # sysex
                length, pos = _read_varlen(data, pos + 1)
                pos += length
                continue
            if data[pos] & 0x80:
                status = data[pos]
                pos += 1
            command = status & 0xF0
            if command in (0xC0, 0xD0):
                pos += 1
                continue
            key, velocity = data[pos], data[pos + 1]
            pos += 2
            channel = status & 0x0F
            if command == 0x90 and velocity > 0:
                started[(channel, key)] = tick
            elif command in (0x80, 0x90) and (channel, key) in started:
                notes.append((started.pop((channel, key)), tick, key))
        pos = end
    return sorted(notes)


def max_polyphony(notes: list[tuple[int, int, int]]) -> int:
    """Largest number of notes sounding together (a note ending at a tick
    does not overlap one starting at the same tick)."""
    events = sorted([(start, 1) for start, _, _ in notes] + [(end, -1) for _, end, _ in notes])
    sounding = highest = 0
    for _, change in events:
        sounding += change
        highest = max(highest, sounding)
    return highest


def check_psalmody_midi(data: bytes) -> None:
    """Raises BuildError unless the MIDI holds notes, one at a time."""
    notes = midi_notes(data)
    if not notes:
        raise BuildError('MIDI without notes')
    if max_polyphony(notes) > 1:
        raise BuildError('MIDI with simultaneous notes (chords?)')


# ── SVG ──────────────────────────────────────────────────────────────────────


def strip_cdata(content: str) -> str:
    return re.sub(r'<!\[CDATA\[(.*?)]]>', r'\1', content, flags=re.DOTALL)


def add_root_attrs(content: str) -> str:
    """Strips redundant fill/font-family from body elements, sets them on root."""
    root = ET.fromstring(content)
    root.attrib.pop('version', None)
    for elem in root.iter():
        elem.attrib.pop('font-family', None)
        if elem.attrib.get('fill') == 'currentColor':
            del elem.attrib['fill']
    root.set('fill', 'currentColor')
    root.set('font-family', 'Linux Libertine')
    buffer = StringIO()
    ET.ElementTree(root).write(buffer, encoding='unicode', xml_declaration=False)
    return buffer.getvalue()


def embed_midi(svg: str, midi: bytes) -> str:
    """Inserts the MIDI, base64-encoded, as the last element of the SVG."""
    end = svg.rfind('</svg>')
    if end < 0:
        raise BuildError('SVG without closing tag')
    encoded = base64.b64encode(midi).decode('ascii')
    return f'{svg[:end]}<metadata id="midi">{encoded}</metadata>{svg[end:]}'


# ── Build ────────────────────────────────────────────────────────────────────


def _run(command: list[str], what: str) -> None:
    result = subprocess.run(command, capture_output=True, text=True)
    if result.returncode != 0:
        raise BuildError(f'{what} failed:\n{result.stderr.strip() or result.stdout.strip()}')


def _job_logs(directory: Path) -> str:
    """LilyPond writes the output of its parallel jobs to these logs."""
    logs = sorted(directory.glob('lilypond-multi-run-*.log'))
    return '\n'.join(log.read_text(encoding='utf-8').strip() for log in logs).strip()


def compile_office(ly_files: list[Path], work: Path, jobs: int) -> None:
    """One LilyPond run for all the files of an office, then one svgo run."""
    raw = work / 'lilypond'
    raw.mkdir(parents=True)
    command = ['lilypond', *LILYPOND_OPTIONS, f'-djob-count={min(jobs, len(ly_files))}',
               '-o', str(raw), *map(str, ly_files)]
    result = subprocess.run(command, capture_output=True, text=True)
    logs = _job_logs(raw)
    if result.returncode != 0:
        raise BuildError(f'LilyPond failed:\n{logs or result.stderr.strip()}')
    for cropped in raw.glob('*.cropped.svg'):
        cropped.write_text(strip_cdata(cropped.read_text(encoding='utf-8')), encoding='utf-8')
    optimized = work / 'svgo'
    _run(['svgo', '--quiet', '--config', str(SVGO_CONFIG), '-f', str(raw), '-o', str(optimized)],
         'svgo')


def score_for(stem: str, work: Path) -> tuple[str, bool]:
    """Final SVG of a compiled source, and whether it carries a MIDI."""
    svg_path = work / 'svgo' / f'{stem}.cropped.svg'
    if not svg_path.exists():
        raise BuildError(f'{stem}: no SVG produced')
    svg = add_root_attrs(svg_path.read_text(encoding='utf-8'))
    midi_path = work / 'lilypond' / f'{stem}.midi'
    if not midi_path.exists():
        return svg, False
    midi = midi_path.read_bytes()
    try:
        check_psalmody_midi(midi)
    except BuildError as error:
        raise BuildError(f'{stem}: {error}') from error
    return embed_midi(svg, midi), True


def build(source: Source, ly_files: list[Path], jobs: int) -> dict[str, tuple[str, bool]]:
    """Scores by name. A name built by several offices must give the same score."""
    by_office: dict[str, list[Path]] = {}
    for ly in ly_files:
        by_office.setdefault(ly.parent.name, []).append(ly)
    scores: dict[str, tuple[str, bool]] = {}
    origins: dict[str, str] = {}
    with tempfile.TemporaryDirectory(prefix='psaumes-build-') as temp:
        for office, files in sorted(by_office.items()):
            work = Path(temp) / office
            compile_office(files, work, jobs)
            for ly in files:
                score = score_for(ly.stem, work)
                if ly.stem in scores and scores[ly.stem] != score:
                    raise BuildError(
                        f'{ly.stem}: {origins[ly.stem]} and {office} give different scores')
                scores[ly.stem] = score
                origins[ly.stem] = office
    return scores


def write_if_changed(path: Path, content: str) -> bool:
    if path.exists() and path.read_text(encoding='utf-8') == content:
        return False
    path.write_text(content, encoding='utf-8')
    return True


def write_scores(scores: dict[str, tuple[str, bool]], directory: Path,
                 remove_stale: bool) -> tuple[int, list[str]]:
    """Writes the scores; returns the number written and the stale names."""
    directory.mkdir(parents=True, exist_ok=True)
    written = sum(write_if_changed(directory / f'{name}.svg', svg)
                  for name, (svg, _) in sorted(scores.items()))
    stale = sorted(p.stem for p in directory.glob('*.svg') if p.stem not in scores)
    if remove_stale:
        for name in stale:
            (directory / f'{name}.svg').unlink()
    return written, stale


def _source_of(ly: Path) -> Source:
    for source in SOURCES:
        if (ROOT / source.directory) in ly.parents:
            return source
    raise BuildError(f'{ly}: not in a known source ({", ".join(s.directory for s in SOURCES)})')


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.split('\n\n')[0])
    parser.add_argument('files', nargs='*', type=Path, help='LilyPond sources (default: all)')
    parser.add_argument('--install', type=Path, metavar='DIR',
                        help='also copy the scores to DIR (e.g. the offline-liturgy assets)')
    parser.add_argument('--jobs', type=int, default=os.cpu_count() or 1,
                        help='parallel LilyPond jobs (default: number of cores)')
    args = parser.parse_args()

    if shutil.which('lilypond') is None or shutil.which('svgo') is None:
        print('lilypond and svgo must be installed', file=sys.stderr)
        return 1

    try:
        if args.files:
            files = [f.resolve() for f in args.files]
            sources = {_source_of(f) for f in files}
            if len(sources) > 1:
                raise BuildError('files from several sources')
            source = sources.pop()
        else:
            source = SOURCES[0]
            files = sorted(ly for office in source.offices
                           for ly in (ROOT / source.directory / office).glob('*.ly'))
        scores = build(source, files, args.jobs)
    except BuildError as error:
        print(f'[ERROR] {error}', file=sys.stderr)
        return 1

    full_build = not args.files
    written, _ = write_scores(scores, BUILD_DIR / source.output, remove_stale=full_build)
    without_midi = sorted(name for name, (_, has_midi) in scores.items() if not has_midi)
    print(f'{len(scores)} scores, {len(scores) - len(without_midi)} with MIDI, '
          f'{written} written to build/{source.output}/')
    if without_midi:
        print(f'without MIDI (no \\exportOK line): {", ".join(without_midi)}')
    if args.install:
        installed, extra = write_scores(scores, args.install, remove_stale=False)
        print(f'{installed} written to {args.install}')
        if full_build and extra:
            print(f'in {args.install} but not built: {", ".join(extra)}')
    return 0


if __name__ == '__main__':
    sys.exit(main())

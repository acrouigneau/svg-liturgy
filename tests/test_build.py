"""Tests of build.py: python3 -m unittest discover tests

The integration tests compile real sources and are skipped when lilypond or
svgo is missing.
"""

import base64
import re
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import build  # noqa: E402

QUARTER = 384  # LilyPond writes 384 ticks per quarter note


def _varlen(value: int) -> bytes:
    out = [value & 0x7F]
    value >>= 7
    while value:
        out.insert(0, (value & 0x7F) | 0x80)
        value >>= 7
    return bytes(out)


def make_midi(notes: list[tuple[int, int, int]]) -> bytes:
    """A one-track MIDI file from (start, end, key) notes, in ticks."""
    events = sorted([(start, 0x90, key, 90) for start, _, key in notes]
                    + [(end, 0x80, key, 0) for _, end, key in notes],
                    key=lambda e: (e[0], e[1] != 0x80))
    track = b''
    tick = 0
    for time, command, key, velocity in events:
        track += _varlen(time - tick) + bytes([command, key, velocity])
        tick = time
    track += b'\x00\xff\x2f\x00'
    header = b'MThd' + (6).to_bytes(4, 'big') + (0).to_bytes(2, 'big') \
        + (1).to_bytes(2, 'big') + QUARTER.to_bytes(2, 'big')
    return header + b'MTrk' + len(track).to_bytes(4, 'big') + track


def embedded_midi(svg: str) -> bytes:
    match = re.search(r'<metadata id="midi">([A-Za-z0-9+/=]+)</metadata></svg>$', svg)
    if match is None:
        raise AssertionError('no MIDI metadata at the end of the SVG')
    return base64.b64decode(match.group(1))


class MidiTest(unittest.TestCase):
    def test_reads_notes(self):
        midi = make_midi([(0, QUARTER, 70), (QUARTER, 2 * QUARTER, 72)])
        self.assertEqual(build.midi_notes(midi), [(0, QUARTER, 70), (QUARTER, 2 * QUARTER, 72)])

    def test_rejects_non_midi(self):
        with self.assertRaises(build.BuildError):
            build.midi_notes(b'<svg/>')

    def test_successive_notes_are_monophonic(self):
        midi = make_midi([(0, QUARTER, 70), (QUARTER, 2 * QUARTER, 72)])
        build.check_psalmody_midi(midi)

    def test_chord_is_rejected(self):
        midi = make_midi([(0, QUARTER, 60), (0, QUARTER, 64), (0, QUARTER, 67)])
        with self.assertRaisesRegex(build.BuildError, 'simultaneous'):
            build.check_psalmody_midi(midi)

    def test_overlapping_notes_are_rejected(self):
        midi = make_midi([(0, 2 * QUARTER, 60), (QUARTER, 3 * QUARTER, 62)])
        with self.assertRaises(build.BuildError):
            build.check_psalmody_midi(midi)

    def test_empty_midi_is_rejected(self):
        with self.assertRaisesRegex(build.BuildError, 'without notes'):
            build.check_psalmody_midi(make_midi([]))


class SvgTest(unittest.TestCase):
    def test_root_attributes(self):
        svg = ('<svg xmlns="http://www.w3.org/2000/svg" version="1.2">'
               '<path fill="currentColor" font-family="X" d="M0 0"/></svg>')
        result = build.add_root_attrs(svg)
        self.assertIn('fill="currentColor"', result.split('>')[0])
        self.assertIn('font-family="Linux Libertine"', result.split('>')[0])
        self.assertNotIn('version=', result)
        self.assertEqual(result.count('currentColor'), 1)

    def test_midi_is_the_last_element(self):
        midi = make_midi([(0, QUARTER, 70)])
        svg = build.embed_midi('<svg><path d="M0 0"/></svg>', midi)
        self.assertTrue(svg.startswith('<svg><path d="M0 0"/><metadata id="midi">'))
        self.assertEqual(embedded_midi(svg), midi)

    def test_strip_cdata(self):
        self.assertEqual(build.strip_cdata('<style><![CDATA[a{b:c}]]></style>'),
                         '<style>a{b:c}</style>')

    def test_write_if_changed(self):
        with tempfile.TemporaryDirectory() as temp:
            path = Path(temp) / 'a.svg'
            self.assertTrue(build.write_if_changed(path, 'x'))
            self.assertFalse(build.write_if_changed(path, 'x'))
            self.assertTrue(build.write_if_changed(path, 'y'))


@unittest.skipUnless(shutil.which('lilypond') and shutil.which('svgo'), 'needs lilypond and svgo')
class BuildIntegrationTest(unittest.TestCase):
    """Compiles a few real sources of the Emmanuel seminary."""

    @classmethod
    def setUpClass(cls):
        source = build.SOURCES[0]
        root = build.ROOT / source.directory
        files = [root / 'vepres' / 'PSALM_109.ly', root / 'vepres' / 'NT_10.ly',
                 root / 'laudes' / 'NT_2.ly']
        cls.scores = build.build(source, files, jobs=3)

    def notes(self, name):
        svg, has_midi = self.scores[name]
        self.assertTrue(has_midi)
        return build.midi_notes(embedded_midi(svg))

    def test_psalmody_only(self):
        # Tone D38: two marked cadence lines, the flex line left out.
        keys = [key for _, _, key in self.notes('PSALM_109')]
        self.assertEqual(keys, [70, 72, 70, 70, 67, 70, 72, 70])

    def test_breve_played_as_a_quarter_and_rest_between_lines(self):
        starts = [start for start, _, _ in self.notes('PSALM_109')]
        self.assertEqual(starts[:4], [0, QUARTER, 2 * QUARTER, 4 * QUARTER])

    def test_no_chords(self):
        for name in self.scores:
            self.assertEqual(build.max_polyphony(self.notes(name)), 1, name)

    def test_absolute_octave_after_a_refrain(self):
        # The refrain is left out, yet the psalmody keeps its octave (F#4).
        self.assertEqual(self.notes('NT_10')[0][2], 66)

    def test_canticle_in_any_language(self):
        # The Benedictus tone was written in Dutch names before the translation.
        self.assertEqual(self.notes('NT_2')[0][2], 62)


if __name__ == '__main__':
    unittest.main()

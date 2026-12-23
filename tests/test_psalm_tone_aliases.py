"""Tests for the optional, byte-preserving distribution stage."""
import importlib.util
import json
from pathlib import Path
import tempfile
import unittest


spec = importlib.util.spec_from_file_location(
    "stage_psalm_tones", Path(__file__).resolve().parents[1] / "stage-psalm-tones.py")
stage_psalm_tones = importlib.util.module_from_spec(spec)
spec.loader.exec_module(stage_psalm_tones)


def svg(midi="AAAA"):
    return ('<svg xmlns="http://www.w3.org/2000/svg"><path d="M1 1"/>'
            f'<metadata id="midi">{midi}</metadata></svg>').encode()


class AliasTests(unittest.TestCase):
    def test_group_only_equal_whole_svg(self):
        files = {"PSALM_17.svg": svg(), "NT_7.svg": svg(),
                 "PSALM_19.svg": svg("BBBB")}
        canonical, manifest = stage_psalm_tones.deduplicate(files)
        self.assertEqual(list(canonical), ["NT_7.svg", "PSALM_19.svg"])
        self.assertEqual(manifest["aliases"]["PSALM_17"], "NT_7")
        for name, data in files.items():
            alias = manifest["aliases"][Path(name).stem]
            self.assertEqual(canonical[f"{alias}.svg"], data)
        self.assertEqual(manifest,
                         stage_psalm_tones.deduplicate(dict(reversed(list(files.items()))))[1])

    def test_stage_reconstructs_all_logical_scores(self):
        with tempfile.TemporaryDirectory() as temp:
            source, destination = Path(temp) / "legacy", Path(temp) / "compact"
            source.mkdir()
            for name in ("NT_7", "PSALM_17", "PSALM_19"):
                (source / f"{name}.svg").write_bytes(svg())
            metrics = stage_psalm_tones.stage(source, destination)
            manifest = json.loads((destination / "aliases.json").read_text())
            self.assertEqual(metrics["logical_scores"], 3)
            self.assertEqual(metrics["unique_scores"], 1)
            for name, target in manifest["aliases"].items():
                self.assertEqual((source / f"{name}.svg").read_bytes(),
                                 (destination / f"{target}.svg").read_bytes())
            with self.assertRaises(FileExistsError):
                stage_psalm_tones.stage(source, destination)
            self.assertEqual(len(list(source.glob("*.svg"))), 3)

    def test_rejects_bad_names_and_invalid_documents(self):
        for files in ({}, {"../PSALM_17.svg": svg()}, {"PSALM_1.svg": b"<xml/>"}):
            with self.subTest(files=files), self.assertRaises(ValueError):
                stage_psalm_tones.deduplicate(files)

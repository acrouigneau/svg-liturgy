"""Regression guard for the optional compact hymnal distribution."""
import importlib.util
import json
from hashlib import sha256
from pathlib import Path
import tempfile
import unittest
from xml.etree import ElementTree as ET


ROOT = Path(__file__).resolve().parents[1]
spec = importlib.util.spec_from_file_location(
    "compact_hymnal", ROOT / "hymnaire-source/prepare-compact-svgs.py")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

SVG = "{http://www.w3.org/2000/svg}"
HREF = "{http://www.w3.org/1999/xlink}href"


def expand_compact(svg: bytes) -> str:
    """Reverse only the optimization's <use> references to their source path."""
    root = ET.fromstring(svg)
    defs = {e.attrib["id"]: e.attrib["d"] for e in root.findall(
        ".//" + SVG + "defs/" + SVG + "path") if "id" in e.attrib}
    for ref in root.iter(SVG + "use"):
        # All newly generated <use> elements refer to exact glyph definitions.
        target = ref.attrib.pop(HREF)
        assert target.startswith("#"), target
        ref.tag = SVG + "path"
        ref.set("d", defs[target[1:]])
    return ET.canonicalize(ET.tostring(root))


class HymnaireCompactTest(unittest.TestCase):
    def test_every_changed_svg_reverses_to_exact_original_xml(self):
        changed = 0
        for path in sorted((ROOT / "assets/hymnaire/scores").glob("*.svg")):
            original = path.read_bytes()
            compact = module.compact(original)
            if original == compact:
                continue
            changed += 1
            with self.subTest(path=path.name):
                self.assertEqual(expand_compact(compact),
                                 ET.canonicalize(ET.tostring(ET.fromstring(original))))
        self.assertGreater(changed, 0, "test must exercise the optimization")

    def test_stage_preserves_catalogue_links_and_updates_only_hashes(self):
        original = ROOT / "assets/hymnaire"
        with tempfile.TemporaryDirectory() as temp:
            compact = Path(temp) / "compact"
            module.stage(original, compact)
            source_catalogue = json.loads((original / "catalogue.json").read_text())
            candidate = json.loads((compact / "catalogue.json").read_text())
            for table in ("partitions", "partitionsAdaptees", "modelesPhotos"):
                for key, row in candidate[table].items():
                    self.assertEqual(sha256((compact / row["svg"]).read_bytes()).hexdigest(),
                                     row["sha256"], key)
                    row["sha256"] = source_catalogue[table][key]["sha256"]
            self.assertEqual(candidate, source_catalogue)
            self.assertEqual((compact / "traductions-fr.json").read_bytes(),
                             (original / "traductions-fr.json").read_bytes())

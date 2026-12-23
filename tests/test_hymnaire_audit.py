"""Check that the corpus audit detects realistic data-integrity regressions."""
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
AUDIT = ROOT / 'hymnaire-source' / 'audit-first-strophes.py'


class HymnaireAuditTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.root = Path(self.tmp.name)
        self.assets = self.root / 'assets' / 'hymnaire'
        self.assets.mkdir(parents=True)
        self.source = self.root / 'hymnaire-source'
        self.source.mkdir()
        # Link unchanged score files; only catalogue/translation copies are edited.
        (self.assets / 'scores').symlink_to(ROOT / 'assets/hymnaire/scores', target_is_directory=True)
        (self.source / 'gabc').symlink_to(ROOT / 'hymnaire-source/gabc', target_is_directory=True)
        for name in ('catalogue.json', 'traductions-fr.json'):
            shutil.copyfile(ROOT / 'assets/hymnaire' / name, self.assets / name)

    def mutate(self, name, edit):
        path = self.assets / name
        data = json.loads(path.read_text(encoding='utf-8'))
        edit(data)
        path.write_text(json.dumps(data, ensure_ascii=False), encoding='utf-8')

    def run_audit(self):
        return subprocess.run([sys.executable, AUDIT], cwd=self.root, capture_output=True, text=True)

    def test_reference_corpus(self):
        result = self.run_audit()
        self.assertEqual(result.returncode, 0, result.stderr)

    def test_offset_shift_in_later_stanza_is_detected(self):
        def edit(data):
            elision = data['hymnes']['verbum-supernum-prodiens-avent']['strophes'][1]['elisions'][0]
            elision['debut'] += 1
            elision['fin'] += 1
        self.mutate('catalogue.json', edit)
        result = self.run_audit()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('line[start:end]', result.stderr)

    def test_missing_model_hash_is_detected(self):
        self.mutate('catalogue.json', lambda d: d['modelesPhotos']['quem-terra-pontus-aethera'].__setitem__('sha256', '0' * 64))
        result = self.run_audit()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('quem-terra-pontus-aethera', result.stderr)

    def test_wrong_adaptation_selection_is_detected(self):
        self.mutate('catalogue.json', lambda d: d['adaptationsPremiereStrophe']['hs-p008-01'].__setitem__(
            'hs-p003-01', 'radix-iesse-iam-floruit-sur-quem-terra-pontus-aethera'))
        result = self.run_audit()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('hs-p008-01', result.stderr)

    def test_missing_french_stanza_is_detected(self):
        self.mutate('traductions-fr.json', lambda d: d['hymnes']['conditor-alme-siderum']['strophes'].pop('6'))
        result = self.run_audit()
        self.assertNotEqual(result.returncode, 0)
        self.assertIn('conditor-alme-siderum', result.stderr)


if __name__ == '__main__':
    unittest.main()

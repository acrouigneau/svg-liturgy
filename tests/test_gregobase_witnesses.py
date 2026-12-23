"""Protect the precise, print-verified Vox clara exception."""
import importlib.util
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[1]
SPEC = importlib.util.spec_from_file_location(
    'audit_gregobase_witnesses', ROOT / 'hymnaire-source/audit-gregobase-witnesses.py'
)
AUDIT = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(AUDIT)


class GregoBaseWitnessTests(unittest.TestCase):
    def setUp(self):
        self.slug = 'vox-clara-ecce-intonat'
        self.score = (ROOT / 'hymnaire-source/gabc' / (self.slug + '.gabc')).read_text().split('%%', 1)[1]
        self.witness = self.score.replace('gén(h)tur(fh)', 'gén(h)(h)tur(fh)', 1)
        self.assertNotEqual(self.score, self.witness)

    def compare(self, local=None, source=None, slug=None, witness_id=20362):
        return AUDIT.classify_first_strophe(
            slug or self.slug, witness_id, local or self.score, source or self.witness
        )

    def test_exact_print_verified_duplicate(self):
        self.assertEqual(self.compare(), 'print_verified')

    def test_no_exception_for_other_witness_or_score(self):
        self.assertEqual(self.compare(witness_id=15711), 'different')
        self.assertEqual(self.compare(slug='unrelated'), 'different')

    def test_additional_pitch_mutation_is_not_hidden(self):
        self.assertEqual(self.compare(local=self.score.replace('cla(e)', 'cla(f)', 1)), 'different')
        self.assertEqual(self.compare(source=self.witness.replace('cla(e)', 'cla(f)', 1)), 'different')

    def test_corrected_upstream_is_identical(self):
        self.assertEqual(self.compare(source=self.score), 'same')


if __name__ == '__main__':
    unittest.main()

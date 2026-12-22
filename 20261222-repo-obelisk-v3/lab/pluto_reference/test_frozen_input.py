"""The real input must pass; each negative case changes only a temporary copy."""
import hashlib
import json
from pathlib import Path
import tempfile
import unittest

from .frozen_input import MANIFEST, PLACEMENT, ROOT, load_frozen_placement


class FrozenPlacementTest(unittest.TestCase):
    def test_real_input(self):
        fit, ref = load_frozen_placement()
        manifest_bytes = (ROOT / MANIFEST).read_bytes()
        entry = json.loads(manifest_bytes)['placement']
        self.assertEqual(ref, {'path': MANIFEST.as_posix(), 'sha256': hashlib.sha256(manifest_bytes).hexdigest()})
        self.assertEqual([cell['id'] for cell in fit['cells']], entry['ordered_cell_ids'])
        self.assertEqual(len(set(entry['ordered_cell_ids'])), 8)

    def test_portable_without_run_archive(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for rel in (MANIFEST, PLACEMENT):
                dest = root / rel
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes((ROOT / rel).read_bytes())
            self.assertFalse((root / '.arkenos').exists())
            self.assertEqual(load_frozen_placement(root), load_frozen_placement())

    def check_rejection(self, reason, mutate):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            manifest = json.loads((ROOT / MANIFEST).read_bytes())
            raw = (ROOT / PLACEMENT).read_bytes()
            raw = mutate(manifest, raw)
            for dest, data in [(MANIFEST, json.dumps(manifest).encode()), (PLACEMENT, raw)]:
                path = root / dest
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(data)
            with self.assertRaisesRegex(ValueError, reason):
                load_frozen_placement(root)

    def test_swapped_order_with_unchanged_file_hash(self):
        def swap(manifest, raw):
            ids = manifest['placement']['ordered_cell_ids']
            ids[0], ids[1] = ids[1], ids[0]
            return raw
        self.check_rejection('cell ID order mismatch', swap)

    def test_changed_bytes_with_unchanged_json_and_embedded_hash(self):
        self.check_rejection('raw-file SHA-256 mismatch', lambda manifest, raw: raw + b'\n')


if __name__ == '__main__':
    unittest.main()

"""Check the Pluto run's shared placement without fitting or simulating.

Run from the repository root: python3 -m lab.pluto_reference.frozen_input
"""
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
MANIFEST = Path('lab/pluto_reference/frozen-input-manifest.json')
PLACEMENT = 'lab/pluto_reference/placement.json'
BRANCHES = ('historical', 'no_drive', 'semantic_blind',
            'alpha_plus_one', 'plus_one_no_drive', 'plus_one_blind')


def load_frozen_placement(root=ROOT):
    """Return (fit parsed from the verified bytes, manifest path/hash for output lineage)."""
    root = Path(root)
    manifest_bytes = (root / MANIFEST).read_bytes()
    manifest = json.loads(manifest_bytes)
    if manifest['schema'] != 'pluto-frozen-inputs/1':
        raise ValueError('unsupported frozen input manifest')
    if sorted(manifest['applies_to_branches']) != sorted(BRANCHES):
        raise ValueError('expected exactly the six declared Pluto branches')
    entry = manifest['placement']
    if entry['path'] != PLACEMENT:
        raise ValueError('unexpected frozen placement path')
    raw = (root / entry['path']).read_bytes()
    if hashlib.sha256(raw).hexdigest() != entry['sha256']:
        raise ValueError('placement raw-file SHA-256 mismatch')
    fit = json.loads(raw)
    ids = [cell['id'] for cell in fit['cells']]
    if len(ids) != 8 or not all(isinstance(i, str) and i for i in ids) or len(set(ids)) != 8:
        raise ValueError('expected eight distinct nonempty placement cell IDs')
    if ids != entry['ordered_cell_ids']:
        raise ValueError('placement cell ID order mismatch')
    if fit['fit_sha256'] != entry['embedded_fit_sha256']:
        raise ValueError('embedded placement fit_sha256 mismatch')
    return fit, {'path': MANIFEST.as_posix(), 'sha256': hashlib.sha256(manifest_bytes).hexdigest()}


if __name__ == '__main__':
    fit, ref = load_frozen_placement()
    print(f"OK: {ref['path']}: exact placement bytes and {len(fit['cells'])} ordered IDs verified")

# tracker #61: compare the pinned snapshot in test_claims_register.py with check --statements' entries at this checkout.
# In-memory only (cr.build returns rows; nothing is written). Prints the new snapshot lines for the re-pin.
import sys, hashlib
from pathlib import Path
sys.path.insert(0, str(Path(sys.argv[1]) / '.github/scripts'))
import claims_register as cr, test_claims_register as t
reg = cr.OBELISK / cr.REGISTER_PATH
print('register sha256 before', hashlib.sha256(reg.read_bytes()).hexdigest())
result, entries, committed, rebuilt, errors = t.statement_result(cr.OBELISK)
print('errors', errors)
print('entries', len(entries), 'pinned', len(t.KNOWN_ENTRIES))
print('committed map', cr.map_sha(committed), 'pinned', t.KNOWN_COMMITTED_MAP)
print('rebuild map  ', cr.map_sha(rebuilt), 'pinned', t.KNOWN_REBUILD_MAP)
print('new or changed:'); [print('  ', e) for e in sorted(set(entries) - set(t.KNOWN_ENTRIES))]
print('gone or changed:'); [print('  ', e) for e in sorted(set(t.KNOWN_ENTRIES) - set(entries))]
print('register sha256 after', hashlib.sha256(reg.read_bytes()).hexdigest())

from pathlib import Path
import json,statistics
jobs={f.stem:json.loads(f.read_text()) for f in sorted(Path('ledger').glob('*.json'))}
def total(names):
print(json.dumps(dict(recorded=total(jobs),before_replay=total([j for j in jobs if not j.startswith('remote')]),single_pass=total("prepare graph fold core device renewal".split())),indent=2))

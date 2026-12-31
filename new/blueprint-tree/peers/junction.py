"""Compare returned native values separately from the host's source and proof evidence."""
import json, os, subprocess
from pathlib import Path

src = Path(__file__).with_name('JunctionCheck.obl')
r = json.loads(subprocess.check_output([os.environ['B'], 'run', str(src)]))['payload']['result']
v = r['values']
assert r['all_satisfied'] and len(r['judgments']) == 10
assert v['one'] == v['alt'] == v['three']
assert v['pq'] == v['two'] == v['four']
assert v['one'] != v['two'] and v['pq'] != v['ps']
for a in ('one','alt','pq','ps','two','four'):
    print(a, v[a])
for j in r['judgments']:
    print(j['goal'],j['verdict'],j['evidence']['status'])

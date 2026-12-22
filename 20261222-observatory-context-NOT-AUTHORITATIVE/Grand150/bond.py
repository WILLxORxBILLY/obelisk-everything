from check import kernel,run
from pathlib import Path
import json
paths=sorted(Path('/Users/will/open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/dual-bond-memory-0f42').glob('*.obl'))
assert len(paths)==4
r=[run(p) for p in paths]
assert all(r)
print(sum(x['checks'] for x in r))
Path('bond.json').write_text(json.dumps(r,indent=1))

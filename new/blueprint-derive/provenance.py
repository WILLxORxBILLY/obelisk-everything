"""Checkout-only. Check historical pins without feeding old results to synthesis."""
import subprocess as sp,hashlib,json
from pathlib import Path
here=Path(__file__).resolve().parent
alg='0915b42525b9813d12ab2dc58effe1f08fc95a93'
old='c1f933a5861ad81c6aa9864153a18506f087e9bc:new/blueprint-transfer/'
def get(s):return sp.check_output(['git','show',s],cwd=here)
assert get(alg+':algorithm-20261223/ALGORITHM.md')==(here/'pins/ALGORITHM.md').read_bytes()
for name in ['service.rs','native.rs']:
    assert get(old+'runtime/'+name)==(here/'pins'/name).read_bytes()
for line in (here/'core/UPSTREAM.git').read_text().splitlines():
    p=line.split('\t')[1]
    assert get(alg+':'+p)==(here/'core/upstream'/Path(p).name).read_bytes()
live=get(old+'evidence/live.jsonl')
assert hashlib.sha256(live).hexdigest()=='b7084c0fec91b84b3e485af48661c2e32ca856e714291e0c099e5aeee469da59'
assert sorted({json.loads(l)['word'] for l in live.splitlines()})==json.loads((here/'contract.json').read_text())['cases']
assert get(old+'controller.tsv')==(here/'generated/controller.tsv').read_bytes()
print('Method, three Core sources, two Rust pins, ordered admissions and regenerated controller agree with both commits.')

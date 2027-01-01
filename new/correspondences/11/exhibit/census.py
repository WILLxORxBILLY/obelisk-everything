"""Independent phase census via cyclic bitsets, and link checks for every display row."""
from pathlib import Path
import json
d=json.loads(Path('tables.json').read_bytes())
A=[int(s[::-1],2) for s in d['hits']]
m=(1<<512)-1
def at(x,k):
    return ((x>>k)|(x<<(512-k)))&m
E=d['E']
assert len(E)==526
hs=[A[i]&A[j]for i,j in E]
assert not any(x&at(x,1)for x in hs)
good=[x&at(x,3) for x in hs]
assert sum(g.bit_count()for g in good)==10780 and sum(map(bool,good))==432
for i in range(512):
    assert [j for j,g in enumerate(good) if g>>i&1]==d['lag'][i]
assert (min(map(len,d['lag'])),max(map(len,d['lag'])))==(2,74)
assert len(d['lag'][89])==2 and len(d['lag'][57])==74
assert [sum(not any(c[:k]) for c in d['checks'])for k in range(8)]==[256,136,72,40,20,10,4,1]
assert sum(len(p)-1 for p in d['keys'])==353
assert len(set(map(tuple,d['basis'])))==247
parts=json.loads(Path('assembly.json').read_bytes())['parts']
assert len(parts)==15
assert {int(n.split('_')[1])for n in parts if n.startswith('axis_')}==set(d['H'])
for n,f in parts.items():
    if n.startswith('edge_'):
        a,b=f['endpoints']
        assert a^b==int(n.split('_')[1]) and a^b in d['S']
print('PASS lag bitsets 10780, extrema 2 / 74, all 512 rows, translations, selectors, CAD identifiers')

"""Check an adjacent study's published replay ledger, without invoking its code."""
from pathlib import Path
from collections import Counter
from itertools import product
import json,hashlib
W=Path(__file__).resolve().parent.parent
O=W/'Observatory-01a289a3'
R=W/'house-29203/network/meaning/registry.json'
K=W/'house-29203/network/sovereign/kernel.py'
EXE=W/'fundamental-9d56c052/.local/target/debug/obelisk-lang'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
files=[R,K,EXE,O/'replay.json',O/'evidence.json',O/'witness.py',O/'replay.py']
ledger=json.loads(files[3].read_bytes())
reg=json.loads(R.read_bytes())
assert sha(EXE)==reg['engine'] and reg['engine'] in K.read_text()
assert len(set(t[0] for t in ledger))==len(ledger)==len(reg['programs'])
for p,n,status,h in ledger:
 r=reg['programs'][p]
 assert status=='match' and n==r['judgments'] and h==r['receipt']
 assert r['sha256']==sha(R.parent/p)
ev=json.loads(files[4].read_bytes())
assert ev['pin']==reg['engine']
# Reconstruct the ownership counts directly from partial functions.
def mask(key):
 return sum(1<<v for v in range(16) if all(a=='u' or int(a)==((v>>i)&1) for i,a in enumerate(key)))
m={''.join(key):mask(key) for key in product('u01',repeat=4)}
assert len(set(m.values()))==81 and m=={k:b for k,b,*_ in ev['expressions']}
hist=Counter(a&b for a in m.values() for b in m.values())
assert hist[0]==9**4-7**4==ev['conflicts']
for k,b in m.items():assert hist[b]==3**(4-k.count('u'))
extra=(max(v for k,v in hist.items() if k)-1).bit_length()
print(json.dumps(dict(hashes={str(p.relative_to(W)):sha(p) for p in files},programs=len(ledger),
 requested=sum(t[1] for t in ledger),matching_receipt_ids=len(ledger),owners=dict(
 partial=len(m),combinations=sum(hist.values()),conflicts=hist[0],compatible=sum(hist.values())-hist[0],
 distinct_pools=len(hist),compatible_pool_frequencies=sorted(Counter(v for k,v in hist.items() if k).items()),
 extra_fixed_bits=extra)),indent=2))

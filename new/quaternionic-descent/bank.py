"""Produce the signed bank from eight input profiles. No census or multiplication table required."""
from ast import literal_eval
from functools import cache
from itertools import combinations
from pathlib import Path
import json

here = Path(__file__).resolve().parent
rows = literal_eval((here/'chart.txt').read_text().split('J8 = ')[1].splitlines()[0])
V = range(1 << len(rows))
axes = [1 << i for i in range(len(rows))]

@cache
def profile(x):
    if not x:
        return 0
    a = x & -x
    return rows[a.bit_length()-1] ^ profile(x ^ a)

def B(x,y):
    return (profile(x) & y).bit_count() % 2

@cache
def eta(x,y):
    return sum((y & ((a-1) & r | a)).bit_count() for a,r in zip(axes,rows) if x & a) % 2

def q(x):
    return eta(x,x)

def span(base):
    s = {0}
    for x in base:
        s |= {v^x for v in s}
    return sorted(s)

assert len(set(map(profile,V))) == len(V)
assert all(B(a,b)==B(b,a) and not B(a,a) for a in axes for b in axes)
# profiles are all that is used for production, including decoding new names
decode = {profile(x): x for x in V}
seen = set()
present = set(axes)
layers = [axes]
parents = {}
while True:
    fresh = set()
    for a,b in combinations(sorted(present),2):
        if (a,b) in seen:
            continue
        seen.add((a,b))
        if B(a,b):
            v = decode[profile(a)^profile(b)]
            if v not in present:
                parents.setdefault(v,[a,b])
                fresh.add(v)
    if not fresh:
        break
    present |= fresh
    layers.append(sorted(fresh))
actors = sorted(present)
assert actors == [x for x in V if q(x)]
assert len(seen)==7140 and list(map(len,layers))==[8,12,48,52]
planes = sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(actors,2) if B(a,b)})
assert len(planes)==1120
settings = [167,136,13,184,53,138,128,42,113,229]
assert set(settings)<=present

if __name__=='__main__':
    bank = dict(rows=rows,layers=layers,parents=parents,tests=len(seen),actors=actors,settings=settings)
    (here/'bank.json').write_text(json.dumps(bank,sort_keys=True)+'\n')
    print('retained',list(map(len,layers)),'new per layer;',len(seen),'tests;',len(planes),'planes')

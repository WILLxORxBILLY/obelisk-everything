from bank import *
from roots import *
import os
d=Path(os.getenv("DATA","data"))
hist=json.loads((d/'hist.json').read_bytes())
for k in [3,4]:
    assert hist[str(k)]=={r.split()[1]:int(r.split()[2]) for r in open('orbit.log') if r.startswith(str(int(k==3))+' ')}
wins=json.loads((d/'minima.json').read_bytes())
routes=json.loads(Path('../discovery-37/routes.json').read_bytes())
seen=set()
for w in wins:
    c=w['center']
    p=frozenset(r[0] for r in w['plan'])
    assert p not in seen and len(p)==38 and c not in p
    seen.add(p)
    assert all(route==routes[str(v)] for v,*route in w['plan'])
    assert sum(len(r[2]) for r in w['plan'])==55
    assert all(len(g&p)==4+2*(c in g) and len(span(g&p))==16 for g in L)
    assert len({bytes(A[v][j] for v in p) for j in range(4320)})==4320
assert len(seen)==6 and sum(w['paths'] for w in wins)==42480
for line in open('completions.txt'):
    i,n,a,b,*points=map(int,line.split())
    outer={v for v in points if B(v,a)}
    assert len(outer)==8 and all(B(v,w) for v in outer for w in outer if w!=v)
    assert all(v^a in points for v in set(points)-outer)
print('both histograms identical; six distinct minimizers at 55; 42480 shortest route assignments')

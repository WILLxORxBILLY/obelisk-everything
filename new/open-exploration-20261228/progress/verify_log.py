"""Check orbit sizes and analytical positive certificates separately from the LP."""
from pathlib import Path
from learning import V, orbit, span, forced, locked, hit, P
from collections import Counter
import json
cert=json.loads(Path('obstructions.json').read_text())
def check_negative(Y,c):
    L=set(c['locked'])
    assert L and L<=V
    rows=c['margins']
    assert len(set(map(tuple,rows)))>=2
    common=set(V)
    for m in rows:
        assert len(m)==15 and all(type(a) is int for a in m)
        assert {i for i in V if m[i-1]>0}==Y
        assert all(m[i-1]==rows[0][i-1] for i in V-L)
        n={x:sum(m[y-1] for y in P[x]) for x in V}
        assert min(n.values())>=0
        assert all(sum((2*hit(x,y)-1)*n[x] for x in V)==8*m[y-1] for y in V)
        common.intersection_update(x for x in V if n[x])
    assert all(hit(x,y)==(y in Y) for x in common for y in L)

seen=set()
totals=Counter()
for row in Path("learning.log").read_text().splitlines()[1:-1]:
    mask,size,count,nf,nl,kind,rest=row.split(maxsplit=6)
    Y=frozenset(y for y in V if int(mask,16)>>(y-1)&1)
    O=orbit(Y)
    assert not seen.intersection(O)
    seen.update(O)
    F=frozenset(x for x in V if forced(Y,x))
    L=locked(Y,F)
    assert [len(Y),len(O),len(F),len(L)]==list(map(int,(size,count,nf,nl)))
    if kind=='learn':
        a,b=sorted(L)
        assert (a in Y)==(b in Y) and (a^b) in Y and len(span(Y))==16
        print('two newly measurable probes',mask,a,b,'sum',a^b)
    elif kind=='direct':
        assert F and not L
    elif kind=='blocked':
        assert not F
    else:
        assert kind=='ambiguous' and F and L
        check_negative(Y,cert.pop(mask))
    # Check the explicit omission construction by inverting the row margins.
    for x in V-F:
        U=span(Y-P[x])
        m={y:(len(Y)+1 if y in Y-P[x] else 0) for y in V}
        for y in Y&P[x]:
            m[y]=1
            z=min((y^u) for u in U if y^u not in Y)
            m[z]-=1
        n={v:sum(m[y] for y in P[v]) for v in V}
        assert min(n.values())>=0 and n[x]==0
        for y in V:
            assert sum((2*hit(v,y)-1)*n[v] for v in V)==8*m[y]
    totals[kind]+=len(O)
assert len(seen)==32767 and not cert
print(totals)

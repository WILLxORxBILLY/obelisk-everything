"""Cross-run the actual Rust executable, independent actor enumeration and native evidence."""
from itertools import product
from pathlib import Path
from functools import cache
from math import prod
import sys,subprocess as sp,json,random
here=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(here/'proofs'))
from preflight import preflight
def run(keys):
    inp=''.join(' '.join(map(str,x))+'\n' for x in keys)
    t=[json.loads(s) for s in sp.check_output([sys.argv[1]],input=inp.encode()).splitlines()]
    assert len(t)==len(keys)
    return t
def check(v,z):
    @cache
    def literal(c):
        if not any(c):return 1,0
        ans=[0,0]
        for i,q in enumerate(c):
            if q==0:continue
            if (v[i]>0) ^ ((sum(abs(x) for x in v)-sum(c)-abs(v[i])+q)&1):
                u=c[:i]+(q-1,)+c[i+1:]
                a=literal(u)
                flip=sum(c[:i])%2
                ans[0]+=a[flip];ans[1]+=a[1^flip]
        return tuple(ans)
    e,o=literal(tuple(map(abs,v)))
    assert (e,o,e+o,e-o)==tuple(int(z[k]) for k in ['even','odd','total','delta']),(v,z,e,o)
    literal.cache_clear()
def cells(v):
    return preflight(tuple(int(x>0) for x in v),tuple(map(abs,v)))
def verify():
    rows=json.loads((here/'native/evidence/counts.json').read_text())
    keys=[tuple(q if mask>>i&1 else -q for i,q in enumerate(r[:4])) for mask,*r in rows]
    for z,v,r in zip(run(keys),keys,rows):
        check(v,z)
        assert r[5:]==[int(z[k]) for k in ['even','odd','total']]
        assert cells(v)<=z['states']
    print('Rust, labelled forward and E/U answer panels',len(keys))
    gen=json.loads((here/'native/evidence/grouped.json').read_text())
    for mask,rows in gen['outputs']:
        states=[tuple(abs(a) if (mask>>int(a<0))&1 else -abs(a) for a in bank) for bank in gen['banks']]
        for v,z,channels in zip(states,run(states),rows,strict=True):
            check(v,z)
            assert channels==[int(z[k]) for k in ['even','odd','total']]
    print('Native two-partition DAG vs Rust and independent forward triples',len(gen['banks'])*len(gen['outputs']))
    R=random.Random(2701)
    keys=[tuple(R.choice((-1,1))*R.randrange(0,7) for i in range(R.randrange(0,7))) for _ in range(1152)]
    for z,v in zip(run(keys),keys):check(v,z)
    print('Mixed and reordered, 0 to 6 actors through quota 6',len(keys))
    cases=[(2,-2,2,-2),(3,-3,2,-2),(-3,3,2,-2),(3,-2,1,-2),(2,2,-2),(1,-1,1,-1)]
    cases += [tuple(x for j in range(1,n+1) for x in (j,-j)) for n in range(1,8)]
    cases += [(2,-2)*n for n in (8,16,32)]
    cases += [(q,-q,2,-2,2,-2) for q in (12,24,48)]
    for v,z in zip(cases,run(cases)):
        z.update(quotas=v,paid=sum(map(abs,v)),grid=prod(abs(x)+1 for x in v),live=cells(v))
        assert z['live']<=z['states']
        print(json.dumps(z,separators=(',',':')))
    print('PASS')
if __name__=='__main__': verify()

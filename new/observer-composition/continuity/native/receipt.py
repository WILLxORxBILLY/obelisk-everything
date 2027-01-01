"""All input actors, exact certificate sizes, no hidden initial source flag."""
import json,sys
from pathlib import Path
J={2:[2,1],6:[36,20,11,4,2,1],8:[22,41,73,134,97,146,148,104]}
def audit(n):
    values=range(1<<n)
    t,v=(1,2)if n==2 else (7,32)
    m=t^v
    def b(u,w):
        return sum((w&c).bit_count()for j,c in enumerate(J[n])if u>>j&1)%2
    assert b(v,t)==1 and all(b(u,u)==0 for u in values)
    def result(a):
        return a*b(a,t)
    # Every nonzero response occurs, and the permitted nonzero response
    # set is an affine translate of the perpendicular.
    H={result(u)for u in values}-{0}
    assert H=={w for w in values if b(w,t)}
    forbidden={u for u in values if b(v,result(u))==1}
    assert len(H)==1<<(n-1) and len(forbidden)==1<<(n-2) and m in forbidden and v not in forbidden
    # Generate a valid panel by extending t and v.
    P=[v];span={0,t,v,m}
    for a in values:
        if a not in span:
            P.append(a);span|={u^a for u in span}
    assert len(P)==n-1 and len(span)==len(values)
    viable=[]
    for j in range(len(P)+1):
        keep=[u for u in values if all(b(p,result(u))==b(p,m)for p in P[:j])]
        viable.append(len(keep))
    assert viable==[1<<n]+[1<<(n-1-i)for i in range(1,n)]
    assert keep==[m]
    # On any clean launch, replacing v by its mark and conjugating by t
    # reproduces the old action. Unmarked impostor differs on every hit.
    def turn(a,x):return x^(a*b(a,x))
    for x in values:
        assert turn(t,turn(m,turn(t,x)))==turn(v,x)
        assert (turn(t,turn(v,turn(t,x)))!=turn(v,x))==bool(b(v,x)or b(t,x))
    # For the original target t, the only uncorrected successful actor
    # is the original v. A new distinguishing value forces a correction.
    assert [a for a in values if turn(a,t)==m]==[v]
    return dict(t=t,v=v,m=m,panel=P,viable=viable,
                impostor=min(forbidden-{m},default=None))
d={n:audit(n) for n in J}
s=json.dumps(d,sort_keys=True,indent=2)+'\n'
if '--record'in sys.argv:Path('receipt.json').write_text(s)
assert Path('receipt.json').read_text()==s
print('Marker census',d)

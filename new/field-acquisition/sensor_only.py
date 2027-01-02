"""Use one fixed parity sensor even for omission diagnosis. Requires dirty parity."""
from itertools import product
from carry import certify,actors
from synthesis import turn,dot,pack,encode,OLD
import json

PROBES={2:[0,2,9,23,36],63:[0,1,3,8,17,37]}

def shifts(b):
    a=PROBES[b]
    out=[x^y for x,y in zip(a,a[1:])]
    assert all(dot(b,z) for z in out)
    return out

def tag(b,d):return pack(dot(r,d) for r in PROBES[b])
def offset(b,d):return xor_all(z for z in shifts(b) if dot(z,d))
def xor_all(xs):
    a=0
    for x in xs:a^=x
    return a

def table(p):
    b=p['sensor']
    m=len(PROBES[b])
    T={}
    for i,(d,_) in enumerate(p['effects'][1::2]):
        x=tag(b,d)
        assert x not in T and 2<=x.bit_count()<=m-2
        T[x]=i
    return T

def audit(b):
    p=certify(b)
    code=table(p)
    g=actors(p)
    L=len(g)
    m=len(PROBES[b])
    q=L//2
    dec={encode(s,OLD)^e:s for s in range(64) for e in [0]+[1<<j for j in range(10)]}
    counts=dict(clean=0,skip=0,flip=0,repair=0)
    for s,(skip,flip) in product(range(64),[(-1,-1)]+[(j,-1) for j in range(L+m-1)]+[(-1,j) for j in range(q+m)]):
        counts['skip' if skip>=0 else 'flip' if flip>=0 else 'clean']+=1
        z=(0,s)
        seen={}
        for j,a in enumerate(g):
            if j%2==0:seen[p['masks'][j//2]]=dot(b,z[1])^(flip==j//2)
            if skip!=j:z=turn(a,z)
        ans=pack(seen[a] for a in OLD)
        probe=[dot(b,z[1])^(flip==q)]
        for j,v in enumerate(shifts(b)):
            if skip!=L+j:z=turn((0,v),z)
            probe.append(dot(b,z[1])^(flip==q+j+1))
        label=pack(t^probe[0] for t in probe)
        if label in code:
            counts['repair']+=1
            i=code[label]
            a=p['masks'][i]
            d=p['effects'][2*i+1][0]
            c=offset(b,d)
            v=b&-b
            split=(a^b,v)
            z=turn(split,z)
            observed=dot(b,z[1])
            z=turn(split,z)
            bit=observed^dot(v,d)^dot(a,c)^seen[a]
            idx=1+2*i+(bit^dot(a,p['effects'][2*i+1][1]))
            assert idx==skip+1
            z=turn((d,p['effects'][idx][1]^c),z)
            ans^=p['patches'][idx]
            assert ans==encode(s,OLD)
        assert z==(0,s) and dec[ans]==s
    assert counts['repair']==32*L
    return dict(sensor=b,prefix=PROBES[b],shifts=shifts(b),tags=code,
                scheduled_turns=L+m-1,active_turns=L+m+2,
                scheduled_calls=q+m,active_calls=q+m+1,counts=counts)
if __name__=='__main__':print(json.dumps([audit(b) for b in PROBES],indent=2))

"""Independent exact tests for the precommitment game, spectral budgets and inverse."""
from fractions import Fraction as Q
from itertools import combinations,product
from collections import Counter
from pathlib import Path
import json,sys
from sympy import Matrix, eye, sqrt, I, Rational, cos,pi,simplify
from flint import arb,ctx
ctx.prec=160

def classical(n):
    C=list(combinations(range(n),2))
    losses=[Q(0)]*(n+1)
    for f in product((0,1),repeat=n):
        s=sum(f)
        for x in range(n):
            e=Q(0)
            for i,j in C:
                if x in (i,j) and f[i]!=f[j]:
                    # the split pair uses a bias depending on the full request
                    e+=Q(s if f[x] else n-s,n)
            e/=len(C)
            assert e==Q(s*(n-s),n*len(C))
            losses[s]=max(losses[s],e)
    return list(map(str,losses))
out={'classical':{n:classical(n) for n in range(3,10)}}
# Enumerate the adversary's lower-bound game independently, for every encoder.
tested=0
for n in range(3,7):
    challenges=list(combinations(range(n),n//2))
    best=1
    for code in product(range(n-1),repeat=n):
        blocks=[{i for i in range(n) if code[i]==k} for k in range(n-1)]
        err=sum(min(len(b.intersection(s)),len(b.difference(s))) for s in challenges for b in blocks)
        best=min(best,Q(err,n*len(challenges)))
        tested+=1
    assert best==Q(out['classical'][n][n//2])
out['dual_codes']=tested

def zero(M):return all(simplify(x)==0 for x in M)
def pure(v):return v*v.H
# Trine, tetrahedron and equatorial square. Test positivity and all cross cells.
X,Y,Z=Matrix([[0,1],[1,0]]),Matrix([[0,-I],[I,0]]),Matrix([[1,0],[0,-1]])
trine=[(1,0,0),(-Rational(1,2),sqrt(3)/2,0),(-Rational(1,2),-sqrt(3)/2,0)]
tetra=[tuple(a/sqrt(3) for a in v) for v in product((1,-1),repeat=3) if v[0]*v[1]*v[2]==1]
square=[(1,0,0),(0,1,0),(-1,0,0),(0,-1,0)]
out['qubits']={}
for name,vs,den,ph in [('trine',trine,5,(-1+I*sqrt(3))/2),('tetrahedron',tetra,4,None),('square',square,3,I)]:
    M=[(eye(2)+x*X+y*Y+z*Z)/2 for x,y,z in vs]
    assert zero(sum(M,0*X)-len(M)*eye(2)/2)
    for i,r in enumerate(M):
        assert r.H==r and r.trace()==1 and zero(r*r-r)
        if ph is not None:
            U=Matrix.diag(1,ph)
            assert zero(U*r*U.H-M[(i+1)%len(M)]) and zero(U.H*U-eye(2))
    tab=[[Q(simplify((s*r).trace()))*Q(den-1,den) for r in M] for s in M]
    for i,row in enumerate(tab):
        assert row[i]==Q(den-1,den) and max(row[:i]+row[i+1:])==Q(1,den)
    out['qubits'][name]={'yes':[list(map(str,x)) for x in tab],'error':f'1/{den}','period':len(M) if ph is not None else None}
# Cyclic equality via enumeration of every candidate spectral set containing zero
sets=[]
for n in range(3,16):
    for d in range(2,min(n,7)):
        witnesses=[]
        for tail in combinations(range(1,n),d-1):
            J=(0,)+tail
            counts=Counter((x-y)%n for x in J for y in J if x!=y)
            if all(counts[h]*(n-1)==d*(d-1) for h in range(1,n)):
                witnesses.append(J)
        eta=Q(n-d,d*(n-1)+n-d)
        sets.append(dict(n=n,d=d,eta=str(eta),count=len(witnesses),J=witnesses[0] if witnesses else []))
assert next(k for k in sets if (k['n'],k['d'])==(7,3))['J']==(0,1,3)
assert all(not k['J'] for k in sets if k['d']==2 and k['n']>3)
out['cyclic']=sets
# Directed intervals, ceiling and floor independently checked.
rows=[]
for n in range(3,32):
    c=(arb.pi()/n).cos()**2
    e=c/(1+c)
    if n in [3,4]:
        v=Q(1,5 if n==3 else 3)
        assert e.contains(arb(1)/v.denominator)
        bounds=[str(v)]*2
    else:
        k=int(float(e)*10**12)
        assert e*10**12>k and e*10**12<k+1
        bounds=[str(Q(j,10**12)) for j in [k,k+1]]
    rows.append([n,bounds])
out['qubit_cycle']=rows
f=Path('certificates/design.json')
s=json.dumps(out,sort_keys=True,separators=(',',':'))+'\n'
if '--write' in sys.argv:f.write_text(s)
assert f.read_text()==s
print(tested,'encoders tested against the dual game, all subset queries through n=9, 3 qubit tables,',len(sets),'spectral menus')

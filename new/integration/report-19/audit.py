from fractions import Fraction as Q
from math import factorial,comb
from itertools import combinations
from functools import reduce, lru_cache
from operator import xor
from pathlib import Path
import json,sys

def save(name,obj):
    p=Path('certificates/'+name+'.json')
    s=json.dumps(obj,sort_keys=True,separators=(',',':'))+'\n'
    if '--write'in sys.argv:p.write_text(s)
    assert p.read_text()==s
def dot(a,b):return (a&b).bit_count()&1
def add(t):return reduce(xor,t,0)
def axes(n):return [1<<j for j in range(n)]
def mix(A,x):return add(a for j,a in enumerate(A) if x>>j&1)
def coord(A,x):return sum(dot(a,x)<<j for j,a in enumerate(A))
def mult(F,x,y):return mix(F,coord(F,x)&coord(F,y))
def cubic(F,x,y,z):return dot(mult(F,x,y),z)
def indep(A):
    piv={};out=[]
    for v in A:
        w=v
        while w:
            i=w.bit_length()
            if i not in piv:
                piv[i]=w;out.append(v);break
            w^=piv[i]
    return out
def orth(A):
    pending=indep(A);out=[]
    while pending:
        i=next((i for i,a in enumerate(pending)if dot(a,a)),None)
        if i is not None:
            a=pending.pop(i)
            out.append(a);pending=[x^(dot(x,a)*a) for x in pending]
        else:
            p=pending.pop()
            q=next((v for v in pending if dot(p,v)),None)
            if q is None or not out:raise ValueError('degenerate or alternating cell')
            pending.remove(q);a=out.pop()
            out.extend([a^p,a^q,a^p^q])
            pending=[x^(dot(x,p)*q)^(dot(x,q)*p) for x in pending]
    return out
def frames(n):
    def rec(xs,F):
        if len(F)==n:yield F;return
        for j,x in enumerate(xs):
            yield from rec([y for y in xs[j+1:] if not dot(x,y)],F+[x])
    yield from rec([x for x in range(1<<n)if dot(x,x)],[])
def count(n):
    a=Q(1<<(n*(n-1)//2),factorial(n))
    for i in range(1,(n-1)//2+1):a*=1-Q(1,4**i)
    assert a.denominator==1
    return int(a)
@lru_cache(None)
def E(n,s):
    if n<4:return Q(0)
    return comb(n-s,2)+sum(Q(2*comb(n,i),2**n-2)*E(i,s) for i in range(1,n))
def check():
    profile=[]
    for r in range(4,65):
        assert E(r,2)<E(r,1)<=r*(r-1)
        profile.append([r,str(count(r)),str(E(r,1)),str(E(r,2)),comb(r-1,3)])
    for row in json.loads(Path('certificates/pinned.json').read_text())['result']:
        assert abs(float(E(row['r'],1))-row['theory'])<1e-9
    r=6;A=axes(r);c=(1<<r)-1
    orbits=list(frames(r));assert len(orbits)==count(r)==32
    tests=0
    for x in range(1,c):
        basis=indep([c,x]+A)
        inverse={mix(basis,u):u for u in range(1<<r)}
        for F in orbits:
            observed=[(i,j,cubic(F,x,basis[i],basis[j])^dot(x&basis[i],basis[j])) for i,j in combinations(range(2,r),2)]
            assert len(observed)==6
            for y in A:
                a=inverse[y]
                for z in A:
                    b=inverse[z]
                    rec=dot(x&y,z)^add(k&((a>>i&b>>j)^(a>>j&b>>i))for i,j,k in observed)
                    assert rec==cubic(F,x,y,z)
            tests+=1
    save('audit',dict(profile=profile,frames=orbits,slices=tests))
    print('Exact slice extension',tests,'tested at six calls versus ten, ranks 4..64 exact expectations')
if __name__=='__main__':check()

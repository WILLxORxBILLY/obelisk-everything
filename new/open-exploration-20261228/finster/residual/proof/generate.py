"""Exact change to (w,m,d) monomials, export directed binary64 endpoints."""
from fractions import Fraction as Q
import json, sys, math, hashlib
raw = open(sys.argv[1], 'rb').read()
assert hashlib.sha256(raw).hexdigest() == '3ae8b9b4d034a4c3d174c65d71a193d951b7bd9bf43351764cf707252391144d'
K=json.loads(raw)['K']
n=1<<160
root=math.isqrt(2*n*n)
def bounds(a,b):
    z=[a+b*Q(x,n) for x in (root,root+1)]
    l=math.nextafter(float(min(z)), -math.inf)
    h=math.nextafter(float(max(z)), math.inf)
    assert Q(l)<=min(z)<=max(z)<=Q(h)
    return (-l).hex(),h.hex()
def poly(a,b,i):
    p={(i,0,b):1}
    for _ in range(a):
        d={}
        for (u,v,w),c in p.items():
            for x,y,z,t in [(0,0,0,1),(2,0,0,-1),(0,0,2,-2),(1,0,1,2),(0,1,0,-4)]:
                j=u+x,v+y,w+z
                d[j]=d.get(j,0)+t*c
        p=d
    return p
for name in 'ABCDEFGR':
    I,T=K[name]
    P=[poly(*i) for i in I]
    J=sorted(set().union(*P),key=lambda x:(sum(x),x))
    assert len(J)<=112
    print(len(J))
    for u in J: print(*u)
    M={}
    for i,j,v,w in T:
        a,b=Q(v),Q(w)
        for l,r in ([(i,j)] if i==j else [(i,j),(j,i)]):
            for x,h in P[l].items():
                for y,k in P[r].items():
                    u,t=M.get((x,y),(0,0))
                    M[x,y]=u+a*(h*k),t+b*(h*k)
    for x in J:
        for y in J:
            a,b=M.get((x,y),(0,0))
            assert (a,b)==M.get((y,x),(0,0))
            print(*bounds(a,b) if a or b else (0,0))

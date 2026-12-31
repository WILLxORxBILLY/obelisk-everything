"""Independent chronological positive controls, basis and wall algebra checks."""
import sys,json,math
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from finite import *
from pairfold import trace,physical
from orders import cycle,z,test,order
from itertools import permutations
import sympy as sy
assert __debug__

def load(name):return json.loads(Path(name+'.json').read_text())
for p in load('finite'):
    n,q=p['n'],p['Q']
    E=p['basis']
    assert len(E)==(n-1)*(n-2)//2 and all(0<=i<n//2 for t,i in E)
    assert sy.Matrix(rows(n-1,E)).det()!=0
    def probe(key):
        Z=[]
        for w in p[key]:
            A=[[F(0)]*n for i in range(n)]
            for i,j in w:A[i][j]+=F(1,q)
            Z.append(trace(A,p['tail']))
        return [[abs(x-y)for x,y in zip(u[:n//2],v)]for u,v in zip(*Z)]
    W,R=map(probe,['worst','last'])
    g=F(p['optimal'])
    assert max(map(max,W))==max(W[t][i]for t,i in p['cover'])==g
    assert max(n-2,next(t for t,r in enumerate(R)if max(r)>=g))==p['deadline']
    assert max(R[t][i]for t,i in p['cover'])>=g
print('13 bases, 26 positive witnesses including first-deadline lower bounds')
# Check vanishing moments and classification over a bounded domain.
w=0
for a in combinations(range(13),3):
    for b in permutations(range(a[1]+1),3):
        D=cycle(a,b)
        if not all(i>=j for i,j,f in D):continue
        proportional=all(z(i)*z(b[0])==z(j)*z(a[0])for i,j in zip(a,b))
        assert order(D)==(6 if proportional else 4)
        w+=1
print(w,'triangular three-cycles including all relative matchings through offset 12')
for case,r in load('orders').items():
    D=r['D']
    assert r['order']==order(D)
    for ij,v in r['tests'].items():
        u,j=map(int,ij)
        assert v==test(D,u,j)
# Independent adjoint response at all displayed peaks.
for ns,series in load('signals').items():
    n=int(ns)
    if n>32:continue
    for case,p in series.items():
        t,k,g=p['peak']
        X=[sum(w for a,b,w in p['D']if a<=i and b<=j) for i,j in cells(n-1)]
        q=sum(w for a,b,w in p['D']if w>0)
        assert g==abs(sum(v*x for v,x in zip(rows(n-1,[(t,k)])[0],X)))/(q*4**t)
print('12 plotted peaks compared with the adjoint killed walk through n=32')
# Exhaust the permutation step used to exclude a fourth-order product tie.
S=set(range(4))
tot=0
for p in permutations(range(4)):
    for t in permutations(range(4)):
        if not all(len({i,p[i],t[i]})==3 for i in S):continue
        tot+=1
        isdouble=lambda p:all(p[p[i]]==i for i in S)
        if isdouble(p)and isdouble(t):continue
        a,b=(t,p)if isdouble(p)else(p,t)
        assert all(b[i]==a[a[i]]for i in S)or all(b[i]==a[a[a[i]]]for i in S)
print(tot,'ordered disjoint permutation pairs')
assert load('example')['gap']=='5/4096'

"""Actual signed square geometry, actor gauge and mod-four tests."""
from pathlib import Path
import sys
where=Path(__file__).resolve().parent
sys.path.insert(0,str(where.parent/'20'))
from geometry import *
os.chdir(where)
xs=list(set(U)-{x^y for L0 in (BB,HH)for x,y in C(L0,2)})
def side(a,t):
 L=[t]; W=set()
 for u in L:
    for h in U:
        if B[u][h]and all(edge(h,x)in Pset for x in a):
            W.add(I[edge(u,u^h)])
            if u^h not in L:L.append(u^h)
 return L,sorted(W),[f for f in F if all(i in W for i,s in f)]
star=[Y0[0]^x for Y0 in [BB,HH]for x in Y0[1:]]
act=[x^y for Y0 in [BB,HH]for x,y in C(Y0[1:],2)]+sorted(xs)
assert len(act)==62
def actor(i):return E[i][0]^E[i][1]
def system():
 def form(f):
    x,y=[actor(i)for i,s in f[:2]]
    v=0
    if x in act and y in act:
        i,j=sorted((act.index(x),act.index(y)))
        v^=1<<(j*62+i)
    for k,z in enumerate((x,y)):
        if z in act and f[k][1]==f[k+2][1]:
            v^=1<<(63*act.index(z))
    return (sum(1<<i for i,s in f)<<3845)^(v<<1)^1
 A=upper(form(f)for f in F)
 r=[v for i,v in A.items()if i<3845]
 assert 0 not in A and len(r)==802
 return r
R=system()

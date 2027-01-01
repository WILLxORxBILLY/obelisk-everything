"""A dual obstruction over the integers on the link of one triangle."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from panels import *
from collections import Counter
A0=(1,162,163)
def certificate():
 E,I,F=graph(0)
 W={a for a in U if all(edge(i,a)in P for i in A0)}
 V=[6]
 for t in V:
    for a in sorted(W):
        if B[t][a] and t^a not in V: V.append(t^a)
 Z=[f for f in F if all(E[i][0] in V and E[i][0]^E[i][1] in W for i,s in f)]
 import sympy as sp
 M=sp.zeros(len(E),len(Z))
 for i,f in enumerate(Z):
    for j,(k,s) in enumerate(f):M[k,i]=(-1)**j
 V=M.nullspace()
 import math
 data=[]
 for v in V:
    u=v*math.lcm(*(x.q for x in v))
    if sum(u)%2:data.append([[int(w)]+[E[i][int(s<0)]for i,s in Z[k]]for k,w in enumerate(u)if w])
 p={}
 for v in V:
    u=v*math.lcm(*(x.q for x in v))
    while True:
        if sum(u)%2:data.append([[int(w)]+[E[i][int(s<0)]for i,s in Z[k]]for k,w in enumerate(u)if w]);break
        r=sum(1<<i for i,x in enumerate(u)if x%2)
        if not r:u=u/2;continue
        j=r.bit_length()
        if j not in p:p[j]=u;break
        u=u-p[j]
 return min(data,key=len)
def check(rows):
 total=0;sums=Counter()
 for v,*f in rows:
    total+=v
    a,c=f[0]^f[1],f[0]^f[3]
    assert f==square(f[0],a,c) and edge(a,c)in P
    for j,(i,k)in enumerate(around(f)):
        assert not Q(i) and B[i][i^k] and sum(B[i][h]for h in A0)==2
        assert all(edge(i^k,h)in P for h in A0)
        sums[edge(i,k)]+=v*(-1)**j
 assert total%2 and all(z==0 for z in sums.values())
 return len(rows),len(sums),total
if __name__=='__main__':print(json.dumps(certificate()))

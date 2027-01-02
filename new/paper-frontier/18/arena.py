"""Universal lower bound on charge zero. Every calculated rank is asserted."""
from pathlib import Path
import sys
import os
HERE=Path(__file__).resolve().parent
os.chdir(HERE.parent/"17")
sys.path.insert(0,'../17')
from panels import *
from vectors import upper
from palettes import BB,HH
from force import elimination,decompose
assert __debug__
def flat(q):
 E,I,F=graph(q);T,V=tree(E)
 d=upper([1<<i for i in T]+[sum(1<<i for i,_ in f)for f in F])
 V=[];r=0
 for i,e in enumerate(E):
    if i not in d:V.append(1<<r);r+=1
    else:V.append(parity(V[j]for j in bits(d[i]^(1<<i))))
 return E,F,T,V,r
E,F,T,V,r=flat(0)
assert (len(E),len(F),len(T),r)==(2520,11950,134,69)
I={e:i for i,e in enumerate(E)}
dead=set(range(len(E)))-{i for f in F for i,s in f}
assert len(dead)==7 and not dead&T
Pset=set(P)
triangles=[a for a in C(U,3)if not parity(a)]
g={a:{b for b in triangles if all(edge(x,y)in Pset for x in a for y in b)}for a in triangles}
def loops(a):
 for t in range(256):
    if Q(t):continue
    hits=[x for x in a if B[x][t]]
    if hits:
        i,j=hits
        yield t,[(I[edge(x,y)],1 if x<y else -1)for x,y in around([t,t^i,t^j])]
paths={a:dict(loops(a))for a in triangles}
Z={a:{t:parity(V[i]for i,s in f)for t,f in Y.items()}for a,Y in paths.items()}
X=set();S=set();K=set()
for a in triangles:
 for b0 in sorted(g[a]):
    if a>=b0:continue
    for t in sorted(Z[a].keys()&Z[b0].keys()):
        X.update([(a,t),(b0,t)])
        x,y=Z[a][t],Z[b0][t]
        S.add((x,y))
        for c in g[a]&g[b0]:
            if c>b0 and t in Z[c]:K.add(x^y^Z[c][t])
assert (len(S),len(K),rank(K))==(4170,1300,61)
W=upper(sorted(K))
def zero(x,p=W):
 while x and (i:=x.bit_length()-1) in p:x^=p[i]
 return x==0
assert all(zero(x)and zero(y)for x,y in S)
# Remaining character. Its value on a non-tree edge is the surviving quotient coordinate.
D=[int(not zero(v)) if i not in dead else 0 for i,v in enumerate(V)]
assert all(not parity(D[i]for i,s in f) for f in F) and all(not D[i]for i in dead)
assert rank([*K,*(V[i]for i in dead),1])==69
assert any(D)
os.chdir(HERE)
assert all(not parity(D[i]for i,s in paths[a][t])for a,t in X)
assert sum(D)==828 and len(X)==28815
J={j for j,(t,u)in enumerate(E)if t in HH and u in HH}
assert len(J)==10 and not J&T and dead<J
H=[f for f in F if all(i not in J for i,s in f)]
X0={(a,t)for a,t in X if all(i not in J for i,s in paths[a][t])}
def carried(t,u):
 return [a for a in triangles if (a,t)in X and (a,u)in X and (t^u in a or all(edge(i,t^u)in Pset for i in a))]
def gr(U):
 return [sum(1<<i for i,a in enumerate(U) if a in g[b])for b in U]
def check3(adj):
 def go(d):
    best=0;arg=None
    for i,a in enumerate(d):
        if not a:continue
        for j in range(i):
            h=a&d[j]
            if not h&(h-1):continue
            hard=(a>>j)&1
            clash=any(h&d[x]for x in bits(h))
            if hard and clash:return 1
            c=(h.bit_count(),(a|d[j]).bit_count())
            if hard or clash:
                return 1+merge(d,h if hard else (1<<i)|(1<<j))
            if arg is None or c>best:arg=(i,j,h);best=c
    if not arg:raise ValueError('escape')
    i,j,h=arg
    return 1+merge(d,h)+merge(d,(1<<i)|(1<<j))
 def merge(d,h):
    i=(h&-h).bit_length()-1
    u=0
    for x in bits(h):u|=d[x]
    if h&u:return 1
    e=d.copy()
    for x in bits(h):e[x]=0
    for x in bits(u):e[x]=(e[x]&~h)|(1<<i)
    e[i]=u
    return go(e)
 return go(adj)

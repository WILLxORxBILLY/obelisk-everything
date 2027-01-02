"""Exclusion on 11,935 squares after removal of ten edges."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from arena import *
def system(E,F,T,V,r):
 def prod(x,y):return sum((y&((2<<i)-1))<<(i*(i+1)//2)for i in bits(x))
 N=r*(r+1)//2
 for f in F:
    x=0;z=1<<N
    for i,s in f:
        y=V[i];z^=prod(x if s==1 else x^y,y);x^=y
        if i not in T:z^=1<<(N+1+i)
    assert not x;yield z
def cent(F):
 N=r*(r+1)//2
 return {i:z for i,z in upper(system(E,F,T,V,r)).items()if i<=N}
p=cent(F);k=cent(H)
def mod3(flip):
 p={}
 for f in [paths[a][t]for a,t in sorted(X)]+F:
    w={};d=0
    for i,s in f:
        assert i not in dead
        if s<0:d^=D[i]
        if i not in T:w[i]=s*(-1 if flip*d else 1)
        if s>0:d^=D[i]
    assert not d
    while w and (j:=max(w))in p:
        c=w[j]
        for i,x in p[j].items():
            if t:=(w.get(i,0)-c*x)%3:w[i]=t
            else:w.pop(i,None)
    if w:p[j]={i:(v*w[j])%3 for i,v in w.items()}
 return len(E)-len(T)-len(p)-len(dead)
def cup(f):
 z=d=0
 for i,s in f:
    if s<0:d^=D[i]
    if i not in T:z^=1<<(r+i)
    if d:z^=V[i]
    if s>0:d^=D[i]
 return z
assert (len(H),len(X0))==(11935,28680)
assert len(p)==len(k)==rank([*k.values(),*p.values()])==802
F=H;dead=J;X=X0
free=len(E)-len(T)-len(J)-rank(sum(1<<i for i,s in f if i not in T)for f in F)
assert free==62==rank(V[i]for i in range(len(E))if i not in J)
assert rank(Z[a][t]for a,t in X)==61
assert any(D[i]for i in range(len(E))if i not in J)
assert [mod3(f)for f in [0,1]]==[0,1]
Y=upper(cup(f)for f in F)
assert sum(j<r for j in Y)==60
U6=[a for a in triangles if (a,6)in X and zero(Z[a][6],Y)]
print('restricted faces, triangle periods, free bits, period rank',len(H),len(X),free,61)
print('central ranks full, reduced, joint',len(p),len(k),802)
print('ternary nullities 0 1, cup rank 60')
print('forced at 6, lines and proof nodes',len(U6),check3(gr(U6)))

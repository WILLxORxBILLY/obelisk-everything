"""Universal lower bound on charge zero. Every calculated rank is asserted."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from panels import *
from vectors import upper
from palettes import BB,HH
from force import elimination,decompose
from integral import A0,check
assert __debug__
def flat(q):
 E,I,F=graph(q);T,V=tree(E)
 d=upper([1<<i for i in T]+[sum(1<<i for i,_ in f)for f in F])
 V=[];r=0
 for i,e in enumerate(E):
    if i not in d:V.append(1<<r);r+=1
    else:V.append(parity(V[j]for j in bits(d[i]^(1<<i))))
 return E,F,T,V,r
def system(E,F,T,V,r):
 def prod(x,y):return sum((y&((2<<i)-1))<<(i*(i+1)//2)for i in bits(x))
 N=r*(r+1)//2
 for f in F:
    x=0;z=1<<N
    for i,s in f:
        y=V[i];z^=prod(x if s==1 else x^y,y);x^=y
        if i not in T:z^=1<<(N+1+i)
    assert not x;yield z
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
rows=json.load(open('residue.json'))
assert all((A0,t)in X and zero(Z[A0][t])for _,*f in rows for t in f)
assert check(rows)==(29,57,3) and check(json.load(open("large.json")))==(56,104,5)
print('triangles, based linked loops, pair rows, triple rows, rank',len(Z),len(X),len(S),len(K),len(W))
print('Integer witness faces, edges, coefficient sum',check(rows))
# Remaining character. Its value on a non-tree edge is the surviving quotient coordinate.
D=[int(not zero(v)) if i not in dead else 0 for i,v in enumerate(V)]
assert all(not parity(D[i]for i,s in f) for f in F) and all(not D[i]for i in dead)
assert rank([*K,*(V[i]for i in dead),1])==69
assert any(D)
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
assert [mod3(f)for f in (0,1)]==[0,1]
def cup(f):
 z=d=0
 for i,s in f:
    if s<0:d^=D[i]
    if i not in T:z^=1<<(r+i)
    if d:z^=V[i]
    if s>0:d^=D[i]
 return z
Y=upper(cup(f)for f in F)
forced=[(a,c,t)for a,t in sorted(X) for c in sorted(g[a])if a<c and t in Z[c] and zero(Z[a][t],Y)and zero(Z[c][t],Y)]
assert forced and sum(j<r for j in Y)==60
print('nontrivial character support, C3 nullities, cup rank, forced pair',sum(D),0,1,60,forced[0])
def pure(A):return [tuple(sorted([x^y,x^z,y^z]))for x,y,z in C(A,3)]
J,H=pure(BB),pure(HH)
def spectrum(A,O):
 out=[]
 for a in A:
    assert set(O)<=g[a]
    v,={Z[a][t]for t in Z[a] if any(t in Z[b]for b in O)}
    out.append(v)
 for j in range(5):
    assert not parity(v for v,t in zip(out,C(range(5),3))if j not in t)
 return out
u,v=spectrum(J,H),spectrum(H,J)
# A coordinate permutation of either five-set preserves the data.
for a in [BB,HH]:
 assert rank(a)==4 and not parity(a)and all(not Q(t)for t in a)
 assert all(B[i][j] for i,j in C(a,2))
assert all(not B[i][j]for i in BB for j in HH)
def chart(Y):return frozenset(x^y for x,y in C(BB+Y,2))
assert set(map(frozenset,A))=={chart([x^y for y in HH if x!=y]) for x in HH}|{chart([x^y for x,y in C(HH[:3],2)])}
basis=json.load(open('basis.json'))
assert len(basis)==r==rank(basis)and basis[:12]==u[:6]+v[:6]
G=elimination(basis)
tags=[decompose(G,x)for x in V]
N=r*(r+1)//2
# Move the affine constant to bit zero. Eliminate central signs first.
R=upper((x&~((2<<N)-1))|((x&((1<<N)-1))<<1)|(x>>N&1) for x in system(E,F,T,tags,r))
P0={j:x for j,x in R.items() if j<=N}
assert len(P0)==802 and 0 not in P0
def sym(i,j):
 i,j=max(i,j),min(i,j)
 return 1<<(1+i*(i+1)//2+j)
for h in [0,6]:
 assert zero(1^parity(sym(h+i,h+5-i)for i in range(3)),P0)
assert all(zero(1^sym(i,j),P0)for i in range(6) for j in range(6,12))
print('binary constraints after central elimination',len(P0))
from exclude import exclude
exclude(r,list(P0.values()))

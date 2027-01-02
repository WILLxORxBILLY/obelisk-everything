"""Two five-letter configuration spaces. Verify the exact spin signature image."""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from cubes import *
from joint import solve
from itertools import product
from functools import lru_cache
points=list(C(range(5),2))
sides=[(i,j)for i,j in C(range(10),2)if set(points[i])&set(points[j])]
def path(c):
 return [(sides.index(edge(i,j)),int(i>j))for i,j in around(c)]
faces=[]
for a,b0 in C(points,2):
 if set(a)&set(b0):continue
 faces.append(path([points.index(edge(i,j))for i,j in product(a,b0)][0:2]+
                   [points.index(edge(i,j))for i,j in product(a,b0)][3:1:-1]))
assert (len(sides),len(faces))==(30,15)
def mask(f):return sum(1<<i for i,s in f)
boundary=[mask(f)for f in faces]
T0=tree(sides)[0]
assert rank(boundary)==14 and not parity(boundary)
assert collections.Counter(i for f in faces for i,s in f)=={i:2 for i in range(30)}
# The half boundary and a fundamental cycle basis.
z=sum(1<<i for i in range(30)if sum(s for f in faces for j,s in f if i==j)!=1)
def cycle(i):
 v=1<<i
 # Pick the unique tree correction making the boundary zero.
 return v^solve((sum(1<<k for k in T0 if x in sides[k]),int(x in sides[i]))for x in range(10))
basis=[z]
for i in sorted(set(range(30))-T0):
 if rank(boundary+basis+[cycle(i)])>14+len(basis):basis.append(cycle(i))
assert len(basis)==7
assert all(not parity((1<<i)^(1<<j)for k in bits(c)for i,j in [sides[k]])for c in basis)
chars=[solve((v,int(i==k))for i,v in enumerate(basis+boundary+[1<<j for j in T0])) for k in range(7)]
assert all(dot(c,v)==(i==j)for i,c in enumerate(basis)for j,v in enumerate(chars))
def alpha(x):return parity(chars[i]for i in bits(x))
L0=sum((x.bit_count()%2)<<i for i,x in enumerate(basis))
swap=0
for i,(j,k) in enumerate(sides):
 t,=set(points[j])&set(points[k])
 swap|=(points[j].index(t)^points[k].index(t))<<i
w=sum(dot(swap,v)<<i for i,v in enumerate(basis))
assert w&1 and not L0&1 and L0
def quotient():
 G=upper(x>>1 for _,x in cubes())
 M=[]
 for i in range(len(F)):
    M.append(1<<i if i not in G else parity(M[j]for j in bits(G[i]^(1<<i))))
 def letters(A):return [A[i]^A[j]for i,j in points]
 a,b=letters(BB),letters(HH)
 assert len({x^y for x in a for y in b})==100
 def side(h,i):
    j,k=sides[i]
    return h[j],h[j]^h[k]
 def period(h,d):
    return parity(M[FI[frozenset(I[edge(h[sides[i][0]]^d,h[sides[i][1]]^d)]for i,s in f)]] for f in faces)
 def tor(v,u):
    return parity(M[face(x^y,i,j)]for k in bits(v)for l in bits(u)
                  for x,i in [side(a,k)]for y,j in [side(b,l)])
 p,q=period(a,b[0]),period(b,a[0])
 assert all(period(a,x)==p for x in b)and all(period(b,x)==q for x in a)
 T=[[tor(x,y)for y in basis]for x in basis]
 assert rank([p,q]+sum(T,[]))==39
 for i in range(7):
    assert T[0][i]==T[i][0]==T[0][0]*((w>>i)&1)
 print('product vertices, edges, squares',100,600,1200)
 print('cycle masks',basis,'length, exchange',L0,w)
 print('face and torus dimension after cube constraints',39)
# K labels on triangles. Lift x,y to i^x j^y, including inverse corrections.
@lru_cache(None)
def defect(a,b):
 x,y=alpha(a),alpha(b)
 total=0
 for f in faces:
    u=v=0
    for k,r in f:
        h=(x>>k)&1;l=(y>>k)&1
        total^=(r&(h^l^(h&l)))^(u&h)^(v&l)^(v&h)
        u^=h;v^=l
    assert u==v==0
 return total
def cup(a,b):return defect(a,b)^(a&1)^(b&1)
def tensor(a,b):return sum(b<<(7*i)for i in bits(a))
reps={}
def tags(a,b,c,d):
 reps.setdefault((tensor(a,d)^tensor(b,c),defect(a,b),defect(c,d)),(a,b,c,d))
 return tensor(a,d)^tensor(b,c),defect(a,b),defect(c,d)
def twists(a,b):
 # Cross rank one. At most one side may have a nonzero surface sign.
 for x in range(0,128,2):
    yield tags(a,x,0,b)
    yield tags(a,0,x,b)
def check():
 quotient()
 V0=range(0,128,2)
 assert all(defect(i,0)==(i&1)and defect(w,i)==1 for i in range(128))
 assert all(cup(i,j)==cup(j,i)for i in V0 for j in V0)
 assert all(sum(cup(i,j)for j in V0)==32 for i in V0 if i)
 assert all(cup(i,L0)==dot(i,L0)for i in V0)
 # A single axial involution detects torsion in either family, or in both.
 assert tags(w,0,w,0)==(0,1,1)
 zero={(0,0,0),tags(w,0,0,0),tags(0,0,w,0),tags(w,0,w,0)}
 parts={0:zero}
 demand=tensor(L0,L0)
 for a,b in product(range(2,128,2),repeat=2):
    f=tensor(a,b)
    parts[f]=set(twists(a,b))
    assert parts[f]=={(f,0,0),(f,0,1),(f,1,0)}
    if a!=L0 and b!=L0:
        parts[f^demand]={tags(a,L0,L0,b)}
        assert parts[f^demand]=={(f^demand,cup(a,L0),cup(b,L0))}
 counts=collections.Counter();samples={}
 for f,X in parts.items():
    for g,x,y in X:
        assert g==f
        if (g^demand,1-x,1-y)in parts[g^demand]:
            t=rank([(g>>(7*i))&127 for i in range(7)]),rank([((g^demand)>>(7*i))&127 for i in range(7)])
            counts[t]+=1
            samples.setdefault(t,((g,x,y),(g^demand,1-x,1-y)))
 assert counts=={(0,1):3,(1,0):3,(1,1):248,(1,2):2944,(2,1):2944}
 print('ordered ranks',sorted(counts.items()),'total',sum(counts.values()))
 for t,(u,v)in sorted(samples.items()):example(reps[u],reps[v],t)
def example(A,B0,t):
 # 300 edges per family. Sign is corrected only on the first quaternion lift.
 def left(i,j):return 30*j+i
 def right(i,j):return 300+30*j+i
 fs=[[(side0(i,j),s)for i,s in f]for side0 in [left,right]for j in range(10)for f in faces]
 for i,(x,y)in enumerate(sides):
    for j,(u,v)in enumerate(sides):
        fs.append([(left(i,u),0),(right(j,y),0),(left(i,v),1),(right(j,x),1)])
 assert len(fs)==1200 and rank([mask(f)for f in fs])==487
 def spin(a,b,c,d):
    X,Y,U,V=map(alpha,(a,b,c,d))
    return [(x>>i&1)+2*(y>>i&1)for x,y in [(X,Y),(U,V)]for _ in range(10)for i in range(30)]
 # Independent multiplication table for 1,i,j,k. Bit 2 is the sign.
 table=[[0,1,2,3],[1,4,3,6],[2,7,4,1],[3,2,5,4]]
 def walk(S,f):
    q=0
    for i,r in f:
        a=S[i]^(4 if r and S[i]&3 else 0)
        q=table[q&3][a&3]^((q^a)&4)
    assert q in (0,4)
    return q//4
 R,S=spin(*A),spin(*B0)
 d=solve((mask(f),1^walk(R,f)^walk(S,f))for f in fs)
 R=[j^(4*((d>>i)&1))for i,j in enumerate(R)]
 assert all(walk(R,f)!=walk(S,f)for f in fs)
 print('rank',t,'characters',A,B0,'corrected edges',d.bit_count(),'squares',len(fs))
if __name__=='__main__':check()

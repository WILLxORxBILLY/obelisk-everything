"""Exact observer geometry, nonlinear price and shared reuse. No reference output imported."""
from itertools import combinations,product,permutations
from collections import Counter
from fractions import Fraction as Q
from math import prod
from pathlib import Path
import json,sys
from sympy import Matrix
if not __debug__:raise SystemExit("enable assertions")
P=range(5); F=range(6); E=list(combinations(P,2))
def dot(u,v):return sum(a*b for a,b in zip(u,v))
def atom(e,t):return tuple(t if i in (*e,5) else -t for i in F)
def edge(i,j):return E.index(tuple(sorted((i,j))))
def sign(p):return (-1)**sum(p[i]>p[j] for i,j in E)
def move(b,p):return tuple(b[edge(p[i],p[j])] for i,j in E)
even=sorted(p for p in permutations(P) if sign(p)>0)
base=tuple(1 if (j-i) in [1,4] else -1 for i,j in E)
neg=lambda b:tuple(-i for i in b)
A=[base]+sorted({move(base,p) for p in even}-{base})
B=list(map(neg,A)); cycles=A+B
assert len(A)==6 and not set(A)&set(B)
assert set(cycles)=={b for b in product([-1,1],repeat=10) if all(sum(t for e,t in zip(E,b) if i in e)==0 for i in P)}
assert all((move(b,p) in A)==(sign(p)==1) for p in permutations(P) for b in A)
def put(name,s):
    f=Path(name)
    if sys.argv[1:]==['--write']:f.write_text(s)
    assert f.read_text()==s,name
Z=[[atom(e,t) for e,t in zip(E,b)] for b in cycles]
G=[]
for b,z in zip(cycles,Z):
    assert all(sum(t)==0 for t in z)
    assert all(sum(t[i] for t in z)==0 for i in F)
    assert all(sum(t[i]*t[j] for t in z)==(10 if i==j else -2) for i,j in product(F,repeat=2))
    assert all(sum(prod(t[k] for k in P if k not in e) for t in z)==-4*w for e,w in zip(E,b))
    M=[[dot(t,s)//2 for s in z] for t in z]
    assert all(sorted(r)==[-1]*6+[1]*3+[3] for r in M)
    adj=Matrix([[int(v==1) for v in r] for r in M])
    assert adj**2==2*Matrix.eye(10)-adj+Matrix.ones(10)
    G.append(M)
print("PASS 1024 orientations, 12 minima, two A5 orbits, all sign moments through order three, Petersen adjacency")
def obs(c):
    s=4*max(0,c)*(1+c)
    return s/64,(1+s)/16,24*max(0,-c)*(1+c)
def means(dots):
    return tuple(sum(x)/len(x) for x in zip(*(obs(t) for t in dots)))
W=[Q(1),Q(-1)]+[Q(0)]*8
assert means(W)==(Q(1,80),Q(9,80),0)
price=[]
for i,j in product(range(12),repeat=2):
    cs=[Q(dot(t,s),6) for t,s in product(Z[i],Z[j])]
    s,t,r=means(cs)
    m3=sum(c**3 for c in cs)/100
    assert m3==Q(2,225)*dot(cycles[i],cycles[j])
    assert 64*s==16*t-1==Q(6,5)+Q(3,2)*m3
    assert 256*(s+t/8)-Q(34,5)==r
    if i==j:assert (s,t,r)==(Q(1,48),Q(7,48),Q(16,5))
    price.append([i,j,s,t,s+t/8,m3,r])
def dump(name,keys,rows):
    put(name,','.join(keys.split())+'\n'+''.join(','.join(map(str,r))+'\n' for r in rows))
dump('prices.csv','D1 D2 S T price cubic remainder',price)
print("PASS all 144 ordered design prices, third tensor contractions and angular remainders")
for k in (1,2):
    assert Counter(s for z in Z[:6] for s in product(z,repeat=k))==Counter(s for z in Z[6:] for s in product(z,repeat=k))
idx=[edge(i,i+1) for i in range(3)]
rows=[]
for p in product(range(10),repeat=3):
    ts=[sum(prod(b[i] for i in p) for b in family) for family in (A,B)]
    assert ts[0]==-ts[1] and abs(ts[0])<=4
    rows.append([*p,*[Q(-8*y,750) for y in ts]])
assert next(r[3:] for r in rows if r[:3]==idx)==[Q(-16,375),Q(16,375)]
dump('reuse.csv','e f g path_A path_B',rows)
print('PASS full one/two-table equality and all 1000 ordered triple questions, path -16/375 vs +16/375')
pm=list(permutations(P));dic=Counter();vols=Counter()
for w in combinations(range(10),5):
    a=[Z[0][i] for i in w]
    det=int(Matrix([[1]*6]+a).det())
    def code(p):return ''.join(str(int(dot(a[p[i]],a[p[j]])==2)) for i,j in E)
    codes=list(map(code,pm));best=min(codes)
    values=tuple(sorted(set(det*sign(p) for p,s in zip(pm,codes) if s==best)))
    dic[best,values]+=1
    vols.update((s,det*sign(p)) for s,p in zip(codes,pm))
assert sum(dic.values())==252
tv=Q(sum(max(0,v-vols[s,-t]) for (s,t),v in list(vols.items())),10**5)
assert tv==Q(99,625) and len(dic)==6
dump('volume.csv','bits determinant count',[('b'+s,'/'.join(map(str,v)),n) for (s,v),n in sorted(dic.items())])
put('designs.json',json.dumps(dict(edges=E,bias=cycles,signs=Z,gram3=G,even=even),separators=(',',':'))+'\n')
print('PASS 252 subsets, 30240 ordered distinct samples, TV of complete 5-point unitary invariants',tv)
def test(m):
    v=Q(9,16)*(1-m)*(m*m-Q(1,9))
    assert v==int(m==-1)
    return m+m*m-Q(1,5)+v
for z in Z:
    assert sum(test(Q(dot(t,s),6)) for t,s in product(z,repeat=2))==0
    assert sum(test(Q(dot(t,s),6)) for t,s in permutations(z,2))/90==-Q(1,5)
assert test(Q(-1))==Q(4,5)
print("PASS exposing cubic and sharp distinct-slot correction on every minimum batch")

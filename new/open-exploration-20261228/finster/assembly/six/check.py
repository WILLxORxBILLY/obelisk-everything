from itertools import combinations as cmb,product,permutations
from collections import Counter
def extend(f):
 if len(f)==6:
  yield f;return
 for i in range(f[-1]+1 if f else 1,64):
  if i.bit_count()%2 and all((i&t).bit_count()%2==0 for t in f):yield from extend(f+[i])
F=list(extend([]));T=list(cmb(range(5),3));par=lambda x:x.bit_count()%2
all_codes=[sum((sum(all(v>>i&1 for i in t) for v in f)%2)<<j for j,t in enumerate(T))for f in F]
def minors(x,y,z):
 return sum((sum((x>>a&1)*(y>>b&1)*(z>>c&1) for a,b,c in permutations(t))%2)<<i for i,t in enumerate(T))
pan={minors(*q):q for q in cmb(range(1,32),3)};del pan[0]
from collections import defaultdict
from fractions import Fraction as Q
from functools import reduce
from operator import xor
import csv
import sympy as s
from sympy.matrices.normalforms import hermite_normal_form
if not __debug__:raise RuntimeError('assertions required')
def walsh(z):return tuple(1-2*par(z&c)for c in codes)
def tag(c):return sum(par(i&c)<<j for j,i in enumerate(axes))
axes=[75,149,294,568,960]
first=[0]+[1<<i for i in range(10)]+axes
codes=first+[i^1023 for i in first]
assert len(F)==32 and set(all_codes)==set(codes)
pan=dict(sorted(pan.items()))
odd=[i for i in pan if par(i)]
A=[i for i in pan if not par(i) and not sum(walsh(i))]
assert len(odd)==80 and len(A)==15 and len(pan)==155
assert {reduce(xor,u,0)for k in range(5)for u in cmb(axes,k)}==set([0]+A)
assert set(map(tag,first))=={i for i in range(32)if not par(i)}
def duad(c):
 x=tag(c)
 if x.bit_count()==4:x^=63
 assert x.bit_count()==2
 return tuple(i for i in range(6)if x>>i&1)
edges=list(map(duad,first[1:]))
assert len(set(edges))==15
def kind(i):return 'odd' if par(i) else 'axis' if i in axes else 'product' if i in A else 'plane'
with open('questions.csv','w',newline='')as f:
 w=csv.writer(f,lineterminator='\n');w.writerow(['mask','x','y','z','kind','values'])
 for i,q in pan.items():w.writerow([i,*q,kind(i),''.join('+'if v>0 else '-'for v in walsh(i))])
O=[walsh(i)[:16] for i in odd]
V=s.Matrix([u[1:] for u in O]).T
U=hermite_normal_form(V).inv()*V
assert U.shape==(15,80) and all(x.is_Integer for x in U)
val=[sum((int(h)%2)<<i for i,h in enumerate(U[:,j]))for j in range(80)]
assert len(set(val))==80 and not (0 in val)
assert all(sum(r) in (10,2) for r in O)
def group():
 lookup={r[1:]:j for j,r in enumerate(O)}
 for g in permutations(range(6)):
    perm=[edges.index(tuple(sorted((g[a],g[b]))))for a,b in edges]
    yield tuple(lookup[tuple(h[k] for k in perm)] for h in lookup)
G=list(group())
assert len(set(G))==720
def list_orbits():
 yield_counts={}
 with open('candidates.csv','w',newline='')as f:
    w=csv.writer(f,lineterminator='\n');w.writerow(['size','orbit','indices'])
    for k in range(2,5):
        L=set()
        buckets=[[] for _ in range(1<<15)]
        for h in cmb(range(80),k):
            buckets[reduce(xor,(val[i]for i in h))].append(h)
        for b in buckets:
            b.sort(key=lambda t:t[-1])
            for h in b:
                for a in b:
                    if a[-1]>=h[0]:break
                    L.add(bytes(a+h))
        del buckets
        n=len(L);reps=[]
        while L:
            r=L.pop()
            orb={bytes(sorted(g[i] for i in r))for g in G}
            L.difference_update(orb)
            reps.append((min(orb),len(orb)))
        assert sum(c for r,c in reps)==n
        for r,c in sorted(reps):w.writerow([2*k,c,' '.join(map(str,r))])
        print(2*k,n,'subsets,',len(reps),'orbits',flush=True)
        yield_counts[2*k]=n
 assert yield_counts=={4:900,6:42720,8:2353870}
if __name__=='__main__':list_orbits()

from math import gcd
def append(B,v):
 for i,b in B:
    if v[i]:
        w=[a*b[i]-v[i]*c for a,c in zip(v,b)]
        d=gcd(*w)
        if not d:return None
        v=[a//d for a in w]
 for i,a in enumerate(v):
    if a:return B+[(i,v)]
 return None
def independent(rows):
 B=[]
 for v in rows:
    B=append(B,v)
    if B is None:return False
 return True
def verify_extensions(B,L,n,rep):
 for k in range(len(L)-n+1):
    i=L[k]; U=append(B,O[i][1:])
    if U is None:
        assert not independent(O[j]for j in rep+[i])
    elif n>1:verify_extensions(U,L[k+1:],n-1,rep+[i])
def sparse():
 assert all(x in (-1,1)for r in O for x in r)
 cases=Counter()
 with open('candidates.csv')as f:
    for row in csv.DictReader(f):
        L=list(map(int,row['indices'].split()))
        assert reduce(xor,(val[i]for i in L))==0
        if not independent(O[i]for i in L):continue
        cases[len(L)]+=1
        B=[]
        for j in L:
            B=append(B,O[j][1:])
            assert B is not None
        verify_extensions(B,[i for i in range(80)if i not in L],9-len(L),L)
 print('Independent parity orbit representatives',sorted(cases.items()),flush=True)
def design():
 assert len(set(map(tuple,O)))==80
 R=defaultdict(list)
 for i,j in cmb(range(80),2):
    R[tuple(x+y for x,y in zip(O[i],O[j]))].append((i,j))
 B=[]
 for v in R.values():
    for z in v[1:]:
        h=[int(i in z)-int(i in v[0]) for i in range(80)]
        B=append(B,h) or B
 assert len(B)==64 and independent(zip(*O))
 print('Odd rank 16, pair-sum relations rank',len(B))
 S=defaultdict(list)
 for i in pan:
    if kind(i)!='plane':continue
    L=tuple(j for j in A if sum(walsh(i^j)))
    assert len(L)==3 and reduce(xor,L)==0
    for j in [0]+list(L):assert abs(sum(walsh(i^j)))==16
    S[L].append(i)
 spreads=[q for q in cmb(S,5)if len(set(sum(q,())))==15]
 assert len(spreads)==6 and len(S)==15
 for L,p in S.items():
    assert len(p)==4
    for j in range(16):assert sum(walsh(i)[j]*sum(walsh(i))<0 for i in p)==1
 oddseed=[-4,21,31,55,454,73,618,896,932,1016]
 assert all(abs(i) in odd for i in oddseed)
 with open('isolation.csv','w',newline='')as f:
    w=csv.writer(f,lineterminator='\n');w.writerow(['code','tag','planes','odd'])
    for idx,c in enumerate(codes):
        L=[next(i for i in S[r]if walsh(i)[idx]*sum(walsh(i))<0)for r in spreads[0]]
        e=[sum(walsh(i)[j]*sum(walsh(i))<0 for i in L)for j in range(32)]
        assert e==[1+4*int(j%16==idx%16)for j in range(32)]
        g=F[all_codes.index(c)]
        perm=[]
        for frame in F:
            gf=sorted(reduce(xor,[g[i]for i in range(6)if a>>i&1],0)for a in frame)
            perm.append(codes.index(all_codes[F.index(gf)]))
        perm=[perm[all_codes.index(k)]for k in codes]
        lookup={tuple(v*sign for v in walsh(i)):sign*i for i in odd for sign in [-1,1]}
        row=[lookup[tuple(walsh(abs(a))[perm.index(j)]*(1 if a>0 else -1)for j in range(32))]for a in oddseed]
        assert [sum(walsh(abs(a))[j]*(1 if a>0 else -1)for a in row) for j in range(32)]==[8*(int(j==idx)-int(j==(idx^16)))for j in range(32)]
        w.writerow([c,tag(c),' '.join(map(str,L)),' '.join(map(str,row))])
 W=s.Matrix([walsh(i) for i in pan if not par(i)]); assert W.T*W==s.Matrix(32,32,lambda i,j:75 if i%16==j%16 else 11)
 W=s.Matrix([walsh(i) for i in pan]); assert Counter(W.T*W)=={155:32,27:480,-5:512}
 print('6 spreads, 32 ten-term contrast identities. Full readout Gram 155 / 27 / -5.')
if __name__=='__main__':
 design();sparse()

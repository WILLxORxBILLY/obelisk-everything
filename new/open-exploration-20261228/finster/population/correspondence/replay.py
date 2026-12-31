"""Unfolded cut recurrence, direct row-cost and deletion-facet audit."""
from fractions import Fraction as Q
from itertools import product
import csv
if not __debug__: raise RuntimeError
def rows(name):
    with open(name+'.csv')as f: return list(csv.reader(f))[1:]
T={}
for j,s,r in rows('packets'):
    assert len(s)==21
    u=iter(map(int,s))
    m=[[next(u) if a<=b else 0 for b in range(6)]for a in range(6)]
    assert list(map(sum,m))==list(range(6,0,-1)) and list(map(sum,zip(*m)))==list(range(1,7))
    H={(a,b):sum(m[i][j]-int(i<=j)for i in range(min(a,b)+1)for j in range(max(a,b)+1))
       for a,b in product(range(5),repeat=2)}
    assert all(H[i,i]==0 for i in range(5))
    taps=[]
    for t in [3,2,3,2]:
        H={(a,b):sum(H.get((a+i,b+k),0)for i,k in [(0,1),(0,-1),(1,0),(-1,0)]) for a,b in H}
        taps.extend(Q(H[i,i],2)for i in range(t))
    assert taps==list(map(int,r.split()))
    T[j]=taps
assert len(T)==9
edges=set()
for i,j,x,y in rows('conflicts'):
    a,b=T[i],T[j]
    assert a[3:]==b[3:] and a[:3]!=b[:3]
    assert [(Q(-1),Q(int(v[0])),Q(int(v[1]))) for v in (x,y)]==[(t[0],t[1]%2,t[2])for t in (a,b)]
    edges.add(frozenset((x,y)))
assert len(edges)==6
print('Unfolded cuts give 90 taps and K4 on the residual parity/symbol states.')
def cost(row,weight):
    return Q(7,50)+4*sum((Q(sum(w for r,w in zip(row,weight) if r==a),sum(weight)))**2 for a in '012')
L=rows('assignments')
assert sorted(x[0] for x in L)==[''.join(a)for a in product('012',repeat=4)]
supported=set()
for row,legal,h,k,p,q in L:
    assert bool(int(legal))==(row[0]!=row[3] and row[1]!=row[2])
    a,b=cost(row[:3],(3,1,3)),cost(row,(3,1,3,7))
    assert a==Q(p) and b==Q(q)
    assert (a-Q('.14'))*49==4*(19+2*int(h))
    assert (b-Q('.14'))*196==4*(68+2*int(k))
    if int(legal):supported.add((int(h),int(k)))
assert {u for u in supported if not any(u!=v and u[0]>=v[0] and u[1]>=v[1] for v in supported)}=={(0,7),(3,3)}
print('Both exposed endpoints checked by direct loads.')
W=rows('paper')
assert len(set(a[0] for a in W))==len(W)==27
for j in (1,2):
    d=[Q(x[j]) for x in W];assert min(d)>=0 and sum(d)==1
    for k in range(3):
        assert tuple(sum(m for m,t in zip(d,W) if t[0][k]==u)for u in '012')==[(Q(1,4),Q(1,4),Q(1,2)),(Q(2,5),Q(2,5),Q(1,5))][k!=0]
    assert sum(p for p,t in zip(d,W) if len(set(t[0]))==3)==[0,Q(6,25),Q(9,10)][j]
    assert sum(p*cost(t[0],(1,1,1))for p,t in zip(d,W))==[0,Q(349,150),Q(703,450)][j]
print('Matching, conditional and pooled weights verified.')
for name,n,q,t,s,a,b,m,h in rows('facets'):
    n=int(n);d=dict(W=8,D=10)[name]
    q,t,s,a,b,m,h=map(Q,(q,t,s,a,b,m,h))
    assert q==s*t and a-b==t/d and a+(n-1)*b==-1/(n*s)
    assert a<=0 and b<0 and (h/2)*(a-b)==1
    assert m==h/2*Q(1,n*(n-1))-s and m>=0
    assert ((n-1)**2*s==Q(n-1,n)*d/t)==(m==0)
print('All shifted simplex tests agree by spectral projections.')

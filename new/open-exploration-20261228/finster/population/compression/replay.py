"""Recover every box directly by Bernstein interpolation from physical variables."""
from fractions import Fraction as Q
import csv
from itertools import product
from math import comb
if not __debug__:raise RuntimeError
def controls(n):
    # Inverse evaluation matrix at interior nodes so the original radius stays finite.
    def row(i):
        u=Q(i+1,n+2)
        return [comb(n,k)*u**k*(1-u)**(n-k)for k in range(n+1)]+[Q(k==i)for k in range(n+1)]
    M=[row(i)for i in range(n+1)]
    for k in range(n+1):
        M[k]=[z/M[k][k]for z in M[k]]
        for i in range(n+1):
            if i!=k:M[i]=[a-M[i][k]*b for a,b in zip(M[i],M[k])]
    return [v[n+1:]for v in M]
def data(x,y,z):
    R=1/x; u=(R+1)**2*y;T=z*47/7
    g=T*5/13
    l=1+R*R+u/2
    # Recover the probe at the reduced lower value of g. No cancellation assumed.
    W=Q('62.5')*(Q('.94')+Q('.26')*T)
    V=Q('.14')*l*l+Q('.86')*(l*l+8*R*u-g*g)
    return x**4*(260*(l+4)**2-W*(V+92)),x**4*(g*g-((R+1)**2-u)*(R-1)**2)
N=[4,2,3]
M=list(map(controls,N));indices=list(product(*(range(n+1)for n in N)))
with open('cells.csv')as f:
    rows=list(csv.reader(f))[1:]
assert len(set(r[0]for r in rows))==len(rows)
leaves=set(v[0]for v in rows)
def visit(word):
    if word in leaves:leaves.remove(word);return
    assert len(word)<30
    visit(word+'0');visit(word+'1')
visit('');assert not leaves
for word,tag,margin in rows:
    assert tag in ('p','q')
    nodes=[]
    for k,n in enumerate(N):
        bits=''.join(v for j,v in enumerate(word)if '010212'[j%6]==str(k))
        nodes.append([(int(bits or '0',2)+Q(j+1,n+2))/2**len(bits)for j in range(n+1)])
    P={a:data(*(u[j]for u,j in zip(nodes,a)))[int(tag=='q')] for a in indices}
    for k,m in enumerate(M):
        P={a:sum(c*P[a[:k]+(j,)+a[k+1:]]for j,c in enumerate(m[a[k]]))for a in indices}
    assert min(P.values())==Q(margin)>0
print('Independently interpolated',len(rows),'leaves,',len(rows)*60,'coefficients and all rational minima')
with open('budget.csv')as f:
    rows=list(csv.reader(f))[1:]
for h,row in enumerate(rows,1):
    eta,n,B,r=map(Q,row)
    assert eta==Q(1,10**h)
    assert (n-2)*eta<168<=(n-1)*eta
    assert (B-1)**2 < (2*n-1)*Q(47,7) <=B*B
    assert (r-1)**2 < B-1 <=r*r
assert len(rows)==12
print('All twelve denominator and radius caps verified')

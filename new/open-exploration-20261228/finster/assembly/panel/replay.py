"""Second reader. Avoid determinants and symbolic inverse calls."""
import csv
from fractions import Fraction as F
from itertools import combinations_with_replacement as terms
assert __debug__
j=sum(1 for degree in range(6) for a in terms(range(16),degree) if a.count(15)<2)
assert j==19380
with open('scale.csv') as f:
    rows=list(csv.DictReader(f))
assert len(rows)==61
for p,row in enumerate(rows,4):
    u,h,g,d,l,r,m,n,R,E,S,Z=map(F,row.values())
    assert u==p and h==1<<p
    assert g==101*18*10**120*h**(6*9)
    assert d==6*6*10*25*h**(10+60)
    assert l==6*6*(5*10**4)*(10000*h**5)**14
    assert r==g+d+l*j and n==4*m+2 and m==2*r
    assert R*h**12*(m-r)**2==m**2*423000
    assert E*h**12*r==951750 and S*h**24*r==9*423000**2
    assert Z*h**12*(n-r)==6000*j and Z>17*E
print('All scale identities from dimension counts and cleared products')
def dot(a,b):return sum(i*j for i,j in zip(a,b))
def gram_schmidt_costs(m,r,t):
    # orthogonal splitting, with scale t implemented by weighted dot products
    H=[[1]]
    while len(H)<m:H=[a+a for a in H]+[a+[-v for v in a] for a in H]
    def inner(a,b):return F(t*dot(a[:r],b[:r])+dot(a[r:],b[r:]),m)
    for last in range(m):
        orth=[]
        for i in [j for j in range(m) if j!=last]+[last]:
            a=H[i]
            for u,q in orth:
                s=inner(a,u)/q
                a=[x-s*y for x,y in zip(a,u)]
            q=inner(a,a)
            orth.append((a,q))
        assert 1/q==F(r,m*t)+F(m-r,m)
        yield q
n=0
for m in (2,4,8,16):
    for r in range(1,m):
        # Values for every omitted label by explicit projection.
        for t in (2,23,10**6):
            out=list(gram_schmidt_costs(m,r,t))
            assert len(set(out))==1 and out[0]*(m-r)<m
            n+=len(out)
print(n,'exact residuals from weighted orthogonalization')

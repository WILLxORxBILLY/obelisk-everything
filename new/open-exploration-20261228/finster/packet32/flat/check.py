"""Exact projection and disjoint frame controls."""
from fractions import Fraction as Q
from itertools import product
assert __debug__
def dot(x,y):return sum(a*b for a,b in zip(x,y))
for n,a,d in [(10,Q('.14'),8),(16,Q('.315'),10)]:
    c=Q('.94')
    assert a+Q(d,n)==c
    count=0
    for i,j in product(range(n+1),repeat=2):
        if i+j>n:continue
        for x,y in product([-a/d,Q(0),Q(1,n),Q(1,3)],repeat=2):
            u=[x]*i+[y]*j+[Q(2)]*(n-i-j)
            if sum(u)<1:continue
            low=sorted(u)
            lam=next(t for k in range(n) if (t:=Q(1-sum(low[:k]),n-k))<=low[k])
            v=[min(lam,z) for z in u]
            w=[lam-z for z in v]
            s=1+sum(w)
            assert sum(v)==1 and s==n*lam<=n*(1+(n-1)*a/d)
            g=[b+h-s/n for b,h in zip(u,w)]
            assert min(g)>=0 and dot(w,g)==0
            assert dot(w,[z-Q(1,n) for z in u])==Q(1,n)-dot(v,v)
            for L in [Q('.93'),c,Q('7.55')]:
                raw=L+2*dot(w,[a+d*z for z in u])+a*sum(w)**2+d*dot(w,w)
                assert raw-c*s*s==L-a-d*dot(v,v)
                if L<c:assert raw/s**2<=c-(c-L)/s**2
            count+=1
    print(n,'sites, valid rational cap stress rows',count,'maximum normalizer',n*(1+(n-1)*a/d))
c,s=Q(112,113),Q(15,113)
assert c*c+s*s==1
R=[[int(i==j) for j in range(5)]for i in range(5)]
for i,j in [(0,1),(2,3),(3,4)]:
    A,B=R[i],R[j]
    R[i]=[c*x-s*y for x,y in zip(A,B)]
    R[j]=[s*x+c*y for x,y in zip(A,B)]
W=[tuple(b*z for z in row) for row in R for b in [1,-1]]
price=lambda x:Q('.14')+max(0,(1+2*x)**2-1)
for i in range(10):
    row=[(-1)**(i%2)*w[i//2] for w in W]
    assert max(x for j,x in enumerate(row) if i!=j)<=s<row[i]<1
    assert price(s)<Q('.94')<sum(map(price,row))/10
    assert sum(price(dot(W[i],w)) for w in W)==Q('9.4')
print('disjoint flat W sharpness, off-match upper price',price(s))

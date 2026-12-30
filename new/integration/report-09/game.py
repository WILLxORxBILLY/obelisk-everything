"""Exact minimax certificates. No floating optimization, no enumeration over 2^n tests."""
from fractions import Fraction as Q
from math import comb
from functools import lru_cache
from sympy import Symbol, Matrix,Poly,Rational, prod
from fibres import save
x=Symbol('j')
sizes=(3,4,5)
prices=(Q(1),Q(3,2),Q(2),Q(3),Q(4))

def g(n,j,u,b):
    # Population of n with j positives, adversary weight u per positive.
    loss=sum(comb(j,i)*comb(n-j,b-i)*min(u*i,b-i) for i in range(1,b))
    return loss*n/((b-1)*comb(n,b)*(n+(u-1)*j))
def solve(table):
    A=Matrix(table)
    B=A.inv()
    Z=sum(B)
    return [Q(z/Z) for z in B*Matrix.ones(3,1)],[Q(z/Z) for z in B.T*Matrix.ones(3,1)],Q(1/Z)
@lru_cache(None)
def num(n,u,b):
    def choose(x,i):return prod(x-j for j in range(i))/prod(range(1,i+1)) if i else 1
    # Explicit integer polynomials over Q.
    z=sum(choose(x,i)*choose(n-x,b-i)*Rational(min(u*i,b-i)) for i in range(1,b))
    return Poly(z*n/((b-1)*comb(n,b)),x,domain='QQ')
def best(n,u,w):
    f=sum(num(n,u,b)*Rational(v) for b,v in zip(sizes,w))
    h=Poly(n+(Rational(u)-1)*x,x,domain='QQ')
    candidates={1,n-1}
    # Exact critical-point isolation, then direct Hypergeom on every neighboring integer
    for (lo,hi),mult in (h*f.diff()-f*h.diff()).intervals(eps=Rational(1,4)):
        assert hi-lo<=Rational(1,4)
        candidates.update(i for i in range(int(lo)-2,int(hi)+3) if 1<=i<n)
    peak,j=max((sum(v*g(n,j,u,b) for b,v in zip(sizes,w)),j) for j in candidates)
    assert peak==Q(f.eval(j)/h.eval(j))
    return peak,j,len(candidates)
def certificate(n,k):
    assert 3*k<=2*n and k>0
    js=[n//2,4073*n//10000,3482*n//10000]
    for _ in range(12):
        A=[[g(n,j,u,b) for b in sizes] for j,u in zip(js,prices)]
        w,z,val=solve(A)
        res=[best(n,u,w) for u in prices]
        if max(p[0] for p in res)==val:break
        js=[j for _,j,_ in res[:3]]
    assert min(w+z)>0 and sum(w)==sum(z)==1
    assert all(v<=val for v,_,_ in res)
    # independent simultaneous primal and dual equalities
    assert all(sum(p*v for p,v in zip(row,w))==val for row in A)
    assert all(sum(p*v for p,v in zip(row,z))==val for row in zip(*A))
    # Interior target achieved by a lottery over at most four integer shapes.
    a,b=k*w[1]/3,k*w[2]/4
    a0=int(a)-(int(a)-k)%2;b0=int(b)
    shapes=[]
    for j,p in [(a0,1-(a-a0)/2),(a0+2,(a-a0)/2)]:
        for l,q in [(b0,1-(b-b0)),(b0+1,b-b0)]:
            if p*q==0:continue
            i=(k-3*j-4*l)//2
            h=n-3*i-4*j-5*l
            assert min(h,i,j,l)>=0 and h+i+j+l==n-k
            shapes.append((h,i,j,l,p*q))
    assert sum(t[-1] for t in shapes)==1
    assert all(sum(t[a0]*t[-1]*(b-1) for t in shapes)==k*v for a0,(b,v) in enumerate(zip(sizes,w),1))
    # For all b>=B the expected loss per member is >= the same quantity at B.
    prices_b=[]
    for b in range(2,65):
        v=sum(t*g(n,j,u,b) for t,u,j in zip(z,prices,js))
        assert v>=val
        prices_b.append(str(v))
        if v*(b-1)/b>=val:break
    else:raise AssertionError('missing tail witness')
    e=val*k/n
    def decimal(v):return str(int(v*10**12))
    print(n,'m',n-k,'b>=',b,'j',js,'error floor x 10^12',decimal(e))
    return dict(n=n,m=n-k,j=js,w=list(map(str,w)),dual=list(map(str,z)),value=str(val),error=str(e),
                checks=[[str(u),j,str(v),d] for u,(v,j,d) in zip(prices,res)],bound=prices_b,cut=b,
                shape=[[*s[:4],str(s[4])] for s in shapes],floor=decimal(e))
def examples():
    import json
    menus=[]
    for r,t in [(4,8),(6,10)]:
        row=json.load(open('certificates/rank%d.json'%r))['layers'][t-1]
        for y,n in row['endpoints'].items():
            if n<=2**19:continue
            for m in sorted(set([n//2,1<<(n.bit_length()-1)])):
                if min(n-m,m)<100:continue
                menus.append(dict(rank=r,t=t,kind=y,**certificate(n,n-m)))
    return menus
if __name__=='__main__':save('minimax',examples())

"""One band per step, for rational squared bias. Algorithms 04 and 05."""
from fractions import Fraction as F
from itertools import product
from functools import lru_cache
from price import compositions,decision,bounds
from four import four

def templates(k,j):
    """Enumerate forests in parent-before-child order. -1 begins a component."""
    for h in range(1,k+1):
        for par in product(*(range(-1,i) for i in range(h))):
            c=par.count(-1)
            if c>j:continue
            link=tuple(par.count(i)+int(par[i]!=-1) for i in range(h))
            for sv in compositions(k,h,1):
                for residual in range(j-c+1):
                    for extra in compositions(residual,h,0):
                        yield par,link,sv,extra

def split(template,r):
    par,link,sv,extra=template
    owner=[]
    for i,a in enumerate(par):
        owner.append(i if a==-1 else owner[a])
    for root in sorted(set(owner)):
        ix=[i for i,x in enumerate(owner) if x==root]
        d=tuple((r-1)*sv[i]+1+extra[i] for i in ix)
        yield dict(degree=d,savings=tuple(sv[i] for i in ix),
                   parents=tuple(ix.index(par[i]) for i in ix[1:]),
                   leaves=tuple(x-link[i] for x,i in zip(d,ix)))

def window(n,k):
    if n<1 or k<1:raise ValueError('positive case and saving counts required')
    a,b=divmod(n-1,k)
    return a+1,b+1

def raw(n,k,p):
    # General finite disjunction. Reuse the compressed block tester on each component.
    import z3
    r,j=window(n,k)
    for t in templates(k,j):
        for row in split(t,r):
            if min(row['leaves'])<0:break
            if any(s>(1-p)*d for s,d in zip(row['savings'],row['degree'])):break
            result=decision(row,p).check()
            if result==z3.unknown:raise RuntimeError('undecided component')
            if result==z3.unsat:break
        else:return True
    return False

@lru_cache(None)
def admits_four(p):return four(p)

def saves(n,k,p):
    """Test D <= 2n-k. Rational p is the squared bias, k is positive."""
    r,j=window(n,k)
    if not 0<p<=1:raise ValueError('positive squared bias at most one required')
    if p<=F(1,2):return k<=n-n%2
    if r<3:return False
    q=1-p
    if r*q<1:return False
    if 2*j>=k or n*q>=k:return True
    if r*q==1:return False
    if k==3:return (5*r-1)*q>=5
    if k==4:return admits_four(p)
    _,lower,upper,_=bounds(n,p)
    if lower>=k:return True
    if upper<k:return False
    return raw(n,k,p)

def staircase(n,p):
    if n<1 or not 0<p<=1:raise ValueError('positive n, 0 < p <= 1 required')
    if p<=F(1,2):return n+n%2
    q=1-p
    lo=int(n*q)
    hi=min((n-1)//2,int((n-1)*q/p))
    # All omitted terms are fixed by the single star and degree count.
    while lo<hi:
        mid=(lo+hi+1)//2
        if saves(n,mid,p):lo=mid
        else:hi=mid-1
    return 2*n-lo

if __name__=='__main__':
    import argparse
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('n',type=int)
    ap.add_argument('squared_bias',type=F)
    ap.add_argument('--save',type=int)
    a=ap.parse_args()
    p=a.squared_bias
    if a.save is not None:print(saves(a.n,a.save,p))
    else:print(f'n = {a.n}, squared bias = {p}, D = {staircase(a.n,p)}')

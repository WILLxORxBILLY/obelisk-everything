from fractions import Fraction as F
from itertools import product
def phi(b):return b
cases=0
for m in range(1,41):
    eps=F(1,1<<m)
    for k in range(1,m+1):
        v=F(1,1<<(m-k+1));h=F(1,1<<k);l=F(1,2)-h
        dist=[(2*v,h),(v,l),(0,h),(-v,l)]
        assert sum(p for b,p in dist)==1 and sum(b*p for b,p in dist)==eps
        gp=F(0);gm=F(0)
        for b,p in dist:
            guess=F(1) if b>0 else F(0) if b<0 else v*v
            gp+=p*(1+b)/(1+eps)*guess
            gm+=p*(1-b)/(1-eps)*guess
        assert gp==1-gm==(1+v)/2
        cases+=1
    for k in range(1,2*m):
        d=2*m-k;Rmax=d//2;rmin=max(0,d-m)
        def rates(r):
            s=d-2*r;u=F(1,1<<r);p=F(1,1<<s)
            ap=(p+eps/u)/2
            A=ap*(1+u)/(1+eps);B=ap*(1-u)/(1-eps)
            return u,p,A,B
        if k%2:
            u,p,A,B=rates(Rmax)
            # Choose positive outputs and randomize zero so errors match.
            zero_p=(1-p)/(1+eps);zero_m=(1-p)/(1-eps)
            t=(1-A-B)/(zero_p+zero_m)
            assert 0<=t<=1
            assert A+t*zero_p==1-B-t*zero_m==(1+p*u)/2
        else:
            u,p,A,B=rates(Rmax);rho=eps/u
            u1,p1,A1,B1=rates(Rmax-1)
            a=(1-A1-B1)/((A+B)-(A1+B1))
            assert 0<=a<=1
            S=a*A+(1-a)*A1
            target=(1+3*u/(3+2*rho-2*eps*u))/2
            assert S==1-a*B-(1-a)*B1==target
            tau=2*u/(3+2*rho)
            best=F(0)
            for r in range(rmin,Rmax+1):
                z,p,_,_=rates(r)
                # weighted success from threshold tau with exact posterior probabilities
                score=((1+tau)*(1-eps)/2+(p+eps/z)/2*max(0,z-tau))/(1-eps*tau)
                best=max(best,score)
            assert best==target
        cases+=1
# explicit quadratic-preserving affine transvections send x to y of same Q.
for m in range(1,5):
    n=1<<(2*m)
    def q(x):return sum((x>>(2*j)&1)*(x>>(2*j+1)&1) for j in range(m))&1
    def B(x,y):return q(x^y)^q(x)^q(y)
    for a,x in product(range(n),repeat=2):
        out=x^(a if (B(a,x)^q(a)^1) else 0)
        assert q(out)==q(x)
        if q(x^a)==q(x):assert out==x^a
        cases+=1
print('exact minimax and affine-symmetry checks',cases)

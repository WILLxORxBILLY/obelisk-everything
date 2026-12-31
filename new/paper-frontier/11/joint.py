"""Physical decision tree and a rigorous minimax sample crossing.
Use floats only to propose witnesses. All inequalities checked with integers."""
from pathlib import Path
from functools import lru_cache
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from sizes import *
@lru_cache(None)
def val(n,c,a,b):
    if not n or c<3:return F(9**(max(a,0)+max(b,0)))
    return max(branches(n,c,a,b))/10
def branches(n,c,a,b):
    X=val(n-1,c-3,a+1,b)+9*val(n-1,c-3,a-1,b)
    Y=val(n-1,c-4,a,b+1)+9*val(n-1,c-4,a,b-1) if c>=4 else -1
    return X,Y
def policy(K,i,j,n=8):
    @lru_cache(None)
    def robust(n,c,a,b):
        if not n or c<3:
            x=F(1,2)if a==0 else F(int(i*a>0))
            y=F(2+j,4)if b==0 else F(int(j*b>0))
            return x*y
        P,Q=branches(n,c,a,b)
        t=int(P<Q or P==Q and abs(a)>abs(b))
        good=robust(n-1,c-3-t,a+(1-t)*i,b+t*j)
        bad=robust(n-1,c-3-t,a-(1-t)*i,b-t*j)
        return min(good,(good*9+bad)/10)
    return robust(n,K,0,0)
D,T=menu(numerators(6,13),8,12,1)
assert list(T)==[(9,2)]
a,b=T[9,2]
assert a>b
# y0 correct at high count, y1 at low count
def guess(n):
    lo,hi=max(0,n*b//D-4),min(n,n*a//D+5)
    while lo<hi:
        t=(lo+hi)//2
        A,B=binom.sf(t,n,a/D),binom.cdf(t,n,b/D)
        x,y=binom.pmf(t,n,a/D),binom.pmf(t,n,b/D)
        if x*B*B<=y*A*A:lo=t+1
        else:hi=t
    t=lo
    A,B=binom.sf(t,n,a/D),binom.cdf(t,n,b/D)
    x,y=binom.pmf(t,n,a/D),binom.pmf(t,n,b/D)
    # moving upward in count: start with threshold >t, add high guess at t
    k=math.sqrt(x/y)
    mix=max(0,min(1,(B*k-A)/(x+k*y)))
    return t,mix,2/(1/(A+x*mix)+1/(B-y*mix))
def mass(n,p):
    m=(n+1)*p//D
    out={m:R}
    for s in (-1,1):
        w=R;i=m
        while w:
            if s<0:w=w*i*(D-p)//((n-i+1)*p)
            else:w=w*(n-i)*p//((i+1)*(D-p))
            i+=s
            if w:out[i]=w
    return out,sum(out.values())
def proof(K,nCalls=8):
    G=val(nCalls,K,0,0)/4
    g0,g1=policy(K,1,1,nCalls),policy(K,1,-1,nCalls)
    assert g0+g1==2*G and g0>G
    assert g0==policy(K,-1,1,nCalls) and g1==policy(K,-1,-1,nCalls)
    lo,hi=1,12000000
    while hi-lo>1:
        n=(hi+lo)//2
        if guess(n)[2]*float(G)>2/3:hi=n
        else:lo=n
    result=dict(calls=nCalls,slots=K*12,G=float(G),endpoints=[float(g0),float(g1)],N=hi)
    for n in (lo,hi):
        t,m,_=guess(n)
        m=F(round(m*10**11),10**11)
        A,X=mass(n,a);B,Y=mass(n,b)
        x=F(sum(v for i,v in A.items()if i>t)+m*A[t],X)
        y=F(sum(v for i,v in B.items()if i<t)+(1-m)*B[t],Y)
        eps=F(n*(n+1),R)
        if n==lo:
            # Tangent majorant of 2xy/(x+y). Optimize linear score countwise.
            l=2*y*y/(x+y)**2;h=2*x*x/(x+y)**2
            L=l.numerator*h.denominator*Y;H=h.numerator*l.denominator*X
            z=sum(max(A.get(i,0)*L,B.get(i,0)*H)for i in A.keys()|B.keys())
            upper=G*(F(z,X*Y*l.denominator*h.denominator)+(l+h)*eps)
            assert upper<F(2,3)
            result.update(upperPrevious=float(upper))
        else:
            # interpolate the two opposite tie rules, compensating the labels
            w=(2*G*y/(x+y)-g1)/(g0-g1)
            w=F(round(w*10**12),10**12)
            assert 0<=w<=1
            g=w*g0+(1-w)*g1
            lower=min(g*(x-eps),(2*G-g)*(y-eps))
            assert lower>F(2,3)
            # Same allocation for the easy branch, with an independent threshold.
            denom,even=menu(numerators(6,13),8,12,0)
            for cut in [2,3]:
                c,d=sorted(even[8,cut])
                assert power(affinity(c,d,denom)+F(2,denom*R),n)<F(1,1000)
            assert min(g,2*G-g)*F(999,1000)>F(2,3)
            result.update(lower=float(lower),high= t,highAtTie=str(m),favorZero=str(w))
    return result
if __name__=='__main__':
    pairs=[(7,23),(7,25),(8,26),(8,27)]
    # Maximal average under every larger allowance in each rectangle.
    limits=[(8,24),(7,32),(8,26),(8,32)]
    for (n,k),(m,h) in zip(pairs,limits):
        assert val(n,k,0,0)==val(m,h,0,0)
    assert val(8,25,0,0)==val(7,25,0,0)
    print(json.dumps([proof(k,n)for n,k in pairs],indent=1))

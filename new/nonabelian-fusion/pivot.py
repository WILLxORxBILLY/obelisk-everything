"""Compute any regular primary coefficient using scalar recurrences alone.
Indices of edges are zero based here. See PIVOT.md for one-based formulas.
Only the independent tests import the contravariant form implementation."""
from fractions import Fraction as F
from math import comb
from functools import cache

def slopes(m):
    return tuple(x-y for x,y in zip(m+(0,), (0,)+m))

@cache
def exponent(B,m):
    return tuple(5*d+1+(j in B)-(j-1 in B) for j,d in enumerate(slopes(m)))

@cache
def coefficient(B,m):
    """After extracting the leading powers and constants, constant term one."""
    if not any(m): return F(1)
    d=len(m)
    a=slopes(m)
    M=max(map(abs,a))
    k=(a.index(next(u for u in a if abs(u)==M)) if M>=d+2
       else next(i for i,x in enumerate(m) if x))
    u=m[k-1] if k else 0
    e=1+(k in B)-(k-1 in B)
    D=a[k]*(5*a[k]+2*e-3)-2*u
    assert D >= (2*M*M if M>=d+2 else 2)
    ans=0
    for j in range(d+1):
        if j==k: continue
        l,r=sorted((j,k))
        for p in range(1,min(m[l:r])+1):
            prev=m[:l]+tuple(x-p for x in m[l:r])+m[r:]
            w=exponent(B,prev)[j]
            ans+=((w-p-1) if j<k else (1-p-w))*coefficient(B,prev)
    return 2*ans/(5*D) if ans else F(0)

def box(d,N):
    if d==0: yield ()
    else:
        for i in range(N+1):
            for z in box(d-1,N-i): yield (i,)+z

def regular(B,t,N):
    """Exact rational inputs. Bound is per peeled channel and includes all higher terms."""
    d=len(t)
    if not d or N<0 or any(not 0<=i<d or i+1 in B for i in B):
        raise ValueError('Require d>0, N>=0 and separated vacuum edges.')
    t=tuple(map(F,t))
    rho=max(map(abs,t))*(1+d*(d+6))
    if rho>=1: raise ValueError('Outside the certified polydisk.')
    # Tail of the d-fold geometric series.
    err=(1-rho)**(-d)-sum(comb(d+n-1,n)*rho**n for n in range(N+1))
    total=0
    for m in box(d,N):
        c=coefficient(B,m)
        for x,j in zip(t,m): c*=x**j
        total+=c
    return total,err

def verify(B,m,k):
    # Test every Euler equation, including those not used in the recursion.
    c=coefficient(B,m)
    h=F(-1,5)
    b=F(exponent(B,m)[k],5)
    e2=c*(F(5,2)*b*(b-1)-h+b)
    e3=c*(5*b*(h-(b-1))+2*h-b)
    for j in range(len(m)+1):
        if j==k: continue
        lo,hi=sorted((k,j))
        for p in range(min(m[lo:hi])+1):
            u=m[:lo]+tuple(v-p for v in m[lo:hi])+m[hi:]
            a=exponent(B,u)
            if j<k:r,s,t=1,p+1,(p+1)*(p+2)//2
            elif p:r,s,t=-1,p-1,-((p-1)*(p-2)//2)
            else:continue
            w=h*s+F(a[j]*r,5)
            cs=coefficient(B,u)
            e2-=cs*w
            e3+=cs*(a[k]*w+2*h*t+F(a[j]*(r+s),5))
    assert e2==e3==0,(B,m,k,e2,e3)

if __name__=='__main__':
    from primary import coefficient as gram
    N=0
    for mask in range(64):
        if mask&(mask<<1):continue
        B=frozenset(i for i in range(6) if (mask>>i)&1)
        for m in box(6,4):
            assert gram(B,m)==coefficient(B,m)
            for k in range(7):verify(B,m,k)
            N+=1
        # Force the other pivot, including a negative maximal slope.
        for m in [(0,0,0,0,0,8),(4,8,0,0,0,0)]:
            assert gram(B,m)==coefficient(B,m)
            for k in range(7):verify(B,m,k)
        assert regular(B,(F(0),)*6,2)==(1,0)
    print('Scalar recursion vs Gram, total order <=4:',N,'coefficients and',14*N,'PDE tests')
    print('Peak tests: 42 more coefficients, 588 equations')
    v,err=regular(frozenset(),(F(1,10000),)*6,4)
    print('Nine peeled all-active order 4 at t=1/10000:',v,'tail <=',err)
    # Exact projective ratio enclosures in the leading-coefficient-one gauge.
    s=F(1,10)
    t=(s**5,)*6
    v,e=regular(frozenset(),t,4)
    assert v-e>0
    widths=[]
    for mask in range(64):
        if mask&(mask<<1): continue
        B=frozenset(i for i in range(6) if (mask>>i)&1)
        u,a=regular(B,t,4)
        assert u-a>0
        low=s**len(B)*(u-a)/(v+e)
        high=s**len(B)*(u+a)/(v-e)
        if not B: low=high=F(1)
        assert 0<low<=high
        widths.append(high-low)
    assert max(widths)<F(1,10**13)
    print('All 21 OPE-normalized ratios at s=1/10 positive. Maximum interval width < 1e-13.')

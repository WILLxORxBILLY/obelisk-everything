"""Localized two-interval inequality, singular matrix ceilings, numerical controls."""
import sys,json
from itertools import combinations,product
from pathlib import Path
from fractions import Fraction as F
from flint import arb as A,ctx
from math import comb
ctx.prec=176
def R(x):return A(x.numerator)/x.denominator
def max1(z):
    if z>1:return z
    if z<1:return A(1)
    assert (z-1).abs_upper()<A(2)**-140
    # rigorous positive part also when the enclosure meets 1
    return (z+1+abs(z-1))/2
def mul(a,c):return tuple(t*c for t in a)
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def eigen(a):
    x,y,z=map(R,a)
    d=((x-z)**2+4*y*y).sqrt()
    return [(x+z-d)/2,(x+z+d)/2]
def rot(a,b,t):
    c,s=(1-t*t)/(1+t*t),2*t/(1+t*t)
    return a*c*c+b*s*s,(a-b)*s*c,a*s*s+b*c*c
def pair(a,b):return a,F(0),b
def inv(a):
    x,y,z=a
    return mul((z,-y,x),1/(x*z-y*y))
def det(a):return a[0]*a[2]-a[1]**2
def clip(x,b):return (x+b+abs(x-b))/2
def payment(e,a,u):
    return max1(A(2)**(-a)/clip(e[0],A(2)**(-u)))*max1(A(2)**(-a)/clip(e[1],A(2)**(-u)))
def ge(x,y):
    # Each decision uses a rigorous ball enclosure, including multiplicative slack.
    assert x*(1+A(2)**-100)>y,(x,y)
samples=checks=sing=0
rows=[]
vals=[F(0),F(1,128),F(1,8),F(1,2),F(1)]
for (x,y),(l,h),t in product(combinations(vals,2),combinations(vals,2),[F(1,2),F(1,4),F(2,3)]):
    P=pair(x,y)
    Q=rot(l,h,t)
    S=mul(plus(P,Q),F(1,2))
    if x*l:
        X=inv(plus(inv(P),inv(Q)))
        assert det(X)>0
        assert all(det(plus(L,mul(X,-1)))>=0 for L in (P,Q))
    else:X=pair(F(0),F(0));sing+=1
    P1,Q1,S1,X1=map(eigen,(P,Q,S,X))
    samples+=1
    for u in [2,5,8]:
        c=F(1,2**u)
        Pc=pair(max(c,x),max(c,y))
        Qc=rot(max(c,l),max(c,h),t)
        for a in range(u+1):
            z=F(1,2**a)
            # B_1 inverse eigenvalues min(1, q_c/z); compute C eigenvalues
            # by trace and determinant with no square-root matrix.
            B=rot(min(F(1),max(c,l)/z),min(F(1),max(c,h)/z),t)
            tr=z*(B[0]/Pc[0]+B[2]/Pc[2])
            dc=z*z*det(B)/det(Pc)
            assert tr*tr>=4*dc
            disc=R(tr*tr-4*dc).sqrt()
            eig=[(R(tr)-disc)/2,(R(tr)+disc)/2]
            vol=max1(eig[0])*max1(eig[1])
            yvol=payment(Q1,a,u)
            # integer count of eigenvalues of X at most 2z, exact via inertia
            shifted=plus(X,pair(-2*z,-2*z))
            m=1 if det(shifted)<0 else (2 if shifted[0]+shifted[2]<=0 else int(det(shifted)==0))
            ge(payment(X1,a,u)*18**m,vol*yvol)
            for b in (0,u//2,u):
                ge(vol*payment(S1,b,u),payment(P1,a+b,u))
                checks+=1
    if (x,y,l,h)==(F(1,128),1,F(1,8),F(1,2)):
        rows.append(dict(P=list(map(str,P)),Q=list(map(str,Q)),common=list(map(str,X))))
assert sing>0 and len(rows)==3
# Distinct predecessor-dependent pullbacks, u=log(2^16), a=b=0.
s=F(1,65536)
assert 18*(2/(1+s))**2<1/s
print(samples,'noncommuting pairs including',sing,'singular,',checks,'hinge comparisons with relative allowance 2^-100')
# Finite sampling without replacement and the unused-excitation binomial control.
tails=[]
for T,K,q,m,w in [(96,16,36,3,9),(512,32,192,5,35),(8192,128,1024,8,120)]:
    rare=sum(comb(K,j)*comb(T-K,q-j) for j in range(m))/F(comb(T,q))
    z=F(1,4*m)
    excess=1-sum(comb(q,j)*z**j*(1-z)**(q-j) for j in range(w+1))
    assert (1-2*z)**(2*m)<=F(1,2)
    def ceiling(x):
        return -(-x.numerator*10**8//x.denominator)
    tails.append(dict(T=T,K=K,q=q,m=m,w=w,rare=ceiling(rare),excess=ceiling(excess)))
p=Path('certificates/intervals.json')
s=json.dumps(dict(matrices=rows,checks=checks,singular=sing,tailScale=10**8,tails=tails),sort_keys=True,separators=(',',':'))+'\n'
if '--write' in sys.argv:p.write_text(s)
assert p.read_text()==s
print('3 exact sampling and overflow controls, different-pullback counterexample')

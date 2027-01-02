"""Taylor coefficients for the effective interval spectral parameter."""
import sympy as s
from functools import lru_cache
t=s.Symbol("t",real=True)
I=s.I

@lru_cache(None)
def Y(j):
    if j<0:return s.S.Zero
    if j==0:return t
    return feed(0,j-1) if j%2==0 else s.S.Zero

@lru_cache(None)
def G(k,j):
    if j<abs(k) or (j-k)%2:return s.S.Zero
    if k==0:return s.Integer(j==0)
    return s.expand((feed(k,j-1)-sum(Y(i)*G(k,j-i) for i in range(2,j+1,2)))/(2*I*k))

@lru_cache(None)
def feed(k,j):
    # Input from k-d, shift by d. Each shift contributes -(i d)/4 (y+i(2k-d))^2.
    z=0
    for d in (-1,1):
        a=lambda m:Y(m)+(I*(2*k-d) if m==0 else 0)
        for l in range(j+1):
            if G(k-d,l):
                z+=-d*I/4*G(k-d,l)*sum(a(i)*a(j-l-i) for i in range(j-l+1))
    return s.expand(z)

if __name__=="__main__":
    for j in range(0,11,2):
        print(j,s.factor(Y(j)))
        assert s.expand(Y(j).subs(t,-t)+Y(j))==0
        assert s.expand(Y(j)-s.conjugate(Y(j)))==0
    assert s.expand(Y(2)-(t**3-t)/4)==0

"""Eliminate the two contact variables. No stored root needed. Compare with the certificate."""
from pathlib import Path
import json
import sympy as s
from flint import fmpq_poly as Q
b,x,k=s.symbols('b x k')
q=1-b*b;t=1-2*q;u=1-b
w=q-t-x*x
f=(b-q-u*x-2*k*w*(x+u)+(b-q)*w*k*k)**2-4*k*k*w*(q-w)*(t+w*(1+u*k/2)**2)
D,= [v for v,_ in s.factor_list(s.discriminant(f,k))[1] if s.degree(v,x)==10]
g,= [v for v,_ in s.factor_list(s.discriminant(D,x))[1] if s.degree(v,b)==20]
G=Q([int(i) for i in s.Poly(g,b).all_coeffs()[::-1]])
def ev(z,X=Q([0]),K=Q([0])):
    out=Q([0])
    for (i,j,l),c in s.Poly(z,x,k,b).terms():
        assert c.is_Integer
        out+=(X**i*K**j*Q([0]*l+[int(c)]))%G
    return out%G
def coord(alg,v,X=Q([0])):
    # Treat all other variables as coefficients in a polynomial ring.
    u=s.subresultants(alg,alg.diff(v),v)[-2]
    v1,v0=[ev(y,X) for y in s.Poly(u,v).all_coeffs()]
    c,a,d=v1.xgcd(G)
    assert c==Q([1])
    return -v0*a%G
xx=coord(D,x)
kk=coord(f,k,xx)
assert ev(f,xx,kk)==ev(f.diff(x),xx,kk)==ev(f.diff(k),xx,kk)==Q([0])
assert json.loads(Path('certificates/coords.json').read_text())=={v:[str(c) for c in z.coeffs()] for v,z in [('G',G),('x',xx),('k',kk)]}
print('Two discriminants and both linear subresultants independently regenerated the exact contact')

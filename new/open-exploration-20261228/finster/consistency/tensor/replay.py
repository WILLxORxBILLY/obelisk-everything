"""Independent audit. Rebuild every box and cone directly from its address."""
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from math import comb, lcm, prod, isqrt
from pathlib import Path
import sympy as sp
import csv

if not __debug__: raise SystemExit('run with assertions')
root=Path(__file__).resolve().parent

def cover(paths):
    paths=sorted(paths)
    assert sum(F(1,2**len(p)) for p in paths)==1
    assert all(set(p)<=set('01') for p in paths)
    assert all(not q.startswith(p) for p,q in zip(paths,paths[1:]))

def box():
    # Reconstruct in Cartesian coordinates from the five Legendre terms in the text.
    x,y,c=sp.symbols('x y c')
    import json
    M=[sp.Matrix(t) for t in json.loads((root/'kernels.json').read_text())]
    for m in M:
        assert m.is_symmetric() and min((-1)**k*c for k,c in enumerate(m.charpoly().all_coeffs()))>0
    K=sum(sp.legendre(j,c)*sum(m[a,b]*x**a*y**b for a,b in product(range(4),repeat=2))
        for j,m in enumerate(M))/1000000 + sp.Rational(5,4)*x*y*c
    H=(x*y+c)**2-(1-x*x)*(1-y*y)
    F0=sp.Rational(7,50)*(1-x*x)*(1-y*y)-K-sp.Rational(21,20)*(x*y)**2-sp.Rational(1,400)
    polys=[sp.Poly(t,x,y,c) for t in (F0,H)]
    levels=(3,3,4)
    assert all(all(d<=n for d,n in zip(p.degree_list(),levels)) for p in polys)
    N=lcm(*(int(i.q) for p in polys for i in p.coeffs()))
    terms=[[(ind,int(N*v)) for ind,v in p.terms()] for p in polys]
    def monomials(path,axis):
        n=levels[axis]
        bits=path[axis::3]
        u=2**len(bits)
        a=int(bits or '0',2)
        b=a+1
        if axis==2:a,b=2*a-u,2*b-u
        # Homogeneous substitution (a A+b B)^j [u(A+B)]^(n-j).
        return [[sum(comb(j,k)*comb(n-j,i-k)*a**(j-k)*b**k
                     for k in range(min(i,j)+1))*u**(n-j) for j in range(n+1)]
                for i in range(n+1)]
    paths=[]
    for path,r in csv.reader((root/'rank.csv').open()):
        paths.append(path)
        v=F(r)
        assert 0<=v<=1
        X,Y,Z=[monomials(path,a) for a in range(3)]
        charges=[(k,m*t) for terms0,t in zip(terms,(v.denominator,v.numerator))
                 for k,m in terms0]
        for xrow,yrow,zrow in product(X,Y,Z):
            assert sum(m*xrow[i]*yrow[j]*zrow[k] for (i,j,k),m in charges)>=0
    cover(paths)
    print('rank independently replayed',len(paths),'boxes')

box()

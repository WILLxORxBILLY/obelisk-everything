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
    # Reconstruct in Cartesian coordinates from the seven terms in the text.
    x,y,c=sp.symbols('x y c')
    def kernel(j,f,k):return k*f*f.subs(x,y)*sp.chebyshevu(j,c)/(j+1)
    K=(kernel(1,x**2,12085)+kernel(1,x**2*(x-2),8164)
       +kernel(2,x**2*(2*x-3),8965)+kernel(2,x**2*(x-1),70177)
       +kernel(3,x**2*(x-1),169140)+kernel(4,4*x**3-3,sp.Rational(1622,16))
       +kernel(4,x*(4*x**2-3),sp.Rational(10328,16)))/10000
    H=(x*y+c)**2-(1-x*x)*(1-y*y)
    F0=sp.Rational(7,50)*(1-x*x)*(1-y*y)-K-(x*y)**2-sp.Rational(1,400)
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

# Evaluate homogeneous quadratics as polynomials in r = 1+sqrt(6).
# Lists contain integers for the coefficients in ascending order.
def plus(x,y):return tuple(a+b for a,b in zip(x,y,strict=True))
def times(n,x):return tuple(n*v for v in x)
def sq(x):
    a,b=x
    return a*a,2*a*b,b*b,0
def ascend(x):return (0,x[0],x[1],x[2])
def reduce_poly(x):
    # r^2=2r+5 and r^3=9r+10
    a,b,c,d=x
    return a+5*c+10*d,b+2*c+9*d
def positive(x):
    a,b=reduce_poly(x)
    # A rational interval, never an approximate sign check.
    D=10**32
    h=D+isqrt(6*D**2)
    return a*D+b*h+min(b,0)>0
def vadd(x,y):return tuple(plus(a,b) for a,b in zip(x,y,strict=True))
def signs():
    for e in product([1,-1],repeat=5):
        if prod(e)==1:yield e
def quadratic(V,k,low):
    T=sq(V[0])
    W=(0,)*4
    for v in V[1:]: W=plus(W,sq(v))
    # scale 16 * 144 * 10^9
    s=plus(times(3*16,W),times(-15*4,T))
    q=plus(times(12,ascend(s)),times(-24,s)) if low else times(47,s)
    L=times(10**9,plus(q,times(-144*10,T)))
    for e,coeff in zip(signs(),k,strict=True):
        a=V[0]
        for v,h in zip(V[1:],e,strict=True):a=plus(a,times(h,v))
        H=plus(plus(times(2,sq(a)),times(3,T)),times(-6,W))
        L=plus(L,times(coeff*72,H))
    return L
def chamber(low,sgn):
    T=tuple([(14,0)]+[(0,0)]*5)
    X=[T]
    for n in range(1,6):
        tail=[14]*n+[0]*(5-n)
        tail[-1]*=sgn
        X.append(tuple((u,0) for u in [0]+tail))
    initial=[]
    contacts=set()
    if not low or sgn>0:
        x=7 if sgn>0 else 5
        ray=tuple((u,0) for u in [14]+[x]*4+[sgn*x])
        contacts.add(ray)
        initial.append([ray]+X[1:])
        X[-1]=ray
    if low:
        ray=tuple([(14,0),(0,7)]+[(0,0)]*4)
        contacts.add(ray)
        initial.append([ray]+X[1:])
        X[1]=ray
    initial.append(X)
    return initial,contacts
def cones(side):
    rows={}
    for name,s,i,path,*xs in csv.reader((root/f'{side}.csv').open()):
        z=int(s),int(i),path
        assert name==side and z not in rows
        rows[z]=list(map(int,xs))
    low=side=='low'
    seen=set()
    count=0
    for s in [-1,1]:
        initial,contacts=chamber(low,s)
        for i,B in enumerate(initial):
            paths=[p for (z,j,p),k in rows.items() if z==s and j==i and len(k)==16]
            cover(paths)
            count+=len(paths)
            for p in paths:
                C=B[:]
                for n,h in enumerate(p):
                    key=(s,i,p[:n])
                    seen.add(key)
                    a,b=rows[key]
                    assert 0<=a<b<6
                    C[(a,b)[int(h)]]=vadd(C[a],C[b])
                key=s,i,p
                seen.add(key)
                K=rows[key]
                assert all(0<=t<=10**9 for t in K)
                V=[quadratic(x,K,low) for x in C]
                for j,k in combinations_with_replacement(range(6),2):
                    test=quadratic(vadd(C[j],C[k]),K,low)
                    test=plus(test,times(-1,plus(V[j],V[k])))
                    if j==k and C[j] in contacts:assert reduce_poly(test)==(0,0)
                    else:assert positive(test)
    assert seen==set(rows)
    print(side,'independently replayed',count,'cones')

box()
cones('low')
cones('high')

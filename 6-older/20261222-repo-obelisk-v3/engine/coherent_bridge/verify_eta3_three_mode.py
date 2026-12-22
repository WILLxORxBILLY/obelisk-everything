"""Exact Bernstein certificate for the full-pair three-mode upper bound at eta=3.

Run with Python + SymPy. No floating point, optimizer, solver, or interval tolerances.
"""
from math import comb

import sympy as sp


def bernstein(P, R, Y):
    """Power coefficients to tensor Bernstein on [0,1]^2; one positive common scale."""
    poly = sp.Poly(P, R, Y)
    m, n = poly.degree_list()
    terms = poly.terms()
    table = [[sum(v * sp.Rational(comb(i,k),comb(m,k)) * sp.Rational(comb(j,l),comb(n,l))
                  for (k,l),v in terms if k<=i and l<=j)
              for j in range(n+1)] for i in range(m+1)]
    den = sp.ilcm(1, *(sp.denom(v) for row in table for v in row))
    return [[int(v*den) for v in row] for row in table]


def split_row(row):
    """de Casteljau at 1/2, with both child nets scaled by 2**degree."""
    left, right = [], []
    while row:
        exponent = len(row)-1
        left.append(row[0] << exponent)
        right.append(row[-1] << exponent)
        row = [a+b for a,b in zip(row,row[1:])]
    return left, right[::-1]


def certify(table, depth=0):
    if all(v>0 for row in table for v in row):
        return 1, depth
    if depth >= 120 or any(table[i][j]<=0 for i in (0,-1) for j in (0,-1)):
        raise ValueError('strict positivity not certified')
    transpose = depth%2 == 0
    if transpose:
        table = list(zip(*table))
    nets = [split_row(row) for row in table]
    results=[]
    for child in zip(*nets):
        if transpose:
            child=list(zip(*child))
        results.append(certify(child,depth+1))
    return sum(v for v,_ in results), max(d for _,d in results)


def run():
    Q=sp.Rational('10.001174053854021')
    t=sp.Rational('0.005023387696625173')
    g=sp.Rational('0.953193199091722332')
    R,Y=sp.symbols('R Y'); r=R/2; y=3*Y/2
    a,b,c=1+r,2-r,1-2*r; p=r*(1-r); ell=1-p; f=sp.Rational(9,4)-y*y
    A=1+Q*t*t/4; lm=Q*t/2+g
    O=A*(ell+b*b*y*y)-Q*ell**2-(3*Q*t/2+g)*p-lm*r*b*b*y*y
    N11=a*a*(A-lm*(1-r)); N22=c*c*(A+lm); N12=g*a*b*c*y
    # No occupied direction, both occupied directions, or just the top one.
    checks={'zero':-O, 'trace':-O-f*(N11+N22), 'first_minor':-O-f*N11,
            'det':(O+f*N11)*(O+f*N22)-(f*N12)**2}
    for label,P in checks.items():
        count,depth=certify(bernstein(P,R,Y))
        print(f'{label}: {count} positive leaves, max depth {depth}',flush=True)
    print('Certified upper:',Q)


def witness():
    I=sp.I; vec=sp.Matrix
    v=vec([10**12,29572944994+21268755181*I,-318180025693-948030311356*I])
    b=vec([10**12,31365381642-43701971148*I,320037078924+947405017991*I])
    w=vec([10**12,92352612390,-10**12]); levels=[0,sp.Rational(3,2),3]
    def proj(z):
        return (z*z.H/(z.H*z)[0]).applyfunc(sp.cancel)
    U=proj(v); V=proj((sp.eye(3)-U)*b); T=U-V; P=U+V
    X=sp.Matrix(3,3,lambda j,k:sp.cancel(T[j,k]/(1+I*(levels[j]-levels[k]))))
    tr=lambda M:sp.cancel(sp.trace(M))
    bound=sp.cancel(4*tr(proj(w)*X)**2/(tr(X*X)**2+tr(P*X)**2))
    if not bound>sp.Rational('10.001174053854020'):
        raise ValueError('witness lower bound failed')
    print('Certified lower > 10.001174053854020; rational Rayleigh value:',bound.evalf(23))


if __name__=='__main__':
    witness()
    run()

"""Exact rational three-variable full-pair upper bound. No local neighborhoods removed."""
from fractions import Fraction as F
from itertools import product
from math import comb,lcm
import sympy as sp


def certify(fun, deg):
    # Exact tensor-product interpolation directly into Bernstein coordinates.
    dims=tuple(range(d+1) for d in deg); keys=list(product(*dims)); val={}
    for i,j,k in keys:val[i,j,k]=fun(F(i,deg[0]),F(j,deg[1]),F(k,deg[2]))
    for axis,d in enumerate(deg):
        M=sp.Matrix([[sp.binomial(d,k)*sp.Rational(i,d)**k*(1-sp.Rational(i,d))**(d-k) for k in range(d+1)] for i in range(d+1)]).inv()
        old=val; val={}
        for ix in keys:
            val[ix]=sum(F(M[ix[axis],j])*old[ix[:axis]+(j,)+ix[axis+1:]] for j in range(d+1))
    den=lcm(*(v.denominator for v in val.values())); root={k:int(v*den) for k,v in val.items()}
    def rec(net,depth):
        if min(net.values())>0:return 1,depth
        assert depth<90 and min(net[i] for i in product(*[(0,d) for d in deg]))>0
        axis=depth%3; dx=deg[axis]; nets=[{},{}]
        for ix in keys:
            if ix[axis]:continue
            indices=[ix[:axis]+(j,)+ix[axis+1:] for j in range(dx+1)]; row=[net[i] for i in indices]
            for j in range(dx+1):
                nets[0][indices[j]]=row[0]<<(dx-j);nets[1][indices[dx-j]]=row[-1]<<(dx-j)
                row=[a+b for a,b in zip(row,row[1:])]
        a,b=[rec(n,depth+1) for n in nets];return a[0]+b[0],max(a[1],b[1])
    return rec(root,0)


def polys(K,S,Y):
    k=F('.97555')+F('.02445')*K;s=F('-.02995')+F('.05990')*S;y=F('1.456')+F('.044')*Y
    other=k-1-s; f=F(9,4)-y*y; ell=(1+k*k+s*s+other*other)/2
    Q=F('10.001426');t=F('.0050234');g=F('.95161')-F('.725')*s+F('.107')*other; go=F('.95161')-F('.725')*other+F('.107')*s;r=F('.7173'); A=1+Q*t*t/4;u=Q*t/2
    a=1+k;H=k+a*a*y*y; C=A-u*(k-1)
    O=A*(ell+a*a*y*y)-Q*ell**2-u*(1-k**3+s**3+other**3+(1-k)*a*a*y*y)+(g*s+go*other)*H+C*(F('3.62')*F(9,4)*(s-other)**2-F('2.62')*s*other)
    b=(1-s)**2*(A-u*(1+s)-g*k);c=(k+s)**2*(A-u*(s-k)+g);e=g*(1-s)*a*y*(k+s)
    hh=b+c*r*r-2*e*r; pp=b*r*r+c+2*e*r; ph=(b-c)*r+e*(1-r*r)
    return -hh, hh*((1+r*r)*O+f*pp)-f*ph**2


if __name__=='__main__':
    xx=sp.symbols('K S Y'); expr=polys(*xx)
    for j,e in enumerate(expr):
        deg=sp.Poly(e,*xx).degree_list(); print('degrees',deg,flush=True)
        print('positive leaves and max depth',certify(lambda *x:polys(*x)[j],deg),flush=True)
    print('Certified full-pair F4(3) < 10.001426')

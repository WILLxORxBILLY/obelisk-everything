"""Actual full-pair score: exact Bernstein no-win slabs. Run without -O."""
from fractions import Fraction as F
import sympy as sp
from schur_feasible_tight import certify

regions = [ # gap bounds, then 1-k, then y; closed intervals with exact decimal endpoints
    ('.008','.05990','0','.02445','1.456','1.5'),
    ('.0065','.008','0','.02445','1.456','1.5'),
    ('.0005','.008','0','.02445','1.456','1.480'),
    ('.0005','.0065','.014','.02445','1.480','1.5'),
    ('.0005','.0065','0','.002','1.480','1.5'),
]

def poly(inputs,sign,region):
    X,Z,Y=inputs; gl,gh,bl,bh,yl,yh=map(F,region)
    gap=gl+(gh-gl)*Z;b=bl+(bh-bl)*X;y=yl+(yh-yl)*Y
    k=1-b;s=(-b+sign*gap)/2;o=(-b-sign*gap)/2;f=F(9,4)-y*y
    ell=(1+k*k+s*s+o*o)/2;U=F('10.001174053854020');t=F('.0050234');v=U*t/2;A=1+U*t*t/4
    g=F('.95161')-F('.725')*s+F('.107')*o; go=F('.95161')-F('.725')*o+F('.107')*s
    a=1+k;H=k+a*a*y*y;C=A+v*b
    # Exact determinant identity, then complex Hadamard on B; never |gamma| in place of gamma in feasibility.
    O=A*(ell+a*a*y*y)-U*ell**2-v*(1-k**3+s**3+o**3+b*a*a*y*y)+(g*s+go*o)*H+C*(s*o+F('1.03')**4*f*f/9)
    n=(1-s)**2*(A-v*(1+s)-g*k);m=(k+s)**2*(A-v*(s-k)+g);e=g*a*y*(1-s)*(k+s)
    r=F('.7173'); hh=n+m*r*r-2*e*r; pp=n*r*r+m+2*e*r; ph=(n-m)*r+e*(1-r*r)
    return -hh,hh*((1+r*r)*O+f*pp)-f*ph**2

if __name__=='__main__':
    xyz=sp.symbols('X Z Y')
    for region in regions:
        for sign in (-1,1):
            print(region,sign,[(deg,certify(lambda *v:poly(v,sign,region)[j],deg))
                for j,e in enumerate(poly(xyz,sign,region)) for deg in [sp.Poly(e,*xyz).degree_list()]],flush=True)

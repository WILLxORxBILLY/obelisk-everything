"""Exact near-collision score exclusion and a phase-sensitive full-completion box.

Never divide a box by a gap containing zero. No qualitative neighborhood is removed.
"""
from fractions import Fraction as F
import sympy as sp
from schur_feasible_tight import certify


def strip(B,Z,Y,sign):
    # b=1-k <= sqrt(10)*gap from the undivided weak Schur relation and |g34|<=3/2.
    gap=F('.0005')*Z; b=F('3.163')*gap*B; k=1-b
    s=(-b+sign*gap)/2; o=(-b-sign*gap)/2
    y=F('1.456')+F('.044')*Y; f=F(9,4)-y*y
    ell=(1+k*k+s*s+o*o)/2; Q=F('10.001174053854020');t=F('.0050234');v=Q*t/2;A=1+Q*t*t/4
    g=F('.95161')-F('.725')*s+F('.107')*o; go=F('.95161')-F('.725')*o+F('.107')*s
    a=1+k; H=k+a*a*y*y; C=A+v*b
    # Both exact majorants w<=h²gap² and pq<=w. On this thin strip the first is sharper.
    O=A*(ell+a*a*y*y)-Q*ell**2-v*(1-k**3+s**3+o**3+b*a*a*y*y)+(g*s+go*o)*H+C*F(9,4)*gap**2
    n=(1-s)**2*(A-v*(1+s)-g*k); m=(k+s)**2*(A-v*(s-k)+g); e=g*a*y*(1-s)*(k+s)
    r=F('.7173'); hh=n+m*r*r-2*e*r; pp=n*r*r+m+2*e*r; ph=(n-m)*r+e*(1-r*r)
    return -hh,hh*((1+r*r)*O+f*pp)-f*ph**2


def verify_strip():
    xx=sp.symbols('B Z Y')
    for sign in (1,-1):
        for i,expr in enumerate(strip(*xx,sign)):
            degree=sp.Poly(expr,*xx).degree_list(); print(sign,degree,certify(lambda *x:strip(*x,sign)[i],degree),flush=True)


def complex_box():
    from mpmath import iv
    iv.dps=50
    b=lambda a,c:iv.mpf([a,c]); i=iv.mpc(0,1)
    p=b('-.003605','-.003595'); q=b('-.001766','-.001762'); k=1+p+q
    y=b('1.49430','1.49435'); a=(1+k)*y; H=k+a*a
    def column(x):return iv.mpc(iv.mpf(x)+b('-.00005','.00005'),b('-.00005','.00005'))
    U,V,M,N=map(column,['.062354','.043648','-.086125','-.060287']) # B=[[U,V],[M,N]]
    # Re(b_p† A^-1 b_q) = Re[conj(U)(kV+aN)+conj(M)(aV−N)] / H.
    dot=lambda x,z:x.real*z.real+x.imag*z.imag
    rhs=(dot(U,k*V+a*N)+dot(M,a*V-N))/H
    gap=q-p
    # trace pairing with witness of priority_a_completion.py, multiplied by positive gap.
    # Im G34 *gap = -Re(rhs); gamma has NOT been arbitrarily set to zero.
    strong=24*y+12*U.real/(1-p)-4*V.real/(1-q)+6*M.real/(-k-p)+12*N.real/(-k-q)
    test=gap*(strong-iv.mpf('1.5')*iv.sqrt(965))-7*rhs
    assert test>0 and gap>0
    margin=test/(gap*iv.sqrt(965))
    print('complex box dual margin over 3/2:',margin,flush=True)


if __name__=='__main__':
    complex_box(); verify_strip()

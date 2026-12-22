"""Outward interval certificate for every fourth-level location at the attained triple.

Uses exact symmetry/contact identities (see all-insertions.md), not approximate deflation.
"""
from math import comb
from fractions import Fraction as F
from mpmath import iv
from pathlib import Path
import ast


def base():
    # Explicit signed response in its eigenbasis, as in stationary.py.
    iv.dps=75
    tree=ast.parse(Path(__file__).with_name('stationary.py').read_text())
    centers=next(ast.literal_eval(v.value) for v in tree.body if isinstance(v,ast.Assign) and isinstance(v.targets[0],ast.Name) and v.targets[0].id=='S')
    r,y,t,g,Q=[iv.mpf(v)+iv.mpf(['-1e-38','1e-38']) for v in centers]
    h=iv.mpf('1.5'); I=iv.mpc(0,1); eye=iv.eye(3)
    a,b,c=1+r,2-r,1-2*r; A=1+Q*t*t/4; lm=Q*t/2+g
    n=a*a*(A-lm*(1-r)); zz=c*c*(A+lm); off=g*a*b*c*y
    ratio=2*off/(zz-n+iv.sqrt((zz-n)**2+4*off**2)); z=iv.sqrt((h*h-y*y)/(1+ratio**2)); x=z*ratio
    G=iv.matrix([[0,x,I*y],[x,0,z],[-I*y,z,0]]); D=iv.diag([1,-r,r-1]);
    d=1-r*(1-r)+a*a*x*x+b*b*y*y+c*c*z*z; m=1/iv.sqrt(d); X=D*m; T=(D+(G*D-D*G)*I)*m; P=T*T
    E=[G*(G-eye*h)/(2*h*h),eye-G*G/(h*h),G*(G+eye*h)/(2*h*h)]; en=[-h,0,h]
    return I,m,X,T,P,E,en


def polyn(vals):
    # Lagrange interpolation on integer nodes 0,...,n with exact rational weights.
    n=len(vals)-1; co=[0]*(n+1)
    for i,v in enumerate(vals):
        p=[F(1)]
        for j in range(n+1):
            if j!=i:p=[(a-j*b)/(i-j) for a,b in zip([F(0)]+p,p+[F(0)])]
        for k,a in enumerate(p):co[k]+=v*a.numerator/a.denominator
    return co


def positive(co):
    n=len(co)-1; h=iv.mpf('2.25'); net=[sum(co[k]*h**k*comb(j,k)/comb(n,k) for k in range(j+1)) for j in range(n+1)]
    def rec(row,depth):
        if all(v>0 for v in row):return 1
        assert depth<30
        a,b=[],[]
        while row:
            a.append(row[0]);b.append(row[-1]);row=[(x+y)/2 for x,y in zip(row,row[1:])]
        return rec(a,depth+1)+rec(b[::-1],depth+1)
    return rec(net,0)


def run():
    I,m,X,T,P,E,en=base(); adj=lambda M:M.T.apply(lambda a:iv.mpc(a.real,-a.imag)); tr=lambda M:sum(M[j,j].real for j in range(3))
    phi=lambda M:sum((E[i]*M*E[j]/(1+I*(en[i]-en[j])) for i in range(3) for j in range(3)),iv.zeros(3))
    v=(P+T)[:,0]; w=(P-T)[:,0]; assert (adj(v)*v)[0].real>0 and (adj(w)*w)[0].real>0
    S=tr(X*X); C=tr(P*X); den=S*S+C*C
    dirs=[]
    for u in (v,w,v+w,v+w*I):
        Z=u*adj(u); B0=phi(-(Z*T+T*Z)/2); dirs.append((u,T*u,B0[0,0].real,2*tr(X*B0),tr(P*B0)-tr(Z*X)))
    trace=[];det=[]
    for j in range(7):
        x=iv.sqrt(j); L=iv.mpf(1)
        for a in en:L*=1+(a-x)**2
        K=sum((E[i]/(1+I*(en[i]-x)) for i in range(3)),iv.zeros(3)); vals=[]
        for u,tu,l,s,c in dirs:
            b=K*tu
            vals.append(L*(2*(l+abs(b[0])**2/m)/m-2*(S*(s+2*(adj(b)*b)[0].real)+C*(c+2*(adj(u)*b)[0].real))/den))
        a,b,jr,ji=vals
        trace.append(-a-b);det.append(a*b-((jr-a-b)/2)**2-((ji-a-b)/2)**2)
    print('negative trace Bernstein leaves',positive(polyn(trace[:4])))
    p=polyn(det); f=iv.mpf('2.25'); q=[0]*5; q[-1]=-p[-1]
    for j in range(3,-1,-1):q[j]=f*q[j+1]-p[j+2]
    # Remainders vanish by occupied-level unitary invariance and stationarity; test consistency too.
    assert 0 in p[0] and 0 in p[1]-f*q[0]
    print('det / (x²(9/4−x²)) Bernstein leaves',positive(q))


if __name__=='__main__':run()

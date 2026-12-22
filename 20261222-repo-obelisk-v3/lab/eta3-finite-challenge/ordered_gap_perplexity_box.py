"""Exact closed rational rectangles; run without -O. No checkout writes."""
from pathlib import Path
from runpy import run_path
import sympy as s
from fractions import Fraction as Q
d=run_path(str(Path(__file__).with_name('perplexity_author_witness.py')))
class J:
    def __init__(self,x,y=None):
        self.l,self.r=(x.l,x.r) if isinstance(x,J) else (Q(x),Q(x if y is None else y))
        assert self.l<=self.r
    def __add__(a,b):
        b=J(b);return J(a.l+b.l,a.r+b.r)
    __radd__=__add__
    def __neg__(a):return J(-a.r,-a.l)
    def __sub__(a,b):return a+-J(b)
    def __rsub__(a,b):return -a+b
    def __mul__(a,b):
        b=J(b);v=[x*y for x in (a.l,a.r) for y in (b.l,b.r)];return J(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=J(b);assert b.l*b.r>0;return a*J(1/b.r,1/b.l)
def ball(x,r):return J(x)+J(-Q(r),Q(r))
def scale(x,b):return tuple(i*b for i in x)
def add(x,y):return tuple(i+j for i,j in zip(x,y))
def cm(x,y):return (x[0]*y[0]-x[1]*y[1], x[0]*y[1]+x[1]*y[0])
def cj(x):return x[0],-x[1]
def times_i(x):return -x[1],x[0]
def dot(x,y):return x[0]*y[0]+x[1]*y[1]
def cert(rp,ry,rb,cut,score_cut=None):
    p,q,y=[ball(d[key],r) for key,r in [('p',rp),('q',rp),('y',ry)]];k=1+p+q;a=(1+k)*y;H=k+a*a;gap=q-p
    assert gap.l>Q('.0018') and H.l>0
    u,v,m,n=[tuple(ball(j,rb) for j in e.as_real_imag()) for e in d['B']]
    rhs=scale(add(cm(cj(u),add(scale(v,k),scale(n,a))),cm(cj(m),add(scale(v,a),scale(n,-1)))),J(1)/H)
    D=[J(1),-k,p,q]; E={(0,1):(J(0)+a,J(0)),(0,2):u,(0,3):v,(1,2):m,(1,3):n,(2,3):rhs}; pair=J(0)
    for (i,j),z in E.items():
        g=scale(times_i(z),J(1)/(D[i]-D[j]));t=tuple(Q(x) for x in d['T'][i,j].as_real_imag());pair+=2*dot(g,t)
        if (i,j)==(2,3): assert g[0].r<0 # imaginary component unconstrained in sign
    if rb=='.0000001':
        rows=[[scale(times_i(E[i,h]),J(1)/(D[i]-D[h])) for h in (2,3)] for i in (0,1)]
        f=Q(9,4)-y*y
        t0,t1=[f-sum(dot(c,c) for c in row) for row in rows];off=add(*[cm(c,cj(v)) for c,v in zip(*rows)]);det=t0*t1-dot(off,off)
        assert t0.l>0 and det.l>0 and dot(g,g).r<Q(9,4)
        print('inner box shared budget determinant lower endpoint',float(det.l))
    assert pair.l>0 and pair.l**2>Q(cut)**2*Q(d['nuc2'])
    print('pairing exact lower cut',cut,'approx lower endpoint',float(pair.l)/float(d['nuc2'])**.5)
    # For Schur-compatible candidates the full drive has the specified diagonal D.
    ell=sum(x*x for x in D)/2;tau=ell+sum(dot(z,z) for z in E.values());j=sum(x*x*x for x in D)+sum((D[i]+D[h])*dot(z,z) for (i,h),z in E.items());R=tau/(ell*ell+j*j/(4*tau));
    if score_cut: assert R.l>Q(score_cut);print('score exact lower cut',score_cut,'approx lower endpoint',float(R.l))
    if rp=='0': assert R.l==R.r==Q(d['R']) and pair.l==pair.r==Q(d['num'])
cert('0','0','0','1.51202')
cert('.00003','.0014','.0018','1.5023')
cert('.00000003','.0000007','.000008','1.51199','10.0011963')
cert('.00000001','.0000001','.0000001','1.512019','10.0012087')

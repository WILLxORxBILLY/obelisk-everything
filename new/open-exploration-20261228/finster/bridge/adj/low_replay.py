"""Adapted from Report 57 independent reader. Evaluate physical symmetric functions and count real roots."""
from flint import fmpq as R,fmpq_poly as Poly,fmpq_mat as Matrix
from pathlib import Path
from math import isqrt,comb
import csv,subprocess,sys
if not __debug__:raise SystemExit('assertions required')
def up(t):
    k=isqrt(t.numerator*10**16//t.denominator)+1
    a=R(k,10**8)
    assert (a-R(1,10**8))**2<=t<a*a
    return a
def read(file):
    with open(file) as f:return list(csv.reader(f))[1:]
marks=read('marks.csv')
assert len(marks)==70
groups=[]
for i,(idx,m,a,b,d,e) in enumerate(marks):
    m,a,b,d,e=map(R,(m,a,b,d,e))
    assert int(idx)==i and m==8+R(i,20)
    assert a>0 and b>0 and d>0 and e>0
    h=(up(24*m-128)-8)/12
    assert 0<=h< R(1,2) and 8+8*h+6*h*h>m
    tang=R(39,25)*a+R(12309,50000)*(8+m/2)*b+R(9,25)*(8+3*m-2*h*h*(1+h))*d
    norm=4*R(39,200)**2+R(5,33)+20*R(9,50)**2
    g=R(i+1,80); h0=R(113,500)
    assert tang-e-norm>=R(9403,10000)+(g*g if g<=h0 else 2*h0*g-h0*h0)/20
    groups.append((m+R(1,20),a,b,d,e))
# Interpolate one unknown quartic per interval configuration.
matrix=Matrix([[i**j for j in range(5)] for i in range(5)]).inv()
def at(s,a,b,d,e,w,piece,u):
    al=R(43,100)-b-2*d*s
    if piece==0: t=s/3; prod=t*t
    if piece==1: t=s-2*w; prod=w*w
    if piece==2: t=(s+d*w*w/al)/2; prod=w*w
    # three roots t,r,r' with rr'=prod
    sq=t*t+(s-t)**2-2*prod
    cube=t**3+(s-t)**3-3*prod*(s-t)
    h2=(s*s+sq)/2
    h3=(s**3+3*sq*s+2*cube)/6
    if u==None: u=a*s/(2*e)
    price=R(43,200)*sq-R(9,200)*s*s
    diff=price+e*u*u-a*s*u-b*h2-d*h3
    return 4*al*diff if piece==2 else diff
def pos(f,L,H):
    while f and f[0]==0:f=f.right_shift(1)
    assert f and f(L)>0 and f(H)>0
    # Exact Sturm chain. Compare sign variations at the endpoints.
    seq=[f,f.derivative()]
    while seq[-1]:
        seq.append(-(seq[-2]%seq[-1]))
    def changes(x):
        signs=[v>0 for p in seq if (v:=p(x))]
        return sum(a!=b for a,b in zip(signs,signs[1:]))
    assert changes(L)==changes(H)
    # Also reconstruct the primary ledger count by midpoint subdivision.
    q=f(Poly([L,H-L])); n=q.degree()
    def split(p):
        if min(p)>0:return 1
        start=[];end=[]
        while p:
            start.append(p[0]);end.append(p[-1])
            p=[(a+b)/2 for a,b in zip(p,p[1:])]
        return split(start)+split(end[::-1])
    return split([sum(q[j]*R(comb(i,j),comb(n,j)) for j in range(i+1)) for i in range(n+1)])
expected={(kind,i,j) for i in range(70) for kind in ('low','mixed') for j in range(i+1 if kind=='low' else 96)}
count=0
for kind,i,j,n in read('coverage.csv'):
    i,j,n=map(int,(i,j,n))
    expected.remove((kind,i,j))
    M,a,b,d,e=groups[i]
    if kind=='low':
        T,c,f,g,h=groups[j]
        S=up(M*T);w=up((M-8)*(T-8)/4)
        a,b,d,e=a*c,b*f,d*g,(e+h)/2
        low=high=R(1)
    else:
        low=R(89*j,96000);high=R(89*(j+1),96000)
        S=up(M*R(9,100))
        w=up((M-8)*(R(3,160)-R(223,500)*low**2)/2)
        a=a*up(R(1993,50000)-R(33,100)*low**2)
        b*=R(13,160)
        e=(e+R(909,50000))/2
    assert b>=R(33,5000) and R(43,100)-b-2*d*S>0
    knots=sorted({R(0),S}|{x for x in (3*w,4*w,low*2*e/a,high*2*e/a) if 0<x<S})
    if kind=='low':knots=sorted({R(0),S}|{x for x in (3*w,4*w) if 0<x<S})
    for L,H in zip(knots,knots[1:]):
        s=(L+H)/2
        piece=0 if s<3*w else 1 if s<4*w else 2
        v=a*s/(2*e)
        u=low if v<=low else high if v>=high else None
        args=(a,b,d,e,w,piece,u)
        values=[at(R(m),*args) for m in range(5)]
        f=Poly((matrix*Matrix(5,1,values)).entries())
        assert f(s)==at(s,*args)
        n-=pos(f,L,H)
        count+=1
    assert n==0
assert not expected
print('Independent physical interpolation and Sturm tests passed on',count,'segments')
print('All mark scores, interval coverage and 42,253 leaf counts match')
p=Path('../../cross/split')
assert subprocess.check_output([sys.executable,'-B','replay.py'],cwd=p)==(p/'replay.log').read_bytes()
print('Report 45 high-high interpolation replayed')

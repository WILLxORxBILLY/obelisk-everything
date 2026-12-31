"""Report 57. Rational closed box comparisons at the smaller trace norm."""
from flint import fmpq as Q, fmpq_poly as P
from math import isqrt,comb
import csv,sys
from pathlib import Path
if not __debug__:raise SystemExit('enable checks')
q=lambda n:Q(n,100000)
S=P([0,1])
def up(x):
    t=isqrt(int(x*10**16))+1
    return Q(t,10**8)
def linear(u,xx,yy):
    for i in range(len(xx)-1):
        if xx[i]<=u<=xx[i+1]:
            return (yy[i]+Q((yy[i+1]-yy[i])*(u-xx[i]),xx[i+1]-xx[i]))/100000
    assert False
P0=4*q(19500)**2+Q(10,10000)/q(660)+20*q(18000)**2
def mark(i):
    a=linear(i,[0,20,40,70],[27000,22000,18000,14000])
    b=linear(i,[0,20,40,70],[12900,12200,11200,9900])
    d=linear(i,[0,10,20,40,70],[10130,10030,10000,9620,8990])
    m=8+Q(i,20); r=up(64+24*(m-8))
    h=(r-8)/12
    assert 0<=h<=Q(1,2)
    H=8+3*m-2*(1+h)*h*h
    E=q(156000)*a+q(24618)*(8+m/2)*b+q(36000)*H*d-P0-q(94100)
    e=Q(int(E*10**6),10**6)
    assert E>=e>0
    return a,b,d,e
assert q(24618)**2*q(660)<=Q(4,10000)
def certify(f,l,r):
    # all signs of transformed polynomial on [l,r]
    while not f[0]:
        if not f:raise ValueError()
        f=f.right_shift(1)
    n=f.degree()
    assert f(l)>0 and f(r)>0,(f(l),f(r),l,r)
    g=f(P([l,r-l]))
    if all(sum(g[k]*comb(n-k,i-k) for k in range(i+1))>0 for i in range(n+1)):return 1
    m=(l+r)/2
    return certify(f,l,m)+certify(f,m,r)
def pair(A,B,D,E,w,m,l=None,r=None):
    assert B>=q(660) and 2*m*D+B<q(43000)
    al=q(43000)-B-2*D*S
    c1=(q(17000)-B)*S**2-D*S**3
    g=[c1-al*S**2/3-D*S**3/27,c1-al*(2*w*S-3*w*w)-D*(S-2*w)*w*w,4*al*(c1-al*w*w)-(al*S+D*w*w)**2]
    h=[0,3*w,4*w,m]
    cut=[0,m] if l==None else [0,2*l*E/A,2*r*E/A,m]
    cols=[E-A*S] if l==None else [E*l*l-A*l*S,-A*A*S*S/(4*E),E*r*r-A*r*S]
    n=0
    for i in range(3):
      for j,k in enumerate(cols):
        x,y=max(cut[j],h[i]),min(m,cut[j+1],h[i+1])
        if x<y:
            f=g[i]+(4*al*k if i==2 else k)
            try:n+=certify(f,x,y)
            except:print('cell',i,j,x,y);raise
    return n
marks=[mark(i) for i in range(70)]
res=[]
for i,(a,b,d,e) in enumerate(marks):
 M=8+Q(i+1,20);U=(M-8)/2
 for j,(f,g,h,k) in enumerate(marks[:i+1]):
    m=8+Q(j+1,20);u=(m-8)/2
    try:t=pair(a*f,b*g,d*h,(e+k)/2,up(U*u),up(M*m))
    except:print('low',i,j);raise
    res.append(('low',i,j,t))
 for j in range(24):
    l,r=Q(89*j,24000),Q(89*(j+1),24000)
    W=up(U*(q(1875)-q(44600)*l*l))
    A=a*up(q(3986)-q(33000)*l*l)
    try:t=pair(A,b*q(8125),d,(e+q(1818))/2,W,up(q(9000)*M),l,r)
    except:print('mixed',i,j);raise
    res.append(('mixed',i,j,t))
assert q(8125)**2>q(660)
assert q(44600)*q(1875)<q(838)
assert Q(89,1000)**2*Q(23,2)>q(9000)
assert Q(47,7)**2*4234 <437**2
assert len(res)==4165
def ledger(name,heading,data):
    body=heading+'\n'+''.join(','.join(map(str,r))+'\n' for r in data)
    if '--write' in sys.argv:Path(name).write_text(body)
    assert Path(name).read_text()==body
ledger('marks.csv','index,m_left,a,b,d,e',[(i,8+Q(i,20),*v) for i,v in enumerate(marks)])
ledger('coverage.csv','test,i,j,leaves',res)
print('Checked 70 trace-norm strata and 24 high coefficient intervals')
for tag in ('low','mixed'):
 subset=[v[-1] for v in res if v[0]==tag]
 print(tag,len(subset),'boxes',sum(subset),'positive leaves')
import subprocess
p=Path('../../cross/split')
assert subprocess.check_output([sys.executable,'-B','check.py'],cwd=p)==(p/'check.log').read_bytes()
print('Report 45 high-high ledger and one-point bound replayed')

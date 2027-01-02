"""Rational proof of the common-measure square and cube bound. Optional --write proposes subdivisions."""
from math import sqrt
from itertools import product,combinations_with_replacement as pairs
from flint import fmpq as F
from pathlib import Path
import csv,sys
if not __debug__:raise SystemExit("enable assertions")
write=sys.argv[1:]==['--write']
assert write or not sys.argv[1:]
coeffs=[(0,600,975,75),(70,621,990,77),(110,647,881,179),(140,735,720,235),(170,822,598,271),(190,873,528,290),(200,912,469,297),(220,917,445,320),(240,915,260,316),(270,867,208,338),(300,867,208,360)]

coeffs=[(G,x,y,k+(6 if G in (220,240) else 8)) for G,x,y,k in coeffs]

def parms(c):return tuple(F(a,b) for a,b in zip(c,(100,1000,10000,1000)))
def store(name,header,data):
    out=','.join(header.split())+'\n'+''.join(','.join(map(str,r))+'\n' for r in data)
    file=Path(name+'.csv')
    if write:file.write_text(out)
    assert file.read_text()==out
store('supports','G X Y P',map(parms,coeffs))
# Numerical proposals only. Never used when replaying a committed ledger.
def prop(box,G,x,Y,k):
 g,t,u=box
 a=1+2*t+g+u
 m=t*u+max(0,u-2*t)**2/8
 h=32+12*g+32*t+12*u-4*sqrt(m*(u+2*g))
 b=sqrt(max(1,4*a*a+104*a+164+2*g*g-8*h))
 D=24*(1+a)+14.5*b
 Q=sqrt((u+2*g)/m)
 X=max(0,h*x/sqrt(20*D));y=Y*(5+a)
 C=20*G*g*g/D;E=.4*G*g
 l,m=0,X+y+1e-8
 for _ in range(24):
    w=(l+m)/2
    if (X/(C+w))**2+(y/(E+w))**2>1:l=w
    else:m=w
 v=y/(E+m)
 R=X/(C+m)/sqrt(20*D)
 return Q,b,D,v,R

def propose(box,ab):
    mid=[float((i+j)/2) for i,j in box]
    q,b,d,v,r=prop(mid,*[float((i+j)/2) for i,j in zip(*ab)])
    return tuple(F(int(w*10**10),10**10) for w in [q,b,d,v*.9999999,r*.9999999])
def polar(point,Q,b,D,v,R):
    g,t,u=point
    a=1+2*t+g+u
    m=t*u+max(F(0),u-2*t)**2/8
    h=32+12*g+32*t+12*u-2*(Q*m+(u+2*g)/Q)
    d=24*(1+a)+29*(4*a*a+104*a+164+2*g*g-8*h+b*b)/(4*b)
    r=R*(3-d/D)/2
    return g,t,a,h,r
def gap(box,ab,q):
    Q,b,D,v,R=q
    assert min(Q,b,D)>0 and min(v,R)>=0
    if v*v+20*D*R*R>1:return None
    pol=[polar(pt,*q) for pt in product(*box)]
    if min(w[4] for w in pol)<0:return None
    res=None
    for (g,t,a,h,r),(l,T,A,H,z) in pairs(pol,2):
        h3=r*H+z*h
        loss=100*(g*z+l*r)**2+(g+l)*v*v/5
        cut=F(944,1000)
        for (i,x,y,k),(j,X,Y,K) in pairs(ab,2):
            m=7*i*j/50-x*X-125*y*Y/2+(k+K)*(g+l)/4-(i*K+j*k)/2+(x+X)*h3/2+(y+Y)*v*(a+A+10)/2-(i+j)*loss/2-cut
            if m<F(1,10**6):return None
            if res is None or m<res:res=m
    return res
cert=[]
given={} if write else {(int(v[0]),v[1]):tuple(map(F,v[2:7])) for v in list(csv.reader(open('ledger.csv')))[1:]}
from math import isqrt
def up(f):
    return F(isqrt(int(f*10**12))+1,10**6)
def rec(n,box,ab,path):
    g,t,u=box
    h=g[1]+u[1]+up(u[1]*(u[1]+2*g[1]))
    z=max(F(0),1-up(h/399))**2
    if t[1]<z:
        cert.append((n,path,*([F(0)]*5),F(1)))
        return
    box=[g,[max(t[0],z),t[1]],u]
    if len(path)>61:
        print(n,box,ab,path,flush=True)
        raise ArithmeticError
    assert len(path)<64
    if write or (n,path) in given:
        c=propose(box,ab) if write else given[n,path]
        m=gap(box,ab,c)
        if m is not None:
            cert.append((n,path,*c,m))
            if write and len(cert)%500==0:print(len(cert),n,len(path),flush=True)
            return
        assert write, (n,path)
    g,t,u=box
    i=max(range(4),key=[g[1]-g[0],(t[1]-t[0])*5/2,(u[1]-u[0])*9/20,(ab[1][0]-ab[0][0])*9/10].__getitem__)
    if i==3:
        mid=tuple((a+b)/2 for a,b in zip(*ab))
        rec(n,box,[ab[0],mid],path+'6')
        rec(n,box,[mid,ab[1]],path+'7')
    else:
        a,b=box[i]
        for j,p in enumerate([[a,(a+b)/2],[(a+b)/2,b]]):
            rec(n,[*box[:i],p,*box[i+1:]],ab,path+str(2*i+j))
for i in range(len(coeffs)-1):
    if write:print('start',i,flush=True)
    rec(i,[[F(0),F(b)] for b in [64,1,1024]],list(map(parms,coeffs[i:i+2])),'')
store('ledger','slab path Q b D v R slack',cert)
s=min(cert,key=lambda r:r[-1])
print('PASS',len(cert),'closed boxes and',108*len(cert),'polar inequalities, zero open')
print('minimum certified slack',s[0],s[1],s[-1])
assert s[-1]>F(1,10**6)
print('PASS minimum slack > 1/1000000')

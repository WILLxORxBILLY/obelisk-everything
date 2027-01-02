"""Closed-square directed coefficient proof. Each leaf pays four distinct losses."""
import csv,sys
from flint import arb,ctx
ctx.prec=112
if not __debug__:raise RuntimeError('assertions required')
def q(n):return arb(n)/1000
def block(i,n):
    return (arb(2)+arb(2*i+1,1)/(4*n)).sqrt()
def bounds(r,t):
    u=(r*r-1)*(t*t-1)
    s=u.sqrt()
    l=(s-1)/(r*t)
    c=(1+l)/2
    def amp(z):return (2*(1+z*z)+q(6880)*z).sqrt()
    b=amp(r)*amp(t)
    def terms(r,t):
        floor=q(240)*(q(940)-q(140)*u)-(q(322)/10+q(70)*(r-1)/(r+1))*(t*t-1)
        def F(m):return (1+r*t*m)**2-q(860)*u
        def fee(m):
            return q(240)*(F(m)-q(940))+q(230)*((1+r*t*m)*m*t/r-q(860)*(t*t-1))
        diagonal=q(430)*(1+t)**2-fee(1)
        x=(1+t*l-s/(1+r))/2
        y=q(1720)*(1+r+2*r*t*l)/r-q(720)*s/r
        z=q(430)*(1+t*l)**2-fee(l)
        return floor,diagonal,x,y,z
    f,a,x,y,z=terms(r,t)
    _,_,v,w,_=terms(t,r)
    mix=(q(3440)*(1+r+t+r*t*(2*l-1))-q(1440)*s)*c/2
    D=q(1120)
    err=2*D*x*v-y*v-w*x+mix
    aa=z+D*x*x-y*x
    k=q(310)
    z0=k*q(1720)-q(456)
    fee0=(1-k)*f+k*(z-y*x)+z0*x*x
    cross=2*z0*x*v+k*(mix-y*v-w*x)
    return fee0-abs(cross)/2,f,a-abs((2*(1+r*t)+q(3440)*(r+t))-b)/4,aa-abs(err)/2
def makecells(i=0,j=0,n=1):
    o,f,a,h=bounds(block(i,n),block(j,n))
    if o>q(12) and f>q(17) and a>q(30) and h>q(25):
        yield (i,j,n)
    else:
        if n>=4096: raise RuntimeError((i,j,n,o,f,a,h))
        for k in range(4):
            yield from makecells(2*i+k//2,2*j+k%2,2*n)
rows=list(makecells())
if sys.argv[1:]==['--write']:
    with open('radii.csv','w') as f:csv.writer(f,lineterminator='\n').writerows(rows)
with open('radii.csv') as f:assert rows==[tuple(map(int,v)) for v in csv.reader(f)]
print('Arb 112 bits, closed radius square, cells',len(rows),'max subdivision',max(n for i,j,n in rows))
print('Blend > .012  Floor > .017   self > .030   contact > .025   undecided 0')

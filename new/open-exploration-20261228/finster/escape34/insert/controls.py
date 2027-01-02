"""Sharp three-latitude insertion prices by independent interval evaluation."""
from flint import arb as R,ctx
import sys
from pathlib import Path
assert __debug__
ctx.prec=250
one=R(1);five=R(5)
b=R("2.18630654")
def cost(m,a,y):
    h=(1+(a*y).sqrt()*m)**2-(a-1)*(y-1)
    assert h.is_finite()
    return R(".14")*(a-1)*(y-1)+(h+abs(h))/2
def calc(a,b):
    G=(a-1)*(b-1);B=(a*b).sqrt()
    r=(G.sqrt()-1)/B;z=(1+r)/(1+5*r)
    u=(G.sqrt()+1)/B
    assert r>0 and z<1 and z<u and z<r+2*u and r<1
    w=(one/5-r*z)/((1+z)*(1-r))
    p=(z-w*(1+z))/(r+z);q=1-w-p
    assert min(w,p,q)>0
    lat=[(one,w),(r,p),(-z,q)]
    for k,c in enumerate([one,R(0),one/5,R(0)]):assert (sum(t*x**k for x,t in lat)-c).contains(0)
    X=[(one,j,w) for j in [0]]+[(v,j,t/8) for v,t in lat[1:] for j in range(-4,5) if j]
    def dot(u,v):
        x,j,_=u;y,k,_=v
        return x*y if j==0 or k==0 or abs(j)!=abs(k) else x*y+(1 if j==k else -1)*((1-x*x)*(1-y*y)).sqrt()
    L=sum(u[2]*v[2]*cost(dot(u,v),a,a) for u in X for v in X)
    c=sum(u[2]*cost(u[0],a,b) for u in X)
    assert (c-(R(".14")*G+w*((1+B)**2-G))).contains(0)
    assert (c-(R(".14")*G+B**2*(1+u)/(1+z)**2*((2*z-r)/5-r*z*z))).contains(0)
    assert L>R(".94") and L>c
    return [a,b,r,z,w,p,q,c,L]
def fmt(x):
 assert x.rad()<R("1e-50")
 return x.str(16,radius=False)
rows=[calc(R(x),b) for x in ['2.2','2.25','2.3','2.35','2.4','2.45','2.50','2.55','2.6','2.625','2.635','2.637','2.6377','2.63778','2.6377886926','2.63779','2.638','2.64','2.65','2.7','2.8','2.9','3']]
assert rows[14][7]<R(".939999999999") and rows[15][7]>R(".94")
print('17 actual sites at a',fmt(rows[14][0]),'against b',fmt(b),'cross',fmt(rows[14][7]),'self',fmt(rows[14][8]))
print('All 23 sharp cubic controls and all iid prices passed')
txt='a,b,r,z,w1,wr,wneg,cross,self\n'+''.join(','.join(fmt(x) for x in row)+'\n' for row in rows)
if '--write' in sys.argv:Path("costs.csv").write_text(txt)
assert Path("costs.csv").read_text()==txt

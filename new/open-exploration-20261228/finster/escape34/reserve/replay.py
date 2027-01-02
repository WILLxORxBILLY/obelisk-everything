"""Integer polynomials over Q(sqrt(6)) by an independent FLINT evaluation."""
from flint import fmpq_mpoly_ctx
import csv
from fractions import Fraction as Q
assert __debug__
C=fmpq_mpoly_ctx.get(('u','v','w'))
u,v,w=C.gens()
d=1+v+w
a,b,c,e=[u+2*w+2*d+2*v,u+2*w+2*d-2*v,u+4*w,u]
# power sums and Newton's identities
s,t,k=[sum(z**m for z in (a,b,c,e)) for m in (2,4,6)]
h3=(s**3+3*s*t+2*k)/6
M=s/4
E=(s*s-t)/2
F=215*t/1000-45*s*s/1000-14*a*b*c*e/100
square=F-((s*s+t)/2-10*a*b*c*e)/25
r=(a+b)*(c+3*e)/8
P=h3+10*r**3-30*a*b*c*e*r
loss=((a-e)*(b-c)/4)**2
j=(a+b)*e/2
def pieces(m):
    f=5300*d**2*F-(8400*d**2+5300*m*j)*loss
    g=5300*d**2*P-6*s*f
    q=5300*d**2*square-(8400*d**2+5300*m*j)*loss
    return f,g,q
def rat(v):return Q(str(v))
# beta = (r0+r1 sqrt(6))/R
# 4 -336/(48+29 sqrt(6))
R=6*29**2-48**2
r0=4*R+336*48
r1=-336*29
def pos(a,b):
    if min(a,b)>=0:return True
    if max(a,b)<0:return False
    return a*a>=6*b*b if a>=0 else 6*b*b>=a*a
def coeff(p,q):
    t=p.to_dict();z=q.to_dict()
    return {k:(rat(t.get(k,0)),rat(z.get(k,0))) for k in set(t)|set(z)}
L=pieces(0)
I=pieces(1)
(x,y),(g,h),(l,m)=[(R*p+r0*(q-p),r1*(q-p)) for p,q in zip(L,I)]
assert all(pos(a,b) for p,q in ((x,y),(l,m)) for a,b in coeff(p,q).values())
ok=[k for k,v in coeff(g,h).items() if pos(*v)]
def clip(a):
    t=a.to_dict()
    return C.from_dict({k:v for k,v in t.items() if k in ok})
t,z=clip(g),clip(h)
p=841*E*(x*x+6*y*y)-4*(t*t+6*z*z)
q=2*841*E*x*y-8*t*z
vals=coeff(p,q)
assert all(pos(a,b) for a,b in vals.values())
print('Independent direct radical coefficient signs PASS',len(vals),'positions')
X,Y,Z=pieces(11773056)
ratios=[Z,L[2],X,L[0],Y,L[1]]
X,Y,Z=[(a+9999999*b)/10000000 for a,b in zip(ratios[::2],ratios[1::2])]
Yp=C.from_dict({k:v for k,v in Z.to_dict().items() if v>0})
A=[z.to_dict() for z in (X,Y,Z,Yp,841*E*Y**2-4*Yp**2)]
with open('polars.csv') as f:
    rows=list(csv.reader(f))[1:]
keys=set().union(*(set(a) for a in A))
for row in rows:
    k=tuple(map(int,row[:3]));keys.remove(k)
    assert [rat(a.get(k,0)) for a in A]==list(map(Q,row[3:]))
assert not keys
print('Every ledger value reproduced by power sums')

"""Series from the actual adjacent cosines and the two mass laws."""
import sympy as s
if not __debug__:raise RuntimeError("assertions required")
r=s.Symbol('r')
q=s.Rational
a=lambda h:2/(q(4,5)-h*r)
l=lambda i,j:(s.sqrt((q(6,5)+i*r)*(q(6,5)+j*r))-s.sqrt((q(4,5)-i*r)*(q(4,5)-j*r)))/2
t=5*s.sqrt(5)*r/8
def trunc(f):
    return s.series(f,r,0,3).removeO().expand()
same=lambda i:1-q(4,5)/(1+t*t+2*i*t/s.sqrt(5))
other=(q(1,5)+t*t)/s.sqrt(1+q(6,5)*t**2+t**4)
assert trunc(same(1)-l(1,1))==trunc(same(-1)-l(-1,-1))==q(5,16)*r*r
assert trunc(other-l(1,-1))==q(155,96)*r*r
avg=q(5,2)*(48*q(5,16)+32*q(155,96))/80
assert avg==q(25,12)
edge=q(15,8)*avg
assert edge==q(125,32)
print("Hinge displacements 5/16, 155/96. Scaled mean 25/12. Edge charge",edge)
def price(ds,ws):
    mean=lambda v:(v[0]+v[1])/2
    return trunc(q(7,50)*(q(3,2)+mean([(1+w)*d for w,d in zip(ws,ds)]))**2+
                 mean([(1+w)**2*(q(5,2)+d) for w,d in zip(ws,ds)])/4-q(47,50))
opt=lambda ds:[-q(92,125)*(b-sum(ds)/2) for b in ds]
m=[trunc(a(h)-q(5,2)) for h in (-1,1)]
assert price(m,[q(5,4)*r,-q(5,4)*r])==0
assert price(m,opt(m))==-q(441,640)*r*r
assert edge-q(441,640)==q(2059,640)
print("Mass saving 441/640. Free price 2059/640.")
b=[2*r*r+i*s.sqrt(3)*r for i in (-1,1)]
p=price(b,opt(b))
assert p==q(2027,6250)*r**2
assert p/(3*r**2*q(8,25)**2)==q(2027,1920)
assert q(2027,1920)*q(4,9)==q(2027,4320)
assert q(67,100)*q(2,3)-q(23,25)**2*q(2,5)==q(2027,18750)
assert q(14,10000)-q(2,10000)>11*q(1,10000)
assert 2*q(59,1000)**2-q(1,1000)>q(110,10**6)
print("Boost gain 2027/6250 in squared boost, 2027/1920 in V. Relaxation reserves passed.")

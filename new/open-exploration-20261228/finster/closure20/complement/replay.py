"""Evaluate the independently reduced quadratics and analytic envelope on each row."""
from fractions import Fraction as Q
import csv
assert __debug__
b=Q(118,25)
beta=Q(7,50)
with open('frontier.csv') as f:
 r=csv.reader(f)
 next(r)
 for n,row in enumerate(r,1):
    t,L,R,P,w,l,u,v,o,p=map(Q,row)
    z=1-t
    assert w+3*l==z and u+v+3*o==t and min(w,l,u,v,o)>=0
    A=4*t*t+z*z
    B=8-3*b*b/16
    if 16*t<=3*b*z: low=A
    elif b*t<8*z: low=A-(3*b*z/2-8*t)**2/(4*B)
    elif 2*t<=b*z: low=4*z*z+2*t*t
    else: low=4*z*z+2*t*t-3*(4*t-2*b*z)**2/40
    assert L==beta+low
    lam=(3*t-1)/2
    assert P==1+(1+2*lam**2)/15+4*(1-beta)*(1-lam**2)/5
    assert R==P+min(0,t*(Q(6,5)*z-Q(13,50)*t))
    assert p==Q(3,5)*z*z+Q(4,5)*t
    assert L>=Q(47,50) and (R==Q(47,50))==(t==1)
assert n==206
print(n,'rational rows independently checked')

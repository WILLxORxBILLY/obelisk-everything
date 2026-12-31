"""Certify a two-channel CAN tile on the four-letter product alphabet."""
from fractions import Fraction as Q
from itertools import product

def apply(A,x):return [sum(u*v for u,v in zip(r,x)) for r in A]
def bound(params):
    A,B,W,b=[[[Q(x) for x in row] for row in t] for t in params]
    assert all(len(t)==2 for t in [A,B,W,b])
    assert all(len(row)==d for t,d in zip([A,B,W,b],[2,2,4,1]) for row in t)
    worst=Q(0)
    for u,v in product([-1,1],repeat=2):
        a,c=apply(A,[u,1]);d,e=apply(B,[v,1])
        h=a*e-c*d
        for row,bias in zip(W,b):
            middle=(row[0]-row[1])*h+bias[0]
            width=abs(row[2]*a*e)+abs(row[3]*c*d)
            worst=max(worst,abs(middle-Q(u+2*v,3))+width)
    return worst
def check(params):return bound(params)<=Q(1,12)

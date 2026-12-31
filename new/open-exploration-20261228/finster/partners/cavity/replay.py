"""Constant-correlation formulas, no matrix inversion."""
import csv
from fractions import Fraction as Q
assert __debug__
with open('partners.csv') as h:rows=list(csv.DictReader(h))
for num,row in enumerate(rows):
 j,m,t,T,r,x,b,W,S=map(Q,row.values())
 assert (j,m)==(num//14+1,num%14)
 assert t==15-m
 h=Q(1,16)+j/3840
 theta=h/(1-m*h)
 assert T==Q(47,50)+j/384
 assert r==Q(40,49)*(1-theta)
 assert x==(16*h-1)/(1-theta)
 assert b==1-15*h and W==t*h
 assert S==W*W-(x+b)*((t-1)**2*x+b)
 assert S==t*t*(h**2-(x-h*theta/(1-theta))**2-x*b)
 assert S>=0 and (S>0)==(j!=16)
assert len(rows)==224
for d in (18,19,25):
 for N in range(d,d+20):
    f=Q(1)
    for t in range(N+1,N+101):
        f*=1-Q(1,(t-d)**2)
        assert 1-f==Q(t-N,(N-d+1)*(t-d))
print('224 scalar controls, 6000 finite telescoping factors')

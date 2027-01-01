"""Replay the published programs gate by gate, clearing only written denominators."""
from pathlib import Path
from fractions import Fraction as F
import json,sys
sys.set_int_max_str_digits(60000)
assert __debug__
t=json.loads(Path("reach.json").read_text())
side=[(1,0,0),(0,1,0),(0,0,1),(20,5,-4)]
k=0;flips=0
def gate(u,v):
 global k,flips
 (a,b,c),h=u;(x,y,z),g=v
 d=2*((a+c)*(x+y)-(a+b)*(x+z))
 e=2*((a+b)*(y+z)-(b+c)*(x+y))
 f=2*((b+c)*(x+z)-(a+c)*(y+z))
 den=h*g;ax=d+e+f
 assert ax and d*e+e*f+f*d<=0 and ax*ax-3*(d*e+e*f+f*d)<=den*den
 k+=1;flips+=int(ax<0)
 return ((d,e,f)if ax>0 else(-d,-e,-f)),den
def run(code):
 u,n,g,i=code
 w=[3,0]*u+[1,2,3,1,2,0]*n+[1,0]*g+([i]if i else[])
 v=gate((side[0],1),(side[3],21))
 for j in w:v=gate((side[j],sum(side[j])),v)
 return v
def equal(v,r):
 w,h=v
 for a,b in zip(w,r,strict=True):
  n=F(b);assert a*n.denominator==h*n.numerator
for c,r in t['samples']:equal(run(c),r)
print('Tangent sample gates',k,'reoriented',flips)
k=flips=0
for goal,(a,b),r,err in t['targets']:
 equal(gate(run(a),run(b)),r)
 assert F(err)<F(1,100)**2
print('Joined examples gates',k,'reoriented',flips,'five distances below 1/100')

"""Ordered products on all fifteen actual grades. Exact measurement and two conditional frontiers."""
from fractions import Fraction as Q
from pathlib import Path
from itertools import combinations,product
import csv
assert __debug__
cols=[22,41,73,134,97,146,148,104]
def hit(a,b):
 return sum((b&c).bit_count() for i,c in enumerate(cols) if (a>>i)&1)%2
g=[3,35,4,68]
S=sorted(g+[x^y for x,y in combinations(g,2)])
H=sorted([96]+[x^96 for x in g])
assert S==[3,4,7,32,35,39,64,68,71,103] and H==[36,67,96,99,100]
assert all(hit(x,y) and x^y in S for x,y in combinations(H,2))
assert all(x^y in S for x,y in combinations(S,2) if hit(x,y))
assert all(x^y in H for x,y in product(S,H) if hit(x,y))
assert all(sum(hit(x,y) for y in S)==(6 if x in S else 4) for x in S+H)
def value(p,x,beta):
 def pair(i,j):
    a,b=x[i],x[j]
    return beta*a*b+(1-min(1,a*b) if hit(i,j) else 2+a+b+(i!=j)*(1-2*beta))
 return sum(p[i]*p[j]*pair(i,j) for i,j in product(p,repeat=2))
beta=Q(7,50)
b=5-2*beta
cuts=[3*b/(16+3*b),8/(8+b),b/(2+b)]
assert cuts==[Q(177,377),Q(100,159),Q(59,84)]
with open('frontier.csv','w') as f:
 out=csv.writer(f,lineterminator='\n')
 out.writerow(['h_mass','fixed','uniform','uniform_projection','edge_main','edge_other','center','leaf','outside','uniform_hit'])
 for t in sorted(set([Q(i,200) for i in range(201)]+cuts+[Q(60,73),Q(1,3)])):
    z=1-t
    y=max(0,min(t/2,(8*t-3*b*z/2)/(16-3*b*b/8)))
    w=min(z,z/4+3*b*y/16)
    o=max(0,(t-b*z/2)/5)
    u=(t-3*o)/2 if o else t-y
    v=u if o else y
    p=dict(zip(H,[u,v,o,o,o]))
    p.update({H[0]^a:w if j==0 else (z-w)/3 for j,a in enumerate(H[1:])})
    assert sum(p.values())==1 and min(p.values())>=0
    fixed=value(p,dict.fromkeys(p,Q(1)),beta)
    assert (fixed==Q(47,50))==(t in [Q(1,5),1]) and fixed>=Q(47,50)
    P={i:t/5 if i in H else z/10 for i in S+H}
    proj=value(P,dict.fromkeys(P,0),beta)
    hyb=value(P,{i:int(i in H) for i in P},beta)
    assert hyb-proj==5*(t/5)*(12*z/10-(2-5*beta)*t/5)
    h=sum(P[i]*P[j]*hit(i,j) for i,j in product(P,repeat=2))
    out.writerow([t,fixed,min(proj,hyb),proj,w,(z-w)/3,u,v,o,h])
print('selected closure',S,'complement',H)
print('switches',*cuts,'uniform switch',Q(60,73))
print('iid independent ordered costs on 206 rows')

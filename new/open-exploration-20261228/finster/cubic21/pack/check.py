"""Exact Clifford matrices at both compact reference spectra."""
import csv,itertools,math
from fractions import Fraction as Q
import sympy as s
assert __debug__
I=s.eye(2);X=s.Matrix([[0,1],[1,0]]);Y=s.Matrix([[0,-s.I],[s.I,0]]);Z=s.diag(1,-1)
G=[s.kronecker_product(a,b) for a,b in [(X,I),(Y,I),(Z,X),(Z,Y),(Z,Z)]]
for typ,V,t2 in [('W',[sgn*g for g in G for sgn in (1,-1)],Q(1,3)),
                 ('D',[sum((sgn*g for sgn,g in zip(v,G)),s.zeros(4)) for v in itertools.product([-1,1],repeat=5) if math.prod(v)==1],Q(2,7))]:
 d=int((V[0]**2).applyfunc(s.expand).trace()/4)
 assert all((g*g).applyfunc(s.expand)==d*s.eye(4) for g in V)
 c=[]
 for u,v in itertools.combinations(V,2):
    m=Q(int((u*v).applyfunc(s.expand).trace()),4*d)
    assert (u*v+v*u-2*d*s.Rational(m)*s.eye(4)).applyfunc(s.expand)==s.zeros(4)
    assert 2*(1-t2)*(1-m)>1
    c.append(m)
 print(typ,len(c),'pairs, cosine counts',sorted((str(m),c.count(m)) for m in set(c)))
a=Q(40,49);p=[Q(1,17)]+[Q(16,255)]*15
mat=[[a*(int(i==j)-Q(1,16)) for i in range(16)] for j in range(16)]
c=sum(x*y for x,y in zip(mat[0],p))
val=sum(x*y*v for x,row in zip(p,mat) for y,v in zip(p,row))
sig=mat[0][0]-val
assert (val-c)/sig==Q(1,254)
print('sparse control c I scatter',c,val,sig)
assert Q(3,25)+Q(32,425)+Q(12,10000)<Q(1965,10000)<min(Q(89,100)**2/4,Q(992,1000)**2/5)
assert (5-Q(102,1000))**2<24 and 16+Q(80,11)+Q(102,1000)+15*Q(175,1000)<26
with open('margin.csv','w') as f:
 w=csv.writer(f,lineterminator='\n')
 w.writerow('micro d e b rank_lower'.split())
 for j in range(61):
    d,e=Q(38*j,30000),Q(11*j,30000)
    b=(d+4*e)*(1+2*d)**2
    r=(22*(1-d*d))**2/(22*(1+d*d)**2+462*b*b)
    assert d>=1250*Q(j,10**6) and e**2>=125000*Q(j,10**6)**2
    if j==30:assert r>16;print('rank floor at 30 ppm',r)
    w.writerow([j,d,e,b,r])

"""Direct Pauli products in Q(i,sqrt2), plus Taylor shift of the ledger."""
import csv, itertools
from fractions import Fraction as Q
from math import comb
import sympy as s
if not __debug__:raise SystemExit(2)
def read(p):
 with open(p) as f:return list(csv.reader(f))[1:]
def shift(p,h):return [sum(x*comb(k,i)*h**(k-i) for k,x in enumerate(p) if k>=i) for i in range(24)]
rows=read('nodes.csv')
hs=[Q(r[4]) for r in rows]
assert len(set(hs))==6
for j,row in enumerate(read('hermite.csv')):
 x,*poly=map(Q,row)
 assert x==hs[j]
 for y in hs:
    t=shift(poly,y)
    assert t[:4]==[int(x==y),0,0,0] and sum(map(abs,t))<10**140
X=s.Matrix([[0,1],[1,0]]);Y=s.Matrix([[0,-s.I],[s.I,0]]);Z=s.diag(1,-1)
A=[s.kronecker_product(i,j) for i,j in [(X,X),(X,Y),(X,Z),(Y,s.eye(2)),(Z,s.eye(2))]]
I=s.eye(4)
assert all(a*b+b*a==int(i==j)*2*I for i,a in enumerate(A) for j,b in enumerate(A))
for key in ['W','D']:
 forms=([I+u*s.sqrt(2)*a for a in A for u in [-1,1]] if key=='W' else
 [I+sum((z*a for z,a in zip(v,A)),s.zeros(4))/s.sqrt(2) for v in itertools.product([-1,1],repeat=5) if sum(v)%4==1])
 assert len(forms)==(10 if key=='W' else 16)
 l=s.expand((forms[0]**2).trace()/4)
 menu={s.Rational(r[3]):r for r in rows if r[0]==key}
 for a in forms:
    counts=dict.fromkeys(menu,0);total=0
    for b in forms:
        T=(a*b/l).applyfunc(s.expand)
        x=s.expand(T.trace()/4);counts[x]+=1
        row=menu[x]
        cc=list(map(s.expand,T.berkowitz()[-1][1:]))
        assert cc==list(map(s.Rational,row[5:9]))
        assert x+1/(50*l)==s.Rational(row[4])
        d=cc[-1];L=s.expand((T**2).trace()/4)
        price=(43*L-36*x*x)/50 if a==b else 7*s.sqrt(d)/50
        assert price==s.Rational(row[9])
        total+=price*l*l
    assert all(counts[x]==int(menu[x][2]) for x in menu) and total==s.Rational(47,50)*len(forms)
 print(key,len(forms)**2,'ordered products and all physical row prices passed')
print('Taylor expansions at all six nodes pass.')

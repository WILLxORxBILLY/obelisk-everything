"""Exact rotation, intervals and first live production of the old six phase rays."""
import sys
sys.path.insert(0,str(__import__("pathlib").Path(__file__).resolve().parent))
from fractions import Fraction as F
from pathlib import Path
import json
from bootstrap import N,T,choices,rays,r,scale,K,rot,orient,rules,trial
assert __debug__
boot=json.load(open('boot.json'))
walk=json.load(open('walk.json'))[0]
assert walk['key']=='startup' and walk['gains']==[0]
e=F(1,10**7); err=F(2,1000)+12*e+5*(F(1,1000)+e)
assert err<F(2,100)
assert F(9,10)+2+F(1,1000)+err<3
assert F(1,5)*5-F(1,10)>=F(9,10)
assert 1-2*(F(1,5)+e)-e>F(599,1000)
assert 2*(F(599,1000)-F(2,1000)-e)-F(1,10)>F(109,100)
assert F(9,10)+F(2,1000)+e+F(52,1000)+e<F(96,100)
assert 2*(F(2,1000)+e)+F(2,1000)+12*e+2*e<F(7,1000)
assert F(18,10)-F(4,100)-e>F(7,4) and 4+F(4,100)+e<F(81,20)
assert (84*F(19,100)**2)**4<2**7 and 2**81<(84*F(45,100)**2)**20
assert F(101,100)**100>2
assert F(108,7)*F(19,100)**4*F(100,101)>F(14,100)**2
assert F(108,7)*F(45,100)**4*F(101,100)<F(81,100)**2
def roll(v,i):
 for _ in range(i):v=rot(rot(v))
 return v
P=[rays[c] for c in N]
Q=[roll(tuple(F(x,21)for x in(20,5,-4)),i)for i in range(3)]
B=[K(P[i],Q[i]) for i in range(3)]
assert B[0]==tuple(F(x,21)for x in(18,2,-2))
assert all(B[i]==roll(B[0],i) for i in range(3))
def phi(v):
 return tuple(sum(x*y for x,y in zip(v,col)) for col in zip(*Q))
for i,x in enumerate(P):
 assert sum(Q[i])==r(Q[i])==1
 assert K(x,B[i])==scale(F(8,21),x)
 assert K(B[i],Q[i])==scale(F(8,21),Q[i])
 for j,y in enumerate(P):
  assert sum(a*b for a,b in zip(Q[i],Q[j]))==int(i==j)
  assert K(Q[i],Q[j])==phi(K(x,y))
def hit(x):
 assert 0<sum(x)**2<=r(x)<=1 and 64*r(x)>1 and sum(x)>0
 return x
def first(C):
 X={}
 for i,a in enumerate(N):
  hit(B[i])
  X[a]=hit(orient(C[i],B[i])[0]);X[a.lower()]=hit(orient(X[a],B[i])[0])
 H=[];L=[]
 for i in range(3):
  names=N+T
  V={a:X[names[(j+i)%3+3*(j//3)]] for j,a in enumerate(names)}
  H.append(trial(boot['high'],V));L.append(trial(boot['low'],V))
  assert H[-1]==scale(F(boot['top']),C[i])==scale(2,L[-1])
 ans=[]
 for i in range(3):
  ix=[0,2,1][i]
  j=(i+1)%3
  u=hit(orient(H[i],H[j])[0])
  hh=F(walk['est'][i],1000);uh=F(walk['logs'][ix]['estimate'])
  assert walk['logs'][ix]['edge']==ix
  assert hh<F(9,10)<=hh+uh and uh>=F(2,10)
  x=hit(orient(H[i],u)[0]);l=hit(orient(L[i],u)[0])
  assert x==scale(2,l)
  ans.append((hh+uh,x,l))
 return ans
U=first(P);V=first(Q)
S={};nom={}
for i in range(3):
 a,h,l=U[i];b,v,w=V[i];assert a+b>4
 j=4*i%6
 S[j]=hit(K(l,v));nom[j]=B[i]
 assert F(19,100)**2<r(S[j])<F(45,100)**2
for j in (1,3,5):
 t=S[j]=hit(K(S[(j+1)%6],S[j-1]))
 nom[j]=K(nom[(j+1)%6],nom[j-1])
 assert r(t)==F(108,7)*r(S[(j+1)%6])*r(S[j-1])
 assert F(14,100)**2<r(t)<F(81,100)**2
out=[]
for i in range(6):
 assert S[i]==scale(sum(S[i])/sum(nom[i]),nom[i])
 out.append(dict(phase=i,vector=list(map(str,S[i])),radiusSquared=str(r(S[i])),depth=str(sum(S[i]))))
print('Q rotation, products, interval bounds, measured startup bridge and 6 old directions verified')
Path('bridge.json').write_text(json.dumps(out,separators=(',',':'))+'\n')

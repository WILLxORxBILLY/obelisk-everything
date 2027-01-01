"""Exact finite products of four Reentry directions. Floating point suggestions never admit a word."""
from fractions import Fraction as F
from itertools import combinations,permutations
from math import sqrt,log
from collections import Counter
from pathlib import Path
import json,sys
sys.set_int_max_str_digits(60000)
assert __debug__
P,Y,Z=(1,0,0),(0,1,0),(0,0,1)
Q=(20,5,-4)
V=[P,Y,Z,Q]
W=[1,2,3,1,2,0]
b=F(8,21)
def M(x):return tuple(sum(x)-a for a in x)
def cross(x,y):return tuple(x[i]*y[j]-x[j]*y[i]for i,j in [(1,2),(2,0),(0,1)])
def mul(c,x):return tuple(c*i for i in x)
def K(a,b):return mul(2,cross(M(a),M(b)))
def r2(x):
 a,b,c=x
 return sum(x)**2-3*(a*b+b*c+c*a)
def positive(x):
 assert sum(x)!=0 and r2(x)>=sum(x)**2
 return x if sum(x)>0 else mul(-1,x)
def cart(x):
 a,b,c=map(float,x)
 return a+b+c,a-(b+c)/2,sqrt(3)*(c-b)/2
def word(x):
 for j in W:x=K(V[j],x)
 return x
def check():
 rays=set()
 for u in [(1,0,0),(0,1,1),(0,1,-1)]:rays.update(permutations(u))
 rays={t for t in rays if sum(t)>0 or next(i for i in t if i)>0}
 assert len(rays)==9
 G=lambda x:tuple(sum(x)-2*a for a in x)
 typ=Counter()
 for x,y in combinations(sorted(rays),2):
  z=cross(G(x),G(y))
  if sum(z)**2>2*sum(i*i for i in z):typ['inside']+=1
  else:
   assert any(cross(z,w)==(0,0,0)for w in rays)
   typ['listed']+=1
 assert sum(typ.values())==36
 assert word(P)==mul(512,(4,21,-21))
 assert word((0,1,-1))==mul(512,(-20,-5,5))
 mod=lambda t:tuple(i%19 for i in t)
 orig=mod(K(P,Q));s=orig;rows=[]
 for j in range(6):
  row=[*s[:2]]
  for i in [1,3]:row.append(sum(K(V[i],s))%19)
  for i in W:
   s=mod(K(V[i],s));row.append(sum(s)%19)
  assert all(row[2:]);rows.append(row)
 assert s==orig
 print('Projective triples',dict(typ),'mod 19 checks',sum(len(t)-2 for t in rows))
 return rows
def prep(N):
 # A_n / denominator is the formal output. b^m times it follows a fully legal word.
 x=K(P,Q);den=21;m=0
 for n in range(N):
  assert x[1]==-x[2]
  for v,g,d in [(Y,8,1),(Q,8,21)]:
   w=positive(K(v,x))
   assert positive(K(w,P))==mul(g,x)
  while 25*r2(x)*8**(2*m)>den**2*21**(2*m):m+=1
  yield n,x,den,m
  for i in W:
   x=positive(K(V[i],x))
   if i==3:den*=21
   while r2(x)*8**(2*m)>den**2*21**(2*m):m+=1
def terminal(p,i):
 n,x,den,m=p
 return x if not i else positive(K(V[i],x))
def generate(p,i,want):
 # Pick a legal scale by a log search, then prove it by integer inequalities.
 n,x,den,m=p
 end=terminal(p,i)
 target=log(want)+log(den)-.5*log(r2(end))
 logb=log(float(b));log8=log(8)
 def trial(u):
  g=max(0,round((target-u*logb)/log8))
  return abs(target-u*logb-g*log8),u,g
 for _,u,g in sorted(trial(t)for t in range(m,m+360)):
  num=8**(u+g);denom=21**u*den
  if max(r2(x),r2(end))*num*num<=denom**2:
   return mul(F(num,denom),end),[u,n,g,i]
 raise ValueError
def norm(v):return sqrt(sum(x*x for x in v))
def unit(y):
 d,x,z=y;r=sqrt(x*x+z*z)
 return d/r,x/r,z/r
def solve(T,D):
 def prod(A,B):
  d,x,z=A;e,u,v=B;k=4/sqrt(3)
  h=(z*u-x*v,z*e-d*v,d*u-x*e)
  return mul(k if h[0]>0 else -k,h)
 dirs=[unit(prod(cart(V[i]),T))for i in range(3)]
 def err(i,j):return norm([a-b for a,b in zip(dirs[i],D[i][j])])
 j0,j1=max(combinations(range(3),2),key=lambda ij:norm(prod(dirs[ij[0]],dirs[ij[1]])[1:]))
 goal=norm(T[1:])
 want=sqrt(goal/norm(prod(dirs[j0],dirs[j1])[1:]))
 assert want<1
 def near(i):
  j=min(range(len(bank)),key=lambda n:err(i,n))
  return generate(bank[j],i,want)
 A,c=near(j0);B,e=near(j1)
 X=positive(K(A,B))
 assert r2(X)<=1
 actual=cart(X)
 bound=norm([a-b for a,b in zip(T,actual)])
 print('Target',T,'error %.7f'%bound,'programs',c,e)
 return X,[c,e]
def main():
 mod=check();global bank
 bank=list(prep(512))
 D=[[unit(cart(mul(F(8**p[3],p[2]*21**p[3]),terminal(p,i)))) for p in bank]for i in range(3)]
 samples=[]
 for p in bank[:160]:
  x,c=generate(p,0,.8)
  samples.append([c,[str(a)for a in x]])
 # Five exterior rational targets. Check squared error without evaluating a square root.
 results=[]
 for t in [(5,-1,-1,12),(1,3,-3,12),(-1,5,1,10),(18,2,-2,21),(1,-2,2,5)]:
  goal=mul(F(1,t[-1]),t[:3]);assert sum(goal)>0 and sum(goal)**2<r2(goal)<1
  x,code=solve(cart(goal),D)
  w=tuple(a-y for a,y in zip(x,goal))
  error=sum(w)**2+r2(w)
  assert error<F(1,100)**2
  results.append([t,code,[str(y)for y in x],str(error)])
 out=dict(word=W,residues=mod,samples=samples,targets=results)
 Path('reach.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
if __name__=='__main__':main()

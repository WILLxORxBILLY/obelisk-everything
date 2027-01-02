"""Exact identities, interval tests and direct complex-matrix checks."""
from fractions import Fraction as F
from math import isqrt
import sympy as s
import numpy as np
from pathlib import Path
import json
def algebra():
 h,d,a,z,t,k=s.symbols('h d a z t k',positive=True)
 b=1-a;u=1-(1-k)/d
 m=h-d-1
 # Cancellation after multiplying the spectral objective by 1-az.
 pure=m*z*(1-a*z)/a+(1/d-z)*((h-d)/d-m*z)
 assert s.simplify(pure.diff(z,2))==0
 end=m/(a*(d+1))+h*d*d/((d+1)*(d+b))
 assert s.factor((1-1/h-a*end/h)/b-d/(d+b))==0
 assert s.factor((1-1/h-a*u*u).subs(h,d/(1-k*k))/b-u*u-(d-1)*(1-u)**2/b)==0
 v=(1-k)/d;tau=t**2-(2*d+v/u)*t+d*(d-1)
 diff=(u*u+(d-1)*v*u/t)*(d+t*v/u)-d
 assert s.factor(diff-tau*v*u/t)==0
 print("Symbolic endpoint, slope, cancellation and quadratic identities passed.")
def root(x):
 p=10**40
 return F(isqrt(x.numerator*p*p//x.denominator),p)
def enclose(h,d):
 # All operations below are monotone at the chosen endpoints.
 k=root(F(h-d,h));eps=F(1,10**40)
 bounds=[]
 for K in [k+eps,k]:
  l=(1-K)/d; r=l/(1-l)
  t=d+r/2+root(d+d*r+r*r/4)+(eps if K==k else 0)
  b=t*r
  e=b/(d*(1+(h-2)*b)+b)
  bounds.append(e)
 assert 0<bounds[1]-bounds[0]<F(1,10**34)
 return bounds
def matrices(h,d):
 k=np.sqrt(1-d/h);l=(1-k)/d;u=1-l
 t=d+l/(2*u)+np.sqrt(d+d*l/u+(l/u)**2/4)
 b=l*t/u;a=1-b
 L=d/(d+b)
 e=1/(1+d*(h-2)+d/b)
 assert 0<b<=1+1e-12
 if d==h-1:
  assert abs(e-1/(1+(h-1)**2))<1e-14
  return [d,e,1.,None,None,None,None]
 R=np.ones((d,d))/d;I=np.eye(d)
 U=np.sqrt(1-(d-1)/t)*R+np.sqrt(1+1/t)*(I-R)
 P=np.eye(h)-1/h
 X=np.linalg.solve(a*I+b*U@U.T,U@P[:d])/np.sqrt(d)
 assert np.max(abs(X.sum(axis=1)))<1e-11
 G=U.T@X
 N=(X*X).sum();T=(G*G).sum();A=(G.diagonal()**2).sum()
 assert np.max(abs(np.array([N-u*u,A-L*L,T-u*u-(d-1)*l*l/b**2])))<1e-11
 n=1-A/N;f=(T-A)/N/(h-1);w=1/(1+d*(h-1)*(n-f))
 assert 0<w<1 and abs(n*w-e)<1e-12 and abs(f*w+(1-w)/(d*(h-1))-e)<1e-12
 return [d,e,b,n,f,w,L]
def adversary():
 rng=np.random.default_rng(25)
 count=0
 for h in [4,6,11,33,256]:
  for d in {1,2,h//2,h-2}:
   _,_,b,_,_,_,L=matrices(h,d)
   for m in {1,d,d+1,h}:
    for i in range(12):
     U=rng.normal(size=(d,m))+1j*rng.normal(size=(d,m))
     if i==0:U[:]=U[:,0:1]
     if i==1:U[:,1:]*=1e-8;U[:,1:]+=U[:,0:1]
     U/=np.linalg.norm(U,axis=0)
     K=U.conj().T@np.linalg.solve((1-b)*np.eye(d)+b*U@U.conj().T,U)
     assert np.linalg.eigvalsh(np.diag(K.diagonal())-K/h)[-1]<=L+1e-11
     count+=1
 # The projection estimate fails with m in place of m+1.
 v=np.ones(8)/np.sqrt(8)
 assert np.linalg.eigvalsh(np.outer(v,v)-7*np.diag(v*v))[-1]>.12
 print("Complex comparison matrices",count,"including singular and nearly collinear tests. Rank-one negative control passed.")
def run():
 algebra();adversary()
 rows=[];last=F(1)
 for d in range(1,256):
  lo,hi=enclose(256,d)
  assert hi<last
  last=lo
  z=matrices(256,d)
  assert abs(z[1]-float(lo))<1e-14
  if d in [1,2,4,8,16,32,64,128,254,255]:print(f"{d:3}   {z[1]:.13f}")
  rows.append([d]+[round(float(x),15) if x is not None else None for x in z[1:]])
 assert enclose(256,1)[0]<=F(1,510)<=enclose(256,1)[1]
 assert enclose(256,255)[0]<=F(1,65026)<=enclose(256,255)[1]
 Path("memory.json").write_text(json.dumps(rows,indent=1)+'\n')
 print("Strict descent verified with rational enclosures for all 255 dimensions.")
if __name__=='__main__':run()

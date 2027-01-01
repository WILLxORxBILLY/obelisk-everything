"""Tensor unisolvence at rational equally spaced nodes."""
from fractions import Fraction as Q
import sympy as s
import numpy as np
from itertools import product
from math import comb
import json,sys
assert __debug__
D=10**7;T=10**12
R=np.array(json.load(open("grams.json")),dtype=object)
assert R.shape==(6,6,6)
for r in R:
 A=s.Matrix(r)
 assert A.T==A
 assert min(A[:i,:i].det() for i in range(1,7))>0
print("positive leading minors",36)
def features(x,v):
 t=2*x-1;g=v*(1-x*x)
 return np.array([1,t,t*t,t**3,g,t*g],dtype=object)
def val(x,y,t,v,w):
 m=2*t-1;p=(1-x*x)*(1-y*y);S=p*v*w
 q=1-(x*x+y*y)/2;h=m+x*y
 az=features(x,v);bz=features(y,w)
 H=[Q(1),m]
 for j in range(2,6):H.append((2*j*m*H[-1]-(j-1)*H[-2])/(j+1))
 rhs=Q(94,100)*(x*y)**2+sum((az@r@bz)*l for r,l in zip(R,H))/D+Q(1,125)
 a=Q(14,100)
 V=[0,(h-q)*(3*q-h),(-h-q)*(3*q+h),h*h-2*q*q,(h*h-p)/2]
 return [a*h*h+(1-a)*z-rhs for z in V]+[a*S-rhs,a*h*h+(1-a)*(h*h-S)/3-rhs,h*h-(1-a)*(2*p-S)-rhs]
shape=(5,5,6,2,2)
Z=np.array([val(*(Q(i,n-1)for i,n in zip(inds,shape)))for inds in product(*(range(n)for n in shape))],dtype=object).reshape((*shape,8))
for i,n in enumerate(shape):
 ts=[Q(j,n-1) for j in range(n)]
 V=s.Matrix([[comb(n-1,k)*t**k*(1-t)**(n-k-1) for k in range(n)] for t in ts])
 inv=np.array(V.inv().applyfunc(lambda z:z).tolist(),dtype=object)
 inv=np.vectorize(Q,otypes=[object])(inv)
 z=Z.swapaxes(i,0)
 z[:]=np.dot(inv,z.reshape(n,-1)).reshape(z.shape)
seed=[(T*r).__floor__() for r in np.moveaxis(Z,-1,0).flat]
assert all(abs(x)<2**50 for x in seed)
print("seed coefficients",len(seed),"range",min(seed),max(seed))
open(sys.argv[1],"w").write(" ".join(map(str,seed))+"\n")

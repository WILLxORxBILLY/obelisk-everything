"""Two-block rational certificate. Bernstein signs by subdivision after clearing both denominators."""
from itertools import product
from math import comb,lcm
from fractions import Fraction as Q
import sympy as s
import numpy as np
import csv,sys
if not __debug__:raise SystemExit(2)
i,r,a=s.symbols('i r a')
P=i*(2*a)**2;J=i*(2-2*a)**2
u=4*(1-i)*r;v=4*(1-i)*(1-r)
D=5*P+8*u;E=5*J+8*v
A=(s.Rational(21,40)*(P**2+J**2)+(u**2+v**2)/4-s.Rational(99,100))*D*E +5*P**2*u*E+5*J**2*v*D
B=s.Poly(200*A,i,r,a,domain=s.ZZ)
degree=B.degree_list()
def matrix(k,m):
    return np.array([[int(m*Q(comb(i,j),comb(k,j))) for j in range(k+1)] for i in range(k+1)],dtype=object)
def half(k,left):
    H=np.array([[comb(j,l)*2**(k-j) for l in range(k+1)] for j in range(k+1)],dtype=object)
    return H if left else H[::-1,::-1]
def transform(A,H,ax):
    return np.moveaxis(np.tensordot(H,A,axes=(1,ax)),0,ax)
z=np.zeros(tuple(t+1 for t in degree),dtype=object)
for j,b in B.terms():z[j]=int(b)
for j,k in enumerate(degree):z=transform(z,matrix(k,lcm(*(comb(k,t) for t in range(k+1)))),j)
records=[]
def expand(path,V):
    if V.min()>=0:
        records.append([path,V.min()])
        return
    j=len(path)%3
    assert len(path)<36,path
    for k in [0,1]:expand(path+str(k),transform(V,half(degree[j],k==0),j))
expand('',z)
with open('blocks.csv','w') as out:csv.writer(out,lineterminator='\n').writerows(records)
print('PASS block envelope',degree,len(records),'boxes, depth',max(len(k) for k,m in records),'entries',len(records)*z.size)

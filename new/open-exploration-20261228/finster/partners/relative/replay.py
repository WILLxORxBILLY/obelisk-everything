"""Determinant quotients and a continuous stationary point."""
import csv,math
from fractions import Fraction as Q
assert __debug__
def read(filename):
 with open(filename+'.csv') as f:return list(csv.DictReader(f))
p=read('greedy')
assert len(p)==26
for row in p:
 n,j,r=map(Q,row.values())
 ratio=(Q(8,9) if n==10 else Q(40,49))*(n-j)/(n-j+1)
 assert r==ratio
a=read('allocation')
for i,row in enumerate(a):
 N,b,s=map(Q,row.values())
 assert N==16+i
 M=i+1
 j=math.isqrt(256+16*M)-16
 best=min([1]+[Q(u+16,u*(M-u)) for u in (j,j+1) if 0<u<M])
 assert b==best
 if s==-1: assert b==1
 else: assert b*(s+1)*(M-s-1)==17+s and 0<=s<i
print('Exact pivot quotients',len(p),'allocations',len(a))
print('first strict reduction',next(row for row in a if Q(row['relative'])<1))

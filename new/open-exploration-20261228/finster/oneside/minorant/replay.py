from fractions import Fraction as Q
from math import prod
import csv
if not __debug__:raise SystemExit(2)
def read(name):
 with open(name) as f:return list(csv.reader(f))[1:]
rep=read('repair.csv')
assert len(rep)==64
for n,j,e,s,m,c in rep:
 n=int(n);j=int(j);d={10:8,16:10}[n]
 e,s,m,c=map(Q,(e,s,m,c))
 assert e==Q(j*d,32*n) and s==e/n
 # solve from row sum and the first diagonal equation
 q0=(Q(d,n*n)-s)/(d-e);q1=(Q(1,n)-q0)/(n-1)
 assert q0>=0 and q1>0 and q1*(d-e)==Q(d,n*n)
 assert n*e*q0==m and c==e*e*(n-1)/(n*(d-e))
 assert m+c==s and (m==0)==(j==32)
 for b in range(1,n):
    assert b*(n-b)*q1>=Q(b*(n-b),n*n)+s/(2*(d-e))
    assert d-e>=Q(b*d,n)
ls=read('levels.csv')
for i,row in enumerate(ls):
 n=2**i
 err,gap,step=map(Q,row[1:4])
 degree,rank=map(int,row[4:])
 assert n==int(row[0]) and err*4*n**3==1
 assert n*gap==1-Q(1,4*n) and step==Q(3*n-1,4*n*n*(n+1))
 assert degree==96*n+96 and rank*prod(range(1,18))==prod(range(degree+1,degree+18))
assert len(ls)==65
print('All cut sizes and all proper faces checked independently. Mask counts agree.')

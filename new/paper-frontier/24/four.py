"""Exact independent four-copy charge test and moment controls."""
from collections import Counter
from fractions import Fraction as F
from math import comb
from itertools import combinations
def bit(x,y):return (x&y).bit_count()%2
def q(x):return bit(x>>4,x%16)
def B(x,y):return q(x^y)^q(x)^q(y)
V=range(256)
def pure(v):
 s=sum(x*x for x in v)
 return [F(sum(x*v[i^(a%16)]*(-1)**bit(a>>4,i) for i,x in enumerate(v)),s) for a in V]
def main():
 for n in range(2,9):
  d=2**n
  assert comb(d+3,4)+(d*d-1)*comb(d//2+1,2)==(d+1)*(d+2)//6*d*d
 # A six-point (16,6,2) difference set
 flat=[int(bit(x//4,x%4)) for x in range(16)]
 stab=[1]+[0]*15
 print('flat support',[i for i,t in enumerate(flat) if t])
 for name,VV in [('flat',pure(flat)),('stabilizer',pure(stab)),('interior',pure([1,2,3]+[0]*13)),('mixed',[F(1)]+[F(0)]*255)]:
  assert all(not VV[x] for x in V if q(x))
  if name=='flat':assert all(abs(VV[x])==F(1,3) for x in V if x and not q(x))
  f=sum(a**4 for a in VV)/16
  p=[sum((-1)**B(z,x)*a**4 for x,a in enumerate(VV))/256 for z in V]
  assert min(p)>=0 and sum(p)==1
  g=sum(p[x] for x in V if q(x))
  assert 1-2*g==f and p[0]==f/16
  if name=='flat':assert g==F(5,12)
  if name=='stabilizer':assert g==0
  if name=='mixed':assert p[0]<F(1,96)
  print(name,'f',f,'charge',g,'p0',p[0])
 # Six-fold symmetric invariants. Only three even multiplicity types,
 # Hadamard invariance links their monomial entries.
 # 000000 averaged over flips. H^6 has denominator 8.
 # 000022 disjoint pairs 0->1, 2->3 give 4 m42 + 12 m222.
 assert 8*15==2*15+30*3 and 8*3==4*3+12
if __name__=='__main__':main()

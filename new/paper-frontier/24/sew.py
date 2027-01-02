"""Marked three-slot towers. U(1) phases tested exactly in units of 1/30."""
from itertools import product,combinations,permutations
from math import comb
import json,random
from pathlib import Path
assert __debug__
def dim(n):return sum(comb(n,i) for i in (1,2,3))
def spanrank(W):
 d={}
 for w in W:
  while w:
   i=w.bit_length()
   if i not in d:d[i]=w;break
   w^=d[i]
 return len(d)
def terms(n):
 return [(t[0],t[1] if len(t)>1 else t[0],t[-1]) for k in [1,2,3] for t in combinations(range(n),k)]
def bits(a,b,c,T):
 return sum(1<<k for k,(i,j,l) in enumerate(T) if (a>>i)&(b>>j)&(c>>l)&1)
def row(a,T):return bits(a,a,a,T)
def cross(x,y,z,T):
 w=0
 for a,b,c in permutations([x,y,z]):w^=bits(a,b,c,T)
 return w
def tests(S,n):
 T=terms(n)
 return [row(a^b,T) for a,b in combinations(S,2)]+[cross(a,b,c,T) for a,b,c in combinations(S,3)]
def calc(S,n):
 d=spanrank(a^S[0] for a in S);l=spanrank(S);k=d+comb(d,2)+comb(l,3)
 assert spanrank(tests(S,n))==k
 return k
def loop(a,b):
 # start aaa
 return [(0,b,b),(1,a,b),(0,a,b),(1,a,a)]
def left(x,y,z):return [(0,y,x),(1,z,x),(0,z,y)]
def right(x,y,z):return [(1,z,y),(0,z,x),(1,y,x)]
def route(start,walk):
 p=list(start);ph={};occ=[]
 for i,a,b in walk:
  x,y=p[i:i+2]
  assert x^y==a^b
  if i:occ.append(tuple(p))
  p[i:i+2]=[a,b]
  if i:occ.append(tuple(p))
  if (x,y)!=(a,b):
   k=tuple(sorted([(x,y),(a,b)]))
   ph[k]=ph.get(k,0)+(1 if (x,y)<(a,b) else -1)
 return tuple(p),ph,occ
def observe(A,B,sign,T):
 _,d,X=A;_,e,Y=B
 assert all(d.get(k,0)+sign*e.get(k,0)==0 for k in d.keys()|e.keys())
 w=0
 for x in X+Y:w^=bits(*x,T)
 return w
def score(S,n):
 T=terms(n);out=[]
 for x,y in combinations(S,2):
  A=route((x,)*3,loop(x,y));B=route((y,)*3,loop(y,x))
  assert A[0]==(x,)*3 and B[0]==(y,)*3
  v=observe(A,B,1,T)
  assert v==row(x^y,T)
  out.append(v)
 for x,y,z in combinations(S,3):
  A=route((x,y,z),left(x,y,z));B=route((x,y,z),right(x,y,z))
  assert A[0]==B[0]==(z,y,x)
  v=observe(A,B,-1,T)
  assert v==cross(x,y,z,T)
  out.append(v)
 assert out==tests(S,n)
 return out
def gauge():
 # coboundary of arbitrary binary 2-cochain with values in Z/30
 rng=random.Random(2401);n=4;V=range(16);T=terms(n)
 for _ in range(5):
  g={(a,b):rng.randrange(30) if a*b else 0 for a in V for b in V}
  f=rng.randrange(1<<len(T))
  def w(a,b,c):return (15*(bits(a,b,c,T)&f).bit_count()+g[b,c]-g[a^b,c]+g[a,b^c]-g[a,b])%30
  def run(A):
   return sum(w(*x)*(-1)**i for i,x in enumerate(A[2]))%30
  for x,y in combinations(V,2):
   assert (run(route((x,)*3,loop(x,y)))+run(route((y,)*3,loop(y,x))))%30==15*((row(x^y,T)&f).bit_count()%2)
  for x,y,z in combinations(V,3):
   assert (run(route((x,y,z),left(x,y,z)))-run(route((x,y,z),right(x,y,z))))%30==15*((cross(x,y,z,T)&f).bit_count()%2)
 print('5 coboundaries, 600 pair loops and 2800 triple ratios')
def main():
 # All 3-bit stocks, including thin affine translates
 for m in range(1,256):
  S=[a for a in range(8) if m>>a&1]
  assert spanrank(score(S,3))==calc(S,3)
 gauge()
 for n in range(2,14):
  S=[1<<i for i in range(n)]
  A=score(S,n);B=score(S+[3],n)
  k=comb(n+1,2)
  assert spanrank(A)==dim(n)-n
  assert spanrank(B[:k]+[cross(x,y,z,terms(n)) for x,y,z in combinations(S,3)])==dim(n)
  print('rank',n,spanrank(A),spanrank(B),'loss',dim(n)-spanrank(A))
  if n==8:
   # Complete binary chart via an actual inverse
   R=B[:k]+[cross(x,y,z,terms(n)) for x,y,z in combinations(S,3)]
   C=[[v,1<<i] for i,v in enumerate(R)]
   for i in range(92):
    j=next(j for j in range(i,92) if C[j][0]>>i&1)
    C[j],C[i]=C[i],C[j]
    for j in range(92):
     if j!=i and C[j][0]>>i&1:C[j]=[a^b for a,b in zip(C[j],C[i])]
   assert [x for x,y in C]==[1<<i for i in range(92)]
   inv=[y for x,y in C]
   for j in range(92):
    x=sum(((v>>j)&1)<<i for i,v in enumerate(R))
    assert sum(((v&x).bit_count()%2)<<i for i,v in enumerate(inv))==1<<j
   Path('tower.json').write_text(json.dumps(dict(read=[hex(v) for v in R],inv=[hex(v) for v in inv],sites=S+[3],terms=terms(n)),indent=1)+'\n')
   print('inverse XOR weight',sum(v.bit_count() for v in inv),'worst row',max(v.bit_count() for v in inv))
 print('255 exhaustive binary three-space stocks')
if __name__=='__main__':main()

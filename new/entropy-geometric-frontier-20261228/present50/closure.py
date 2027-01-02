"""Integer proof for the cap-only reset. Python 3.12+, no dependencies."""
from itertools import product
from functools import cache
from fractions import Fraction as F
from collections import Counter
from pathlib import Path
import json
assert __debug__
N='ABC';T='abc'
def choices(i):
 if i in N:
  x,y=[c for c in T if c!=i.lower()]
  return ((i,x),(i,y),(x,y))
 return [tuple(j for j in N if j.lower()!=i)]
@cache
def terms(n,i):
 # A,B,C null, a,b,c tangent opposite A,B,C.
 if n==1:return [(i,0,i)] if i in N else []
 D=[]
 for j,k in choices(i):
  for d in range(1,n):
   for u,a,U in terms(d,j):
    for v,b,V in terms(n-d,k):
     D.append((''.join(sorted(u+v)),a+b+int(j in T and k in T),(U,V)))
 return D
def trees(g):
 # Each leaf is high unless a lowercase letter (low). Postfix * calls ordered positive K.
 for u,r,v in terms(7,'A'):
  if u!='AAABBCC'or g!=r:continue
  for mask in range(128):
   pos=iter(range(7));rows=[]
   def rec(t):
    if type(t)==str:
     low=mask>>next(pos)&1
     return t,tuple(int(t==s) for s in N),-2*low,t.lower() if low else t
    a,A,p,i=rec(t[0]);b,B,q,j=rec(t[1])
    h,=[x for x in N+T if (a,b) in choices(x)]
    H=tuple(x+y for x,y in zip(A,B));z=p+q+int(a in T and b in T)
    rows.append((*H,z,int(h in T)))
    return h,H,z,i+j+'*'
   h,H,z,c=rec(v)
   assert h=='A' and H==(3,2,2) and z==g-2*mask.bit_count()
   yield mask.bit_count(),c,tuple(rows[:-1])
@cache
def menu(n,g):
 return [(s,r)for m,s,r in trees(g)if m==n]
# Quantize estimates to nearest 1/1000 and clip. Every true H differs by ≤.002.
def bounds(m,M,rows):
 for a,b,c,w,j in rows:
  lo=a*m[0]+b*m[1]+c*m[2]+w*1000
  hi=a*M[0]+b*M[1]+c*M[2]+w*1000
  if lo-16<=-3000-1000*j or hi+16>3000-1000*j:return False
 return True
def boxes(m=(-100,-100,-100),M=(1970,1970,1970),depth=0):
 # Integer estimate cells include endpoints. Any relevant n must work.
 u=3*m[0]+2*m[1]+2*m[2]+2000
 v=3*M[0]+2*M[1]+2*M[2]+2000
 good=[]
 for n in range(8):
  if u>1940+2000*n or v<=-60+2000*n:continue
  def key(s):return tuple(s.count(q)for q in T)
  lo={key(s):s for s,rows in menu(n,0)if bounds(m,M,rows)}
  scripts=next(((s,lo[key(s)]) for s,rows in menu(n,2) if key(s) in lo and bounds(m,M,rows)),None)
  if scripts is None:
   i=max(range(3),key=lambda i:M[i]-m[i]);assert M[i]>m[i],(m,M,n,scripts)
   mid=(M[i]+m[i])//2
   y=list(M);y[i]=mid;x=list(m);x[i]=mid+1
   yield from boxes(m,tuple(y),depth+1)
   yield from boxes(tuple(x),M,depth+1)
   return
  good.append((n,*scripts))
 assert good
 yield m,M,depth,good
def main():
 print('High and low shapes',*[len(menu(0,g))for g in (2,0)])
 part=list(boxes())
 print('Boxes',len(part),'depth',max(d for m,M,d,g in part),'choices',sum(len(g)for m,M,d,g in part))
 print('Distinct tree pairs',len(set(z for m,M,d,g in part for z in g)))
 Path('boxes.json').write_text(json.dumps(part,separators=(',',':'))+'\n')
if __name__=='__main__':main()

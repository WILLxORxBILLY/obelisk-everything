from functools import cache
from math import comb
from itertools import product
col=[sum(1<<x for x in range(16) if (x&a).bit_count()&1) for a in range(16)]
def count(s,n):
 a,b,c=s
 return (1+n+comb(n,2))*a.bit_count()+(1+n)*b.bit_count()+c.bit_count()
def step(s,m):
 a,b,c=s
 return a&~m,(b&~m)|(a&m),(c&~m)|(b&m)
def opts(s,d):
 L=[]
 for i in range(1,16):
  m=col[i];x=step(s,m);y=step(s,~m)
  v=max(count(x,d-1),count(y,d-1))
  if v<=1<<(d-1):L.append((v,i,x,y))
 return sorted(L)
@cache
def find(s,d):
 if sum(v.bit_count() for v in s)<=1:return -1
 if d==0 or count(s,d)>1<<d:return 0
 for _,i,a,b in opts(s,d):
  if find(a,d-1) and find(b,d-1):return i
 return 0

"""Eight grade bank reproduced from 81ff6da8. No stored orbit input."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import csv,json,sys
assert __debug__
S=(24,72,88,96,132,144,152,205,219,242)
T=(20,40,56,75,93,96,98,120,144,248)
R=[22,41,73,134,97,146,148,104]
E=[1<<i for i in range(8)]
P=[4,1,2,32]
def par(x):return x.bit_count()%2
def read(x,p=P):return sum(par(x&a)<<j for j,a in enumerate(p))
def wt(a,t=S):return sum(par(x&a)for x in t)
def hist(arr):return dict(sorted(Counter(arr).items()))
V=range(256)
beta=list(map(lambda a:read(a,R),V))
def move(t,a):return tuple(sorted(x^(beta[a]if par(x&a)else 0)for x in t))
def span(p):
 s=[0]
 for x in p:s+=[x^y for y in s]
 return s
def perp(w):return [i for i in V if all(not par(beta[a]&i)for a in w)]
def basis(w):
 p=[]
 for a in w:
    if a not in span(p):p.append(a)
 return p
def charts():
 q=[S];seen={S}
 for t in q:
    for a in E:
        u=move(t,a)
        if u not in seen:q.append(u);seen.add(u)
 assert len(q)==12096
 return q
def sig(t,v=P):return tuple(sorted(read(x,v)for x in t))
def bits(w):return sum({1<<x for x in w})
def dump(name,v):Path('evidence/'+name+'.json').write_text(json.dumps(v,sort_keys=True,indent=1)+'\n')
def cheap(i):
 a,b,c,d,e=[i>>j&1 for j in range(5)]
 return ((a&b)^a^e)&((c&(b^d))^b^c^d^e)^b^e
def strong(i):
 a,b,c,d,e=[i>>j&1 for j in range(5)]
 g=a&(b^d);h=c&d
 q=b^c^g^h;u=a^b^d^g;v=c^d^h
 w=u^v^(u&v)
 return q^((e^b)&(q^w))
def rref(n,k):
 for p in combinations(range(n),k):
  allvars=[(j,i)for j,u in enumerate(p)for i in range(u+1,n)if i not in p]
  for x in range(1<<len(allvars)):
   q=[1<<i for i in p]
   while x:
    j,i=allvars[(x&-x).bit_length()-1];q[j]|=1<<i;x&=x-1
   yield q
p=P+[8]
A=[a for a in V if wt(a)%4==2]
def proj(x):return read(x,p)
def tx(x,a):return x^beta[a] if par(x&a) else x
def roll(t,a):return tuple(tx(x,a) for x in t)
def letter(w,a):return w^a if par(beta[w]&a)else w
def plus(L):
 u=0
 for x in L:u^=x
 return u
start=(26,102,106,126,158,164,180,201,223,240)
g4=[(30,19),(27,21),(25,22),(28,23)]
g2=[(31,17),(26,18)]
def baseline(g):return [par(beta[span(p)[u]]&span(p)[v])for u,v in g]
def flag(g,r,s):return [par(u&r)*par(v&s)^par(v&r)*par(u&s) for u,v in g]
def product(g,L):return [sum(par(x&u)*par(x&v)for x in L)%2 for u,v in g]

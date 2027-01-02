"""Finite stages of two extensions on a countable space. Start with the same native hidden tree."""
from fork import *
from itertools import chain,product
def dual(x):
 low=R[x&255];t=x>>8;i=8
 while t:
  low|=((t&1)<<1|(t&2)>>1)<<i
  i+=2;t>>=2
 return low
def hit(x,y):return (dual(x)&y).bit_count()%2
def solve(constraints):
 stack={}
 for a,b in constraints:
  v=dual(a)
  while v:
   k=v.bit_length()-1
   if k not in stack:
    stack[k]=(v,b)
    break
   u,e=stack[k];v^=u;b^=e
  else:assert b==0
 z=0
 for k,(v,b) in sorted(stack.items()):z|=((v&z).bit_count()%2^b)<<k
 return z
def reach(p,x):return set(cone(p,x))
class Partial:
 def __init__(self):
  self.p={int(t):v for t,v in json.loads((data/'fork.json').read_text())['Hidden']['parents'].items()}
  self.tip=3;self.labels=used(self.p);self.bound=8;self.guards={}
 def fresh(self,eq):
  assert all(a.bit_length()<=self.bound for a,b in eq)
  v=solve(eq)|(1<<self.bound);self.bound+=2
  assert all(hit(a,v)==b for a,b in eq)
  return v
 def place(self,t,a,b):
  assert t==a^b and t not in self.p and hit(a,b)
  self.p[t]=[a,b];self.labels.update([a,b,t])
 def insert(self,x):
  self.bound=max(self.bound,x.bit_length()+x.bit_length()%2)
  if x in self.labels:return
  t=self.tip;v=self.fresh([(x,1),(t,1^hit(t,x))])
  s=x^v
  self.place(s,x,v);self.place(t^s,t,s);self.tip=t^s
 def grow(self):
  a=self.tip;u=self.fresh([(a,1)])
  self.place(a^u,a,u);self.tip=a^u
 def protect(self):
  for z,a,b in edges(self.p):
   if a not in self.guards:
    self.guards[a]=self.fresh([(v,0)for v in cone(self.p,a)]+[(z,1)])
 def check(self,private):
  p=self.p
  assert set(cone(p,self.tip))==self.labels and len(self.labels)==2*len(p)+1
  assert len(set(chain.from_iterable(p.values())))==2*len(p)
  assert all(hit(a,b) and t==a^b for t,(a,b)in p.items())
  if private:
   for z,a,b in edges(p):
    d=self.guards[a]
    assert hit(z,d) and not any(hit(u,d) for u in cone(p,a))
 def private(self,n):
  self.protect()
  for x in range(1,n+1):
   self.insert(x);self.protect()
   if x not in self.p:
    constraints=[(w,0) for a,w in self.guards.items()if x in reach(self.p,a)]
    u=self.fresh(constraints+[(x,1)])
    self.place(x,u,u^x)
   self.grow();self.protect();self.check(True)
 def enrich(self,y,x):
  # Put a hot witness for x strictly below y, by splitting one open leaf.
  t=next(u for u in cone(self.p,y) if u not in self.p and u!=x)
  a=self.fresh([(t,1)]);b=t^a
  u=self.fresh([(a,1),(b,1^hit(x,b)),(x,1)])
  w=x^u
  self.place(t,a,b);self.place(a,u,u^a);self.place(b,w,w^b)
  assert u^w==x and hit(u,w)
  return u,w
 def rich(self,n):
  for i in range(1,n+1):
   self.insert(i)
   if i not in self.p:
    u=self.fresh([(i,1)]);self.place(i,u,i^u)
   self.grow()
  for y,x in product(range(1,n+1),repeat=2):
   u,w=self.enrich(y,x);L=reach(self.p,y)-{y}
   assert u in L and w in L
  self.check(False)
def main():
 for mode,n in [('private',24),('rich',6)]:
  t=Partial();getattr(t,mode)(n)
  assert all(x in t.p and x!=t.tip for x in range(1,n+1))
  print(mode,'requests',n,'acts',len(t.labels),'products',len(t.p),'guards',len(t.guards),'ambient prefix',t.bound)
  save(mode,dict(n=n,bound=t.bound,tip=hex(t.tip),arrows=[[hex(x),hex(y),hex(z)]for z,(x,y)in t.p.items()],
                 guards={hex(k):hex(v)for k,v in t.guards.items()}))
if __name__=='__main__':
 main()

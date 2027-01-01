"""Infinite-line event scheduler with finite support. The gate itself sees only current decoded symbols."""
from phase import *
from fractions import Fraction as F
from random import Random
def dist(v):
 side,i=v
 return abs(i)+((abs(i)^side)&1)
def initial(v):
 # B0 contains the input for the first copy. All other payloads start blank.
 return int(v==(1,0))+2*((dist(v)//2)%2)
def row(v):
 a,i=v;return [(1-a,i+j) for j in (-1,0,1)]
def parent(v):
 return min(row(v),key=lambda w:(dist(w),w))
def gate(v):
 if dist(v)<2:return None
 return parent(parent(v))
def update(v,get):
 p=get(v)>>1
 l=[get(w) for w in row(v)]
 if any((x>>1)!=(p^v[0]) for x in l):return None
 u=gate(v)
 if u!=None and get(u)>>1==p:return None
 return rule(*(x&1 for x in l)) if v[0] else l[1]&1
def ball(r):
 return [(a,j) for j in range(-r,r+1) for a in range(2) if dist((a,j))<=r]
def reference(k):
 data={0:1};R=[data]
 for t in range(k):
  data={i:rule(*(data.get(i+j,0) for j in (-1,0,1))) for i in range(-t-1,t+2)}
  R.append(data)
 return R
def simulate(K,mode,seed,detail=False):
 rng=Random(seed);data={};ages=Counter();events=[];ref=reference(K+2)
 def receive(v):
  if v not in data:
   x=S[initial(v)][rng.randrange(2)]
   data[v]=x^(1<<rng.randrange(8))
  return data[v]
 def get(v):return decode[receive(v)]
 root=(0,0);cost=F(0);done=0;peaks=[];front={root}
 while ages[root]<K:
  assert front
  if mode=='latest':v=max(front,key=lambda v:(dist(v),v))
  elif mode=='early':v=min(front,key=lambda v:(dist(v),v))
  else:v=rng.choice(sorted(front))
  bit=update(v,get);assert bit!=None
  t=dist(v)+2*ages[v]
  assert t%2==v[0] and (get(v)>>1)==t//2%2
  assert bit==ref[(t+1)//2].get(v[1],0)
  if v==root:
   k=ages[v];w=4*k*k;last=6-F(8*k+6,4**k)
   assert done<=w and cost<=last
   assert done>=2*k*k+2*k and cost+F(1,4**k)>=6-F(8,2**k)+F(3,4**k)
   if mode=="early":assert done==2*k*k+2*k and cost==6-F(8,2**k)+F(2,4**k)
   if mode=='latest':assert done==w and cost==last
   peaks.append([done+1,bit])
  z=receive(v)
  y=nextGrade(z,bit,rng.randrange(2))
  assert y!=z
  bad=rng.randrange(8);r=y^(1<<bad)
  assert decode[r]==((decode[z]^2)&2)|bit
  if detail:events.append([*v,t,z,z^y,y,bad,r,bit,len(front)])
  cost+=F(1,1<<t);done+=1
  ages[v]+=1;data[v]=r
  # Update only the potentially changed eligibility set. This bookkeeping selects legal orders.
  # It is not read by the local rule.
  affected={v,*row(v)}
  affected.update(w for u in row(v) for w in row(u) if gate(w)==v)
  for w in affected:
   if update(w,get)!=None:front.add(w)
   else:front.discard(w)
  if done<=100 and seed==0:
   assert front=={w for w in ball(2*ages[root]+3) if update(w,get)!=None}
 return dict(count=done,root=peaks,events=events)
def run():
 K=24
 trials=[simulate(K,m,i) for m in ['early','latest','random'] for i in range(8)]
 assert len({tuple(x[1] for x in q['root']) for q in trials})==1
 # Finite height slices of the idealized cost. Critical radius and tail are proved separately.
 assert all(len([u for u in ball(h) if u[0]==h%2])==2*h+1 for h in range(72))
 assert all(sum(F(2*h+1,2**h) for h in range(2*k))==6-F(8*k+6,4**k) for k in range(48))
 saves={m:simulate(12,m,4,True) for m in ('early','random','latest')}
 save('tape.json',dict(orders=saves,total=sum(t['count'] for t in trials),rounds=K,
   counts=[t['count'] for t in trials],expected=reference(27)))
 print('one flipped coordinate on every write',len(trials),'histories',sum(t['count'] for t in trials),'acts',trials[8]['root'][-1])
if __name__=='__main__':run()

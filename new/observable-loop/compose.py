"""Real contact words drive the two-gain replay. All radius comparisons use integer ratios."""
from gate import *
from scale import B as b,G as g
from fractions import Fraction as F
from random import Random
sys.path.insert(0,'../observable-act/regeneration')
from seed import C7,D7,parity,decide
from clock import read
paths={(y,z):p for y,z,p in json.load(open('data/gate.json'))['paths']}
def turn(x,y):return y^(B(x,y)*x)
def integrate(K,order,seed,spaced):
 rng=Random(seed);front={0};store={};u=Counter();r=F(16,21);Tlive=T[0];hist=[];events=0;corrections=0;m=0
 def fault(x,k):
  for j in rng.sample(range(8),k):x^=1<<j
  return x
 def get(i):
  if i not in store:store[i]=fault(rng.choice(C7[int(i==0)]),1)
  return D7[store[i]]
 def local(i):return decide([get(i+j) for j in range(-2,3)])
 def recover(x,c):
  nonlocal corrections
  z=fault(x,2);y,=[v for v in c if (z^v).bit_count()<=2]
  for a in paths[y,z]:z=turn(a,z);corrections+=1
  assert z==x
  return z
 while u[0]<K:
  v=rng.choice(sorted(front)) if order=='mix' else (max if order=='late' else min)(front,key=lambda i:(abs(i),i))
  t=local(v);assert t!=None;events+=1
  if v==1:r/=4
  if v==0:
   k=u[0];assert u[1]==max(0,k-1)+int(k>0)
   i=int(not spaced or k%3!=1);j=int(g*g*r<=1)
   a,x,y=A[i],R[j],Tlive;hits=''
   for n,h in enumerate((0,2,0)):
    a=recover(a,A);x=recover(x,roles[3] if n else R);y=recover(y,T)
    if h==0:
     hits+=str(B(a,x));x=turn(a,x)
    else:
     fired=B(x,y);hits+=str(fired);y=turn(x,y)
     r*=(g if fired else b)**2
   m+=fired;Tlive=y
   assert x==R[j] and fired==i*j and y==T[m%2]
   assert F(2,525)**2<=r<=1 and (k+1)**2<=events<=2*k*k+k+1
  z=store[v];y=rng.choice([y for y in C7[t] if B(z,y)])
  store[v]=fault(turn(y^z,z),1);u[v]+=1
  assert get(v)==t
  if v==0:
   kk,q=read(lambda d:parity(get(d))^(d//2%2))
   assert kk==k+1 and len(q)==kk+3
   hist.append([kk,events,i,j,hits,m,Tlive,str(r),q])
  for d in range(v-2,v+3):
   if local(d)==None:front.discard(d)
   else:front.add(d)
 return dict(hist=hist,events=events,corrections=corrections)
def alias(k,j):
 r=F(16,21);hits=[]
 for f in [1]+([2]*4+[F(25,16)])*j+[1]*(k-1-5*j):
  r/=f*f;cmd=int(g*g*r<=1)
  v,H=word((0,2,0),(1,cmd,sum(hits)%2))
  hits.append(H[1]);r*=(g if H[1] else b)**2
  assert (b/g)**2<r<=1
 return dict(v=v,r=str(r),word=hits,m=sum(hits))
def run():
 t={s+str(i):integrate(24,s,i,i%2) for s in ['early','late','mix'] for i in range(4)}
 z={k:[alias(k,j) for j in range((k-1)//5+1)] for k in [6,11,12,21,26]}
 for k,v in z.items():
  assert len({a['r'] for a in v})==1 and len({a['m'] for a in v})==len(v)
 a=z[12]
 assert a[0]['v']==a[2]['v'] and a[0]['m']!=a[2]['m']
 v=z[26]
 ids0=[x['m']%2 for x in v];counts=[x['m'] for x in v]
 rec=core('meter',ids0,counts,probes=[[m>>i&1 for m in counts] for i in range(1,6)])
 cols=dict(last=ids0,tens=[m>>1&1 for m in counts],hi=[m>>2&1 for m in counts])
 for j in range(3):cols['b'+str(j)]=[(m-counts[0])>>j&1 for m in counts]
 native('Meter',cols,[(0,'covers([last],tens)'),(0,'covers([last,tens],hi)'),*[(1,'derive([last,tens,hi],b%d)'%i) for i in range(3)]])
 save('combined.json',dict(trials=t,aliases=z))
 print('combined visits',sum(len(e['hist']) for e in t.values()),'seed events',sum(e['events'] for e in t.values()),'correction turns',sum(e['corrections'] for e in t.values()))
if __name__=='__main__':run()

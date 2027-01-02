"""Run in compact-return. Use the original native derive formula to construct both actuator graphs."""
import sys
sys.path[:0]=['../paid-return','../observable-loop']
from repair import *
def edge(x,y):
 assert x!=y
 i=0 if x[0]!=y[0] else 1
 assert x[1-i]==y[1-i]
 a=x[i]^y[i]
 assert B(a,x[i]) and (a==t or a in U)
 return i,a
def enc(x):return x[0]*256+x[1]
def pairs(states):return list(zip(states,states[1:]))
def history(routes):
 return [(k,x,edge(x,r[i+1]) if i+1<len(r) else (2,0),i) for k,r in sorted(routes.items()) for i,x in enumerate(r)]
def audit(routes,dist):
 assert set(routes)==set(X[1:])
 cuts=history(routes)
 assert len(set(enc(x)for _,x,_,_ in cuts))==len(cuts)
 assert all(r[0]==(k,t) and r[-1]==(t,k) and len(r)>2*dist[k] for k,r in routes.items())
 # Full force test by conflict differences, including same-source cuts
 conflict={}
 for i,(k,x,op,j) in enumerate(cuts):
  for m in range(i):
   k2,z,op2,_=cuts[m]
   if (k,op)!=(k2,op2):conflict.setdefault(enc(x)^enc(z),(m,i))
 return sorted(set(range(65536))-set(conflict)),cuts
def short(D,C):
 paths={}
 for x in X[1:]:
  p=[x]
  while p[-1]!=t:
   z=p[-1];p.append(z^min(C[z]))
  paths[x]=[(x,v)for v in p[::-1]]+[(v,x)for v in p[1:]]
 return paths
def orient(W,B):
 out={v:set() for v in W}
 for val in [0,1]:
  E={v:{u for u in W if u!=v and B(v,u)==val} for v in W}
  for start in W:
   v=start
   while E[v]:
    u=min(E[v]);E[u].remove(v);E[v].remove(u);out[v].add(u);v=u
   assert v==start
 assert all(all(v not in out[u] for u in out[v]) for v in W)
 assert all([sum(B(v,u)==j for u in out[v]) for j in (0,1)]==[len(W)//4,(len(W)+1)//4] for v in W)
 return out
def make(a,Q,mode):
 W=[v for v in X[1:] if not B(v,a) and not B(v,t)]
 O=orient(W,B)
 c=a^t
 def hot(u,j):return a^u^(t*(Q[u]^j))
 alpha,beta=[w for w in W if Q[w]][:2]
 paths={t:[(t,t)]}
 used=set()
 for w in [0]+W:
  s=hot(w,0);x=s^t
  paths[s]=[(s,t),(s,s),(t,s)]
  g=hot(w^alpha,0);h=g^t
  l=hot(w^beta,0);k=l^t
  if mode=='resume':
   paths[x]=[(x,t),(x,g),(x,h),(k,h),(k,x),(l,x),(t,x)]
  elif mode=='source':
   paths[x]=[(x,t),(x,s),(x,x),(s,x),(t,x)] if w else [(x,t),(x,g),(x,h),(s,h),(s,x),(t,x)]
  elif mode=='twin':
   if not w:
    paths[s]=[(s,t),(s,g),(l,g),(l,s),(t,s)]
    used.add((beta,alpha))
   paths[x]=[(x,t),(x,s),(x,x),(s,x),(t,x)]
   if not w:paths[x]=[(x,t),(x,s),(s,s),(s,x),(t,x)]
 for w in W:
  for b in [0,1]:
   x=w^(b*t)
   A=sorted(u for u in O[w] if B(w,u)!=b)
   def valid(p):
    u,v=p
    if mode=='resume' and u^v in [alpha,beta,alpha^beta]:return False
    if mode=='source' and u in O[v]:return False
    return p not in used
   pair=next(p for p in it.permutations(A,2) if valid(p))
   used.add(pair)
   g,s=[hot(u,Q[x])for u in pair]
   paths[x]=[(x,t)]+([(x,s^t)] if Q[x] else [])+[(x,s),(g,s),(g,x)]+([(g^t,x)] if Q[x] else [])+[(t,x)]
 return paths
def force_kernel(Q):
 D={}
 for x in X[1:]:
  for y in X[1:]:
   if x!=y:
    D[x^y,0]=D[0,x^y]='same side';D[x^t,y^t]='opposite ends'
 for a,b in it.product(X,repeat=2):
  if (a,b) in D:continue
  for u,v in [(a,b),(b,a)]:
   x=t^v
   if x in (0,t):continue
   if all(z^u and z^u!=x for z in X if B(z,t) and Q[z^t]):D[a,b]='boundary'
 rest=[v for v in it.product(X,repeat=2) if v not in D and v!=(0,0)]
 hot=[x for x in X if B(x,t) and not Q[x]]
 assert set(rest)=={(t,t)}|{(x,y) for z in hot for x,y in [(z,z),(t,z),(z,t)]}
 assert all((a^c,b^d) in D for a,b in rest for c,d in rest if (a,b)!=(c,d))
 return Counter(D.values()),hot
def run():
 Q=derive();D,C=graph([x for x in X if Q[x]]+[t])
 counts,hot=force_kernel(Q)
 print('observation sieve',counts)
 a=hot[0];z=dict(a=a,t=t,form=form,charge=Q,counts=counts)
 for mode in ['fast','twin','source','resume']:
  p=short(D,C) if mode=='fast' else make(a,Q,mode)
  rest,cp=audit(p,D)
  k=dict(fast=0,twin=257*a,source=256*t+a,resume=257*t)[mode]
  lut={enc(x):(j,x,op)for j,x,op,i in cp}
  twins=[(val,lut[i^k])for i,val in lut.items()if k and i^k in lut and i<i^k]
  print(mode,rest[:3],len(cp),len(twins),twins[:3])
  assert all(l[0]==r[0] for l,r in twins)
  assert len(twins)==int(mode in ['twin','source'])
  assert len(cp)==dict(fast=1255,twin=1257,source=1256,resume=1383)[mode]
  z[mode]=p
 save('paths.json',z)
if __name__=='__main__':run()

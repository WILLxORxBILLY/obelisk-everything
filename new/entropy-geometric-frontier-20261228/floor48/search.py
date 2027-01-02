import sys
sys.path.insert(0,'.')
from charge import *
from scipy.optimize import milp,LinearConstraint,Bounds
import numpy as np
from scipy.sparse import csr_matrix
def ham(bank):
 edges=[(x,x^a) for a in bank for x in M if x<x^a and B(a,x) and (a in I or x.bit_count()%2==1)]
 L=np.array([[int(x in e)for e in edges]for x in M],float);lt=[LinearConstraint(csr_matrix(L),2,2)]
 rng=np.random.default_rng(48)
 for trial in range(20):
  o=milp(rng.random(len(edges)),integrality=1,bounds=Bounds(0,1),constraints=lt,options={})
  if not o.success:return None
  d=defaultdict(list)
  for (u,v),take in zip(edges,o.x):
   if take>.5:d[u].append(v);d[v].append(u)
  while d:
   cycle=[next(iter(d))]
   while True:
    u=cycle[-1];v=next((y for y in d[u] if y in d),None);d.pop(u)
    if v==None:break
    cycle.append(v)
   if len(cycle)==120:return cycle
   lt.append(LinearConstraint(csr_matrix([[int((u in cycle)^(v in cycle))for u,v in edges]]),2,np.inf))
for a in M:
 if a<128 and q(a^255) and a.bit_count()%2==0:
  sol=ham(I+[a,255-a]);print(a,255-a,'found',bool(sol))
  if sol:
   print(sol);assert load('tour8')==sol;break
import sys
sys.path.insert(0,'.')
from charge import *
from scipy.optimize import milp,LinearConstraint,Bounds
import numpy as np
edges=[(x,y)for x in M if x.bit_count()%2==0 for y in E[x]if y!=x]
D=np.array([[int(x in uv)for uv in edges]for x in M],float)
b=[7 if x.bit_count()%2 else 8 for x in M]
lt=[LinearConstraint(D,b,b)]
rng=np.random.default_rng(48)
prev=[0]*len(edges)
for t in range(50):
 ans=milp(rng.random(len(edges)),integrality=1,bounds=Bounds(0,8),constraints=lt)
 if not ans.success:print('failed');break
 z=list(map(round,ans.x));nodes=set(M);cc=[]
 while nodes:
  c={nodes.pop()}
  for i in range(120):
   u={x for e,v in zip(edges,np.array(z)+prev)if v and set(e)&c for x in e}
   if u==c:break
   c=u
  nodes-=c;cc.append(c)
  if len(c)<120:lt.append(LinearConstraint([int((x in c)^(y in c))for x,y in edges],1,np.inf))
 print(list(map(len,cc)))
 if len(cc)==1:
  assert load('flow')==[[x,y,v,w]for (x,y),v,w in zip(edges,z,prev) if v+w]
  break
 prev=z
from scipy.optimize import linear_sum_assignment
for a in [0]+[v for v in M if v.bit_count()%2==0]:
 table=np.array([[int(not (x^y in I+[a] and B(x,y))) for x in M]for y in M])
 k,l=linear_sum_assignment(table)
 if not table[k,l].sum():
  assert a==3 and [M[i]for i in l]==load('matching')
  break

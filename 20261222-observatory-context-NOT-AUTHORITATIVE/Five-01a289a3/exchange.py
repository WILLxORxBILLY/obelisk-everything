from native import run
from itertools import product,permutations
import json
# Use two lift candidates indexed by w, site swap b and central sign c
def mul(x,y,w):
 return (x^y)^((x&y&1)*2*w)
steps=[]
for w in [0,1]:
 table=[[mul(i,j,w) for j in range(4)] for i in range(4)]
 assert all(table[table[i][j]][k]==table[i][table[j][k]] for i,j,k in product(range(4),repeat=3))
 steps.append(('finite',dict(records=[0,1,0,1],targets=list(range(4)),table=table,probes=[[0,0,1,1]])))
steps.append(('finite',dict(records=[0,1,0,1],targets=[0,0,1,1],actions=[[1,0,3,2],[0,1,2,3]],probes=[[0,0,1,1]])))
# Four points (u,v) encoded by 2u+v, observed by copy parity
steps.append(('finite',dict(records=[0,1,1,0],targets=list(range(4)),actions=[[2,3,0,1],[1,0,3,2]],probes=[[0,0,1,1]])))
v=run('exchange',steps)
assert all(x['memory']['states']==2 and x['repair']['minimum']==1 for x in v)
V=range(4)
P=[p for p in permutations(V) if all(p[x^a]==p[x]^a for a in [1,2] for x in V)]
assert len(P)==4
# Ratios of two F2-valued sign actions, indexed by point, then generator
def vector(u):return tuple(u[x]^u[x^a] for x in V for a in (1,2))
def constraints(v):
 for x in V:
  for i,a in enumerate((1,2)):
   if v[2*x+i]!=v[2*(x^a)+i]:return False
  if v[2*x]^v[2*(x^1)+1]^v[2*x+1]^v[2*(x^2)]:return False
 return True
valid=[v for v in product(range(2),repeat=8) if constraints(v)]
gauges=[vector(u) for u in product(range(2),repeat=4)]
assert set(gauges)==set(valid) and len(valid)==8 and all(gauges.count(x)==2 for x in valid)
json.dump(dict(translations=P,ratios=valid,gauges_per_ratio=2),open('exchange.json','w'))

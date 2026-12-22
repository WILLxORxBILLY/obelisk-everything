from reduce import run
from itertools import combinations
from lift import solve
import json
from fractions import Fraction
from math import comb
def join(x,y):return frozenset(a^b for a in x for b in y)
def family(r):
 subs={frozenset([0])}
 for a in range(1,2**r):subs|={join(s,[0,a]) for s in subs}
 return sorted(subs,key=lambda s:(len(s),sorted(s)))
def generate(r,large):
 S=family(r);h=[int(len(s)==2**r) for s in S];letters=[s for s in S if len(s)==2 or large]
 F=[[S.index(join(x,u)) for x in S] for u in letters]
 return h,F
def poly(V,d):
 z=V[:];a=[]
 for j in range(4):a.append(z[d]);z=[v-u for u,v in zip(z,z[1:])]
 assert not any(z[d:]);assert all(v==sum(a[k]*comb(t-d,k) for k in range(4)) for t,v in enumerate(V) if t>=d)
 return a
if __name__=='__main__':
 rows=[];steps=[]
 for large in [False,True]:
  h,F=generate(3,large);steps.append(('finite',dict(records=h,actions=F,targets=list(range(16)))))
  v=[solve(h,F,t,False)['D'] for t in range(25)]
  d=1 if large else 2
  a=poly(v,d);print(large,v[:11],v[20],d,a)
  assert a[-1]==(21 if large else 8)
  for t in range(6):assert solve(h,F,t)['D']==v[t]
  rows.append(dict(large=large,cost=v,newton=a,offset=d))
 v=run('subspace',steps)
 for z in v:assert z['memory']['states']==16
 open('data/spaces.json','w').write(json.dumps(rows))

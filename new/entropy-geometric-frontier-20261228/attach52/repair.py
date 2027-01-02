"""Generate the shortest event repairs from the 51 chart and the actual admitted edges."""
from itertools import permutations,product,combinations
from collections import defaultdict,Counter
from pathlib import Path
import json
assert __debug__
M=json.load(open('../contact51/monitor.json'))
S=[x['grade']for x in M['states']]
B=[sum(t<<i for i,t in enumerate(row))for row in json.loads(Path('../contact51/Orbit.obl').read_text().split('compare = ')[1].splitlines()[0])]
A=M['word']
def p(y,x):return sum((x&b).bit_count() for i,b in enumerate(B) if y>>i&1)%2
def T(j,x):return x^(p(1<<j,x)<<j)
def pc(x):return x.bit_count()
def paths(x,y):
 for w in permutations(i for i in A if (x^y)>>i&1):
  route=[x]
  for j in w:
   z=T(j,route[-1])
   if z==route[-1]:break
   route.append(z)
  else:
   assert route[-1]==y
   if not set(route[1:-1]).intersection(S):yield route
def low(h,x,fast=True):
 v=p(72,x)
 if h==0:return 1^(p(9,x)&p(32,x))
 if h==1:return v
 return v^(v&(p(4,x)&p(27,x)if fast else p(40,x)))
def affine_cost(groups):
 data=[(x,1-int(t>=3)) for t,g in groups.items() for x in sorted(g)]
 v=sum(y<<i for i,(x,y)in enumerate(data))
 masks={sum(p(j,x)<<i for i,(x,_)in enumerate(data))for j in range(256)}
 assert len(masks)==64 and (1<<len(data))-1 in masks
 if v in masks:return 0
 if any(v^(a&b) in masks for a,b in product(masks,repeat=2)):return 1
 return 2 # lower bound, separately attained by explicit formula
def evaluate(fast):
 policies=[]
 for h in range(3):
  routes=[];available=[];groups=defaultdict(set)
  for t in [h,h+3]:
   for j in range(6):
    if abs((t+3)%6-(j+3)%6)>1:continue
    for r in paths(S[j],S[t]):
     available.append([t,r])
     if all(low(h,x,fast)==int(t<3)for x in r):
      routes.append([t,r]);groups[t].update(r)
  clashes=[]
  for t,r in available:
   for u,s in available:
    if t<u:clashes.extend(set(r)&set(s))
  assert set(clashes)==({10}if h==2 else set())
  assert len(routes)==len(available)-(int(h==2)*(1 if fast else 2))
  cost=affine_cost(groups)
  assert cost==[1,0,1+int(fast)][h]
  actions=[]
  for t,g in groups.items():
   for x in sorted(g):
    good=[j for j in A if (y:=T(j,x)) and (y not in S or y==S[t]) and pc(y^S[t])<pc(x^S[t]) and low(h,y,fast)==low(h,x,fast)]
    assert all(T(j,x) in g for j in good)
    assert bool(good)==(x!=S[t])
    actions.append([x,t,good])
  # Reconstruct every maximal executable path using just the current grade and trit.
  def go(r):
   x=r[-1];(t,good),=[(k,g)for z,k,g in actions if z==x]
   if not good:yield (t,r);return
   for j in good:yield from go(r+[T(j,x)])
  actual=[list(v)for x in S if any(k[0]==x for k in actions)for v in go([x])]
  assert sorted(actual)==sorted(routes)
  policies.append(dict(h=h,routes=routes,actions=actions,allRoutes=available,cost=cost,collisions=sorted(set(clashes))))
 return policies
def main():
 assert all(p(x,y)==(i==(j+3)%6) for i,x in enumerate(S)for j,y in enumerate(S))
 assert [S[i]^S[i+3]for i in range(3)]==[162,39,3]
 assert all(p(S[i]^S[i+3],x)==(i==j%3)for i in range(3)for j,x in enumerate(S))
 full=evaluate(True);cheap=evaluate(False)
 for i,q in enumerate([full,cheap]):
  print(['max','economy'][i],[(c['h'],len(c['allRoutes']),len(c['routes']),len(c['actions']),c['cost']) for c in q])
 cases=[]
 for a in range(-3,3):
  for b in range(-3,3):
   if abs(a-b)>1:continue
   j,t=a%6,b%6;x=S[j];y=S[t]
   assert not p(x,y)
   via=[z for z in range(1,256) if p(x,z)and p(z,y) and (z.bit_count()+sum(p(1<<k,z%2**k) for k in range(8) if z>>k&1))%2]
   assert via
   cases.append(dict(old=a,new=b,h=b%3,x=x,y=y,via=via[0]if a!=b else None,steps=pc(x^y)))
 assert len(cases)==16
 print('One-step cases',len(cases),'diameter',max(c['steps']for c in cases))
 # A single hidden positive, negative or neutral after one and the same prefix.
 import sys
 sys.path.insert(0,str(Path('../contact51').resolve()))
 import os
 os.chdir('../contact51');import schedule as sc;os.chdir('../attach52')
 for first,g in [([1,2],12),([1,2],3),([1,2],6)]:
  b=0
  for i in first+[g]:
   assert sc.options(b)[0]>>i&1
   b|=1<<i;assert not sc.doomed(b)
 for seq in ([1,2,12,0],[1,2,3,6]):
  mask=0
  for g in seq:
   assert sc.options(mask)[0]>>g&1
   mask|=1<<g;assert not sc.doomed(mask)
 assert [sum(p(y,1<<j)<<j for j in range(8))for y in B]==[1<<i for i in range(8)]
 # The attained balance interval, witnessed on the actual guard prefix family.
 reach=set()
 for row in M['witness']:
  a,b=row['a'],row['b'];reach.add(a-b)
 assert reach==set(range(-3,3))
 # Breadth first over actual prefix ideals. Stop upon first witness for each move.
 seen={0:[]};todo=[0];found={}
 for mask in todo:
  enabled,_=sc.options(mask)
  r=seen[mask];a=sum(int(i%12==0)-int(i%12==3)for i in r)
  while enabled:
   k=enabled&-enabled;enabled-=k
   g=k.bit_length()-1;n=mask|k
   if sc.doomed(n):continue
   c=a+int(g%12==0)-int(g%12==3)
   found.setdefault((a,c),r+[g])
   if n not in seen and g%12<6:
    seen[n]=r+[g];todo.append(n)
  if len(found)==16:break
 for row in cases:row['witness']=found[row['old'],row['new']]
 print('Prefix witnesses',[(v['old'],v['new'],len(v['witness']))for v in cases])
 V=set(S)
 while (nxt:=V|{T(j,x)for j in A for x in V})!=V:V=nxt
 assert len(V)==20
 def connects(inter):
  for i,j in zip([3,4,5,0,1],[4,5,0,1,2]):
   seen={S[i]}
   while S[j] not in seen:
    u=seen|({T(k,x)for k in A for x in seen}&(set(inter)|{S[j]}))
    if u==seen:return False
    seen=u
  return True
 def compatible(inter):
  return all(any(r[0]==x['x']and r[-1]==x['y']and set(r[1:-1])<=set(inter) for _,r in cheap[x['h']]['routes'])for x in cases)
 groups=[ [m for m in combinations(sorted(V-set(S)),l) if connects(m)]for l in range(6)]
 assert [len(g)for g in groups]==[0,0,0,0,0,4]
 mini=[t for t in groups[5] if compatible(t)]
 assert mini==[(10,12,13,14,141)]
 print("Minimal five-interior carriers",groups[-1],"shortest with feedback",mini)
 # Only retain a turn if its resulting grade is in the minimal interior or a boundary.
 for lim in mini:
  for pol in cheap:
   seen={x['x']for x in cases if x['h']==pol['h']}
   for _ in range(5):
    for x,t,g in pol['actions']:
     if x not in seen:continue
     ns=[T(i,x)for i in g if T(i,x)in set(lim)|set(S)]
     assert bool(ns)==(x!=S[t])
     seen.update(ns)
 Path('repair.json').write_text(json.dumps(dict(carriers=groups[-1],mini=mini,space=sorted(V),orbit=S,actors=A,rows=B,cases=cases,full=full,cheap=cheap),separators=(',',':'))+'\n')
if __name__=='__main__':main()

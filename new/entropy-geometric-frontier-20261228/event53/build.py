"""Exact compilation from the comparison masks and the actual dependency forest."""
import json,itertools
from pathlib import Path
from functools import reduce
from operator import xor
B=list(json.load(open('../attach52/repair.json'))['rows'])
def p(x,y):return sum((b&y).bit_count()for j,b in enumerate(B)if x>>j&1)%2
def q(x):return (x.bit_count()+sum((x&m).bit_count()for i,m in enumerate(B)if x>>i&1)//2)%2
V=list(filter(q,range(256)))
assert len(V)==120
N={x:{y for y in V if p(x,y)}for x in V}
allg=json.load(open('../contact51/wires.json'))['gates']
parents=[set(y['deps'])for y in allg]
assert all({v for v in u if isinstance(v,int)}==a for u,a in zip(json.load(open('../attach52/seal.json'))['fixed'],parents))
P=[]
for i,a in enumerate(parents):P.append(a.union(*(P[j]for j in a)))
def diagram(ids):
 d=[sum(1<<k for k,y in enumerate(ids)if y in P[g])for g in ids]
 I=[m for m in range(1<<len(ids))if all(not (m>>j&1)or m&r==r for j,r in enumerate(d))]
 return d,I
def fixed(ids,start=1):
 d,I=diagram(ids)
 def go(actors,code):
  k=len(actors)
  if k==len(ids):return actors,code
  for a in sorted(N[code[d[k]]]):
   if any(not d[k]>>j&1 and p(a,b) for j,b in enumerate(actors)):continue
   adds={x|(1<<k):z^a for x,z in code.items()if x&d[k]==d[k]}
   if set(adds.values())&set(code.values()):continue
   t=go(actors+[a],code|adds)
   if t:return t
 return go([],{0:start})
def adaptive(ids,u,v):
 d,I=diagram(ids)
 adj={i:{j for j in I if (i^j).bit_count()==1}for i in I}
 def mode(z):return p(u,z)+2*p(v,z)
 cat={i:(i&1)+2*(i>>3&1)for i in I}
 start=mode(1)
 domains={i:{x for x in V if mode(x)^start==cat[i]}for i in I}
 def solve(f,D,limit):
  if not D:return f
  if not limit[0]:return
  limit[0]-=1
  i=min(D,key=lambda i:(len(D[i]),-len(adj[i]&D.keys()),i))
  for x in sorted(D[i]):
   D2={j:((d&N[x])if j in adj[i]else d-{x})for j,d in D.items()if j!=i}
   h=solve(f|{i:x},D2,limit)
   if h:return h
 domains[0]={1}
 return solve({},domains,[10000])
def closure():
 # Paid stock of actors by positive turns from unit grades
 reps={x:[] for x in [1<<j for j in range(8)]}
 queue=list(reps)
 for x in queue:
  for i in range(8):
   if p(1<<i,x) and (z:=x^(1<<i)) not in reps:
    reps[z]=[x,1<<i];queue.append(z)
 assert set(reps)==set(V)
 return reps
def pack(ids,dynamic=False):
 d,I=diagram(ids)
 if dynamic:table=adaptive(ids,2,4);actors=[]
 else:actors,table=fixed(ids)
 assert table[0]==1 and len(set(table.values()))==len(I) and set(table)==set(I)
 edges=[]
 for m,x in sorted(table.items()):
  assert x in V
  for j in range(len(ids)):
   if (t:=m^(1<<j)) not in table or t<m:continue
   y=table[t];a=y^x
   assert q(a) and p(a,x) and p(a,y) and x^a==y
   assert dynamic or a==actors[j]
   edges.append([m,j,t,a])
 if dynamic:dual=[2,None,None,4]+[None]*6
 else:
  dual=[next(k for k in range(1,256)if all(p(k,v)==int(j==i)for i,v in enumerate(actors)))for j in range(len(ids))]
 for m,x in table.items():
  for j,k in enumerate(dual):
   if k:assert (p(k,x)^p(k,1))==(m>>j&1)
 if not dynamic:
  for m in range(1<<len(ids)):
   z=reduce(xor,[1]+[v for j,v in enumerate(actors)if m>>j&1])
   assert all((p(k,z)^p(k,1))==(m>>j&1)for j,k in enumerate(dual))
 return dict(ids=ids,dependencies=d,actors=actors,dual=dual,code=sorted(table.items()),edges=edges)
def assemble():
 first=pack([1,2,3,4,6,7,8,9]);second=pack([0,5,12,17,24,29])
 flex=pack(list(range(10)),True)
 packs=[first,second,flex]
 plans=dict(fixed=[(0,[12*t+i for i in first['ids']])for t in range(3)]+
                  [(1,[0,5,12,17,24,29]),(1,[10,11,22,23,34,35])],
            adaptive=[(2,[12*t+i for i in flex['ids']])for t in range(3)]+
                     [(1,[10,11,22,23,34,35])])
 for key,plan in plans.items():
  assert sorted(v for k,r in plan for v in r)==list(range(36))
  for k,r in plan:assert diagram(r)==(packs[k]['dependencies'],[m for m,z in packs[k]['code']])
 print('High and low ideals',*(len(diagram(list(r))[1])for r in (range(6),range(6,12))))
 for i,g in enumerate(packs):
  print('Template',i,'states',len(g['code']),'edges',len(g['edges']),'fixed actors',g['actors'],'duals',g['dual'])
 grades=closure()
 actors=[sorted({a for m,j,t,a in g['edges']})for g in packs]
 def cost(gs):
  need=set().union(*(set(actors[i])for i in gs))
  for x in sorted(grades,key=lambda x:list(grades).index(x),reverse=True):
   if x in need:need.update(grades[x])
  return len(set().union(*(set(actors[i])for i in gs))),sum(bool(grades[x])for x in need)
 print('Distinct effective masks and sufficient preparation hits with reuse',cost([0,1]),cost([1,2]))
 return dict(B=B,grades=grades,parents=[sorted(x)for x in parents],templates=packs,plans=plans)
def positions():
 import collections,math
 d,Y=diagram(list(range(12)))
 frontier={m:sum(1<<i for i,r in enumerate(d)if not m>>i&1 and m&r==r)for m in Y}
 assert len(Y)==len(set(frontier.values()))==143
 for m,r in frontier.items():
  assert (m&1)-(m>>3&1)==int(bool(r&14))-(r&1)
 A=collections.Counter(m.bit_count()for m in Y)
 C=collections.Counter((m&1)-(m>>3&1)for m in Y)
 def conv(U,W):
  v=collections.Counter()
  for i,t in U.items():
   for j,l in W.items():v[i+j]+=t*l
  return v
 sizes=conv(A,conv(A,A));balances=conv(C,conv(C,C));assert sum(sizes.values())==143**3
 levels=[0]*37
 for m,r in frontier.items():
  for j,w in conv(A,A).items():levels[j+m.bit_count()]+=3*w*r.bit_count()
 # Native charged affine-flat proof. Polarization, character sum and ranks.
 assert sum((-1)**q(i)for i in range(256))==16
 assert all(q(u^v)==q(u)^q(v)^p(u,v)for u,v in itertools.product(range(256),repeat=2))
 assert all(sum(p(b,1<<i)<<i for i in range(8))==1<<j for j,b in enumerate(B))
 assert 120**3<143**3<=120**4
 print('Complete active cuts',sum(sizes.values()),'edges',sum(levels),'balances',sorted(balances.items()))
 return dict(frontier=sorted(frontier.items()),sizes=[sizes[i]for i in range(37)],balances=[balances[i]for i in range(-3,4)],edges=levels)
if __name__=='__main__':
 data=assemble()|positions()
 Path('build.json').write_text(json.dumps(data,separators=(',',':'))+'\n')

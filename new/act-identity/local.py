"""Recover all members from a single mover neighbourhood, and find sharp examples."""
from births import *
from witness import pivots
def local(A,x,tag=None):
 N=[y for y in A if hot(x,y)]
 reps=[y for y in N if y<y^x]
 assert len(N)==2*len(reps)
 where={y:i for i,r in enumerate(reps)for y in (r,r^x)}
 seen={};pairs=[]
 for i,j in combinations(range(len(reps)),2):
  a,b=reps[i],reps[j]
  if not hot(a,b):b^=x
  assert hot(a,b) and hot(a^x,b^x)
  z=a^b
  assert z in A and z!=x and not hot(x,z)
  assert a,b in N and a^x in N and b^x in N
  seen.setdefault(z,[]).append([a,b])
  pairs.append([i,j,z])
 assert set(seen)==set(A)-set(N)-{x}
 assert len(A)<=1+2*len(reps)+len(pairs)
 if tag:
  h=head(g);tests=[]
  for r in reps:
   tests.append((True,eq(f'produce(a{r},a{r^x})',f'a{x}')))
  for z,v in seen.items():
   a,b=v[0]
   tests.extend([(True,eq(f'produce(a{a},a{b})',f'a{z}')),
    (True,eq(f'produce(a{a^x},a{b^x})',f'a{z}'))])
  checks(tag,h,tests)
 return dict(x=x,size=len(A),pairs=len(reps),reps=reps,outputs=pairs)
def find(seed,n,pred):
 if len(seed)==n:return seed
 for v in X:
  if len(pivots(seed+[v]))==len(seed)+1 and pred(seed,v):
   r=find(seed+[v],n,pred)
   if r:return r
def main():
 raw=json.loads((data/'births.json').read_text())
 cases={}
 for name in ['original','full']:
  members=sorted(sum(raw[name]['layers'],[]))
  cases[name]=local(members,1,'Star'+name)
  for x in members:assert local(members,x)['pairs']==cases[name]['pairs']
 # Find eight independent pairwise positive acts, the edges of a star.
 star=find([1],8,lambda s,v:all(hot(v,x) for x in s))
 for k in range(2,9):
  A=sorted(sum(grow(star[:k])['layers'],[]))
  assert len(A)==k*(k+1)//2
  cases[str(k)]=local(A,1,'Sharp'+str(k))
 # Maximize nonzero products of k independent crossing profiles.
 fan=find([1,2],5,lambda s,v:hot(v,s[1])and all(not hot(v,x) for x in s if x!=s[1]))
 limits=[]
 for k in range(2,6):
  t=grow(fan[:k]);a=sum(t['layers'],[])
  assert len(a)==3*2**(k-2)
  certify('Cut'+str(k),t)
  limits.append(dict(k=k,seeds=fan[:k],outputs=a[k:]))
 print('Star',star,'pair counts',[(k,v['pairs'])for k,v in cases.items()])
 print('Boundary',fan,'fresh',[len(d['outputs'])for d in limits])
 save('local',dict(cases=cases,star=star,limits=limits))
if __name__=='__main__':main()

"""Second search. Keep one representative per distinct initial behavior. Use bit-plane
images for each edge rather than point tables. Identify all possible first cuts."""
from independent import *
def match(d,m,expect):
 idx=[d['start'].index(j)for j in range(d['profiles'])]
 words=[m['menu'][j]for j in idx]
 t=tuple(sum(((z>>j)&1)<<i for i,z in enumerate(words))for j in range(10))
 if d.get('collision'):
  assert expect['minimum']==[None]*4;return
 @lru_cache(None)
 def search(mask):
  if mask&(mask-1)==0:return (1,1,1,1)
  same=t[2]&mask in (mask,0);n=bin(mask).count('1')
  cost=[1 if same and n<=h else 99 for h in range(1,5)]
  first=tuple(x&mask for x in t);seen={first};q=[first];cuts=set()
  for v in q:
   for j in range(4):
    b=v[k(j,j+1)]
    if not b:continue
    if b!=mask:cuts.add(b);continue
    z=list(v)
    for u in set(range(5))-{j,j+1}:
     a,c=k(j,u),k(j+1,u);z[a]^=v[c];z[c]=v[a]
    z=tuple(z)
    if z not in seen:q.append(z);seen.add(z)
  for b in cuts:
   c1,c2=search(b),search(mask^b)
   for i in range(4):cost[i]=min(cost[i],c1[i]+c2[i])
  return cost
 assert list(search((1<<len(words))-1))==expect['minimum']
for d,m,e in zip(get('custody.json'),get('public.json'),get('frontier.json')):match(d,m,e)
print('All 71 solved menus checked at four capacities. 25 menus excluded by same-profile collisions.')


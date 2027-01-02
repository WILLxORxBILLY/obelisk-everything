"""Does finite primitive degree survive production? Learn and close odd cycles."""
from swap import *
def cycle(n):
 axes=list(range(n));U=[1<<i for i in axes]
 g=[U[(i-1)%n]|U[(i+1)%n]for i in axes]
 h=['model Path { port '+vec(f'p{i}'for i in axes)+' compare = '+vec(g)+' }',
    'case whole = '+vec(f'p{i}'for i in axes),'read nil = [0]','read zero = '+vec([0]*n)]
 h += [f'case c{i} = [p{i}]' for i in axes]
 qs=[f'force(nil,0,compare(p{i},c{j}),1)'for i in axes for j in axes]
 tag='Ring'+str(n)
 bits=[int(j['satisfied'])for j in run('Ask'+tag,h+['prove '+q for q in qs],2)]
 checks(tag+'Base',h,list(zip(bits,qs)))
 r=[sum(bits[n*i+j]*U[j]for j in axes) for i in axes]
 assert r==g
 # A relation among all n inputs can exist. Deduplicate by native profile.
 def row(a):return reduce(int.__xor__,[r[i]for i in axes if a>>i&1],0)
 known={r[i]:(U[i],f'p{i}')for i in axes};layers=[len(known)];seen=set()
 while True:
  pairs=[(x,y)for x,y in combinations(known,2) if (x,y)not in seen]
  if not pairs:break
  q=[f'force(zero,0,compare(produce({known[x][1]},{known[y][1]}),whole),0)'for x,y in pairs]
  trial='Ask'+tag+'D'+str(len(layers))
  out=run(trial,h+['prove '+v for v in q],2)
  assert len(out)==len(pairs)
  count=0
  for (x,y),a in zip(pairs,out):
   seen.add((x,y))
   i,u=known[x];j,v=known[y]
   ok=not a['satisfied']
   assert ok==bool((x&j).bit_count()%2)
   if ok and x^y not in known:
    name=f'e{len(known)}'
    h.append(f'{name} = produce({u},{v})')
    known[x^y]=(i^j,name);count+=1
  if not count:break
  layers.append(count)
 assert len(seen)==len(known)*(len(known)-1)//2
 tests=[];stars=[];edges={}
 for x,(a,u) in known.items():
  assert row(a)==x
  h.append(f'read d{x} = '+vec(x>>i&1 for i in axes))
  tests.append((True,f'force(zero,0,other(compare({u},whole),d{x}),0)'))
  end=[i for i in axes if ((a>>i)^(a>>((i-1)%n)))&1]
  assert len(end)==2
  edges[x]=end
 for x,y in combinations(known,2):
  if (x&known[y][0]).bit_count()%2 and x^y==r[0]:
   stars.append([edges[x],edges[y]])
   tests.append((True,f'force(zero,0,other(compare(produce({known[x][1]},{known[y][1]}),whole),d{r[0]}),0)'))
 assert len(set(map(tuple,edges.values())))==n*(n-1)//2==len(known) and len(stars)==n-2
 checks(tag+'Closure',h,tests)
 return dict(n=n,layers=layers,acts=len(known),star=stars,maxPrimitiveDegree=max(x.bit_count()for x in known))
def main():
 rows=[cycle(n)for n in [5,7,9,11,13]]
 for row in rows:print('Degree two',row['n'],row['layers'],len(row['star']))
 save('rings',rows)
if __name__=='__main__':main()

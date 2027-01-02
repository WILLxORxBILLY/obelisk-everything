"""Price the oldest possible predecessor of an anonymous crossing."""
from shape import *
from collections import Counter,deque
from source import checks,vec
import json
def times(D):
 # Arc u->v takes as predecessors x->u, x different from v.
 # Depth is maximum number of earlier visible steps, absent = unbounded.
 rem={(u,v):len(d)-1 for u,d in enumerate(D)for v in d}
 queue=deque(e for e,k in rem.items() if not k)
 height={e:0 for e in queue}
 while queue:
  x,u=queue.popleft()
  for v in D[u]-{x}:
   e=(u,v);rem[e]-=1
   if not rem[e]:
    height[e]=1+max(height[y,u] for y in D[u]-{v})
    queue.append(e)
 for u,v in rem:
  incoming=[height.get((x,u)) for x in D[u]-{v}]
  if (u,v) in height:
   assert None not in incoming and height[u,v]==1+max(incoming,default=-1)
  else:assert None in incoming
 return height
def sample(D,u,v):
 # Build a past with a repeated oriented edge (a lasso in reverse order).
 path=[v,u];used={(v,u):0}
 while True:
  z=min(D[path[-1]]-{path[-2]})
  path.append(z)
  last=tuple(path[-2:])
  if last in used:return dict(reverse=path,repeat_from=used[last])
  used[last]=len(path)-2
def refine(t,D,c,b):
 # Static evaluator in the actual cube verifies all outgoing hot pairs.
 g=t[c][0];ports=[f'p{i}' for i in range(8)]
 lines=['model Fan { port '+vec(ports)+' compare = '+vec(g)+' }','line actualpair = line(p0,p5)',
  'read nil = [0]','read zero = '+vec([0]*8)]
 tests=[];records=[]
 for j,p in enumerate(ports):lines.append(f'case one{j} = [{p}]')
 for k,((a,j),dest) in enumerate(t[c][2].items()):
  assert dest==b
  w=ports.copy();w[j]=f'turn({ports[a]},{ports[j]})'
  lines.append(f'case fan{k} = '+vec(w))
  tests.append((True,f'force(nil,0,compare(p{a},one{j}),1)'))
  def comp(u,v):return sum((g[i]&v).bit_count()for i in range(8)if u>>i&1)%2
  basis=[1<<i for i in range(8)];basis[j]^=basis[a]
  h=[sum(comp(u,v)<<i for i,v in enumerate(basis)) for u in basis]
  perm=next(p for p in it.permutations(range(8)) if all(
   h[x].bit_count()==t[b][0][i].bit_count() and all((h[x]>>p[l]&1)==(t[b][0][i]>>l&1)for l in range(8))
   for i,x in enumerate(p)))
  records.append(dict(edge=[a,j],rows=h,transport=perm))
  for i,term in enumerate(w):
   lines.append(f'read r{k}_{i} = '+vec(h[i]>>l&1 for l in range(8)))
   tests.append((True,f'force(zero,0,other(compare({term},fan{k}),r{k}_{i}),0)'))
 checks('Fan',lines,tests)
 assert len({tuple(x['rows'])for x in records})==24
 save('fan',records)
def main():
 stats=[]
 for n,t in load().items():
  D=graph(t);h=times(D)
  counts=dict(sorted(Counter(h.values()).items()))
  print(n,counts,'unbounded',sum(map(len,D))-len(h))
  stats.append(dict(n=n,depth=counts,unbounded=sum(map(len,D))-len(h),bounded=[(a,b,h[a,b])for a,b in sorted(h)]))
  if n<8:continue
  c=cube(t);b,=D[c];C,=[x for x in components(D)if c in x]
  assert {(i,j):v for (i,j),v in h.items() if i in C}=={(c,b):0}
  # Banish the cube from the core. Attach exactly one forbidden triple.
  K=[d-{c} for d in D]
  trail=sample(K,b,c)
  save('counterpast',dict(cube=c,neighbor=b,past=trail,finite_suffix=[b,c,b]))
  print('unique bounded departure',c,b,trail)
  refine(t,D,c,b)
 save('depths',stats)
if __name__=='__main__':main()

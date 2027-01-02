"""Independent graph checks. No search.py canonicalizer or native formula in this verifier."""
from derive import *
import gzip,math
from collections import Counter
X=range(8)
def reorder(g,p):
 return tuple(int(''.join('1' if g[a]&(1<<b) else '0' for b in p[::-1]),2) for a in p)
def permutations(g):
 deg=list(map(int.bit_count,g))
 parts=[[i for i in X if deg[i]==k] for k in sorted(set(deg))]
 order=sum(parts,[])
 for factors in it.product(*(it.permutations(u) for u in parts)):
  yield tuple(sum(factors,()))
def basis(g):
 s={0}
 for row in g:s|={v^row for v in s}
 return len(s)
def load():return json.loads(gzip.decompress((data/'graph.json.gz').read_bytes()))
def verify(L):
 keys=set();counts=[1];shapes=[1];mass=0
 assert tuple(L[0]['rows']) in [reorder(G,p) for p in permutations(G)] or any(reorder(G,p)==tuple(L[0]['rows'])for p in it.permutations(X))
 assert L[0]['distance']==0
 for k,t in enumerate(L):
  g=tuple(t['rows']);d=t['distance']
  assert d>=0 and (k==0 or d>0 and L[k-1]['distance']<=d)
  assert all(0<=v<256 and not (v>>i&1)for i,v in enumerate(g))
  assert all((g[i]>>j&1)==(g[j]>>i&1)for i,j in it.combinations(X,2))
  assert basis(g)==256
  best=None;count=0
  for p in permutations(g):
   r=reorder(g,p)
   if best is None or r<best:best=r;count=1
   elif best==r:count+=1
  assert best not in keys;keys.add(best)
  H=t['autos']
  assert count==len(set(map(tuple,H)))==len(H)
  assert all(sorted(p)==list(X) and reorder(g,p)==g for p in H)
  mass+=40320//count
  assert sorted((a,j)for a,j,y,p in t['edges'])==[(a,j)for a in X for j in X if g[a]>>j&1]
  prev=[]
  for a,j,y,p in t['edges']:
   # Congruence by a column addition then a row addition.
   r=[x^(((x>>a)&1)<<j) for x in g];r[j]^=r[a]
   assert sorted(p)==list(X) and reorder(r,p)==tuple(L[y]['rows'])
   assert abs(L[y]['distance']-d)<=1
   if L[y]['distance']<d:prev.append(y)
  if k:
   assert prev
   counts.append(sum(counts[z] for z in prev));shapes.append(sum(shapes[z] for z in set(prev)))
 print('independent check',len(keys),mass,'effective arcs',sum(len(t['edges'])for t in L))
 return counts,shapes
if __name__=='__main__':
 T=load();N,P=verify(T)
 tree,=[i for i,r in enumerate(T)if len(r['edges'])==14]
 rich,=[i for i,r in enumerate(T)if len(r['autos'])==max(len(t['autos'])for t in T)]
 assert N[tree]==85 and P[tree]==51 and N[rich]==1447440
 stats=dict(distance_histogram=Counter(t['distance'] for t in T),labelled=sum(40320//len(t['autos'])for t in T),
   tree=tree,largest_group=rich,word_counts=N,shape_paths=P,
   cycles=[min(t['distance'] for t in T if len(t['edges'])<=2*(7+k)) for k in range(6)],
   versions={n:min(t['distance']for t in T if 40320<=n*len(t['autos'])) for n in (168,280,315,336,420,672,840)})
 save('census',stats);print('cycle caps',stats['cycles'],'label caps',stats['versions'])

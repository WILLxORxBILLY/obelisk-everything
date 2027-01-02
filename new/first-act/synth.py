"""Enumerate anonymous monomials. Native signed products decide which reorderings reverse the sign."""
from probes import *
def hyperbolic():
 pool=list(Z);xs=[];ys=[]
 while pool:
  x=pool[0];y=next(y for y in pool if B(x,y))
  xs.append(x);ys.append(y)
  pool=[a for a in pool if not B(x,a) and not B(y,a)]
 assert len(xs)==4
 return xs,ys
def shapes():
 for k in range(1,5):
  for r in range(1,k+1):
   edges=list(it.combinations(range(r),2))
   for counts in it.combinations_with_replacement(range(1,k+1),r):
    if sum(counts)!=k:continue
    perms=[a for a in it.permutations(range(r)) if tuple(counts[i] for i in a)==counts]
    for code in range(1<<len(edges)):
     edge={e for j,e in enumerate(edges) if code>>j&1}
     if sum(counts[i]*counts[j] for i,j in edge)%2==0:continue
     def move(a):
      return sum(1<<edges.index(tuple(sorted((a[i],a[j])))) for i,j in edge)
     if any(move(a)<code for a in perms):continue
     yield counts,sorted(edge),[a for a in perms if move(a)==code]
def synthesize():
 xs,ys=hyperbolic()
 h=['model Transport { case 1 }']
 for i in range(10):
  w='Z'*(i//2)+'XY'[i%2]+'I'*(4-i//2)
  h.append('word g%d = word("%s")'%(i,w))
 def word(items):
  return reduce(lambda a,b:f'enact({a},{b})',items)
 keys=set()
 def literal(x):
  if x not in keys:
   h.append('word w%d = '%x+word([f'g{i}' for i in range(10) if M[x]>>i&1]))
   keys.add(x)
  return 'w%d'%x
 tests=[]; records=[]
 for n,(counts,edge,auto) in enumerate(shapes()):
  grades=[xs[i]^reduce(xor,[ys[a] for a,b in edge if b==i],0) for i in range(len(counts))]
  assert all(not q[x] for x in grades)
  assert [(i,j) for i,j in it.combinations(range(len(counts)),2) if B(grades[i],grades[j])]==edge
  def product(a):return word([literal(grades[i]) for i in a for _ in range(counts[i])])
  first=product(auto[0])
  start=len(tests)
  for a in auto:
   name='s'+str(len(tests))
   h.append(f'read {name} = [enact(enact({product(a)},enact({first},"inv")),"sign")]')
   tests.append(f'force([0],0,{name},1)')
  records.append(dict(degree=sum(counts),counts=counts,edges=edge,grades=grades,permutations=auto,start=start))
 flips=collect('Transport',h,tests)
 for r in records:
  s=r.pop('start');r['flips']=flips[s:s+len(r['permutations'])]
  r['survives']=not any(r['flips'])
 keep=[r for r in records if r['survives']]
 assert len(keep)==3 and all(r['degree']==4 for r in keep)
 # Feed the surviving shapes back to a forced read and check the essential arity.
 # The gap from degree three to four is a property of this entire orbit table.
 n=len(records)
 h=[f'model Order {{ case {n} }}','read k = '+vec(r['degree'] for r in records),'read kept = '+vec(int(r['survives']) for r in records)]
 checks('Order',h,[(True,'force(k,2,kept,0)'),(True,'force(k,3,kept,0)'),(False,'force(k,4,kept,0)'),(False,'force(k,4,kept,1)')])
 save('shapes',records)
 print(len(tests),len(records),[(r['counts'],r['edges']) for r in keep])
if __name__=='__main__':synthesize()

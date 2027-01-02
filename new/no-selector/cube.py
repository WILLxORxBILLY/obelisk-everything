"""Acquire anonymous parent alternatives from the historical evaluator."""
from swap import *
from itertools import permutations
def sym(g):
 return [[sum(1<<p[i] for i in range(8)if x>>i&1)for x in range(256)]
         for p in permutations(range(8))if all((g[i]>>j&1)==(g[p[i]]>>p[j]&1)for i,j in combinations(range(8),2))]
def study(A,G,B,ordered=False):
 O=sorted({tuple(sorted({f[a]for f in G}))for a in A})
 ix={x:i for i,C in enumerate(O) for x in C}
 rules=[]
 for i,C in enumerate(O):
  z=C[0];H=[f for f in G if f[z]==z]
  seen=set();L=[]
  for x in A:
   if not B(x,z):continue
   y=x^z
   assert y in ix and B(x,y)
   if (x,y)in seen or (not ordered and (y,x) in seen):continue
   P={(f[x],f[y]) if ordered else tuple(sorted((f[x],f[y])))for f in H}
   seen.update(P)
   support=(1<<ix[x])|(1<<ix[y])
   if support>>i&1:continue
   L.append(dict(size=len(P),need=support,pairs=sorted(P)))
  rules.append(L)
 n=len(O);allbits=(1<<n)-1
 def unpack(m):return [i for i in range(n) if m>>i&1]
 def weight(m):return sum(len(O[i])for i in unpack(m))
 def solve(K):
  R=[sorted({p['need']for p in L if p['size']<=K})for L in rules]
  mandatory=sum(1<<i for i,L in enumerate(R)if not L)
  def grow(m):
   levels=[m]
   while True:
    add=sum(1<<i for i,L in enumerate(R) if not (m>>i&1) and any(t&m==t for t in L))
    if not add:return m,levels
    m|=add;levels.append(add)
  # Explore only inclusion-minimal seeds. Supersets have strictly greater cost.
  best=weight(allbits);winners=[];visits=0
  def rec(m,start):
   nonlocal best,winners,visits
   w=weight(m)
   if w>best:return
   visits+=1
   reach,levels=grow(m)
   if reach==allbits:
    if w<best:best=w;winners=[]
    winners.append(levels);return
   for i in range(start,n):
    if not reach>>i&1:rec(m|(1<<i),i+1)
  rec(mandatory,0)
  assert winners
  # A non-mandatory orbit can always be omitted by taking every other orbit as source.
  for i in range(n):assert (grow(allbits^(1<<i))[0]!=allbits)==bool(mandatory>>i&1)
  return dict(budget=K,forced=unpack(mandatory),forcedSize=weight(mandatory),best=best,plans=winners,visited=visits)
 return dict(orbits=O,rules=rules,prices=[solve(k)for k in sorted({1}|{p['size'] for L in rules for p in L})])
def main():
 g,r=acquire();G=sym(g);assert len(G)==48
 B=lambda x,y:(r[x]&y).bit_count()%2
 D=dict(rows=r)
 for name,A in [('Ports',closure(E,B)),('Full',list(X))]:
  for ordered in (False,True):
   key=name+('Ordered' if ordered else '')
   U=D[key]=study(A,G,B,ordered)
   O=U['orbits']
   for t in U['prices']:
    print(key,t['budget'],'forced',t['forcedSize'],[O[i][0]for i in t['forced']],'minimum',t['best'],'plans',len(t['plans']),[[C[0]for i,C in enumerate(O)if l[0]>>i&1]for l in t['plans'][:4]])
 save('cube',D)
if __name__=='__main__':main()

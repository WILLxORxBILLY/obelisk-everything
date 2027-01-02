"""Whole change. Grades are binary masks. Displayed historical cases are their duals."""
import json,itertools as it,collections
from functools import reduce
from operator import xor
from pathlib import Path
assert __debug__
def save(k,d):Path('evidence/'+k+'.json').write_text(json.dumps(d,separators=(',',':'),sort_keys=True)+'\n')
def span(g):
 out=[0]
 for a in g:out.extend([b^a for b in out])
 return out
def dot(a,b):return (a&b).bit_count()%2
class Bank:
 def __init__(self,rows):
  self.r=len(rows)
  self.E=[1<<i for i in range(self.r)]
  self.V=range(1<<self.r)
  self.mat=span(rows)
  self.B=[[dot(self.mat[x],y) for y in self.V]for x in self.V]
  self.q=[(x.bit_count()+sum(self.B[a][x&(a-1)]for a in self.E if x&a))%2 for x in self.V]
  assert len(set(self.mat))==len(self.V)
  assert all(self.q[x^y]==self.q[x]^self.q[y]^self.B[x][y] for x in self.V for y in self.V)
 def T(self,a,x):return x^(self.B[a][x]*a)
 def P(self,a,x):return (a^x)*self.B[a][x]
 def hot(self,a):return [x for x in self.V if self.B[a][x]]
 def pairs(self,a):return [[x,x^a]for x in self.hot(a)if x<x^a]
 def read(self,x,R):return sum(self.B[x][b]<<i for i,b in enumerate(R))
small=Bank([2,1])
four=Bank([2,1,8,4])
cube=Bank([22,41,73,134,97,146,148,104])
def rank(U):
 piv={}
 for x in U:
  while x:
   if x.bit_length()not in piv:piv[x.bit_length()]=x;break
   x^=piv[x.bit_length()]
 return len(piv)
def minimal():
 p=small;V=p.V;B=p.B;T=p.T
 perms=[];tests=[]
 for g in it.permutations(V):
  keep=all(B[g[x]][g[y]]==B[x][y]for x in V for y in V)
  below=all(B[z][g[x]]==B[z][x] or B[z][T(1,x)]!=B[z][x] for x in V for z in V)
  if keep:perms.append(g)
  if below:tests.append(g)
 assert len(perms)==6 and tests==[tuple(V),tuple(T(1,x)for x in V)]
 assert all(any(all(q[f[x]]==g[x]for x in V)for q in perms)for g in perms for f in perms)
 def trajectory(w,x):
  L=[x]
  for a in w:L.append(T(a,L[-1]))
  return L
 good=[]
 for k in (1,2,3):
  for w in it.product(range(1,4),repeat=k):
   y=trajectory(w,2)
   if any(i==j for i,j in zip(y,y[1:])):continue
   if all(trajectory(w,x)[-1]==T(1,x)for x in V):good.append((w,y))
 assert [len(w)for w,y in good].count(2)==0
 assert ((3,3,1),[2,1,2,3])in good
 print('Plane bijections 24, isometries',len(perms),'below whole',len(tests),'hot aliases',len(good))
 return dict(group=perms,below=tests,aliases=good)
def term(c):
 # columns are coefficients on independent a,b,x. Comparison rows are 00,01,10,11.
 # Such triples occur in rank six by adjoining fresh duals.
 leaves=[(i,)*4 for i in (1,2,4)]
 tables=[]
 for p,q in it.product(range(2),repeat=2):
  rows=span([2*c+4*p,c+4*q,p+2*q])
  tables.append([[dot(i,j) for j in range(8)]for i in rows])
 def op(j,u,v):
  return tuple((a^b,(a^b)*t[a][b],t[a][b]*a^b)[j]for t,a,b in zip(tables,u,v))
 D={tuple(sorted(leaves))}
 costs=[None,None];sizes=[];targets=[(4,4,5,4),(4,4,4,5)]
 for d in range(1,4):
  seen=set()
  for S in D:
   for i,u in enumerate(S):
    for k,v in enumerate(S):
     for j in range(3):
      if j<2 and k<i:continue
      z=op(j,u,v)
      if z in S or not any(z):continue
      if z in targets and costs[targets.index(z)]==None:costs[targets.index(z)]=d
      seen.add(tuple(sorted(S+(z,))))
  sizes.append(len(seen));D=seen
 a,b,x=leaves
 if c==0:
  lo=op(2,op(2,op(1,b,x),a),x)
  hi=op(2,a,lo)
 else:
  hi=op(2,op(0,a,op(1,b,op(0,a,x))),x)
  lo=op(2,op(1,op(2,b,x),op(0,a,x)),x)
 assert [lo,hi]==targets and costs==([3,None]if c==0 else [None,None])
 print('Uniform profile DAG c =',c,'sets',sizes,'minimum calls',[v or 4 for v in costs])
 return sizes
def classify(M):
 B=M.B;V=M.V;h=1
 hot=M.hot(h);l=M.pairs(h);p=len(l)
 totals=collections.Counter();cuts=collections.Counter()
 for mask in range(1<<len(hot)):
  S={x for i,x in enumerate(hot)if mask>>i&1}
  g=[x^h if x in S else x for x in V]
  def bit(x,y):return B[x][y]^B[g[x]][g[y]]
  same=all(g[g[x]]==x for x in V)
  defect=sum(bit(x,y) for x,y in it.combinations(V,2))
  assert same==(len(set(g))==len(V))==all((x in S)==(y in S)for x,y in l)
  assert defect==len(S)*(2*p-len(S))
  assert all(bit(x,y)==(B[h][x]*(y in S)^B[h][y]*(x in S)) for x in V for y in V)
  cut=tuple(bit(x,y)for x,y in it.combinations(V,2));cuts[cut]+=1
  totals['all']+=1;totals['invertible']+=int(same);totals['isometry']+=int(not defect)
 assert all(i==2 for i in cuts.values())
 assert totals==dict(all=4**p,invertible=2**p,isometry=2)
 print('Rank',M.r,dict(totals),'defects',len(cuts))
 return totals
def zero_cost(a):
 M=cube;E=M.E
 for k in range(6,9):
  for L in it.combinations(E,k):
   W=span(L+(a,))
   if all(M.B[a][b] or b in W for b in M.V):return L
 raise AssertionError
def quadcheck(M,a):
 B=M.B;q=M.q;hot=M.hot(a);u=hot[0];r=M.r;d=r-2
 pairs=M.pairs(a); reps=[s for s,t in pairs]
 K=[b for b in M.V if not B[a][b] and not B[u][b]]
 L=[]
 for k in K:
  if rank(L+[k])>len(L):L.append(k)
 assert len(L)==d and len(span(L))==len(K)==1<<d
 v,w=next((v,w)for v in L for w in L if B[v][w])
 probes=[(u,u^b)for b in L]+[(u^w,u^w^v)]
 # Test both signs for every fixed quadratic refinement charging the actor.
 R={};weights=collections.Counter()
 for t in M.V:
  if q[a]^B[t][a]!=1:continue
  z=[q[i]^B[t][i]for i in M.V]
  assert all(z[i]==z[j]for i,j in pairs)
  row=tuple(z[x]^z[y] for x,y in probes)
  assert row[L.index(v)]^row[-1]==1
  assert z[u]^z[u^v]^z[u^w]^z[u^v^w]==1
  if row in R:
   assert R[row][0]^t==a and all(z[x]^R[row][1][x] for x in hot)
  else:R[row]=(t,z)
  weights[sum(z[i]for i in reps)]+=1
 assert len(R)==len(reps)
 return dict(u=u,L=L,probes=probes,weights=weights,records=len(R))
def historical():
 M=cube;B=M.B;V=M.V;q=M.q
 assert all(M.mat[M.mat[i]]==i for i in V)
 A=[x for x in V if q[x]]
 assert len(A)==120
 n=0;price=collections.Counter();costs={};prom={}
 for a in V[1:]:
  l=M.pairs(a)
  assert len(l)==64
  rec=quadcheck(M,a)
  if a in A:
   assert sum(q[i]for i,j in l)==28
   h=zero_cost(a);price[len(h)]+=1;costs[a]=h
   assert len(h)==6+(M.mat[a].bit_count()>2)
  if a==32:prom=rec
  # Difference z of a strict intermediate from the starting point. Every possible z is audited.
  for z in V:
   total=sum(not B[a][s]and B[z][s] for s in V)
   assert total==(0 if z in (0,a)else 64)
   n+=1
 assert price=={6:20,7:100}
 # The canonical two-turn discriminator is unique.
 for M0 in (small,four):
  D=M0.B
  for u in M0.V[1:]:
   for v in M0.hot(u):
    W=[x for x in M0.hot(u) if D[v][x]]
    assert len(W)==len(M0.V)//4
    assert [z for z in M0.V if D[z][u]==D[z][v] and all(D[z][u]!=D[z][w]for w in W)]==[u^v]
 print('Historical directions 255, ordered (delta,z) checks',n,'hot pair selector',dict(price),'refinements per direction 128')
 return dict(E=M.E,dual=M.mat,Q=q,prices=costs,prom=prom,pairs=M.pairs(32))
if __name__=='__main__':
 data=dict(plane=minimal(),terms=[term(c) for c in (0,1)],masks=[classify(M)for M in [small,four]],chart=historical())
 save('results',data)

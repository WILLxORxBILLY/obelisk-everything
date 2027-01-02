"""Enumerate the complete set of totally singular four-spaces, then partition the 135 points."""
from collections import Counter
import sys,json,itertools
from pathlib import Path
sys.path.insert(0,'../floor48')
from charge import B,q
assert __debug__
D=json.load(open('hidden.json'))
H=set(map(int,D['hidden']));V=set(range(256));S={i for i in V if i and not q(i)}
levels=[{(0,)}]
for _ in range(4):
 L=set()
 for p in levels[-1]:
  for x in S.difference(p):
   if all(x^y in S for y in p):
    L.add(tuple(sorted((*p,*(x^y for y in p)))))
 levels.append(L)
 print(len(L),sorted(Counter(len(H.intersection(p)) for p in L).items()))
L=sorted(levels[-1]);masks=[sum(1<<x for x in p if x)for p in L]
U=sum(1<<x for x in S)
def solve(rem,rows):
 if not rem:return []
 if not rows:return
 a=(rem&-rem).bit_length()-1
 for i in rows:
  t=masks[i]
  if t>>a&1:
   z=solve(rem^t,[j for j in rows if not t&masks[j]])
   if z is not None:return [i]+z
sol=solve(U,list(range(len(L))))
print('Spread',sol)
pools=[[x for x in L[i] if x in H]for i in sol]
print(pools)
def cosets(p):
 return [len(H.intersection(v))for v in {tuple(sorted(x^y for y in p))for x in V}]
print('Linear hist',Counter(tuple(sorted(cosets(p)))for p in L))
def basis(p):
 r=[];s={0}
 for x in p:
  if x not in s:r.append(x);s|={x^y for y in s}
 return r
print([basis(p)for p in pools])
print('one',next(basis(p)for p in L if len(H.intersection(p))==12))
assert len(pools)==9 and set().union(*map(set,pools))==H and sum(map(len,pools))==100
assert all(not B(x,y) for P in pools for x in P for y in P)
assert all(len(cosets(s))==16 and min(cosets(s))>=4 for s in L)
def orth(p):return sorted(x for x in V if all(not B(x,y)for y in p))
for i in [4,3,2]:
 cs=Counter()
 for s in sorted(levels[i]):
  bs=basis([x for x in orth(s) if q(x)])
  cs[len(bs)]+=1
  if i==2 and s==min(levels[i]):row=bs;kernel=s
 print('charged span for kernel dimension',i,cs)
 assert set(cs)==[{6},{4},{0}][i-2]
print('charged six',row,kernel,len([x for x in cosets(kernel) if x]))
def turn(i,x):return x^(i*B(i,x))
tags={x:j for j,k in enumerate(sol)for x in L[k] if x}
assert set(tags)==S
part=tags
layers=[]
while True:
 layers.append(len(set(part.values())))
 keys={}
 b={x:keys.setdefault(tuple(part[z]for z in [x]+[turn(1<<i,x)for i in range(8)]),len(keys))for x in sorted(S)}
 if len(keys)==layers[-1]:break
 part=b
print('Tag refinement',layers)
assert layers[-1]==135
unseen=set(itertools.product(S,S))
orbits=[]
while unseen:
 p=min(unseen);unseen.remove(p);queue=[p]
 for x,y in queue:
  for i in [1<<i for i in range(8)]:
   z=(turn(i,x),turn(i,y))
   if z in unseen:queue.append(z);unseen.remove(z)
 orbits.append((p,len(queue)))
print('Ordered pair orbits',orbits)
assert len(orbits)==3 and all(z[1]%135==0 for z in orbits)
for p,n in orbits:
 if p[0]!=p[1]:assert 135%(1+n//135)!=0
data=dict(spread=[L[i] for i in sol],charged=row,kernel=kernel,orbits=orbits,layers=layers,
 sizes=[dict(Counter(len(H.intersection(p)) for p in a)) for a in levels])

# Retain a four-bit panel address and refine its exact futures.
src=Path('Closure.obl').read_text().split('case fused')[0].replace('model Closure','model Spread')
def arr(a):return '['+','.join(map(str,a))+']'
def domain():
 for x in sorted(S):
  a,b=D['pairs'][x]
  yield f'other(g{a},g{b})'
src+='case person = '+arr(domain())+'\n'
def tag(z):return arr('r'+str(z)+'b'+str(i)for i in range(4))
for j in range(9):
 for i in range(4):
  vals=[tags[turn(1<<(j-1),x) if j else x]>>i&1 for x in sorted(S)]
  src+=f'read r{j}b{i} = '+arr(vals)+'\n'
for i in range(8):src+=f'read c{i} = compare(p{i},person)\n'
ops=arr('turn(p'+str(i)+')'for i in range(8))
ids=arr('c'+str(i)for i in range(8))
nxt=arr('r'+str(z)+'b'+str(i)for z in range(9)for i in range(4))
src+='\n'.join([f'refute perp({tag(0)})',f'prove perp({nxt})',f'refute covers({tag(0)},c0)',f'prove derive({ids},r0b0)',
 f'prove compile(person,{tag(0)},{ops},135)',f'refute reuse(person,{tag(0)},{ops})',f'prove reuse(person,{ids},{ops})',f'prove reversible(person,{ids},r0b0,{ops})'])+'\n'
Path('Spread.obl').write_text(src)
from charge import J
assert all(B(j,1<<i)==(i==k) and q(j)for i in range(8)for k,j in enumerate(J))
w=[1,8,32,64,128,23]
assert B(1,2) and B(3,4) and B(7,16) and all(map(q,w))
assert orth(w)==sorted([0,J[1]^J[2],J[1]^J[4],J[2]^J[4]])
assert not any(map(q,orth(w)))
assert all(any(map(q,orth(w[:i]+w[i+1:]))) for i in range(6))
assert all((tags[turn(i,x)]!=tags[x])==bool(B(i,x)) for i in range(256) if q(i) for x in S)
print('Three hit products',w,'kernel',orth(w),'all 16200 one-turn tag changes certified')
data.update(cheap=w,cheapKernel=orth(w))
Path('panels.json').write_text(json.dumps(data,separators=(',',':'))+'\n')

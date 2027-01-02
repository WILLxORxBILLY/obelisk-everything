"""Independent replay of every ordered grade path and two label-preserving diamonds."""
from bank import *
from itertools import permutations
s=(57,72,96,121,132,147,186,205,241,249)
def diamond():
 assert s in charts()
 z,g,b,w=s,roll(s,32),roll(s,64),roll(roll(s,32),64)
 assert w==roll(b,32) and all(tx(tx(x,32),64)==tx(tx(x,64),32)for x in V)
 assert [q[2]for q in [z,g,b,w]]==[96,242,244,102]
 assert [proj(q[2])for q in [z,g,b,w]]==[8,12,9,13]
 assert all(par(q[2]&a) for q in [z,g,b,w]for a in [32,64])
 assert all(12 not in map(proj,q)for q in [z,b,w])
 assert proj(g[2])==((proj(z[2])&3)|(proj(w[2])&28))
 return [z,g,b,w]
H=[64,22,32,134]
def cube():
 c=next(z for z in charts()if 100 in z)
 assert all(a in A and par(100&a)for a in H)
 assert all(not par(beta[a]&b)for a in H for b in H)
 d=[proj(beta[a])for a in H];assert d==[1,2,4,16]
 paths=[];out=set();cost=Counter()
 for w in permutations(H):
  z=c;r=[100]
  for a in w:
   assert par(r[-1]&a)
   z=roll(z,a);r.append(z[c.index(100)])
  out.add(z)
  v=list(map(proj,r));assert len(set(v))==5
  good=tuple(sorted(set(v)&set(map(proj,S))));cost[good]+=1
  paths.append(dict(w=w,x=r,v=v))
 assert len(out)==1 and len(cost)==4 and len(set(tuple(sorted(t['v'])) for t in paths))==24
 for m in span(d):
  codes={(r['v'][0]&~m)|(r['v'][-1]&m)for r in paths}
  assert codes=={proj(100)^m}
  for r in paths:
   assert ((proj(100)^m)in r['v'])==any(plus(proj(beta[a])for a in r['w'][:k])==m for k in range(5))
 print('Permutations',len(paths),'terminal charts',len(out),'exact visit sets',len(paths),'accepted restrictions',dict(cost))
 return dict(base=c,actors=H,delta=d,records=paths)
def align():
 from itertools import combinations_with_replacement,product
 masks={0:[0],1:[1],2:[2],3:[0,1,2]}
 counts=Counter()
 for h in ([8,12,13],[8,9,13]):
  for spec in product(masks,repeat=5):
   L=[[j for j in masks[r]if (h[j]^12)&(1<<i)==0]for i,r in enumerate(spec)]
   ts=[z for z in combinations_with_replacement(range(3),5)if all(a in v for a,v in zip(z,L))]
   if any(not v for v in L):assert not ts;continue
   w=0
   for v in L:
    w=next((i for i in v if i>=w),3)
   if w==3:assert not ts;continue
   assert ts and (L[0][0]==L[-1][-1])==all(z[0]==z[-1]for z in ts)
   assert bool(set.intersection(*map(set,L)))==any(z[0]==z[-1]for z in ts)
   counts[len({z[0]==z[-1]for z in ts})]+=1
 assert counts[2]>0
 print('Two diamonds, 2048 placement menus tested, attained verdict counts',dict(sorted(counts.items())))
if __name__=='__main__':
 align()
 dump('orders',dict(pair=diamond(),four=cube()))

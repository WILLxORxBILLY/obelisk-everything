"""Run within closing in the Master IV checkout with both peer snapshots available."""
import subprocess as sp,json,sys
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter,defaultdict,deque
from functools import cache
assert __debug__
def git(*a):return sp.check_output(['git',*a],text=True).strip()
def save(name,x):
 t=json.dumps(x,ensure_ascii=False,indent=1)+'\n'
 if '--write' in sys.argv:Path(name).write_text(t)
 else:assert Path(name).read_text()==t
def refs(p):return {k:v for v,k in map(str.split,Path(p).read_text().splitlines())}
a,b=refs('../peers/refs.tsv'),refs('refs.tsv')
assert a.keys()<=b.keys()
J='refs/heads/research/joint-acquisition-frontier-20261231'
seen=set();ledger=[]
for k,v in sorted(b.items()):
 if a.get(k)==v:continue
 p=a.get(k,a[J])
 assert git('merge-base',p,v)==p
 log=git('log','--reverse','--format=%H %s',p+'..'+v).splitlines()
 seen.update(t[:40] for t in log)
 paths=git('diff','--no-renames','--name-only',p,v).splitlines()
 ledger.append(dict(ref=k,base=p,previous=a.get(k),tip=v,commits=log,paths=len(paths)))
save('delta.json',ledger)
print(len(b),'heads',len(ledger),'changes',len(b)-len(a),'new',len(seen),'distinct commits',sum(r['paths'] for r in ledger),'net paths counted by head')
M=json.loads(Path('../data/machine.json').read_text())
G=M['G'];S=set(range(1,256))-set(G);H=set(M['hidden']);L=set(M['local'])
@cache
def B(x,y):return sum((w&y).bit_count() for j,w in enumerate(M['rows']) if x>>j&1)%2
def T(a,x):return x^(a*B(a,x))
def eta(x,y):return ((x&y).bit_count()+sum(B(k,y&(k-1)) for k in axes if x&k))%2
axes=tuple(1<<i for i in range(8))
planes={tuple(sorted((x,y,x^y))) for x,y in combinations(G,2) if B(x,y)}
assert len(planes)==1120
print('orientation',sorted(Counter((int(t in G),sum(not (B(t,x) or B(t,y)) for x,y,_ in planes)) for t in range(1,256)).items()))
def lengths(starts,actors):
 dist={x:0 for x in starts}
 q=deque(starts)
 while q:
  x=q.popleft()
  for a in actors:
   y=T(a,x)
   if y not in dist:
    q.append(y);dist[y]=dist[x]+1
 assert set(dist)==S
 return dist
for actors in [axes,G]:
 print('sharp seed 26, actors',len(actors),'distance',sorted(Counter(lengths([26],actors).values()).items()))
print('full stock eccentricities',Counter(max(lengths([x],G).values()) for x in sorted(S)))
pairs={side:sorted(q for q in planes if set(q)<=set(M[side])) for side in 'AC'}
triples=set();lines=[]
for x in pairs['A']:
 for y in pairs['C']:
  m=[[x[(i+j)%3]^y[(i+2*j)%3] for j in range(3)] for i in range(3)]
  assert len({w for row in m for w in row})==9
  rows=m+list(zip(*m))
  assert sum(eta(g,h) for g,h,k in rows)%2==1
  for g,h,k in rows:
   assert not B(g,h) and g^h==k and {g,h,k}<=H
   triples.add(tuple(sorted((g,h,k))))
  lines.append([tuple(sorted(q)) for q in rows])
print('triangle grids',len(lines),'lines',len(triples))
image={};seq={}
for i,w in enumerate(triples):
 assert not any(all(T(a,t) in L for t in w) for a in G)
 wins=[]
 for a in G:
  v=[T(a,t) for t in w]
  if sum(t in L for t in v)<1:continue
  for b in G:
   if all(T(b,t) in L for t in v):wins.append((a,b))
 seq[w]=wins
print('length-two words per line',Counter(map(len,seq.values())))
def bundle(targets):
 R=defaultdict(int)
 for i,c in enumerate(targets):
  for w in seq[c]:R[w]|=1<<i
 t={0:[]}
 for mask,w in sorted({m:word for word,m in R.items()}.items()):
  for m,v in list(t.items()):
   if m|mask not in t or len(t[m|mask])>1+len(v):t[m|mask]=v+[w]
 return Counter(m.bit_count() for m in R.values()),t[63]
ans=[bundle(c) for c in lines]
print('grid solutions by size',Counter(len(w) for k,w in ans),'multiplicities',ans[0][0])
baseline=[[26,120,98],[99,24,123],[121,96,25]]
base=[tuple(sorted(c)) for c in baseline+list(zip(*baseline))]
print('base ordered grid solution',bundle(base))
P={167,136,13,184,53,138,128,42,113,229}
print('base reads from ten',[[w for w in seq[t] if set(w)<=P]for t in base])
def bounded(targets):
 R=defaultdict(int)
 for i,c in enumerate(targets):
  for w in seq[c]:R[w]|=1<<i
 m=[(set(w)-P,x,w) for w,x in R.items()]
 return min((len(a|b),i,j) for a,x,i in m for b,y,j in m if (x|y)==63)
ab=[bounded(c) for c in lines]
print('two-word addenda',Counter(z[0] for z in ab),bounded(base))
allwords=Counter(w for s in seq.values() for w in s)
print('lines per word',Counter(allwords.values()))
print('raw',[(w,[j for j,x in enumerate(base) if w in seq[x]]) for w in bundle(base)[1]+list(bounded(base)[1:])])
def extra(targets):
 R=defaultdict(int)
 for i,c in enumerate(targets):
  for w in seq[c]:R[w]|=1<<i
 m=[(set(w)-P,x,w) for w,x in R.items()]
 return sorted(set(next(iter(a|b)) for a,x,i in m for b,y,j in m if (x|y)==63 and len(a|b)==1)),min(len(set(i+j))for a,x,i in m for b,y,j in m if (x|y)==63)
print('extra possibilities and minimum unrestricted stock',extra(base))
for w in bounded(base)[1:]:
 print('observable route',w)
 for j,z in enumerate(baseline+list(zip(*baseline))):
  if w not in seq[tuple(sorted(z))]:continue
  out=[]
  for x in z:
   s=0
   for a in w:
    if B(a,x):
     s^=eta(a,x)
     x^=a
   out.append((-1)**s*x)
  print(j,out)
print('per-grid multiplicities',Counter(tuple(sorted(k.items())) for k,_ in ans))
# Distinct product panels reachable with the ten commissioned actors.
A=set(y for y in M["A"] if not y in G and y)
C=set(y for y in M['C'] if not y in G and y)
loc=[{x,y,x^y} for x in A for y in C]
assert all(sum(c<=set(r)for r in loc)==1 for c in loc)
for x in A:
 for y in C:assert sum((x^y) in r for r in loc)==1
def front(actors):
 table={a:[T(a,y) for y in range(256)] for a in actors}
 start=tuple(sorted(L))
 seen={start:()};queue=deque([start]);choices={}
 while queue:
  current=queue.popleft();w=seen[current]
  hit=sum((set(c)<=set(current))<<i for i,c in enumerate(base))
  assert hit.bit_count()<=4
  if hit and hit not in choices:choices[hit]=w
  for a in sorted(actors):
   v=tuple(sorted(table[a][x] for x in current))
   if v not in seen:seen[v]=w+(a,);queue.append(v)
 # Convert to word taking original context into product panel.
 costs=min((len(i)+len(j),max(len(i),len(j)),i[::-1],j[::-1]) for x,i in choices.items() for y,j in choices.items() if (x|y)==63)
 print(len(actors),'actors, reachable panels',len(seen),'minimum total, depth, reversed words',costs)
 ways={0:(0,0,[])}
 for mask,w in choices.items():
  for k,(d,n,t) in list(ways.items()):
   val=(d+len(w),n+1,t+[w[::-1]])
   if k|mask not in ways or val<ways[k|mask]:ways[k|mask]=val
 print('arbitrary settings',ways[63], 'least depth',max(min(len(w) for k,w in choices.items() if k>>j&1) for j in range(6)))
 return costs
assert front(P|{95})[:2]==(4,2)
assert front(P)[:2]==(9,5)
assert [v for v in G if not any(B(v,x) for x in (167,136,13,184,53,138))]==[95,148,203]
# Guard against accidental changes to the recorded minima.
assert len(planes)==1120 and len(lines)==100 and len(triples)==600
assert {len(s) for s in seq.values()}=={72}
assert all(k==Counter({1:72,2:108,4:36}) and len(w)==2 for k,w in ans)
assert extra(base)==([95],3)
assert {k for k,x in enumerate(base) if (53,95) in seq[x]}=={1,2,3,5}
assert {k for k,x in enumerate(base) if (53,113) in seq[x]}=={0,4}
graph=json.loads(Path('graph.json').read_text())
assert all(any('/'+v['tip']+'/' in n['source'] for n in graph['nodes']) for v in ledger)
assert all(any(n['id']==e[k] for n in graph['nodes']) for e in graph['edges'] for k in ['from','to'])
print(len(graph['nodes']),'statements',len(graph['edges']),'links')

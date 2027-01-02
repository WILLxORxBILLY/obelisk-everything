"""Lifting all signed relabellings needed in the proof with actual charged actors."""
from probes import *
from pathlib import Path
from collections import deque
def trans(a,x):return x^(a*B(a,x))
def orbit(root,actors):
 reached={root};Q=deque([root])
 while Q:
  x=Q.popleft()
  for a in actors:
   v=trans(a,x)
   if v not in reached:Q.append(v);reached.add(v)
 return reached
charged=[x for x in V if q[x]]
def checks_full():
 assert orbit(E[0],E)==set(charged)
 prefix=[];steps=[]
 for j in range(4):
  pool=[x for x in Z if x not in prefix and all(B(x,y)==(i==0) for i,y in enumerate(prefix))]
  ops=[a for a in charged if all(not B(a,x) for x in prefix)]
  assert orbit(pool[0],ops)==set(pool)
  steps.append([pool[0],len(pool),len(ops)]);prefix.append(pool[0])
 # For a path on four vertices, search only the path span.
 shape=next(r for r in json.loads((data/'shapes.json').read_text()) if len(r['grades'])==4 and len(r['edges'])==3 and not r['survives'] and len(r['permutations'])==2)
 g=tuple(shape['grades']);target=tuple(g[i] for i in shape['permutations'][1])
 actors={m:reduce(xor,[x for i,x in enumerate(g) if m>>i&1],0) for m in range(1,16)}
 assert len(set(actors.values()))==15
 Q=deque([g]);words={g:[]}
 while target not in words:
  t=Q.popleft()
  for m,a in actors.items():
   if not q[a]:continue
   y=tuple(trans(a,x) for x in t)
   if y not in words:words[y]=words[t]+[m];Q.append(y)
 masks=words[target]
 # Remaining killed shapes admit a transposition exchanging two hot twins.
 for r in json.loads((data/'shapes.json').read_text()):
  if r['survives'] or r==shape:continue
  t=r['grades']
  assert any(f and sum(i!=j for i,j in enumerate(a))==2 and
    any(B(x,y) and [trans(x^y,v) for v in t]==[t[i] for i in a] for x,y in it.combinations(t,2))
    for a,f in zip(r['permutations'],r['flips']))
 # On the native seed all nonzero subgroup labels form one orbit under its stabilizer.
 # Construct stabilizer loops by Schreier edges of a section on 4320 signed rays.
 seed0=tuple(sorted(seed.items()))
 def step(a,t):return tuple(sorted((x^a,m^C[a][x]) if Btab[a][x] else (x,m) for x,m in t))
 Btab=[[C[a][x]^C[x][a] for x in V] for a in V]
 section={seed0:tuple(seed)};Q=deque([seed0]);linked={i:{i} for i in seed}
 while Q:
  t=Q.popleft()
  for a in E:
   y=step(a,t);transport=tuple(v^(a*Btab[a][v]) for v in section[t])
   if y not in section:section[y]=transport;Q.append(y)
   else:
    back=dict(zip(section[y],seed))
    for i,v in zip(seed,transport):linked[i].add(back[v])
 assert len(section)==4320
 block={next(i for i in seed if i)}
 for _ in range(15):block|=set.union(*(linked[i] for i in block))
 assert block==set(seed)-{0}
 # Native turn and produce on every path letter and the current grades.
 h=base+['read zero = [0,0,0,0]'];tests=[];t=g
 for j,m in enumerate(masks):
  a=actors[m];assert q[a]
  for op in ['turn','produce']:
   outs=[trans(a,x) if op=='turn' else (x^a if B(a,x) else 0) for x in t]
   name='out'+op[0]+str(j)
   h.append('case '+name+' = '+vec(f'{op}({expr(a)},{expr(x)})' for x in t))
   for i,v in enumerate(E):
    key=f'w{name}_{i}'
    h.append('read '+key+' = '+vec(B(v,x) for x in outs))
    tests.append((True,f'force(zero,0,other({key},compare(p{i},{name})),0)'))
  t=tuple(trans(a,x) for x in t)
 assert t==target
 checks('ReversePath',h,tests)
 save('orbits',dict(charged=len(charged),extensions=steps,path_masks=masks,seed_orbit=len(section),stabilizer_orbit=sorted(block)))
 print(steps,masks,len(section),len(block))
if __name__=='__main__':checks_full()

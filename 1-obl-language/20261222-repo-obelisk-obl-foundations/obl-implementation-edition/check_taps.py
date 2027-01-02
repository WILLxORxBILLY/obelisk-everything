"""Validate emitted circuit independently. Generate finite Lean tests for all distinct transitions and pure nodes."""
import json,re,hashlib
from pathlib import Path as P
from frames import ask,origin,gram
r=json.load(open('taps.json'));src=P('TwoTap.obl').read_bytes();dig=hashlib.sha256(src).hexdigest()
native=json.load(open('TwoTap.receipt.json'))['payload'];assert dig==native['input']['source_sha256']
vals=native['result']['values']
lean=['''import Init
set_option autoImplicit false
namespace Tap
def index (i j : Nat) : Nat := (if i = 0 then 0 else if i = 1 then 4 else if i = 2 then 7 else 9) + (j-i-1)
def bit (w i j : Nat) : Nat := (w >>> (index (min i j) (max i j))) &&& 1
def moved (w j a b : Nat) : Nat :=
  if a == j && b == j+1 then 1
  else if a == j then bit w a b ^^^ bit w (a+1) b
  else if b == j then bit w a b ^^^ bit w a (b+1)
  else if a == j+1 then bit w j b
  else if b == j+1 then bit w a j
  else bit w a b
def step (w j : Nat) : Nat :=
  if bit w j (j+1) == 0 then w else
  moved w j 0 1 + 2 * moved w j 0 2 + 4 * moved w j 0 3 + 8 * moved w j 0 4 +
  16 * moved w j 1 2 + 32 * moved w j 1 3 + 64 * moved w j 1 4 +
  128 * moved w j 2 3 + 256 * moved w j 2 4 + 512 * moved w j 3 4
''','-- Source '+dig]
arcs=set();table=[]
for e in r:
 w=e['world'];F=origin
 assert e['diagnostic']==list(map(int,'3233210' if e['answer'] else '2210132'))
 assert e['public']==[1,e['answer']] and e['record']==[e['answer'],e['replies'][4],e['replies'][6]] and w>>2&1==e['answer']
 for i,(j,b) in enumerate(zip([2,1]+e['diagnostic'],e['public']+e['replies'])):
  u=gram(w,F);R,F=ask(w,F,[j]);v=gram(w,F);assert R==[b];arcs.add((u,j,b,v))
  if i==1:assert v==e['checkpoint'];checkpoint=F
 for j in range(4):
  R,F=ask(w,checkpoint,[j]);v=gram(w,F);u=e['checkpoint'];arcs.add((u,j,R[0],v));assert [R[0],v]==e['successors'][j]
  table.append([1]+e['record']+[j%2,j//2]+[(k>>t)&1 for k in [u,v] for t in range(10)]+R)
assert len(set(tuple(t[1:6]) for t in table))==32
for i,(w,j,b,v) in enumerate(sorted(arcs)):
 lean.append(f'theorem s{i} : bit {w} {j} {j+1} = {b} ∧ step {w} {j} = {v} := by decide +kernel')
def mask(col):return sum(b<<i for i,b in enumerate(col))
names=['unit','answer','fifth','seventh','low','high']+['expected'+str(i) for i in range(21)]
expected=dict(zip(names,map(mask,zip(*table))))
env={};used={};steps=0;checks=0
output=['pre'+str(i) for i in range(10)]+['next'+str(i)for i in range(10)]+['observed']
lines=src.decode().splitlines()
assert lines[0]=='model TwoTap { case ['+','.join('r'+str(i) for i in range(32))+'] }'
for line in lines[1:]:
 if line.startswith('read '):
  n,x=line[5:].split(' = ');assert n not in env
  if x.startswith('['):
   col=json.loads(x);assert len(col)==32 and set(col)<={0,1} and mask(col)==expected[n];v=expected[n];used[n]={n}
  elif '(' in x:
   op,a,b=re.fullmatch(r'(change|other)\((\w+),(\w+)\)',x).groups()
   v=env[a]&env[b] if op=='change' else env[a]^env[b];used[n]=used[a]|used[b]
   sym='&&&' if op=='change' else '^^^'
   lean.append(f'theorem g{steps} : (({env[a]} : Nat) {sym} {env[b]}) = {v} := by decide +kernel');steps+=1
  else:v=env[x];used[n]=used[x]
  env[n]=v;assert v==mask(vals[n]),n
 elif checks<21:
  n=output[checks];assert line==f'prove force(unit,1,other({n},expected{checks}),0)' and env[n]==expected['expected'+str(checks)]
  assert used[n]<=set(names[:6 if checks>=10 else 4])
  checks+=1
 else:
  mode,keys=[('prove','answer,fifth,seventh'),('refute','answer,fifth'),('refute','answer,seventh'),('refute','fifth,seventh')][checks-21]
  assert line==mode+' covers(['+keys+'],['+','.join(output[:10])+'])'
  groups={}
  for t in table:groups.setdefault(tuple(t[names.index(k)] for k in keys.split(',')),set()).add(tuple(t[6:16]))
  assert all(len(v)==1 for v in groups.values())==(mode=='prove')
  checks+=1
assert checks==25
lean+=['#print axioms s0','#print axioms g0','end Tap']
P('TwoTap.lean').write_text('\n'.join(lean)+'\n')
print(len(arcs),'distinct local transition checks,',steps,'gate checks,',checks,'matched commands,',len(env),'matched names')


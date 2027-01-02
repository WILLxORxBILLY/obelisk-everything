"""Run in the intake directory with the path to historical obelisk-lang."""
from collections import Counter
from pathlib import Path
from itertools import combinations,combinations_with_replacement
from functools import cache
from tempfile import TemporaryDirectory
from hashlib import sha256
import subprocess as sp,sys,json,re
assert __debug__
reader=Path(sys.argv[1]).resolve()
def check(f,s):
 if '--write' in sys.argv:Path(f).write_text(s)
 else:assert Path(f).read_text()==s,f
def native(name,s):
 check(name+'.obl',s)
 with TemporaryDirectory() as d:
  f=Path(d,'program.obl')
  for inv in [0,1]:
   r=s if not inv else re.sub('(?m)^(prove|refute) ',lambda m:'refute ' if m[1]=='prove' else 'prove ',s)
   f.write_text(r)
   def invoke():
    p=sp.run([reader,'run',f],capture_output=True)
    assert p.returncode==2*inv,(p.returncode,p.stdout[:200],p.stderr[:200])
    return p.stdout
   out=invoke()
   assert invoke()==out
   x=json.loads(out)['payload']
   assert x['input']['source_sha256']==sha256(r.encode()).hexdigest()
   z=x['result']['judgments']
   assert z and all(j['satisfied']!=inv for j in z)
   if not inv:values=x['result']['values']
   print(name,len(z),'twice exit',2*inv,sha256(out).hexdigest())
 return values
def git(*cmd):return sp.check_output(['git',*cmd],text=True)
s=git('show','5126de602ee8c76404b40bd308d129bc5d60979d:new/joint-acquisition-frontier/core-concordance-v1/Concordance.obl')
start=s[:s.index('read p0_1')].strip()+'\n'
v=native('Seed',start)
H=[sum((sum(v['r'+str(i)][k] for i in range(8) if x>>i&1)%2)<<k for k in range(10)) for x in range(256)]
assert len(set(H))==256 and all(not x.bit_count()%2 for x in H)
odd=[m for m in range(1,1024) if m.bit_count()%2 and all(not (m&h).bit_count()%2 for h in H)]
assert odd==[481,542]
G=[x for x,h in enumerate(H) if h.bit_count()%4==2]
A,C=[[x for x in G if H[x]&k==H[x]] for k in odd]
print('blocks',odd,'charged local lines',A,C)
B=[[((x&y).bit_count()%2) for y in H] for x in H]
assert G==json.loads(Path('../../quaternion/data/machine.json').read_text())['G']
# Derive all 120 available actors from the supplied eight alone.
axes=[1<<i for i in range(8)]
table=[[B[i][j] for j in axes] for i in axes]
code=['model Calibration {','port ['+','.join('p%d'%x for x in axes)+']','compare = '+str(table),'}']
seen=set(axes);trajectory=[8]
while len(seen)<120:
 for a,b in combinations(sorted(seen),2):
  if B[a][b] and a^b not in seen:
   seen.add(a^b);code.append('p%d = produce(p%d,p%d)'%(a^b,a,b))
 assert len(seen)>trajectory[-1]
 trajectory.append(len(seen))
assert seen==set(G)
print('produced',trajectory)
panels={
 'free':[185,119,3,110,14,103,153,104,91,246],
 'charged':[27,238,122,148,104,39,2,5,4,140,50],
 'local':[27,97,104,134,245,252,1,2,4,7,32,35],
 'signed':[4,2,211,178,53,136,17,148,232,218,64,8],
 'localSigned':[27,97,104,122,134,148,157,238,1,2,3,4,5,32,34,39]}
assert [x for x in panels['free'] if x not in G]==[153,246]
assert all(set(p)<=seen for n,p in panels.items() if n!='free')
assert all(set(panels[n])<=set(A+C) for n in ('local','localSigned'))
S=[x for x in range(1,256) if x not in G]
planes=sorted({tuple(sorted([x,y,x^y])) for x,y in combinations(S,2) if not B[x][y]})
assert len(planes)==1575
def cost(p,w):return sum(any(B[r][v] for v in w) for r in p)
for key,panel in panels.items():
 D=[(cost(panel,[v]),v) for v in range(1,256)]
 d=min(k for k,v in D if v in G);e=min(cost(panel,w)for w in planes)
 assert min(d,e)>=3
 assert min(D)[0]==(3 if key.endswith(('Signed','signed')) else 2)
 def defect(row):
  w=[x for x in range(1,256) if all(not B[x][r] for r in row)]
  assert len(w)<=1 and all(x in S for x in w)
  return len(w)
 losses=Counter(defect([v for k,v in enumerate(panel) if k not in ij]) for ij in combinations(range(len(panel)),2))
 print(key,'charged distance',d,'plane distance',e,'signed',min(D)[0],'deletions zero or line',sorted(losses.items()))
# Local-only and one mixed row controls. The shared mixed row can be standardized by relabeling both cells.
r=next(x for x in G if (H[x]&481).bit_count()==2 and (H[x]&542).bit_count()==4)
for mask,lines in zip(odd,[A,C]):
 W=[v for v in range(1,256) if H[v]&mask==H[v]]
 def side(p):
  return min(cost(p,[x])for x in lines)>=3 and all(cost(p,w)>=3 for w in planes if set(w)<=set(W))
 assert not any(side(p)for p in combinations_with_replacement(lines,5))
 assert not any(side(p+(r,))for p in combinations_with_replacement(lines,4))
 admissible=[p for p in combinations_with_replacement(lines,5) if side(p+(r,))]
 always=[p for p in admissible if any(not cost(p+(r,),[t]) for t in W)]
 print('one mixed',mask,r,'surviving local 5-multisets',len(admissible),'never full rank',len(always))
 if mask==542:assert len(always)==len(admissible)==6
 assert not any(min(cost(p,[t]) for t in W)>=3 for p in combinations_with_replacement(lines,5))
# Native search on the complete collision types for the 11-reader boundary.
# A grade difference may be singular. Encode each as the difference of two produced actors.
def endpoints(x):return next((a,a^x)for a in G if a^x in seen)
world=[(0,0)]+[(x,0)for x in G]+[(x,y)for x,y,z in planes]
def listing(seq):return '['+','.join(map(str,seq))+']'
for i,side in enumerate('xy'):
 q=[endpoints(w[i]) for w in world]
 for j in range(2):code.append('case '+side+str(j)+' = '+listing('p%d'%l[j]for l in q))
code+=['read bad = '+listing([0]+[1]*(len(world)-1))]
P=panels['charged']
for t in P:
 for s in 'xy':
  code+=['read '+s+str(t)+' = other(compare(p%d,%s0),compare(p%d,%s1))'%(t,s,t,s)]
 code+=['read b%d = other(other(x%d,y%d),change(x%d,y%d))'%((t,)*5)]
for r in (2,3):
 for loss in combinations(P,r):
  live=[v for v in P if v not in loss]
  if r==3 and min(cost(live,w) for w in world[1:]):continue
  code+=['%s covers(%s,bad)'%('prove' if r==2 else 'refute',listing('b%d'%v for v in live))]
  if r==3:
   print('one more loss',loss,'first collision',next(w for w in world[1:] if not cost(live,w)))
   break
vals=native('TwoLoss','\n'.join(code)+'\n')
for t in P:assert vals['b%d'%t]==[cost([t],w)for w in world]
print('all 1695 elementary alternatives agree with the two-charge native encoding')
with TemporaryDirectory() as d:
 exe=Path(d,'polar')
 sp.run(['g++','-std=c++17','-O3','polar.cpp','-o',exe],check=True)
 out=sp.check_output([exe],text=True)
 assert out==Path('polar.log').read_text()
print('polar enumeration',list(map(sum,zip(*(list(map(int,t.split()))[4:]for t in out.splitlines()[1:])))))

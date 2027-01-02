"""An exact reversible counter on the original charged eight-port register."""
from functools import reduce
from pathlib import Path
from itertools import product
import json,sys
assert __debug__
sys.path.insert(0,str(Path.cwd()))
import schedule as sc
base=Path('../present50/Section.obl').read_text().split('case lhs')[0]
mat=json.loads(base.split('compare = ')[1].splitlines()[0])
B=[sum(x<<i for i,x in enumerate(r))for r in mat]
assert B==[22,41,73,134,97,146,148,104]
def p(i,x):return (x&B[i]).bit_count()%2
def T(i,x):return x^(p(i,x)<<i)
def Q(x):return (x.bit_count()+sum(p(i,x%2**i)for i in range(8)if x>>i&1))%2
word=[0,1,2,5,7]
def act(x,w):
 out=[x]
 for i in w:
  x=T(i,x);out.append(x)
 return out
assert act(8,[1,2,5])==[8,10,14,46]
orb=[46]
for _ in range(6):orb.append(act(orb[-1],word)[-1])
assert orb.pop()==46 and len(set(orb))==6 and all(Q(x)for x in orb)
assert len({reduce(int.__xor__,[x for i,x in enumerate(orb)if a>>i&1],0)for a in range(64)})==64
table=[]
for i,x in enumerate(orb):
 f,g=act(x,word),act(x,word[::-1])
 assert f[-1]==orb[(i+1)%6] and g[-1]==orb[i-1] and p(3,x)==(i==2)
 assert all(Q(y) for y in f+g)
 table.append(dict(m=i,grade=x,forward=f,inverse=g,test=p(3,x)))
# Actual prefixes reaching every (a,b) with unissued, locally legal x proposal
witness=[]
for a,b in product(range(3),range(4)):
 s=0;path=[]
 def step(j):
  global s
  assert sc.options(s)[0]>>j&1
  s|=1<<j
  assert not sc.doomed(s)
  path.append(j)
 for i in range(a):step(12*i)
 for j in range(1,b+1):
  i=(2+j)%3
  for off in (1,2,3):step(12*i+off)
  if i<a:
   for off in(4,5):step(12*i+off)
 assert sc.options(s)[0]>>24&1
 v=int(sc.doomed(s|1<<24))
 assert v==table[(a-b)%6]['test']
 witness.append(dict(a=a,b=b,prefix=path,veto24=v))
print('Orbit',orb,'X then U restores every state. Prefixes',len(witness))
Path('monitor.json').write_text(json.dumps(dict(word=word,states=table,witness=witness))+'\n')
# Compute the orbit as actual total turns. No observation table for the forward action.
s=base.replace('model Section','model Orbit')
s+='''g10 = produce(g2,g8)
g14 = produce(g4,g10)
g46 = produce(g32,g14)
'''
names=[]
for i in range(6):
 n='g46' if not i else names[-1]
 for j,k in enumerate(word):
  nn='a'+str(i)+'b'+str(j)
  s+=nn+' = turn(p'+str(k)+','+n+')\n'
  n=nn
 names.append(n)
assert len(names)==6
def case(n,L):return 'case '+n+' = ['+','.join(L)+']\n'
a=['g46']+names[:-1]
seen={46:'g46'};q=[46]
for x in q:
 for j in word:
  y=T(j,x)
  if y not in seen:
   seen[y]='z'+str(y);q.append(y)
   s+=seen[y]+' = turn(p'+str(j)+','+seen[x]+')\n'
print('Intermediate closure',len(q))
s+=case('site',a)+case('forward',names)+case('expect',a[1:]+a[:1])
s+='read veto = [0,0,1,0,0,0]\nread v = compare(p3,site)\nread zero = other(v,v)\n'
for i in range(8):
 s+=f'read c{i} = compare(p{i},site)\nread d{i} = other(compare(p{i},forward),compare(p{i},expect))\n'
s+='''prove force(zero,0,other(v,veto),0)
prove derive([v],veto)
refute reuse(site,v,[turn(p0),turn(p1),turn(p2),turn(p5),turn(p7)])
prove reuse(site,[c0,c1,c2,c3,c4,c5,c6,c7],[turn(p0),turn(p1),turn(p2),turn(p5),turn(p7)])
'''
for i in range(8):s+=f'prove force(zero,0,d{i},0)\n'
lines=s.splitlines()
reuse=[l for l in lines if 'reuse(' in l]
s='\n'.join(l for l in lines if l not in reuse)+'\n'
Path('Orbit.obl').write_text(s)
r=s.split('case site')[0].replace('model Orbit','model Interior')+case('site',list(seen.values()))
r+='read v = compare(p3,site)\n'
for i in range(8):r+=f'read c{i} = compare(p{i},site)\n'
Path('Interior.obl').write_text(r+'\n'.join(reuse)+'\n')

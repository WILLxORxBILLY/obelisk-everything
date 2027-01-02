"""Emit the positive-production application and finite F12 panels."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from charge import *
def emit(n,L):
 Path(n+'.obl').write_text('\n'.join(L)+'\n')
 print(n,sum(l.startswith(('prove ','refute '))for l in L))
def col(tag,arr):return 'read '+tag+' = ['+','.join(map(str,arr))+']'
def cases(tag,arr):return 'case '+tag+' = ['+','.join(arr)+']'
def name(x):return 'g'+str(x)
t=load('tour8')
actors=load('panel')['actors']
src=Path('../gate/native/Nine.obl').read_text().splitlines()[1:5]
assert json.loads(src[2].split("=")[1])==[[B(x,y) for y in I]for x in I]
L=[src[0].replace('Nine','Tour'),*src[1:]]
for i in range(8):L.append(name(1<<i)+' = p'+str(i))
tree={3:(1,2),160:(32,128),176:(16,160),184:(8,176),188:(4,184),252:(64,188)}
for i,(a,b)in tree.items():L.append(f'g{i} = produce(g{a},g{b})')
for i in V[1:]:
 if i not in tree and i not in I:
  a=i&-i
  L.append(f'g{i} = other(g{a},g{i-a})')
L+=[cases('before',map(name,t)),cases('after',[f'turn(g{a},g{x})'for a,x in zip(actors,t)]),
 cases('made',[f'produce(g{a},g{x})'for a,x in zip(actors,t)])]
L+=['read z = other(compare(p0,before),compare(p0,before))']
for k in range(8):
 L+=[col('expected'+str(k),[B(1<<k,x)for x in t[1:]+t[:1]])]
 for case in ['after','made']:
  L+=[f'prove force(z,0,other(expected{k},compare(p{k},{case})),0)']
L+=['read parity = compare(g255,before)','read nextBit = compare(g255,after)',
  col('repair',[int(a in (3,252))for a in actors]),'prove force(z,0,other(other(parity,nextBit),repair),1)',
  'refute covers(parity,repair)','refute reuse(before,parity,[turn(g1)])']
for k in range(8):L.append(f'read s{k} = compare(p{k},before)')
ids='['+','.join('s'+str(i)for i in range(8))+']'
ops='['+','.join('turn(g'+str(i)+')' for i in I+[3,252])+']'
L+=['prove covers('+ids+',repair)','prove reuse(before,'+ids+','+ops+')','prove reversible(before,'+ids+',parity,'+ops+')']
emit('Tour',L)
R=load('stock')['stages']
z=[row for stage in R for row in stage['trials']]
w=lambda k:[int(any(a+b==k and o for a,b,*_,o in v))for *_,v in z]
L=['model Readout { case 216 }']+[col('h'+str(k),w(k))for k in range(3)]
L+=[col('yes',[int(p>=0) for i,j,p,s,v in z])]+[col('s'+str(k),[int(s==k)for i,j,p,s,v in z])for k in range(3)]
L+=['read zero = other(h2,h2)','prove force(zero,0,other(h2,yes),0)','prove force(h2,1,h1,"free")',
 'refute covers(h2,s1)','refute derive([h2,h1],s0)','prove covers([h2,h1,h0],[s0,s1,s2])',
 'prove derive([h2,h1,h0],s1)','prove force(zero,0,other(other(h2,h1),s2),0)','prove force(zero,0,other(other(h1,h0),s1),0)']
emit('Readout',L)
L=['model Context { case 255 }',col('charge',[q(x)for x in V[1:]]),col('sign',[int(sum(1-2*B(a,d)for a in M)>0)for d in V[1:]]),
 col('lost',[int(255==x)for x in V[1:]]),'read mag = other(lost,lost)',
 'refute covers(mag,charge)','prove force(mag,0,charge,"free")','prove covers(sign,charge)','prove derive([sign],charge)',
 'refute covers(charge,lost)','prove force(charge,0,lost,"free")']
emit('Context',L)

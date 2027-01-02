"""Realize exact reader lists as productive F18 words on one resident."""
from contrast import *
from base import call,head,expr,vec
from itertools import combinations
def run():
 d=6
 hot=[x for x in V if B(x,d)]
 # Partition the hot affine half into mutually silent fours.
 flags=[]
 for x in H:
  if not B(d,x) and x!=d and all(not B(x,v) for v in flags):
   span={0,d}
   for a in flags:span|={b^a for b in span}
   if x not in span:flags.append(x)
   if len(flags)==3:break
 assert len(flags)==3
 W={0}
 for x in flags:W|={t^x for t in W}
 cells=[];remaining=set(hot)
 while remaining:
  a=min(remaining)
  u,v=[w for w in sorted(W) if w and not B(a,w)][:2]
  c=[a,a^u,a^v,a^u^v]
  assert all(not B(x,y) for x,y in combinations(c,2)) and set(c)<=remaining
  cells.append(c);remaining.difference_update(c)
 def baseline(n):
  word=[];res=Counter({x:n for x in U})
  for x in U:
   if not B(x,d):
    z=max((v for v in U if B(v,d) and B(v,x)),key=lambda v:res[v])
    assert res[z]>=2
    word.extend([z]+[x]*n+[z]);res[x]=0;res[z]-=2
  for x,num in sorted(res.items()):word.extend([x]*num)
  assert len(word)==120*n
  return word
 # Singular w=6 needs a temporary departure from 6 to see its own profile.
 c=next(x for x in U if B(x,d))
 single=baseline(24);idx=single.index(c)+1
 value=d
 for x in single[:idx]:value^=x
 assert B(value,d)
 single[idx:idx]=[d]*960
 multi=baseline(16)+sum(cells,[])*15
 logs=[]
 for w,s in [(single,1),(multi,64)]:
  assert len(w)==3840 and len(set(w)&H)==s
  state=d;path=[]
  for x in w:
   assert B(x,state);state^=x;path.append(state)
  assert state==d
  freq=Counter(w)
  assert sum(freq[x] for x in H)==960
  scores=[sum(n*score(x,v) for x,n in freq.items()) for v in V]
  assert min(scores)==(-768 if s==1 else 128)
  logs.append(dict(word=w,state=path,score=scores))
 # Native local edge certificate, repeated edges are factored out.
 edges=sorted({(x,y) for l in logs for x,y in zip(l['word'],[d]+l['state'][:-1])})
 for pos in range(0,len(edges),128):
  E=edges[pos:pos+128]
  L=head+['case out = '+vec('turn('+expr(x)+','+expr(y)+')' for x,y in E),'read zero = '+vec([0]*len(E))]
  for j in range(8):
   L+=['read wanted%d = '%j+vec(B(1<<j,x^y) for x,y in E),
       'read gap%d = other(wanted%d,compare(p%d,out))'%(j,j,j),'prove force(zero,0,gap%d,0)'%j]
  call('Tour%d'%(pos//128),L)
 print('edges',len(edges))
 print('productive closed words',[len(l['word']) for l in logs],'isotropic directions',flags)
 save('tour.json',dict(logs=logs,flags=flags,cells=cells))
if __name__=='__main__':run()

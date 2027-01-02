"""A second conserved quantity detects partial gates. No extra native rule."""
from itertools import permutations,product,combinations
from pathlib import Path
from collections import Counter
import json
assert __debug__
D=json.load(open('../contact51/wires.json'));G=D['gates']
F=json.load(open('flux.json'));q=dict(zip(F['letters'],F['solutions'][0]));q.update(enumerate(F['weights']))
def extend(m,a):
 c=dict(zip('ABCabc',a));labels={}
 for g in G:
  u,v=(c[k]for k in g['args'])
  w=(u+v)%m if m>0 else u^v
  if not w or labels.setdefault(g['value'],w)!=w:return
  c[g['id']]=w
 return c
def search(m):return [a for a in product(range(1,abs(m)),repeat=6) if extend(m,a)]
sol={m:search(m)for m in(2,3,4,-4,5)}
assert [len(r)for r in sol.values()]==[0,0,0,6,4]
assert sol[-4]==[t+t for t in permutations(range(1,4))]
print('Nowhere zero solutions',[(k,len(v))for k,v in sol.items()])
C=extend(-4,sol[-4][0])
def part(i,lst):
 args=G[i]['args']+[i];t=b=0
 for j in lst:
  t^=C[args[j]];b+=(1 if j<2 else -1)*q[args[j]]
 return t,b%3
paths=[];cnt=Counter();partial=[]
for g in G:
 i=g['id'];args=g['args']+[i];cl=[C[x]for x in args]
 assert sorted(cl)==[1,2,3]
 assert part(i,[0,1,2])==(0,(int(i%12==0)-int(i%12==3))%3)
 for m in range(1,7):
  event=[j for j in range(3) if m>>j&1]
  b,t=part(i,event)
  assert b
  partial.append([i,m,b,t]);cnt[(b,t)]+=1
 for order in permutations(range(3)):
  states=[part(i,order[:k])for k in range(4)]
  assert all((z==0)==(k==0 or k==3)for k,(z,t) in enumerate(states))
  paths.append(dict(gate=i,order=order,states=states))
print('Every gate on the same native line. Distinct partial masks',sum(cnt.values()),'distribution',sorted(cnt.items()))
# Two gates have all colours, hence suitable singleton partial writes always cancel.
# At the empty cut the following two locally eligible gates can share no dependency.
witness=None
for i,j in combinations([g['id']for g in G if not g['deps']],2):
 if G[i]['value']==G[j]['value']:continue
 for k,l in product(range(3),repeat=2):
  b,t=part(i,[k]);B,T=part(j,[l])
  if b==B and (t+T)%3 and i%12 not in (0,3)and j%12 not in (0,3):
   witness=[i,k,j,l,b,(t+T)%3];break
 if witness:break
print('Two neutral gates give a spurious nonzero step',witness)
assert witness
# Reconstruct ordered arguments, including fixed-point changes in the leaf roles.
M=json.load(open('../contact51/return.json'))['walks'][-1]['receipt']['cert']
W=json.load(open('../contact51/family.json'))['fixed']
R=json.load(open('../present50/boot.json'))['rules']
assert len(W)==36
fixed=[]
for i,(_,_,hi,lo)in enumerate(M):
 for word in [hi,lo]:
  st=[]
  for s in word:
   if s!='*':
    j=(ord(s.upper())-65+i)%3
    a=chr((65 if s.isupper()else 97)+j);st.append((s.upper(),a));continue
   y,v=st.pop();x,u=st.pop();name,sw=R[x+y];a=[v,u]if sw else[u,v]
   k=len(fixed)
   assert sorted(v for v in a if type(v)==int)==sorted(G[k]['deps'])
   fixed.append(a);st.append((name,k))
  assert len(st)==1
def sig(i):return [W[x]if type(x)==int else x for x in fixed[i]]+[W[i]]
assert sig(3)==sig(17) and W[9]==W[11]
print('Stationary',fixed[3],fixed[17],sig(3),'and',fixed[11],W[9],W[11])
Path('seal.json').write_text(json.dumps(dict(solutions=sol,colors=[C[i]for i in range(36)],paths=paths,partial=partial,overlap=witness,
  fixed=fixed,fixedValues=W),separators=(',',':'))+'\n')

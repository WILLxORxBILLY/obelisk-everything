from native import run
from itertools import permutations
from math import prod
from connected import insert
masks=[[30,241,97,33,3,14,6,2],[30,241,49,17,111,22,18,2]]
def chart(M):
 def B(i,j):return sum(bin(M[k]&j).count('1') for k in range(8) if i>>k&1)%2
 def q(i):return (bin(i).count('1')+sum(bin(M[k]&i&((1<<k)-1)).count('1') for k in range(8) if i>>k&1))%2
 W=set(range(256));S={1<<i for i in range(8)}
 assert all(B(i,i)==0 and all(q(i^j)==q(i)^q(j)^B(i,j) for j in W) for i in W)
 assert all(insert(basis,x) for x in M)
 rounds=[len(S)]
 while True:
  T=S|{i^j for i in S for j in S if B(i,j)}
  if T==S:break
  S=T;rounds.append(len(S))
 assert S=={x for x in W if q(x)} and len(S)==136
 assert all(sum(B(i,j) for j in S)==72 for i in S)
 autos=sum(all(B(1<<p[i],1<<p[j])==(M[i]>>j&1) for i in range(8) for j in range(i)) for p in permutations(range(8)))
 assert autos==1
 print('edges',sum(bin(i).count('1') for i in M)//2,'closure',rounds,'autos',autos)
 basis_new=[];factors=[]
 while len(W)>4:
  Z=sorted(x for x in W if x and not q(x));a=Z[0]
  Y=[y for y in Z if B(a,y)];b=Y[0]
  basis_new.extend([a,b]);factors.extend([len(Z),len(Y)])
  W={x for x in W if not B(a,x) and not B(b,x)}
 assert all(q(x) for x in W if x)
 basis_new+=sorted(W-{0})[:2];factors.append(6)
 def image(i):
  out=0
  for j,v in enumerate(basis_new):
   if i>>j&1:out^=v
  return out
 assert len({image(i) for i in range(256)})==256
 print('basis',basis_new,'factors',factors,'count',prod(factors))
 return [image(i) for i in range(256)],B,q
basis={};A,b,q=chart(masks[0])
basis={};C,c,h=chart(masks[1])
p=[A[C.index(i)] for i in range(256)]
assert all(h(i)==q(p[i]) and all(c(i,j)==b(p[i],p[j]) for j in range(256)) for i in range(256))
print('B seed in A coordinates',[p[1<<i] for i in range(8)])
print('both',2*394813440,'fixed origin root',2*394813440//136)
records=[[x for x in range(256) if q(x)],[p[i] for i in range(256) if h(i)]]
assert records[0]==sorted(records[1])
# common completed graph after transport, followed by a demand for the old no-branch choice
x=run('origins',[('finite',dict(records=[records[0]]*2,targets=[3,2],probes=[[M[3]>>4&1 for M in masks]]))])[0]
assert x['repair']['minimum']==1

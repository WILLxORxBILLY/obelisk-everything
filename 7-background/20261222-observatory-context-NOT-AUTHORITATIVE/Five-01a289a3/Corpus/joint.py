from itertools import product
from math import comb
from fractions import Fraction as Q
from native import run
S=list(product(range(8),range(2),range(2)))
I,F,A,R=[[S.index(h(*p)) for p in S] for h in [lambda r,t,g:(r,t,g),lambda r,t,g:(r,t^g,g),lambda r,t,g:(r,t,g^1),lambda r,t,g:(r,t,0)]]
def unpack(r,t,g):
 h=r//4+2*(t^g);x=(g,g^(r&1),g^((r>>1)&1))
 return h,x
V=[unpack(*p) for p in S];assert len(set(V))==32
public=[(h%2,x[0]^x[1],x[0]^x[2]) for h,x in V]
coupled=[a+(h//2^x[0],) for a,(h,x) in zip(public,V)]
steps=[]
for rec in [public,coupled]:
 for acts in [[I,A,R],[I,A,R,F]]:
  steps.append(('finite',dict(records=list(map(list,rec)),actions=acts,targets=list(range(32)))))
checks=run('joint',steps)
assert [q['memory']['states'] for q in checks]==[8,8,16,32]
for q in checks:print('classes',q['memory']['states'])
for acts in [[I,F],[I,F,R],[I,F,R,A]]:
 m=[1]*32;cost=[];a,b=1,1
 for n in range(18):
  cost.append(sum(m))
  assert cost[-1]==[32,16*(n+2),16*(a+b)][len(acts)-2]
  m=[max(sum(m[j] for j,t in enumerate(f) if t==i) for f in acts) for i in range(32)]
  a,b=a+b,a
 print('slots',cost)
for n in range(1,50,2):
 p=sum(Q(comb(n,j)*3**(n-j),4**n) for j in range(n//2+1))
 print(n,float(p),float(32*p*p))
 if 32*p*p>31:break

from native import run
from itertools import combinations,product
from collections import Counter
import json
trade=json.load(open('../Derivations/data/trade.json'))
assert Counter(z for z,x in trade)=={-1:192,1:192}
assert len({tuple(sorted(x)) for z,x in trade})==384
for degree in range(9):
 counts=Counter()
 for z,x in trade:
  for a in combinations(sorted(x),degree):counts[a]+=z
 assert (any(counts.values())==(degree==8))
 print('trade',degree,'tested',len(counts),'differences',sum(bool(v) for v in counts.values()))
def parity(w):return bin(w).count('1')%2
def cuts(k):
 E=list(combinations(range(k),2))
 return sorted(set(sum((((x>>i)^(x>>j))&1)<<b for b,(i,j) in enumerate(E)) for x in range(1<<k)))
problems=[]
for k in (3,5):
 M=1<<(k*(k-1)//2);c=cuts(k)
 C={0}
 for t in range(1,4):
  C={x|y for x in C for y in c}
  visible={0}
  for x in C:
   j=x
   while j:visible.add(j);j=(j-1)&x
  print(k,t,'rank',len(visible),'masks',len(C))
  if t==(1 if k==3 else 2):
   assert set(range(M))-visible=={M-1}
   priors=[[x for x in range(M) if parity(x)==b] for b in (0,1)]
   for mask in C:
    assert Counter(x&mask for x in priors[0])==Counter(x&mask for x in priors[1])
   a,b=next((a,b) for a in C for b in c if a|b==M-1)
   flag=(a&-a) if M>512 else 0
   for w in sorted({0,flag}):
    V=[x for x in range(M) if x&flag==w]
    problems.append(('finite',dict(records=[x&a for x in V],targets=[parity(x) for x in V],probes=[[x&b for x in V]])))
R=run('sparse',problems)
assert all(v['repair']['minimum']==1 for v in R)
for n in (3,5,9):
 E=set(combinations(range(n),2));extra=set(combinations(range(11),2))-E
 assert all(len(set().union(*((E-{a})|{b})))>n for a in E for b in extra)
 print('minimal clique',n,'exchanges',len(E)*len(extra),'atoms per law',2**(len(E)-1))

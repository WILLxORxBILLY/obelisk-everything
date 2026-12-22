from native import run
from itertools import combinations,product
from collections import Counter
from math import comb,isqrt
import json,csv,hashlib
from pathlib import Path
base=Path('../../location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/three-costs/intrinsic-access/unmarked')
M=[30,241,97,33,3,14,6,2]
def row(x):
 r=0
 for i in range(8):
  if x>>i&1:r^=M[i]
 return r
B=[[bin(row(x)&y).count('1')%2 for y in range(256)] for x in range(256)]
S=[1<<i for i in range(8)]
def closure(s):
 s=set(s);done=set()
 while s!=done:
  u=s-done
  done=s;s=s|{a^b for a in u for b in done if B[a][b]}
 return s
C=closure(S);assert len(C)==136
P=[[(1,2,4),(1,3,7),(1,5,7),(2,3,5),(2,4,7),(3,4,5)],
   [(1,2,7),(1,3,5),(1,4,7),(2,3,4),(2,4,5),(3,5,7)]]
pairs=[(8,9),(16,17),(32,34),(64,66),(128,130)]
signed=[]
for j,triples in enumerate(P):
 for seed in triples:
  assert closure(seed)=={1,2,3,4,5,7}
  for bits in product(range(2),repeat=5):
   a=sorted(seed+tuple(e[b] for e,b in zip(pairs,bits)))
   assert closure(a)==C
   signed.append([(-1)**(j+sum(bits)),a])
assert len({tuple(a) for _,a in signed})==384
Path('data/trade.json').write_text(json.dumps(signed))
for i in range(9):
 d=Counter()
 for s,a in signed:
  for u in combinations(a,i):d[u]+=s
 print(i,len(d),sum(bool(v) for v in d.values()))
 assert (i==8 and all(abs(v)==1 for v in d.values())) or (i<8 and not any(d.values()))
# Check the product character with the eighth answer, after any number of repeated queries.
D=[1,2,4,8,16,32,64,128]
counts=[sum(s*3**len(set(a)&set(D[:n])) for s,a in signed) for n in range(9)]
assert counts==[0]*8+[256];print('all yes gap',counts[-1],'/',192*4**8)
# Every ordered pair of points occurs as a single exchange difference by transvections along positive edges.
def walk(src,dst):
 if src==dst:return []
 if B[src][dst]:return [(src,dst)]
 p=next(p for p in C if B[src][p] and B[p][dst])
 return [(src,p),(p,dst)]
edges=set()
for dst in C:
 a,b=2,3
 for x,y in walk(2,dst):
  z=x^y
  a,b=[u^(z if B[u][z] else 0) for u in (a,b)]
 assert a==dst
 edges.add((a,b))
# Orbit breadth-first search of exchange edges.
new={(2,3)};seen=set()
while new:
 seen|=new
 new={(a^(z if B[a][z] else 0),b^(z if B[b][z] else 0)) for a,b in new for z in C}-seen
assert len(seen)==136*72
print('ordered positive differences',len(seen))
# The census files are inputs. Recheck every listed representative and orbit arithmetic.
g=394813440
d={r['id']:r for r in csv.DictReader((base/'shapes.csv').open())};p={r['id']:r for r in csv.DictReader((base/'placements.csv').open())}
assert set(d)==set(p) and len(p)==2701
for i,r in d.items():
 a=list(map(int,p[i]['charges'].split()))
 assert closure(a)==C
 assert [sum(B[x][y]<<j for j,y in enumerate(a)) for x in a]==[int(r['r'+str(j)]) for j in range(8)]
 assert int(r['placements'])*int(r['automorphisms'])==g
m=sum(int(r['placements']) for r in d.values());assert m==786036917376
print('origins',m,'7 bound',comb(136,7),'quantum lower',isqrt(m)+1,'bits',(m-1).bit_length())
for f in ['placements.csv','shapes.csv']:print(f,hashlib.sha256((base/f).read_bytes()).hexdigest())
# Test a concrete record in the native engine. This checks separation, not the rank proof.
def profile(A):
 return sum(1<<i for i,x in enumerate(sorted({v for _,a in signed for v in a})) if x in A)
r=run('eight',[('finite',dict(records=[counts[:8],counts[:8]],targets=[0,1],probes=[[0,counts[-1]]])),('finite',dict(records=[profile(a) for s,a in signed],actions=[list(range(len(signed)))],targets=list(range(len(signed)))))])
assert r[0]['repair']['minimum']==1 and r[1]['memory']['states']==384

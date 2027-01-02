from itertools import combinations,product,permutations
from collections import Counter,defaultdict
import csv,hashlib,json
from pathlib import Path
d=list(csv.DictReader(open('../obl-reconciliation-20261220/joined/rulings.tsv'),delimiter='\t'))
ls=(Path.home()/'Documents/Archives/Obelisk/recovery-collection/recovered-indexed-sources/theory/current-source/RULINGS.jsonl').read_bytes().splitlines(keepends=True)
assert len(d)==len(ls)==54 and all(hashlib.sha256(l).hexdigest()==a['line_sha256'] for l,a in zip(ls,d))
print('October',len(ls))
def B(x,y):return (((x&85)<<1 | (x&170)>>1)&y).bit_count()%2
def T(a,x):return x^(a if B(a,x) else 0)
pairs=list(combinations(range(4),2))
def rep(p,q):return 1<<(2-len(set(p)&set(q)))
m={}
hits=Counter()
for a,b,c in product([1,2,4],repeat=3):
 i,j=a^b,b^c
 assert i^j==m.setdefault((i,j),a^c)==a^c
 hits[i,j]+=1
print('chain constraints',len(m),sum(hits.values()),Counter(hits.values()))
assert len(m)==16
assert {rep(pairs[0],p) for p in pairs}=={1,2,4}
assert {rep(pairs[0],p) for p in pairs if rep((1,2),p)==2}=={1,2,4}
pack=lambda z:(z&1)|((z>>1)&2)
for a,b in m:
 x,y=pack(a),pack(b)
 assert (x^y)==pack(a^b) and B(x,y)==(a&b).bit_count()%2
def f(x,y):
 a,b=x>>1,x&1
 c,d=y>>1,y&1
 return a*c^b*d^a*d
for x,y,z in product(range(4),repeat=3):
 assert f(x,y)^f(y,x)==B(x,y)
 assert f(x,y)^f(x^y,z)==f(y,z)^f(x,y^z)
 assert f(x,x)==int(x!=0)
print('signed lift ok')
for a,b,c in product([0,1],repeat=3):
 assert (a^((a^b)&(a^c)))==(a+b+c>=2)
 assert (c^(a&(b^c)))==(b if a else c)
 assert ((a*(-1)**b)!=a)==(a&b)
def cls(q,acts,n):
 sig=[(q>>x)&1 for x in range(n)]
 out=[len(set(sig))]
 while True:
  tabs={};sig=[tabs.setdefault((sig[x],*(sig[w[x]] for w in acts)),len(tabs)) for x in range(n)]
  if len(tabs)==out[-1]:return tuple(out)
  out.append(len(tabs))
def orbit_table(r):
 V=range(1<<r);moves=[[T(a,x) for x in V] for a in V[1:]]
 assert all(w[w[x]]==x and B(w[x],w[y])==B(x,y) for w in moves for x,y in product(V,repeat=2))
 hist=Counter()
 for q in range(1<<len(V)):
  steps=cls(q,moves,len(V));hist[steps]+=1
  assert steps[-1]==(1 if q in (0,(1<<len(V))-1) else 2 if q in (1,(1<<len(V))-2) else len(V))
 print('all Boolean targets rank',r,hist)
orbit_table(2)
orbit_table(4)
for a in ([1],[1,2]):
 print('AND at C',a,cls(8,[[T(z,x) for x in range(4)] for z in a],4))
def span(V):
 s={0}
 for x in V:s|={z^x for z in s}
 return frozenset(s)
def layers(d):
 W={frozenset({0})};yield W
 for i in range(d):
  W={s.union(z^x for z in s) for s in W for x in range(1,2**d) if x not in s}
  yield W
# even subsets of eight modulo all-ones: keep final position empty, append parity to 7th
pairs={x for x in range(1,64) if x.bit_count() in (1,2,5,6)}
splits=set(range(1,64))-pairs
sub=list(layers(6))
print('kernel census',list(map(len,sub)),sum(map(len,sub)))
for W in pairs,splits,pairs|splits:
 i,N=max((i,sum(not(s&W) for s in S))for i,S in enumerate(sub)if any(not(s&W) for s in S))
 print('required',len(W),'width',6-i,'optimal kernels',N)
 assert (len(W),6-i,N) in [(28,3,30),(35,4,56),(63,6,1)]
# four-dimensional alternating tables on named inputs
ranks=Counter()
for z in range(64):
 rows=[0]*4
 for b,(i,j) in enumerate(combinations(range(4),2)):
  if z>>b&1:rows[i]|=1<<j;rows[j]|=1<<i
 ranks[len(span(rows))]+=1
print('span sizes',ranks)
assert ranks=={1:1,4:35,16:28}
for h in range(3):
 sig=[]
 for x in range(16):
  S=[x]
  def apply(x,a):return x^a if (x&~a).bit_count()%2 else x
  for _ in range(h):S=[apply(u,a) for a in (0,1,2,4,8) for u in S]
  sig.append(tuple(u>>3 for u in S))
 print('depth',h,'classes',len(set(sig)))
 assert len(set(sig))==[2,4,16][h]
# 3-block transports with even rows
rows=[0,3,5,6]
def rho(x):return ((x<<1)&7)+(x>>2)
def step(t):a,b,c=t;return rho(c),a,b
for s in product(rows,repeat=3):
 if not any(s):continue
 t=step(s);i=1
 while t!=s:t=step(t);i+=1
 assert i==9
print('9-cycles',63//9)


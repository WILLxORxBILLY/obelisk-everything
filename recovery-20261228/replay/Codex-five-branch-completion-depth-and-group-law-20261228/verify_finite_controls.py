# Independent finite controls for the pinned source receipts. No archived script imported.
from pathlib import Path
from itertools import combinations,product
from collections import Counter
from fractions import Fraction
import json,re,random,heapq
ROOT=Path(__file__).resolve().parent
rows=json.loads((ROOT/'SOURCE-INDEX.json').read_text())
def source(ref,suffix):
 r=next(x for x in rows if x['ref']==ref and x['path'].endswith(suffix))
 return (ROOT/r['blob']).read_text()
beal='d5db814c3fba7244e09a0b856e2c6ce5ab3b1da7'
s=source(beal,'/B16Seven.lean')
A,*Bs=[list(map(int,re.search(r'def '+name+r' : List Int := \[([^\]]+)\]',s).group(1).split(','))) for name in ['A','B59','B61','B71']]
moments=[]
for B in Bs:
 v=[sum(x**j for x in B) for j in range(1,8)]
 assert all(7*v[j-1]==len(B)*sum(x**j for x in A) for j in range(1,8))
 moments.append({'length':len(B),'power_sums_1_to_7':v})
dist=[0]+[10**9]*6; pq=[(0,0)]
while pq:
 a,r=heapq.heappop(pq)
 if dist[r]!=a:continue
 for k in (59,61,71):
  b=a+k; t=b%7
  if b<dist[t]:dist[t]=b;heapq.heappush(pq,(b,t))
assert max(dist)-6==136
# Graphs: all simple labelled undirected graphs through n=5. 
def components(n,es,removed=-1):
 todo=set(range(n))-{removed};out=[]
 while todo:
  todo0={min(todo)}; todo-=todo0; c=0
  while todo0:
   a=todo0.pop();c|=1<<a
   adj={v if u==a else u for u,v in es if a in (u,v)}&todo
   todo-=adj;todo0|=adj
  out.append(c)
 return out
def edge_images(es):
 d=Counter({0:1})
 for u,v in es:
  c=(1<<u)^(1<<v); d2=Counter(d)
  for x,k in d.items():d2[x^c]+=k
  d=d2
 return d
graphs=margin=three=placement=0
for n in range(1,6):
 E=list(combinations(range(n),2))
 for mask in range(1<<len(E)):
  es=[e for j,e in enumerate(E) if mask>>j&1];cs=components(n,es);graphs+=1
  im=edge_images(es)
  for b in range(1<<n):
   ok=all((b&c).bit_count()%2==0 for c in cs)
   assert (im[b]>0)==ok
   if ok:assert im[b]==2**(len(es)-n+len(cs))
   margin+=1
  if n<=4:
   for t in range(1<<n):
    e11=[(u,v) for u,v in es if t>>u&1 and t>>v&1]
    e00=[(u,v) for u,v in es if not(t>>u&1) and not(t>>v&1)]
    e10=[(u,v) for u,v in es if (t>>u&1)!=(t>>v&1)]
    c11,c00,c10=(components(n,e) for e in (e11,e00,e10))
    achievable=Counter()
    for f in range(1<<len(es)):
     S=U=0
     for j,(u,v) in enumerate(es):
      if f>>j&1:
       if t>>u&1:S^=1<<v
       else:U^=1<<v
       if t>>v&1:S^=1<<u
       else:U^=1<<u
     if S==U:achievable[S]+=1
    for b in range(1<<n):
     ok=all((b&t&c).bit_count()%2==0 for c in c11) and all((b&~t&c).bit_count()%2==0 for c in c00) and all((b&c).bit_count()%2==0 for c in c10)
     assert (b in achievable)==ok
     assert achievable[b]==(2**(len(es)-3*n+len(c11)+len(c00)+len(c10)) if ok else 0);three+=1
  if n>=3 and len(cs)==1:
   Aset={u for u in range(n) if len(components(n,es,u))>1}
   covers=[{u,v}&Aset for u,v in es]
   mincover=len(es)
   for f in range(1,1<<len(es)):
    if f.bit_count()>=mincover:continue
    c=set().union(*(covers[j] for j in range(len(es)) if f>>j&1))
    if c==Aset:mincover=f.bit_count()
   ee=[e for e in es if set(e)<=Aset]
   nu=0
   for f in range(1<<len(ee)):
    k=f.bit_count()
    if k>nu and len({v for j,e in enumerate(ee) if f>>j&1 for v in e})==2*k:nu=k
   assert mincover==max(1,len(Aset)-nu);placement+=1
# Complete positive pair, ordered, depth-based set of actual item trees:
def B(u,v):return sum(((u>>j&1)*(v>>(j+1)&1)+(v>>j&1)*(u>>(j+1)&1)) for j in range(3))%2
def made(S,x):return {w:sum(x[u]*x[u^w] for u in S if B(u,w)) for w in S}
depth=[]
for init in [(1,2),(1,1,2),(1,2,4,8),(1,4)]:
 items={('leaf',i):u for i,u in enumerate(init)};base=Counter(init)
 for d in range(4):
  counter=Counter(items.values())
  depth.append({'start':init,'depth':d,'count':len(items),'by_meaning':dict(counter)})
  if d==3:break
  new={('leaf',i):u for i,u in enumerate(init)}
  for k,u in items.items():
   for l,v in items.items():
    if B(u,v):new[('node',k,l)]=u^v
  calc=base+Counter({w:sum(counter[u]*counter[u^w] for u in counter if B(u,w)) for w in range(16)})
  assert Counter(new.values())==calc;items=new
rng=random.Random(1728);ratios=gap=settle=one_pair_equal=0
for S in [[1,2,3],[1,2,4,8,3,6,12,7,14,15],list(range(1,16))]:
 for _ in range(120):
  x={u:rng.randint(1,9) for u in S};y=made(S,x);z=made(S,made(S,y))
  for s in S:
   W=[w for w in S if B(w,s)]
   R=max(Fraction(x[w],x[w^s]) for w in W)
   for w in W:
    assert Fraction(y[w],y[w^s])<=R;ratios+=1
    if R>1 and Fraction(x[w],x[w^s])==R:
     assert x[w^s]*y[w]<x[w]*y[w^s];gap+=1
    if len(S)>3 and R>1:
     assert Fraction(z[w],z[w^s])<R;settle+=1
   if len(S)==3 and R>1:
    assert max(Fraction(y[w],y[w^s]) for w in W)==R;one_pair_equal+=1
# Integer Gaussian matrices, all Pauli contexts on one/two cells. Python complex only operations on bounded integer-valued entries.
I=((1,0),(0,1));X=((0,1),(1,0));Y=((0,-1j),(1j,0));Z=((1,0),(0,-1))
T1=((2,1-1j),(1+1j,0));u1=(1,-1-1j)
T2=((4,1-3j,1-3j,2),(1+3j,2,2,1+1j),(1+3j,2,2,1+1j),(2,1-1j,1-1j,0));u2=(-2-1j,-1+1j,-1+1j,3-2j)
def mm(a,b):return tuple(tuple(sum(a[i][k]*b[k][j] for k in range(len(a))) for j in range(len(a))) for i in range(len(a)))
def kron(a,b):return tuple(tuple(a[i//2][j//2]*b[i%2][j%2] for j in range(4)) for i in range(4))
def tr(a):return sum(a[i][i] for i in range(len(a)))
def lin(*terms):return tuple(tuple(sum(c*A[i][j] for c,A in terms) for j in range(len(terms[0][1]))) for i in range(len(terms[0][1])))
def form(T,u):return sum(u[i].conjugate()*T[i][j]*u[j] for i in range(len(u)) for j in range(len(u)))
assert form(T1,u1)==-2 and form(T2,u2)==-28
one=[tr(mm(T1,lin((1,I),(s,A)))) for A in [X,Y,Z] for s in [-1,1]]
P=[kron(a,b) for a in [I,X,Y,Z] for b in [I,X,Y,Z]][1:];seen=set();prob=[]
for i,j in combinations(range(15),2):
 A,B0=P[i],P[j];AB=mm(A,B0)
 if AB!=mm(B0,A):continue
 k=next(k for k,C in enumerate(P) if C==AB or lin((-1,C))==AB)
 key=tuple(sorted((i,j,k)))
 if key in seen:continue
 seen.add(key)
 for s,t in product([-1,1],repeat=2):
  v=tr(mm(T2,lin((1,kron(I,I)),(s,A),(t,B0),(s*t,AB))))
  assert v.imag==0 and v.real>=0
  prob.append(int(v.real))
assert all(v.imag==0 and v.real>=0 for v in one) and len(seen)==15 and len(prob)==60
# Integer complex group composition, using integer pairs throughout.
def cmul(z,w):return (z[0]*w[0]-z[1]*w[1],z[0]*w[1]+z[1]*w[0])
def conj(z):return (z[0],-z[1])
def phase(h,x):return sum(a*b for a,b in zip(h,x))
def amount(z,h,x):return cmul(z,[(1,0),(0,1),(-1,0),(0,-1)][phase(h,x)%4])[0]
def flip(x,j):return x[:j]+(1-x[j],)+x[j+1:]
def jamount(z,h,x,j):return (-1)**x[j]*amount(z,h,flip(x,j))
gc=0;equal_phase=0
for n,m in product(range(1,4),repeat=2):
 for hs,ks in product(product((-1,1),repeat=n),product((-1,1),repeat=m)):
  for x,y in product(product((0,1),repeat=n),product((0,1),repeat=m)):
   for Z,W in product([(1,0),(0,1),(2,-3)],repeat=2):
    for j,k in product(range(n),range(m)):
     a=amount(Z,hs,x)*amount(W,ks,y);b=jamount(Z,hs,x,j)*jamount(W,ks,y,k)
     z=amount(cmul(Z,W),hs+ks,x+y);w=amount(cmul(Z,conj(W)),hs+tuple(-u for u in ks),x+y)
     if hs[j]==ks[k]:assert (a-b,a+b)==(z,w)
     else:assert (a-b,a+b)==(w,z)
     gc+=1
out={'beal':{'partners':moments,'apery_by_residue':dist,'conductor':136,'scope':'sufficient length semigroup, no proof of nonexistence below cutoff from this test'},'graphs':{'graphs':graphs,'margin_checks':margin,'three_block_count_and_feasibility_checks':three,'placement_graphs':placement},'depth':depth,'settle':{'ratio_checks':ratios,'strict_gap_checks':gap,'strict_three_round_checks':settle,'one_pair_equality_controls':one_pair_equal},'groups':{'two_group_meeting_cases':gc},'tables':{'negative_forms':[-2,-28],'one_cell_outcomes_scaled':list(map(lambda x:int(x.real),one)),'two_cell_contexts':len(seen),'two_cell_outcomes':len(prob),'two_cell_outcome_scaled_histogram':dict(Counter(prob))}}
print(json.dumps(out,indent=2))

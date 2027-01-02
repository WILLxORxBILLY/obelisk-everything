import itertools,random,json
from collections import Counter,defaultdict
def span(K):
 s={0}
 for a in K:s|={x^a for x in s}
 return s
def basis(K):
 h={}
 for a in K:
  while a:
   j=a.bit_length()
   if j in h:a^=h[j]
   else:h[j]=a;break
 return tuple(h.values())
def forms(J,diag):
 n=len(J);N=1<<n
 rows=[0]*N
 q=[0]*N
 for x in range(1,N):
  a=x&-x;i=a.bit_length()-1;y=x^a
  rows[x]=rows[y]^J[i]
  q[x]=q[y]^((diag>>i)&1)^((rows[y]&a).bit_count()&1)
 B=lambda x,y:(rows[x]&y).bit_count()&1
 return B,q
def analyze(J,diag,K):
 n=len(J);N=1<<n;B,q=forms(J,diag);K=basis(K);ks=span(K)
 W=[a for a in range(N) if all(not B(a,b) for b in K)]
 R=[a for a in W if a in ks];r=len(basis(R));s=n-len(K)-r
 A=[a for a in W if q[a]]
 groups=defaultdict(list)
 for x in range(N):
  if x not in ks:groups[tuple(B(x,k) for k in K),q[x]].append(x)
 # graph and exact two-step predicate
 rem=set(range(N));obs=set()
 for x in range(N):
  if x not in rem:continue
  v=[x];rem.remove(x)
  for z in v:
   for a in A:
    y=z^a if B(a,z) else z
    if y in rem:rem.remove(y);v.append(y)
  obs.add(frozenset(v))
 exp={frozenset(v) for v in groups.values()}|{frozenset([x]) for x in ks}
 if s>=6:assert obs==exp
 # test partition counts using affine Gauss formula
 fibres=defaultdict(list)
 for x in range(N):fibres[tuple(B(x,k) for k in K)].append(x)
 for sig,F in fibres.items():
  x=F[0]
  rad_nonzero=any(q[z]^B(x,z) for z in R)
  g=sum((-1)**q[z] for z in F)
  assert (g==0 if rad_nonzero else abs(g)==2**(r+s//2))
  for e in (0,1):
   assert sum(q[z]==e for z in F)==(len(W)+(-1)**e*g)//2
 # Exact low-residual-rank graph lift using a complement U and radical R.
 if s<=4:
  U=[]
  for a in W:
   if a not in span([*R,*U]):U.append(a)
  us=sorted(span(U))
  assert len(us)==2**s
  predicted=set()
  for sig,F in fibres.items():
   x0=F[0];edges=defaultdict(list)
   for u in us:
    for v in us:
     for z in R:
      a=v^z
      if q[a] and B(x0^u,a):edges[u].append((u^v,z))
   unvisited=set(us)
   while unvisited:
    u0=min(unvisited);pot={u0:0};queue=[u0];unvisited.remove(u0)
    for u in queue:
     for vv,z in edges[u]:
      if vv not in pot:
       pot[vv]=pot[u]^z;queue.append(vv);unvisited.remove(vv)
    H=span(basis(pot[u]^z^pot[vv] for u in queue for vv,z in edges[u]))
    rr=set(R)
    while rr:
     r0=min(rr);cos={r0^h for h in H};rr-=cos
     predicted.add(frozenset(x0^u^pot[u]^w for u in queue for w in cos))
  assert predicted==obs
 return s,len(obs),len(exp),sorted([sorted(o) for o in obs if len(o)>1]),groups,ks,W,obs
J4=[2,1,8,4];J6=[2,1,8,4,32,16];J8=[22,41,73,134,97,146,148,104]
subspaces={frozenset({0}):()}
for x in range(1,16):
 for K in list(subspaces.values()):
  b=basis((*K,x));subspaces[frozenset(span(b))]=b
summary=Counter();exceptions=[]
for diag in range(16):
 for K in subspaces.values():
  s,got,want,non,groups,ks,W,obs=analyze(J4,diag,K)
  summary[(4,s,got!=want)]+=1
  if got!=want and K==() and diag==0:
   exceptions.append({'J':J4,'diag':diag,'K':K,'actual':non,'expected':[g for g in groups.values()]})
rng=random.Random(20270102);high=0;pairchecks=0
for J,diag in [(J6,0),(J6,63),(J8,255),(J8,0)]:
 n=len(J)
 for i in range(180):
  K=basis(rng.randrange(1<<n) for _ in range(i%(n+1)))
  s,got,want,non,groups,ks,W,obs=analyze(J,diag,K)
  summary[(n,s,got!=want)]+=1
  if s>=6:
   high+=1;B,q=forms(J,diag)
   # independently verify exact two-turn formula on 100 pairs per fibre sample
   for g in groups.values():
    for _ in range(min(100,len(g)**2)):
     x,y=rng.choices(g,k=2)
     if x==y:continue
     if B(x,y):assert q[x^y]==1
     else:assert any(q[t] and B(x,t) and B(y,t) for t in W)
     pairchecks+=1
print(json.dumps({'cases':sum(summary.values()),'summary':[{ 'n':n,'residual_rank':s,'split':v,'cases':c} for (n,s,v),c in sorted(summary.items())],'high_rank_cases':high,'two_turn_pairs':pairchecks,'rank4_counterexample':exceptions},indent=2))

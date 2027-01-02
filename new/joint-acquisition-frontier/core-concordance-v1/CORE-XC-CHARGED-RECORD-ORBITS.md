# Core XC — Sharp charged-record orbit theorem and bounded exceptional-carrier compiler

2027-01-02. This closes the next algebraic gap of Core LXXXIX (8d53d193), by composing the actual comparison turn with Algorithm M14–M20's quadratic charge, the V7 hyperbolic-quadric manuscript, and Claude reader-weight/retained-record closure. It is an exact theorem in the declared full hot-transvection library. It does not assert that all these operations are installed, physically enacted, or that an invariant measure is forced.

## Source concordance

- [Algorithm handoff M14–M20](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1475e4a11c57b94db32cf903e258cd79c440ddac/algorithm-20261223/HANDOFF.md) distinguishes the Arf class of the real/quaternionic lift from the comparison turn; the actual J8 row masks are (22,41,73,134,97,146,148,104). M20's two local quaternionic cells have an overall real sign structure.
- [V7 quadric manuscript](https://github.com/WILLxORxBILLY/obelisk-everything/blob/af7779b8bdf03e88c145dc5bb273b5455921bdbc/new/joint-acquisition-frontier/v7-manuscripts-20270102/pdfs/hyperbolic-quadric-supersaturation.pdf), pp.1–3, defines hyperbolic lines as triples x,y,x+y with B(x,y)=1, and Q(x+y)=Q(x)+Q(y)+B(x,y). Its localization and unique-decoding theorem is about low line counts in sets of specified size; it does not alone classify reachable records. This work uses the same quadratic geometry operationally.
- [ReaderWeight.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/19c55d65db/framework-20261223/closure/weight/lean/ReaderWeight.lean#L88) and [Core LXXXIX](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d53d1931fdaa67f51ff9793742317acb726308f/new/joint-acquisition-frontier/core-concordance-v1/CORE-LXXXIX-RECORD-PRESERVING-WEIGHT-ORBITS.md) establish free orbit masses under an independently imposed invariance property. Charge preservation supplies a finer, exact partition.

## Theorem A: rank six is the sharp uniform threshold

Let V be a nondegenerate binary symplectic space with polar form B, quadratic refinement q, held record K. Define W=K^perp, R=rad(B|W)=W intersect K, residual rank s=dim(W)-dim(R). Use the native turns T_a x=x+B(a,x)a with a in W and q(a)=1. These turns fix K pointwise and preserve q: for t=B(a,x), q(x+ta)=q(x)+t(q(a)+1)=q(x). Conversely every nontrivial transvection that fixes K and preserves q must have a in W, q(a)=1.

If s>=6, the orbits are exactly singleton grades in K, and the nonempty outside fibres of the joint signature (B(x,-)|K,q(x)). Any two distinct outside grades in a common fibre are connected by at most two charged turns.

Proof. Necessity follows from the invariants and invertibility. For distinct x,y outside K with common signature, d=x+y lies in W and q(d)=B(x,y). If B(x,y)=1, T_d x=y. Otherwise the affine equations B(x,t)=B(y,t)=1 on W are consistent because both functionals are nonzero (outside K), and are either equal or independent. Their homogeneous kernel H has codimension at most two. Restriction of an alternating form to a codimension-c subspace lowers its rank by at most 2c (delete c rows and columns in a basis). Thus rank B|H>=s-4>=2. For any solution t0, the function q(t0+h) on H has that nonzero polar form, hence is not constant; choose t with q(t)=1. Then z=x+t has q(z)=q(x), B(x,z)=B(y,z)=1. Both a=t and b=z+y are in W, and q(b)=1. Their two charged turns connect x to z to y. QED.

The threshold cannot uniformly be lowered to four. Take V=F2^4, K=0, B given by the two hyperbolic pairs (row masks 2,1,8,4) and q(x)=x0*x1+x2*x3. The six hot grades have two disjoint orbits {3,13,14} and {7,11,12}, using binary-mask integer labels. In fact each triple consists of pairwise B=1, and all cross-pair B=0; all permitted actors are these six hot grades, so no sequence, however long, can connect the two triples. The nine nonzero cold grades form one orbit. Thus ordinary comparison, held-record signature, and a single charge bit still need not be sufficient for continuation equivalence in low rank. This is an intrinsic two-component obstruction.

## Theorem B: exact low-rank compiler, no exponential dependence on the radical

When s<=4 choose a complement U to R in W, with dim U=s. (Necessarily B|U is nondegenerate.) Fix any representative x0 of a reading fibre, and identify every point in it uniquely as x0+u+r, u in U, r in R. A turn actor is a=v+z with v in U, z in R. The hot and positive-contact conditions are
  q(z)=1+q(v),
  B(x0,z)=1+B(x0+u,v).
Here q|R is linear and B(r,W)=0. Neither condition depends on the current r. For every u,v the permitted z form an empty set or an affine space of solutions of two binary *linear* equations on R. A positive turn maps (u,r) to (u+v,r+z).

Build a graph with at most 16 vertices u. For each u,v with a nonempty solution set, add edge u->u+v labelled by the affine solution set A_e=z_e+H_e. The graph is undirected with inverse labels equal because the turns are involutions. Idle turns do nothing. In each connected component choose a root and spanning tree, choosing one solution representative per tree edge; p(u) is the sum of its tree labels along the root-to-u path. Compute
  D=span( all H_e, all p(u)+z_e+p(u+v) ).
The orbits on this component are in bijection with R/D, and are exactly
  { (u,p(u)+r0+h) : u in component, h in D }.
Proof: every walk changes the adjusted radical coordinate r+p(u) by a sum of those generators. Conversely each generator is attained by a closed walk from the root, along tree edges, taking the chosen edge and returning; changing its label by an element of H_e realizes any such kernel direction as the difference of two closed walks. Since addition is binary and all these operations are reversible, every vector of D is attained. Thus the formula gives both directions. It includes singleton fixed points automatically.

All complements, affine edge labels and D can be computed by binary Gaussian elimination. At most 256 ordered vertex pairs per queried fibre and polynomial work in n per pair. A compact orbit label for any x is the component and coset of r+p(u) modulo D, with the reading included. This is not an enumeration of all exponential radical states; enumerating all fibres or physically implementing turns is a different complexity question. The exact invariant weights are free across these classes, uniform within each class if invariance is independently imposed. This is a full all-rank classification by closed signatures or a constant-sized graph plus a linear quotient.

## Exact orbit sizes at high rank; entropy and geometry

For a fibre F=x0+W, define G=sum_{w in W}(-1)^{q(x0+w)}. Pairing terms by addition of any z in R with q(z)+B(x0,z)=1 gives G=0. Otherwise the phase descends, up to the constant q(x0), to the nondegenerate quotient W/R. Completing a quadratic Gauss square yields |G|=2^{dim R+s/2}; the sign is that of the induced quadratic refinement including the constant. Hence the two charge counts are (2^dim W+(-1)^e G)/2, e=0,1. For the actual outside orbit subtract the number of points in K satisfying the same reading and charge; the held-record intersections can use exactly the same affine Gauss calculation. This recovers the manuscript's singular vs nonsingular count at K=0 and retains the Arf sign rather than flattening it away. It gives exact conditional entropy log2(size) *if* uniformity inside an orbit is supplied. No global distribution, physical clock, L2/L3 law, or occurrence follows from the graph; a fixed installed subset of actors requires its own reachability audit.

## Independent replay

The companion Python file enumerates every rank-four K (67) for all 16 refinements, and 720 deterministic sampled rank-six/eight cases including actual J8. It constructs the full hot-turn graph, compares with Theorem A, verifies the low-rank lifted-graph partition in every low-rank case and checks every sampled affine Gauss count. 1,792 total configurations; 152 high-rank cases; 48,255 sampled distinct same-signature pairs checked against the constructive two-turn criterion; explicit rank-four split reproduced. Exact integer and bit arithmetic, not new Lean, Rust or hardware verification. Prior-art note: transvections and quadratic Gauss sums are standard; the claim here is the explicit record-conditioned theorem and compiler in this model, not established worldwide priority.

Reproduce: python3 charged_orbit.py. The script enumerates radical labels independently for verification only; the theorem's affine-system algorithm avoids that enumeration.

## Replay source

```python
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

```

## Exact output

```json
{
  "cases": 1792,
  "summary": [
    {
      "n": 4,
      "residual_rank": 0,
      "split": false,
      "cases": 436
    },
    {
      "n": 4,
      "residual_rank": 0,
      "split": true,
      "cases": 60
    },
    {
      "n": 4,
      "residual_rank": 2,
      "split": false,
      "cases": 470
    },
    {
      "n": 4,
      "residual_rank": 2,
      "split": true,
      "cases": 90
    },
    {
      "n": 4,
      "residual_rank": 4,
      "split": false,
      "cases": 6
    },
    {
      "n": 4,
      "residual_rank": 4,
      "split": true,
      "cases": 10
    },
    {
      "n": 6,
      "residual_rank": 0,
      "split": false,
      "cases": 105
    },
    {
      "n": 6,
      "residual_rank": 0,
      "split": true,
      "cases": 11
    },
    {
      "n": 6,
      "residual_rank": 2,
      "split": false,
      "cases": 89
    },
    {
      "n": 6,
      "residual_rank": 2,
      "split": true,
      "cases": 20
    },
    {
      "n": 6,
      "residual_rank": 4,
      "split": false,
      "cases": 55
    },
    {
      "n": 6,
      "residual_rank": 4,
      "split": true,
      "cases": 27
    },
    {
      "n": 6,
      "residual_rank": 6,
      "split": false,
      "cases": 53
    },
    {
      "n": 8,
      "residual_rank": 0,
      "split": false,
      "cases": 84
    },
    {
      "n": 8,
      "residual_rank": 0,
      "split": true,
      "cases": 13
    },
    {
      "n": 8,
      "residual_rank": 2,
      "split": false,
      "cases": 61
    },
    {
      "n": 8,
      "residual_rank": 2,
      "split": true,
      "cases": 30
    },
    {
      "n": 8,
      "residual_rank": 4,
      "split": false,
      "cases": 34
    },
    {
      "n": 8,
      "residual_rank": 4,
      "split": true,
      "cases": 39
    },
    {
      "n": 8,
      "residual_rank": 6,
      "split": false,
      "cases": 59
    },
    {
      "n": 8,
      "residual_rank": 8,
      "split": false,
      "cases": 40
    }
  ],
  "high_rank_cases": 152,
  "two_turn_pairs": 48255,
  "rank4_counterexample": [
    {
      "J": [
        2,
        1,
        8,
        4
      ],
      "diag": 0,
      "K": [],
      "actual": [
        [
          1,
          2,
          4,
          5,
          6,
          8,
          9,
          10,
          15
        ],
        [
          3,
          13,
          14
        ],
        [
          7,
          11,
          12
        ]
      ],
      "expected": [
        [
          1,
          2,
          4,
          5,
          6,
          8,
          9,
          10,
          15
        ],
        [
          3,
          7,
          11,
          12,
          13,
          14
        ]
      ]
    }
  ]
}

```

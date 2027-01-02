# Core XCIII — Exact invisible charge-preserving compiler, terminal versus continuous record, and the binary exponential

2027-01-02. A direct new closure of the currently advancing source branches, rather than another inventory. In a coisotropic record, an entire exponential family of invisible charge-preserving transformations can survive, **even when no permitted charged turn fixes that record continuously**. We classify that family exactly, prove sharp native-turn word lengths, and give an optimal binary acquisition procedure. The computation uses the historical F18 law and quadratic charge, not an externally supplied Boolean or Hilbert-space operation.

## 1. Primary sources and distinction

- [No-selector TURN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a676066c8aa06af9dccf81b04f7144e2a5b88535/new/no-selector/TURN.md) proves the one-dimensional hidden-line case: all comparison-preserving invisible maps are identity or T_c, and Q(c)=0 forbids the latter in the hot actor library. The new theorem shows why that charge obstruction does not extend naively to a larger hidden space.
- [Observer 54 §§2–6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f0348b5bfbf36e47dc1e416454e9d1c765c6663/new/observer-composition/REPORT-54.md) proves that per-hit preservation, continuously resident witnesses, terminal restoration and arbitrary future evidence are different. In-place basis sweeps realize a global transvection on the full ideal charged orbit; physical activation remains a supplied premise.
- [Vacuum local theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6504437991103afd503d2a667e3656cf8374315f/new/vacuum-continuum/local/THEOREM.md) derives the signed quadratic charge from the supplied history-substitution and persistent collision contract. XCIII takes that charge as input, and does not postulate it independently as a physical law.
- [Core XC](https://github.com/WILLxORxBILLY/obelisk-everything/blob/27f2f0632863415730626d1fa93edf2f31bb558a/new/joint-acquisition-frontier/core-concordance-v1/CORE-XC-CHARGED-RECORD-ORBITS.md) classifies what can move if every individual charged turn must retain the panel; this theorem prices transformations that retain it only at the end. Confusing the two groups would miss precisely the new phenomenon.
- Original Algorithm M14–M20 J8 basis and q (declared all basis grades odd) supply the exact concrete test. [Algorithm checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1475e4a11c57b94db32cf903e258cd79c440ddac/algorithm-20261223/HANDOFF.md).

## 2. All invisible maps of a coisotropic panel

Let V over F2 be finite nondegenerate symplectic, dim n, pairing B, quadratic refinement q. Keep a comparison panel spanning K, and let W=K^perp with W⊆K (coisotropic panel). Let d=dim W. Choose a basis w_1,...,w_d and W-map w: F2^d→V; let ℓ(x)=(B(w_i,x))_i. Pairings with all K are the held readings. An invisible map F must preserve B and these readings for every grade; require q preservation as well. No linear-map ansatz or bijectivity is assumed.

**Theorem A.** All such maps are precisely
  F_S(x)=x+w S ℓ(x),   S=S^T,   diag(S)=S λ,
where λ_i=q(w_i). Composition is addition of S. They form an elementary abelian group of size
  2^[d(d−1)/2]                if λ=0,
  2^[d(d−1)/2+1]              if λ≠0.
The number of changed grades for a nonidentity map is 2^n−2^(n−rank S).

Proof. Preservation of B implies injectivity by separation, hence bijective on finite V. Testing a potential linearity defect against every image yields F(x+y)=F(x)+F(y) and F(0)=0. Reading invariance means image A⊆W for A=F−I. Since F is onto and B(Fx,k)=B(x,k), preservation of B implies Fk=k for k in K. Hence A factors through ℓ, which is surjective with kernel K. Write A=w S ℓ. Since W isotropic, B(Ax,Ay)=0, so preserving B is exactly symmetry of S. Since q|W is linear, q(x+Ax)−q(x)=λ^T Sℓ(x)+ℓ(x)^T Sℓ(x), and the second term is diag(S)^Tℓ(x). This proves the exact conditions. Conversely they suffice, A²=0 because W⊆K, and composition adds S. Rank A=rank S by injectivity/surjectivity. When λ=0, S is alternating, hence the d(d−1)/2 free pair coefficients. When λ≠0 take a basis with λ=(1,0,...,0); the first diagonal equation is automatic, each other diagonal is identified with S_i1 (d−1 independent constraints). QED.

**Continuous retention versus endpoint retention.** If λ≠0, the charged turns T_a, a∈W and q(a)=1, generate this entire group. In the above coordinates they have S=aa^T with a=(1,z). These span all allowed S: use z=0 for top entry, e_i for top off-diagonal with matching lower diagonal, and e_i+e_j with the previous three terms to isolate a lower off-diagonal pair. If λ=0, none of W is hot. Thus the only word in hot turns retaining K at each prefix is empty (identity turns excluded). But d≥2 gives a nontrivial endpoint-invisible group of order 2^[d(d−1)/2]. This is a strict, explicitly exponential failure of substituting continuous retention for endpoint retention.

## 3. Exact minimum hot-turn length for invisible cold-carrier maps

Now assume λ=0. Consider nonzero S of rank r (necessarily even), W0=image A of dimension r, a totally singular subspace. Permit global F18 transvections T_a with every hot grade q(a)=1, no requirement that intermediate prefixes preserve K. No externally added grade outside this V is permitted. Let L(F_S) be the least number of such turns realizing the whole linear map, not merely moving one known input.

**Theorem B.**
- If 2r<n then L(F_S)=r+2.
- If 2r=n and r>=4 then L(F_S)=r+4.
- If n=4 and r=2 (maximal totally singular W0), no word in the hot turns realizes F_S.
- The identity costs zero.

Proof, synthesis. Write the target, after congruence on a basis of W0, as
  x ↦ x + Σ_(i=1..r/2) [a_i B(b_i,x)+b_i B(a_i,x)].
This holds since S is alternating and its nondegenerate part supports an alternating form on W0's coefficient space. For 2r<n choose h∈W0^perp hot: q descends to a nondegenerate quadratic form on W0^perp/W0, of positive even dimension, so it has a hot vector. Let w_1,...,w_r be a basis of W0 such that the coefficient expansion of the alternating target equals I+11^T in this basis; this is possible because I+11^T is alternating nonsingular for even r, and all nonsingular alternating forms over F2 are congruent. Set w_(r+1)=Σ_(i<=r)w_i and w_(r+2)=0. All r+2 actors h+w_i are hot and pairwise orthogonal. Their turns commute; sum their rank-one update matrices. All h terms cancel because r+2 is even and the w_i sum to zero. The residual update matrix is exactly I+11^T, yielding the target. For maximal rank r>=4 split the nondegenerate alternating target into orthogonal coefficient blocks of ranks r−2 and 2; each image has 2 rank < n and the two maps commute. Their lengths (r−2)+2 and 2+2 add to r+4.

Proof, lower bound. For any word of ℓ hot actors let L be their span. The image of the final map minus identity lies in L. If all actors are independent, the final update is the actor matrix times a unit triangular coefficient matrix times the dual pairing matrix; the coefficient matrix is invertible (each update's own comparison appears once with coefficient 1 and only earlier comparisons can appear in it). Thus rank(F−I)=ℓ. Consequently dim L≥r+1: if dim L=r then L=W0, all cold, impossible. A word of length at most r+1 would then consist of independent actors and have wrong rank. This proves ≥r+2.

If W0 is maximal totally singular and ℓ=r+2, the only possible actor span has dimension r+1, since dimension r+2 makes all actors independent. Write L=W0+<h>, h hot from the word. Maximality means W0^perp=W0; hence B(h,−)|W0 is nonzero. The hot elements of L are precisely h+w with B(h,w)=0, because q(w)=0. They span at most r dimensions, contradiction.

For any q-isometry F, multiplying by a hot T_a changes rank(F−I) by exactly one. To prove this, image(F−I)=(ker(F−I))^perp. If a is not in the image, the appended linear functional B(a,Fx) is nonzero on its kernel and a adds a new image direction, so rank rises one. If a is in the image, choose Fx−x=a. The q identity gives B(x,a)=q(a)=1. The functional factors through image(F−I) and evaluates to 1 on a; the rank-one update on that image kills precisely one dimension, so rank drops one. Therefore a word's length and final rank have equal parity. This rules out r+3 and proves the maximal lower bound ≥r+4.

Exceptional n=4: in hyperbolic coordinates q(x)=x0*x1+x2*x3, the two hot-triple orbits are {3,13,14}, {7,11,12}. All hot actor turns preserve both sets (each consists of pairwise B=1, and cross B=0). For W0=span(1,4), the nonzero alternating map sends 3 to 7, impossible. Every maximal totally singular plane admits a hyperbolic basis extension: choose dual vectors via B, make their q values zero by adding their corresponding singular primal, eliminate off-diagonal dual pairings by adding other primal vectors. This transports every such plane to that coordinate plane by a q-isometry. In dimension four the nonzero alternating S on a fixed two-dimensional W0 is unique, so the impossibility holds for every such map. QED.

## 4. Binary exponential and exact acquisition

Under λ=0, endpoint invisibility with held panel alone leaves precisely 2^[d(d−1)/2] possible transformations. To identify which one occurred requires at least d(d−1)/2 additional binary answers, even adaptively, because that is the size of the indistinguishable fibre. It is attained by choosing dual probe profiles x_i with ℓ(x_i)=e_i (exist by separation), applying the same unknown F to each prescribed probe and measuring B(x_j,F(x_i))+B(x_j,x_i) for i<j. This is exactly S_ji. This upper bound requires repeatable actual access to the same transformation and calibrated dual profiles; it is not a free native occurrence proof or an externally authenticated source identity theorem. Fixed panel reads alone, repeated indefinitely, never yield those bits. This gives a precise new instance of the historical critical binary exponential: the independent pair parameters require their full exponential reusable class set, even though each fixed panel sees no change.

## 5. Actual J8 verification and example

Historical J8 rows (22,41,73,134,97,146,148,104), q=1 on each unit. A maximal cold W basis [150,186,222,165] was recovered by exact binary elimination and search. With K=W (Lagrangian), **64 distinct charge-preserving endpoint maps**, all invisible to this panel. They form a six-bit group; no nonidentity hot turn is continuously panel-preserving. The rank-four target with paired basis entries has the sharp 8-turn word
  [148,184,46,2,217,162,124,7].
The rank-two example W0=[248,102] has exact minimum four, achieved by [232,118,142,16]. All actor charges and all 256 input results check. The source's 120-hot-grade algebra can generate these actors; whether any hardware installation grants them as globally callable operations is not proven by this compiler.

Independent verification: 810 sampled/exhaustively recovered cold-subspace compiler cases in dimensions six/eight (including J8 and other quadratic signs), 167,040 complete grade replays, charge checked at every intermediate turn and rank changes verified ±1. Enumerated rank-four hot group (36 elements), all 6 cold Lagrangian target maps unreachable. Exhausted the 64 matrices in the actual J8 cold Lagrangian panel. No Lean or physical run claimed. The core all-size proofs do not depend on those finite checks. Standard orthogonal-group ingredients related to reflection length and Dickson invariant are not claimed novel; the explicit coisotropic endpoint/continuous separation, native shortest word and acquisition law constitute the precise contribution here and need an external novelty audit.

## Replay source
```python
from itertools import combinations
from collections import deque,Counter
import random,json
def parity(x):return x.bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={x^v for x in s}
 return s
def basis(vs):
 h={}
 for x in vs:
  while x:
   j=x.bit_length()
   if j in h:x^=h[j]
   else:h[j]=x;break
 return list(h.values())
def form(J,diag):
 n=len(J);rows=[0]*(1<<n);q=[0]*(1<<n)
 for x in range(1,1<<n):
  a=x&-x;i=a.bit_length()-1;y=x^a
  rows[x]=rows[y]^J[i];q[x]=q[y]^((diag>>i)&1)^parity(rows[y]&a)
 return lambda x,y:parity(rows[x]&y),q
def symp_basis(r):
 # B_H on r coefficient bits, H=I+11^T.
 B=lambda x,y:parity(x&y)^(parity(x)&parity(y))
 W=list(range(1<<r));out=[]
 while len(W)>1:
  a=next(x for x in W if x);b=next(x for x in W if B(x,a))
  out.extend([a,b]);W=[x for x in W if not B(x,a) and not B(x,b)]
 assert len(out)==r
 return out
def compile_block(A,B,q):
 r=len(A);n=(len(q)-1).bit_length()
 h=next(x for x in range(1,1<<n) if q[x] and all(not B(x,a) for a in A))
 rows=symp_basis(r)
 ws=[]
 for i in range(r):
  w=0
  for j,a in enumerate(A):
   if rows[j]>>i&1:w^=a
  ws.append(w)
 c=0
 for w in ws:c^=w
 return [h^w for w in ws]+[h^c,h]
def comp(A,B,q):
 r=len(A);n=(len(q)-1).bit_length()
 if r==0:return []
 if 2*r<n:return compile_block(A,B,q)
 assert r>=4
 return compile_block(A[:-2],B,q)+compile_block(A[-2:],B,q)
def target(A,x,B):
 y=x
 for a,b in zip(A[::2],A[1::2]):
  if B(b,x):y^=a
  if B(a,x):y^=b
 return y
def apply(word,x,B):
 for a in word:
  if B(a,x):x^=a
 return x
def cold_spaces(J,diag,r,limit=150):
 B,q=form(J,diag);rng=random.Random(20270102+r+diag)
 found=set();out=[]
 for _ in range(3000):
  A=[];W={0}
  for j in range(r):
   avail=[x for x in range(1,len(q)) if x not in W and not q[x] and all(not B(x,a) for a in A)]
   if not avail:break
   a=rng.choice(avail);A.append(a);W|={x^a for x in W}
  if len(A)==r and frozenset(W) not in found:
   found.add(frozenset(W));out.append(A)
  if len(out)>=limit:break
 return out
J4=[2,1,8,4];J6=[2,1,8,4,32,16];J8=[22,41,73,134,97,146,148,104]
stats=Counter();examples={};tests=0
for J,diag in [(J6,0),(J6,1),(J8,255),(J8,0)]:
 n=len(J);B,q=form(J,diag)
 for r in range(2,n//2+1,2):
  for A in cold_spaces(J,diag,r):
   w=comp(A,B,q)
   assert len(w)==r+(2 if 2*r<n else 4)
   assert all(q[a] for a in w)
   assert all(apply(w,x,B)==target(A,x,B) for x in range(1<<n))
   assert len(basis(target(A,x,B)^x for x in range(1<<n)))==r
   # verify each turn's q conservation, and exact rank change by one.
   M=list(range(1<<n));prev=0
   for a in w:
    M=[x^a if B(a,x) else x for x in M]
    rr=len(basis(x^y for x,y in enumerate(M)))
    assert abs(rr-prev)==1;prev=rr
    assert all(q[x]==q[y] for x,y in enumerate(M))
   stats[(n,diag,r,len(w))]+=1;tests+=1<<n
   examples.setdefault(str((n,diag,r)),{'basis':A,'word':w})
# exhaust rank4 hot-generated group and all cold Lagrangian targets.
B,q=form(J4,0);hot=[a for a in range(1,16) if q[a]]
init=tuple(range(16));seen={init};queue=deque([init])
while queue:
 M=queue.popleft()
 for a in hot:
  N=tuple(x^a if B(a,x) else x for x in M)
  if N not in seen:seen.add(N);queue.append(N)
cold4=cold_spaces(J4,0,2)
for A in cold4:assert tuple(target(A,x,B) for x in range(16)) not in seen
# verify coisotropic all-cold group count for actual J8 example r=4.
A=examples[str((8,255,4))]['basis'];B,q=form(J8,255)
matrices=[]
pairs=list(combinations(range(4),2))
for bits in range(1<<len(pairs)):
 M=[]
 for x in range(256):
  y=x
  for i,(j,k) in enumerate(pairs):
   if bits>>i&1:
    y^=A[j] if B(A[k],x) else 0;y^=A[k] if B(A[j],x) else 0
  M.append(y)
 assert len(set(M))==256 and all(q[x]==q[y] for x,y in enumerate(M))
 assert all(B(M[x],a)==B(x,a) for a in A for x in range(256))
 matrices.append(tuple(M))
assert len(set(matrices))==64
print(json.dumps({'native_and_standard_compiler_cases':[{'dimension':n,'diag':d,'rank':r,'turns':l,'cases':v}for(n,d,r,l),v in sorted(stats.items())],'case_grade_replays':tests,'examples':examples,'rank4_hot_group_size':len(seen),'rank4_cold_lagrangian_targets_unreachable':len(cold4),'J8_cold_lagrangian_stabilizer_size':len(matrices)},indent=2))

```

## Exact output
```json
{
  "native_and_standard_compiler_cases": [
    {
      "dimension": 6,
      "diag": 0,
      "rank": 2,
      "turns": 4,
      "cases": 105
    },
    {
      "dimension": 6,
      "diag": 1,
      "rank": 2,
      "turns": 4,
      "cases": 105
    },
    {
      "dimension": 8,
      "diag": 0,
      "rank": 2,
      "turns": 4,
      "cases": 150
    },
    {
      "dimension": 8,
      "diag": 0,
      "rank": 4,
      "turns": 8,
      "cases": 150
    },
    {
      "dimension": 8,
      "diag": 255,
      "rank": 2,
      "turns": 4,
      "cases": 150
    },
    {
      "dimension": 8,
      "diag": 255,
      "rank": 4,
      "turns": 8,
      "cases": 150
    }
  ],
  "case_grade_replays": 167040,
  "examples": {
    "(6, 0, 2)": {
      "basis": [
        6,
        61
      ],
      "word": [
        13,
        54,
        48,
        11
      ]
    },
    "(6, 1, 2)": {
      "basis": [
        57,
        62
      ],
      "word": [
        48,
        55,
        14,
        9
      ]
    },
    "(8, 255, 2)": {
      "basis": [
        248,
        102
      ],
      "word": [
        232,
        118,
        142,
        16
      ]
    },
    "(8, 255, 4)": {
      "basis": [
        150,
        186,
        222,
        165
      ],
      "word": [
        148,
        184,
        46,
        2,
        217,
        162,
        124,
        7
      ]
    },
    "(8, 0, 2)": {
      "basis": [
        32,
        199
      ],
      "word": [
        37,
        194,
        226,
        5
      ]
    },
    "(8, 0, 4)": {
      "basis": [
        49,
        167,
        246,
        33
      ],
      "word": [
        44,
        186,
        139,
        29,
        245,
        34,
        212,
        3
      ]
    }
  },
  "rank4_hot_group_size": 36,
  "rank4_cold_lagrangian_targets_unreachable": 6,
  "J8_cold_lagrangian_stabilizer_size": 64
}

```


## External priority correction (2027-01-02, 18:21 UTC)

The abstract reflection-length part of Theorem B is **known mathematics**, not a new worldwide result. D. E. Taylor, *The Geometry of the Classical Groups* (Heldermann, 1992), Theorem 11.41, p.158, explicitly gives the F2 reflection-length classification including rank+4 for maximal totally singular moved space, and the O+(4,2) exception. See [author's text, theorem 11.41](https://mail.maths.usyd.edu.au/u/don/papers/gcg.pdf#page=166), [publisher's bibliographic record](https://www.heldermann.de/SSPM/SSPM09/sspm09.htm), and [McCammond and Paolini, Factoring isometries of quadratic spaces into reflections (2022), §2](https://www.sciencedirect.com/science/article/abs/pii/S0021869322001260), which expressly refers the F2 case to Taylor. Thus our result is an independent native-algorithm rederivation/specialization with explicit commuting block compiler, not priority on reflection length. Likewise the cold Lagrangian alternating-matrix group is a classical parabolic subgroup construction. The record-access distinction, concrete J8 turn words, and exact binary acquisition statement are the Obelisk-specific composition; their independent external priority has not been established. No change to the validity of the derivation or arithmetic replay. The new work should now target constrained installed actors and intermediate preservation/authentication contracts beyond classical reflection length.

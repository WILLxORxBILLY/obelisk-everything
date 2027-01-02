# Core XCV — Exact transient record disturbance, permanently retained subspace, and native occurrence monitor

2027-01-02. This advances beyond the classical reflection-length result credited explicitly to Taylor 1992 Theorem 11.41 in Core XCIII's corrected source. We now impose a record constraint not contained in unconstrained group length, derive the exact cost of relaxing it, and synthesize a binary monitor directly from the same native grades. No physical source identity, trusted timing, or occurrence is assumed as a mathematical consequence.

## Source composition

- [Core XCIII with priority correction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/659c3615147623804fa83ee837dd784ecf901019/new/joint-acquisition-frontier/core-concordance-v1/CORE-XCIII-INVISIBLE-CHARGE-COMPILER.md) gives the cold coisotropic endpoint maps F_S, their resource count, and reflection-length specialization of Taylor.
- [Observer 54](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2f0348b5bfbf36e47dc1e416454e9d1c765c6663/new/observer-composition/REPORT-54.md) proves individual continuous preservation can fail despite terminal restoration; its resident-trajectory contract is distinct from the panel of linear comparisons here. [Present Actor](https://github.com/WILLxORxBILLY/obelisk-everything/tree/48be152bdb6568fd1c9a6dc0d0a52f2ec7739b0e/new/present-actor) shows the present grade retains disagreement but not the actual actor identity.
- [Papers 30](https://github.com/WILLxORxBILLY/obelisk-everything/tree/92efb2c0e61d076337a7ecc45a65de3086e274ce/new/correspondences/30) builds native acquisition and proves endpoint-only access cannot authenticate an invisible material swap. This work pinpoints an intermediate signed observation that can distinguish mathematical execution from idle under an independently trusted access contract.
- [Quaternionic causal cut](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cdec5d2701883d9d722251bdfc0ce516ad34aee5/new/quaternionic-descent/CAUSAL-FRONT.md) establishes the importance of a locally secured binary herald for causal inference. The monitor below is a constructive algebraic candidate for such an extra bit on the common charged carrier; its trusted local access must still be supplied. It does not by itself prove the independent 16-bit causal capacity theorem, nor authenticate a physical source.

## 1. Define and distinguish two record costs

As in XCIII, let V be finite nondegenerate binary symplectic with q, K a coisotropic held panel and W=K^perp⊆K totally singular: q|W=0. F_S=I+A is an invisible q-isometry with image W0⊆W of even rank r>0. A hot actor is a grade a with q(a)=1; T_a(x)=x+B(a,x)a is F18. Let F_i be the prefix transformation in a word. An intermediate held comparison is associated to the moving grade F_i(k) for k∈K. Define

  peak-displacement = max_i rank((F_i−I)|K);
  permanent-sacrifice = dim K − dim{ k∈K : F_i(k)=k for every prefix i }.

The first counts the simultaneous independent directions of displacement, not information destruction: all F_i are invertible. The second counts the number of initial panel directions that cannot be permanently fixed (we optimize over linear subspaces, not a stipulated named basis). Exactly the same set of permanently fixed vectors is K intersect all a_i^perp: if k is fixed at each prefix, every actor is silent to k, and conversely.

## 2. Exact full-record tradeoff

**Theorem A.** Whenever F_S is realizable under the full hot library and r>0, the minimum peak-displacement is exactly 1. The minimal permanent-sacrifice is 1 when 2r<n, and 2 when 2r=n with r>=4. All these minima are attained simultaneously with the minimum global turn count, r+2 or r+4 respectively. The exceptional rank-four totally singular image remains unreachable under hot turns as in XCIII.

Proof. Peak zero would imply each hot actor fixes K, hence lies in W, which is cold. Thus at least one. For 2r<n choose the XCIII commuting shortest-word construction: one hot helper h orthogonal to W0, actors a_i=h+w_i with w_i∈W0 and Σa_i=0. On K each actor has the common nonzero reading ℓ=B(h,−)|K (nonzero because h hot but W cold). Because all actors pairwise orthogonal, prefix displacement on K is
  F_j(k)−k = ℓ(k) Σ_(i≤j) a_i .
So its rank never exceeds 1 and K∩h^perp is fixed throughout. Exactly one permanently vulnerable direction is necessary and sufficient. The only linear dependence among the r+2 actors is their total sum (they span r+1), so every nonempty proper prefix has displacement rank exactly 1.

For 2r=n, W0=W=K is Lagrangian. Split the alternating matrix into rank r−2 and rank two blocks, as XCIII. Use the preceding construction on each block; each fixes K on completion, so the concatenated word has peak 1. The two helper readings ℓ1,ℓ2 on K are nonzero and annihilate their own block, hence independent: a common nonzero functional would vanish on W0=K. Thus exactly dim K−2 held directions are fixed throughout. To prove minimal permanent-sacrifice, use Theorem B below: a word fixing any hyperplane K0 of K throughout can change only a target whose W0 is contained in that K0, which is impossible here. QED.

## 3. A fixed hyperplane of the record: all-size exact reachability

**Theorem B.** Fix any particular hyperplane K0≤K. A nonidentity endpoint map F_S is realizable by a word that fixes K0 in every prefix iff both:
  (i) its orthogonal complement K0^perp contains a hot h;
  (ii) W0⊆W∩h^perp.
When feasible, r+2 hot turns suffice and are necessary. This criterion does not permit reselecting K0 from the input.

Proof. Every actor must lie in K0^perp=W⊕<h>. Let ℓ=B(h,−)|K. Because q|W=0, all the hot grades of K0^perp are exactly h+W' with W'=W∩h^perp; each vector in W is cold, and q(h+w)=1 iff B(h,w)=0. They pair to zero with each other. The image of any such word minus identity lies in <h>+W'. If it equals F_S, its image W0⊆W lies in W'. Necessity follows. Conversely if W0⊆W', the r+2 commuting construction uses only h+w_i with w_i∈W0, hence every actor fixes K0. The abstract reflection-length bound proves optimality since the condition implies 2r<n (the maximal cold case cannot satisfy it). QED.

This is an exact decision via binary elimination. If ℓ|W is nonzero, the hot-element test is always satisfiable (adjust any representative h by a w∈W with pairing 1). If ℓ|W=0, the charge is constant on the coset h+W; the hot test must actually be checked, not presumed. On a cold Lagrangian K=W every nonzero ℓ has a hot coset, and W0⊆K0 is precisely the second condition. Thus the record constraint is not an unconstrained reflection-length result.

## 4. One native monitor for every proper prefix of a shortest block

**Theorem C.** In the nonmaximal construction there exist fixed grades k∈K and p∈V such that the single binary comparison
  b_j = B(p,F_j k)+B(p,k)
equals 0 at launch and completion, and 1 at every nonempty proper prefix of the r+2-word. This is a constructive occurrence witness at an intermediate cut, under the specified access to the same held grade and fixed reference p. It supplies neither the occurrence nor the opportunity to sample that cut.

Proof. Choose k such that ℓ(k)=1. The r+2 actors have exactly one linear relation, their total sum. Prescribe B(p,a_i)=1 for first and last, zero for all others. The prescription respects the unique relation (two ones), so separation gives a p by linear elimination and native fusion. The prefix displacement identity in Theorem A gives b_j=Σ_(i<=j) B(p,a_i), exactly the asserted trace. A zero-bit monitor cannot distinguish idle from such a proper prefix. All endpoint monitors fail by F_S|K=I.

For maximal rank use the two minimum blocks. Their two helper readings are independent, so there is k∈K with both readings one. The actors of the two blocks span W0 plus two independent helper directions (the helpers are independent modulo W0 since their K readings are independent); the only two relations are the separate block sums. One fixed p can therefore satisfy first/last=1 inside each block and zero on every interior actor. The same one binary comparison detects every proper interior cut of either block and is zero at their shared boundary, as well as launch and final completion. It does not detect the intermediate boundary, which is genuinely record-restored. A recorder observing the two pulses may retain that occurrence evidence; sampling and storage are additional actual operations.

## 5. Actual J8, optimal constraints and independent replay

Take J8 row masks (22,41,73,134,97,146,148,104), all basis q values odd, cold Lagrangian W=[150,186,222,165]. Exhaust all 64 endpoint-invisible alternating matrices. The rank-two example has shortest word [148,184,46,2], held grade k=193, fixed comparison p=69, trace 0,1,1,1,0. Rank-four example has word [148,167,49,2,185,221,103,3], k=193, p=92, trace 0,1,1,1,0,1,1,1,0. Both have optimal simultaneous and permanent record disturbance.

Exhaustive linear-span check of every hot actor menu fixing each possible K0 hyperplane across three native cold W spaces of dimensions 2,3,4 gives 1,334 target/hyperplane cases. All agree with Theorem B. The script also synthesizes all 74 endpoint maps across the spaces (including three identity maps), verifies fully all nonidentity shortest words, peak-displacement and permanent-sacrifice, and produces a valid calibrated monitor for every map. No new hardware or Lean run; global F18 calls are the ideal full charged library. Actual implementation by in-place resident sweeps, scheduling and stable reference binding must be separately priced.

## 6. Boundary of the result

This is a new record-constrained execution theorem rather than the abstract reflection-length result. It shows a finite, sharply bounded interruption of the retained comparison structure is necessary but can be sufficient, and it supplies exactly positioned mathematical evidence to observe it. It fits both the original F09 distinction between return versus independent resetting and the new causal-cut herald requirement. The source can always be replaced by an observationally identical carrier if both the reference and all secured readouts are transported with it; nothing here prevents that. External novelty for the constrained record/monitor theorem not independently established yet; the unconditioned orthogonal algebra is known, as corrected.

## Replay source
```python
import contextlib,io,random,json
with contextlib.redirect_stdout(io.StringIO()):
 import invisible_charge_compiler as C
from itertools import combinations
def rank(vs): return len(C.basis(vs))
def sig(a,K,B):return sum(B(a,b)<<i for i,b in enumerate(K))
def unpack(v,base):
 w=0
 for i,a in enumerate(base):
  if v>>i&1:w^=a
 return w
def decomp(S,W):
 S=S[:];A=[];d=len(W)
 while any(S):
  i=next(i for i,s in enumerate(S) if s)
  j=(S[i]&-S[i]).bit_length()-1
  a,b=S[j],S[i]
  A.extend([unpack(a,W),unpack(b,W)])
  for k in range(d):
   if b>>k&1:S[k]^=a
   if a>>k&1:S[k]^=b
 return A
def matrix(word,B,n):
 return sum(C.apply(word,1<<i,B)<<(n*i) for i in range(n))
def code_target(A,B,n):
 return sum(C.target(A,1<<i,B)<<(n*i) for i in range(n))
def code_actor(a,B,n):
 return sum((a if B(a,1<<i) else 0)<<(n*i) for i in range(n))
B,q=C.form(C.J8,255);n=8
W=[150,186,222,165]
def test(W):
 K=C.basis(x for x in range(1<<n) if all(not B(x,w) for w in W));d=len(W);k=len(K);pairs=list(combinations(range(d),2))
 targets=[];monitor_examples={}
 for bits in range(1<<len(pairs)):
  S=[0]*d
  for z,(i,j) in enumerate(pairs):
   if bits>>z&1:S[i]^=1<<j;S[j]^=1<<i
  A=decomp(S,W);targets.append((A,code_target(A,B,n)))
  if not A:continue
  word=C.comp(A,B,q);maxdist=0;R=[]
  for a in word:
   R.append(a)
   maxdist=max(maxdist,rank(C.apply(R,x,B)^x for x in K))
  assert maxdist==1
  sacrifice=rank(sig(a,K,B) for a in word)
  assert sacrifice==(2 if len(A)==k else 1)
  assert matrix(word,B,n)==targets[-1][1]
  blocks=[word] if 2*len(A)<n else [word[:len(A)],word[len(A):]]
  kmon=next(x for x in C.span(K) if all(B(block[0],x) for block in blocks))
  req=[];trace=[0]
  for block in blocks:
   req.extend([1]+[0]*(len(block)-2)+[1]);trace.extend([1]*(len(block)-1)+[0])
  pmon=next(p for p in range(1<<n) if all(B(p,a)==z for a,z in zip(word,req)))
  observed=[B(pmon,C.apply(word[:i],kmon,B))^B(pmon,kmon) for i in range(len(word)+1)]
  assert trace==observed
  monitor_examples.setdefault(str(len(A)),{'word':word,'held_probe':kmon,'read_probe':pmon,'trace':trace})
 # exact hyperplane menu span and criterion.
 checks=0;nonidentity=0
 I=sum((1<<i)<<(n*i) for i in range(n))
 for ell in range(1,1<<k):
  hot=[a for a in range(1,1<<n) if q[a] and sig(a,K,B)==ell]
  assert all(not B(a,b) for a in hot for b in hot)
  moves=C.span(code_actor(a,B,n) for a in hot)
  for A,tar in targets:
   got=tar^I in moves
   want=not A or (bool(hot) and all(not B(hot[0],a) for a in A))
   assert got==want
   checks+=1;nonidentity+=got and bool(A)
 return {'W':W,'K_dim':k,'target_maps':len(targets),'hyperplane_menu_checks':checks,'nonidentity_reachable_pairs':nonidentity,'monitor_examples':monitor_examples}
results=[test(W),test(W[:2]),test(W[:3])]
print(json.dumps(results,indent=2))

```

## Exact output
```json
[
  {
    "W": [
      150,
      186,
      222,
      165
    ],
    "K_dim": 4,
    "target_maps": 64,
    "hyperplane_menu_checks": 960,
    "nonidentity_reachable_pairs": 105,
    "monitor_examples": {
      "2": {
        "word": [
          148,
          184,
          46,
          2
        ],
        "held_probe": 193,
        "read_probe": 69,
        "trace": [
          0,
          1,
          1,
          1,
          0
        ]
      },
      "4": {
        "word": [
          148,
          167,
          49,
          2,
          185,
          221,
          103,
          3
        ],
        "held_probe": 193,
        "read_probe": 92,
        "trace": [
          0,
          1,
          1,
          1,
          0,
          1,
          1,
          1,
          0
        ]
      }
    }
  },
  {
    "W": [
      150,
      186
    ],
    "K_dim": 6,
    "target_maps": 2,
    "hyperplane_menu_checks": 126,
    "nonidentity_reachable_pairs": 6,
    "monitor_examples": {
      "2": {
        "word": [
          148,
          184,
          46,
          2
        ],
        "held_probe": 65,
        "read_probe": 69,
        "trace": [
          0,
          1,
          1,
          1,
          0
        ]
      }
    }
  },
  {
    "W": [
      150,
      186,
      222
    ],
    "K_dim": 5,
    "target_maps": 8,
    "hyperplane_menu_checks": 248,
    "nonidentity_reachable_pairs": 35,
    "monitor_examples": {
      "2": {
        "word": [
          148,
          184,
          46,
          2
        ],
        "held_probe": 65,
        "read_probe": 69,
        "trace": [
          0,
          1,
          1,
          1,
          0
        ]
      }
    }
  }
]

```

Replay dependency: `invisible_charge_compiler.py`, included in the corresponding verified Drive archive and in Core XCIII.

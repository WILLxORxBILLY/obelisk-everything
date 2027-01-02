# Deterministic norm synthesis and the price of hiding a charge

Continuation of [the acquisition theorem](THEOREM.md). All heights refer to
reduced ratios unless stated. No analytic hypothesis is needed here. The
classical inputs are listed in [the ledger](SYNTHESIS-SOURCES.md).

## 1. What is fixed?

Let p₁,…,pₙ be distinct odd data primes. A supplied F12 experiment has a
full binary charge record s, reliable linear side record R s and demand T s.
First close T under required future operations if applicable. Eliminate
against R exactly as in §1 of the acquisition theorem. On a reliable fibre
the remaining k independent questions have 2^k equally large preimages
by linear algebra. This is counting, independent of any physics or prior.
We study the missing reads. A free observation of the gate controls or of
a routed value would invalidate the query model.

* **Literal** fixes d(s)=∏ pᵢ^sᵢ modulo rational squares. A mask a must be
  returned as the failure bit of Joint over ℚ against that same d(s).
  In S the output is a list of outside prime leaves q≡1 (mod 8), with
  optional inverses. These are the actual inputs required by the prime
  fold and by the certificate. O allows all odd outside primes.
* **Routed** retains the same rational prime channels, admits reversible
  changes of binary coordinates before the arithmetic encoding, and charges
  b additional private binary coordinates initially zero. A question maps
  (s,0ᵇ) injectively by a known affine permutation on n+b bits, exposes
  the first n only to the chosen norm test, and undoes the map. Calls may
  depend on earlier *returned answers*. The observer otherwise sees no
  intermediate values. A clean private slot that can hold an unknown bit
  is a resource even if borrowed from a conjugate axis already present.
  We do not presume that an opaque rational scalar supports this operation.
* **Quadratic base change** below is a third contract. It supplies a new
  coefficient algebra. It does not establish rational splitting of the
  original pair.

Read budgets in §§3–5 are deterministic worst-case, with correct replies.
The exact full-cube formula uses R empty, or applies after publicly removing
the known coordinates and defining the arithmetic carrier on the free
coordinates. We also give the formula with an existing reliable R on the
original carrier. Errors in the response channel are treated separately.

## 2. Literal one-shot synthesis is exactly a prime search problem

Call the search task **prescribed signs**. Given the data primes and a
binary vector a, output one outside q≡1 mod 8 with
c(q)ᵢ=[(pᵢ/q)=−1]=aᵢ. Input cost is the listed binary lengths. Then

> Deterministic polynomial-time literal S synthesis of a single missing
> linear question on every full cube exists iff deterministic polynomial-time
> prescribed signs exists. This remains true on the √2-inert data promise,
> with arbitrary fold depth, inverse leaves and repeated leaves allowed.

**Forward.** Append two new distinct data primes, appending 1,1 to the
vector. Find them by scanning small 3 mod 8 primes skipping the list.
Fixed-modulus prime distribution bounds this by polynomially many small
integers even if the input labels are large. With no reliable record and
this single demand, the collision algorithm requires exactly that bit.
Composition of a binary answer with a decoder cannot change this conclusion.
A successful two-class read must be a bijective relabelling and the norm
of 1 is always accepted. By §3 of THEOREM the local rows must be zero or
the target, and some row is nonzero. The target has weight at least two,
so no data-place row can supply it. At least one listed outside leaf
has the entire padded vector. Test each listed prime by Euler powering,
then drop the padding in the *specification*. This extraction does not
require decomposing an unlabelled composite. An implementation returning
only an opaque scalar is outside this equivalence.

**Reverse.** Add one fresh inert data prime, request both possible last
signs, and discard this temporary coordinate. The primes differ, have the
desired original signs, and their product cancels every data-place row.
A singleton needs only one call, zero needs no call. With polynomially
many demands and polynomially many Hamming check rows this remains
polynomial by composition. Fresh-prime selection, elimination, CRT if
used, primality certification and evaluation must still be charged.

This is a reduction both ways even for a single distinction. Neither
rank reduction nor allowing a longer product can replace that search in
the literal prime-leaf grammar. This is not a lower bound against all
algorithms that can propose exponentially large *numbers* of polynomial
bit length. The next results are genuine lower bounds with specified caps.

## 3. The local equations give an exact decision-tree price

For a partner Q let W(Q) be the span of its local Hilbert obstruction rows
from THEOREM §3. Joint holds precisely on W(Q)⊥. Write r(Q)=dim W(Q).
This is a formulation-derived collision statistic. A rank-zero test is
constant and cannot acquire anything. Let r be the **least positive** rank
on a nonempty informative menu, with any leaf, height and depth caps
already applied. If there is no such rank, no positive demand is decidable
by these tests. For the historical extra partner 2 with inert data,
r(2)=n by the inert valuation test.

Let f=rank R, N=n−f and k=rank[R;T]−f. On each reliable fibre, r(Q)
independent equations restrict to at least r(Q)−b−f independent equations
because the affine image has codimension b+f. The largest nonconstant yes
set therefore has at most 2^(N−h) points, where

    h = max(1, r−b−f).

**Sharp adaptive theorem.** For k>0 the exact number of clean binary
calls in the routed contract is

    C(h,k) = 2^h − 2^(h−k)     when 1 ≤ k ≤ h,
             2^h − 1 + k−h    when h ≤ k ≤ N.

For k=0 it is zero. In particular a single parity costs exactly 2^(h−1).
Polynomial call count for arbitrary demands is equivalent to h=O(log L)
where L is the input bit length. Finding a low-rank witness can have a
separate cost. For one read the sharp private width is max(0,r−f−1).

**Necessity.** Contract questions constant on the current feasible set.
Follow the all-no path, where no means the small compatibility set was
missed. If it uses m calls (pad by empty yes branches), the jth yes
branch contains at most 2^(N−h) cases, and also at most
2^(m−j)·2^(N−k) cases by its remaining decision-tree leaves.
The final no leaf contains at most 2^(N−k). These disjoint pieces exhaust
the reliable fibre. Dividing by the target fibre size gives

    2^k ≤ 1 + Σ_{j=1}^m min(2^(k−h), 2^(m−j)).

For k≤h this gives the first line. For k≥h first m≥k by counting, then
the last k−h terms sum to 2^(k−h)−1. The remaining m−k+h terms give
the second line. No averaging, random inputs or nonadaptive restriction
entered this bound.

**Sufficiency.** For a least-rank Q reduce its equations to r coordinate
checks by an invertible change of basis. Use up to b+f known slots to
fill r−h of those checks with zeros. Choose any h independent linear
forms on the free coordinates for the rest and translate their expected
answers to zero. Complete to an invertible affine map on n+b coordinates.
Thus any specified h-bit cell can be tested. For k≤h append h−k nuisance
forms and test every cell except those of one default answer. For k≥h
locate the first h target bits by at most 2^h−1 equality calls. Hold h−1
known answers fixed and test one new bit per subsequent call. Translate
known values using the public history, then undo every preparation.
Every decision refines a live F15 collision or terminates at closure.
This constructs the decision tree implicitly without writing a table
of 2^N cases. A nonadaptive one-parity optimum also follows.

The lower bound for f=0 survives even arbitrary injective nonlinear
routing if b<r. A rank-r yes cell lifted by b binary private coordinates
has size 2^(n+b−r). For b≥r the ordinary binary information bound suffices.
Discarding unobserved charge, branching on the hidden data or admitting
unpriced additional copies would change this argument.

## 4. Reading the optimum directly from the prime menu

In S, for selected odd-support leaves I, the outside rows are c(q), and
the data rows are eᵢ wherever v=⊕_{q∈I} c(q) is 1. These rows XOR to
zero. Build a **labelled** column list of the nonzero c(q) and all n
coordinate units. Keep duplicates with distinct labels. A circuit means
a minimal nonempty dependent subset. A circuit is feasible when its
prime side obeys the caps, assuming a downward-closed menu of subsets
(for a fractional height cap, existence of some allowed partition).

> The least positive local rank is the smallest feasible circuit size
> minus one. A minimum circuit itself specifies an optimal partner.

Indeed every informative test contains a circuit among its nonzero rows.
Conversely the units are independent, so each circuit uses a prime.
The XOR of its prime columns determines its unit columns uniquely. Its
row rank is its size minus one. Deleting prime leaves can only decrease
the two side products and balanced depth. Zero columns never help.
This proof applies to S. For O use the full row test with its dyadic row.

On the six data primes the following exact values hold for caps on each
S leaf and unrestricted products. Verification enumerates all subsets
through each breakpoint.

|maximum leaf|least rank|partner attaining it|single parity calls with b=f=0|six-bit calls|
|---|---:|---:|---:|---:|
|below 17|none|—|impossible|impossible|
|17–72|4|17|8|17|
|73–88|3|17·73|4|10|
|89–312|2|41·89|2|7|
|313 onward|1|313|1|6|

At 89 the two visible vectors are 61 and 57, whose XOR is unit 4.
The actual joint test has two independent rows. At 313 just one
coordinate is visible. Any parity can be routed into it. This is not
a literal claim that 313 already has each of the 63 sign patterns.

## 5. Sharp obstruction even with adaptive synthesis and arbitrary folds

Here are unbounded families on which bounded prime proposals genuinely
fail. This is stronger than an objection to testing primes in increasing
order. Fix n large and take X=2^⌊n/10⌋. There exist n distinct inert data
primes of O(n) bits such that **every** positive squarefree integer
1<Q≤X has at least n/32 data nonresidues. In particular P has total
input length Θ(n²). Use the same P for all demands and caps below.

**Proof.** Set Y=X^16 and sample each p independently and uniformly among
primes in (Y,2Y] congruent to 3 or 5 modulo 8. This probability is only
an existence argument, never an assumption about a charge. The fixed
progression prime number theorem gives (1+o(1))Y/(2 log Y) choices.
For Q=2 the sign is always negative. Otherwise write Q=2^a u with
odd squarefree u>1. In the reduced classes modulo 8u with p≡3,5
modulo 8, exactly half have (Q/p)=+1 by reciprocity and CRT. That
is φ(8u)/4 classes. Brun–Titchmarsh in the interval of length Y bounds
the count in each class by 2Y/(φ(8u) log(Y/(8u))). This factor of two
is too large for the one-sign estimate. Use *two* signs instead.

At most one Q can have positive-sign frequency >4/5. For two different
odd parts the two characters of the odd residue groups are independent
(nonempty distinct supports over F₂). Conditional on either allowed
residue mod 8, exactly a quarter of the classes give two plus signs.
With m=8 lcm(u,u′)≤8X² there are φ(m)/8 such reduced classes.
Brun–Titchmarsh therefore bounds their simultaneous frequency by

    (1+o(1)) log Y / (2 log(Y/m)) ≤ 4/7 + o(1) < 3/5.

Two frequencies >4/5 would force intersection >3/5. If the odd parts
agree the signs are opposite because (2/p)=−1. This proves the claim.

Take N₀=n−⌊n/8⌋ independent samples. For any nonexceptional Q let Z
count its negative signs. Markov applied to 4^(−Z) bounds the probability
that Z<n/32 by 4^(n/32)(17/20)^N₀. Multiplying by X still tends to zero
since (1/10+1/16) log 2 + (7/8) log(17/20)<0. Coincidence of any two
sampled primes also has probability o(1). Fix a successful sample.
If there is an exception choose ⌊n/8⌋ additional distinct inert primes
with its negative sign. This costs only O(n) bits per prime **in size**:
choose an odd-part residue by CRT, and distinct residues 3 mod 8 in
(2Y,4Y) modulo a power of two >4Y and ≤8Y. Linnik supplies a prime
in each combined reduced class. These primes exceed 2Y and are pairwise
distinct. Without an exception choose any further inert primes in those
distinct dyadic classes. This finishes the existence proof. It makes no
efficient sampler claim.

**Consequences for literal and routed synthesis.**

1. If reduced height is H≤√X (or integer height ≤X), the odd-exponent
   support product is ≤X. Unless trivial, at least n/32 data-place unit
   obstructions survive, so literal parity is impossible. This also
   applies to arbitrary positive rational partners in that height box,
   since every data prime is larger than X. With b=f=0 any adaptive
   protocol needs 2^Ω(n) calls even for a single bit. The exponent is
   sharp in order because equality translates of the old 2 test suffice.
2. Even remove the total height cap. Restrict only the prime **leaves**
   to q≤B, 2≤B≤X, and allow arbitrarily many factors, inversions,
   repetitions, affine reorientation and adaptive proposals. For S,
   any selection of j≤⌊log_B X⌋ distinct leaves incurs at least n/32
   data rows. If there are more, every subset of that many outside rows
   is independent, since a nonempty dependence would give a product
   ≤X with all positive data signs by reciprocity. Thus

       r ≥ min(⌈n/32⌉, ⌊log_B X⌋).

   For O this argument needs care because reciprocity adds ε. A
   dependence of outside c rows for a small subproduct gives either
   zero data characters or ε. Two independent such relations yield a
   nonempty one with even total δ, an impossibility. Thus the bound
   loses at most one rank in O. Adjoining the prime 2 also works with
   this one-rank loss by first testing a small total product, and in
   the large case using at least ⌊log_B X⌋ odd leaves. This is a rank
   argument over local rows, not a bound on a particular enumeration order.
3. For any fixed polynomial numeric leaf ceiling in input length,
   r=Ω(n/log n) on these families. Hence even unlimited setup time,
   a fully informed choice of probes and polynomially many adaptive
   reads cannot solve one parity with b+f=o(n/log n). In particular no
   polynomial-time compiler using such leaves can do it. Conversely
   with polynomial read budget, the compiler needs either private
   capacity or **log B = Ω(n/(b+f+log L))** on this family, up to
   absolute constants. For constant b,f and a single read it must
   emit a prime of Ω(n) bits.
4. The order n/log n is attainable for the least rank when the menu
   contains every S prime ≤n³. There are M=Ω(n³/log n) of them by
   fixed progression prime distribution. Each has nonzero character
   by the construction. Put t=⌈n/log₂ n⌉. There are at least
   (M/t)^t > 2^n subsets of size t. Two have equal XOR. Their nonempty
   symmetric difference has ≤2t leaves with no data-place obstructions,
   hence positive rank ≤2t. A deterministic search storing the subset
   XORs costs 2^O(n) bit time and space, and the winning product has
   O(n) bits. This matches the **query exponent** with preprocessing
   and the single-call private-width order. It gives no polynomial
   search for that near-minimum rank.

These lower bounds are on the actual observable partitions even where
the compiler may choose its own next partner. They rule out the shortcut
of synthesizing arbitrary large partners merely by folding polynomially
bounded primes. They leave an unrestricted prime-construction algorithm
room to jump directly to larger labels.

## 6. A deterministic rational compiler with a paid private register

On any √2-inert bank, keep the original ratio-2 test. It has rank n.
The exact one-read price for a nonzero parity on the full cube is
n−1 private bits. Pick an index j in its support. Accumulate the XOR
into position j by wt(a)−1 reversible controlled additions, swap the
other n−1 inputs into clean private positions, and expose the original
prime slots. Their product is now exactly 1 or pⱼ, so failure of the
single old Joint(2,·) is the requested parity. Undo the swaps and additions.
The observer cannot see the accumulator separately. Unrestricted observation
of that register would make the arithmetic stage redundant. The original
mathematical data are restored, but the read is on the routed, re-prepared
data. This is **not** a literal one-shot compiler on a sealed d(s).

This routing is available from the actual F18 equation, conditional on
preparation, direction choice and execution. In a hyperbolic basis write
x=Σ sᵢ Bᵢ, with B(Aᵢ,Bⱼ)=δᵢⱼ and each half internally silent. For i≠j,
the three commuting turns at Aᵢ, Bⱼ, Aᵢ+Bⱼ add
B(Aᵢ,x)Bⱼ+B(Bⱼ,x)Aᵢ to x. On the prepared half this toggles j by i
and returns the other half clean. Three controlled additions implement
a swap. Thus ≤6(wt(a)−1+3(n−1)) turns including undo suffice. Arbitrary
linear maps in §3 cost O((n+b)²) such additions by elimination, plus
translations by known F4 profiles and their inverses. Turn histories,
controls and the right to borrow slots are supplied and paid. No resource
of the record is inferred from an unspecified execution law.

**Composition.** Run once per installed survivor and reconstruct dependent
questions with the recorded row reductions. For one adversarial returned
bit error run instead on the k+r₀ rows of the shortened Hamming panel from
THEOREM §1, 2^r₀≥k+r₀+1 with least r₀. Every routed test is undone before
the next, so the same n−1 slots suffice. The information and transcript
bounds still apply. This deterministic procedure is polynomial and uses
zero searches for new primes on the promised inert input. For the given
prime list the promise can be verified by AKS and residues mod 8. For a
strict S witness of rank r the same construction via §3 uses r−1 slots;
e.g. 17 costs three on the six bank, while 313 costs zero.

## 7. Two turns, one quadratic field, no fresh prime search

There is a stronger deterministic solution under a precise scalar-extension
contract. The same original data labels work for every request. One
calibration per inert bank suffices, without n−1 additional private bits.

**Field rule.** For rational Q,d and a quadratic field K, form the *same*
matrix problem as THEOREM §2 over K. A place v carrying a failing
quaternion symbol persists at each split place above v, while an inert
or ramified quadratic local extension kills that obstruction. Indeed the
local invariant is 0 or 1/2 modulo 1 and restriction multiplies it by
local degree. Apply local-global injectivity over K. In particular a
rational obstruction removed this way may still be present over ℚ.
Equivalently for K=ℚ(√F) the new test asks for four rationals x,y,z,w
satisfying **both**

    x² + F y² − Q(z² + F w²) = d,       xy − Q zw = 0.

This is a new admissible norm test, with no primitive geometry and no
promise of quickly producing the four witnesses.

Let P=∏ pᵢ for the original √2-inert labels, n≥1. Define

    F = 2 + kP,    k the least positive residue of −P mod 8.

Since P²≡1 mod 8, F≡1 mod 8. Each pᵢ sees F≡2, a nonsquare.
Consequently K is genuinely quadratic, all data places are inert and
2 splits. For the original partner Q=2 and unaltered d(s) the only
possible rational failures are the selected pᵢ and the dyadic parity,
because (2,pᵢ)₂=−1. Thus

    Joint_K(2,d(s)) fails iff ⊕ᵢ sᵢ=1.

The calibration uses a product and a three-bit residue, F≤7P+2.
For n≥2 degree two is least for this direct all-ones read with Q=2
and these data. Degree one reads OR and fails on a double selection.
For n=1 no extension is needed.

**Exact F18 routing lemma.** Let b be the nonzero mask actually observed
and a any desired nonzero mask. If a=b do nothing. Otherwise choose v
with a·v=b·v=1. A common support position suffices, or take one from
each disjoint support. Write u=a+b. On the prepared B-half enact

    T_{A(u)}   then   T_{A(u)+B(v)}.

The second comparison equals the first because u·v=0. The two copies
of A(u) cancel. The result is in the same prepared half at
s′=s+v(u·s). This is invertible, b·s′=a·s, and the comparisons can
be undone in reverse order. One fixed turn cannot make a nonidentity
map of the whole B-half back into itself. A nonsilent actor has an
A-component and on some case leaves that half. Thus at a clean read
boundary with fixed actors, f=0 and this fixed nonzero sensor, the
forward price is exactly zero or two turns, and restoration costs
another zero or two. Forming the actors takes at most O(n) named XORs
and logarithmic fan-in-two depth, excluding the admitted access to
arbitrary generated actors. Each turn includes its own comparison and
conditional change. The ambient dual axes and transient A component are
part of the supplied 2n-dimensional charge algebra. “No private bits”
means no extra invisible bits **at the read boundary**. It does not
mean memoryless hardware. The result assumes returned observations
only at that boundary, with no disclosure along the way.

Taking b=all ones now gives a deterministic single-call realization
of every required parity over one quadratic base, with the same n
rational data labels, no mask-dependent prime search, and a fixed
partner. On the six bank F=1181897. There is also a **pure rational**
implementation on the historical six: b=2 (mask selecting 5), Q=313
because its sole data nonresidue is 5. The ten original masks take
18 forward turns and 18 undo turns, ten uses of a single rational
setting h=1/157, and no private slot. With the dyadic sensor the price
is 20+20 turns and ten uses of h=2/3. In both cases routing is paid.
Rereading the original d unchanged ten times could never do this.

## 8. A single static carrier for a whole panel, with no hidden-state routing

There is an alternative if selecting the partner must be the **only**
online change. Allow one demand-dependent but state-independent carrier
preparation and one common quadratic base. This time the data are
recoded once. No rerouting occurs between questions. Arbitrary distinct
odd pᵢ are allowed.

**Theorem.** For m explicitly required distinct nonzero masks (including
any redundancy rows), a deterministic polynomial-time algorithm produces
a quadratic field K, fixed positive integers Dᵢ and m distinct primes
qⱼ≡1 mod 8 outside the bank, each O((m+n) log(2+m+n)) in numeric value,
such that simultaneously for every s and every j,

    v_{pᵢ}(∏ Dₗ^sₗ) = sᵢ,
    Joint_K(qⱼ,∏ Dᵢ^sᵢ) fails iff aⱼ·s = 1.

There is no exponential table. Each partner is one prime. The indexed
data-to-charge map is injective modulo rational squares via the original
labels. For a full rank demand it is also injective modulo K squares,
since the tests separate all s. Do not assume the latter for a partial
demand.

**Construction and proof.**

1. Sieve or trial-divide for the first m primes 1 mod 8 not in the data.
   The fixed progression prime number theorem gives the bound even
   after skipping n labels. Find a nonresidue zⱼ modulo each by searching
   at most qⱼ−1 values. Set U=∏ qⱼ, P=∏ pᵢ. By CRT choose 0<uᵢ<PU
   with uᵢ≡1 mod P and pᵢuᵢ≡zⱼ if aⱼᵢ=1 and ≡1 otherwise modulo qⱼ.
   Put Dᵢ=pᵢuᵢ. This enforces both the original valuations and every
   desired sign at the small partner primes. The Dᵢ can be composite.
2. Produce a pairwise coprime generating list E for all Dᵢ by repeated
   gcd splitting of two distinct entries x,y with g=gcd(x,y)>1 into
   g,x/g,y/g. Drop ones and deduplicate. Each old generator is still
   a product of powers of current generators. Each step decreases the
   product of the distinct entries by at least a factor two. At most
   log₂(∏Dᵢ) steps suffice. No decomposition into primes is required.
3. Put R₀=∏_{e∈E}e. Take F=R₀(1+tR₀), with 0≤t<U chosen to make
   F≡1 mod U. This is one modular inverse since gcd(R₀,U)=1.
   A prime that has odd valuation in any Dᵢ occurs in just one e, with
   odd exponent there, hence has odd valuation in F. In particular
   v_{pᵢ}(F)=1 and F is nonsquare. Every relevant odd data-support
   place ramifies in K=ℚ(√F). Every qⱼ splits.
4. At the rational places of (qⱼ,∏Dᵢ^sᵢ) only qⱼ and odd data-support
   places can fail, since qⱼ is a dyadic square and positive. All the
   latter failures disappear over K by step 3. At both places above
   qⱼ the obstruction is exactly aⱼ·s by step 1. This proves the
   simultaneous claim. Existence of a partner alone does not grant
   the external norm sensor. A conventional exact evaluator from the
   supplied integer products can use Euler's criterion at qⱼ directly.

Why both changes matter: for an unmodified rational pair a base extension
can delete local rows, never make a missing nonzero row. With the original
primes and qⱼ split, c(qⱼ) still has to equal the desired mask if it is
the surviving row. Conversely, CRT alone leaves unwanted independent
obstructions over ℚ. The implementation checks an explicit failure of
that shortcut. The simultaneous result is a compilation of a polynomial
demand list, not of all exponentially many future masks at once.

## 9. Complete cost model

Let L=bit length of the listed input including both matrices and labels,
A=bitlen(P), V=bitlen(U) and C=bitlen(∏Dᵢ) for §8. The empty demand
requires no bank. Gaussian elimination of the supplied rows and syndrome
generation cost polynomial bit time in L. Repeated repairs and no-charge
postprocessing are not black-box free operations. See EXECUTION for the
baseline costs of closure, native checking and Boolean comparison.

* §6 and §7 need O(n) binary product nodes and O(n A²) preprocessing
  with schoolbook multiplication. The labels are promised prime, distinct
  and inert; if untrusted add deterministic AKS tests and residue checks.
  The §6 reference implementation uses linear many routing gates per
  row. The §7 actors cost O(n) each to form, each gate's pairing and
  conditional update cost O(n) Boolean operations with controlled placement.
  The actual hidden rational product, if required, uses n selected
  factors including 1 for inactive slots, ≤A bits, n−1 multiplications
  and depth ⌈log₂ n⌉ by a balanced tree. Charge re-preparation on each
  routed call. §7 can evaluate the surviving dyadic predicate directly
  from d modulo 8. §6 with a single exposed channel can compare to 1.
  These are exact decisions on the specified family, not searches for
  rational points. Search and setup for 313 are a fixed scan through
  313 or verification of its six symbols, not a uniform shortcut.
* §8 has V=O(m log(2+m+n)), C≤(n+1)A+nV+O(1),
  bitlen(F)≤2C+V+2. If Qmax bounds the prime scan, trial division uses
  O(Qmax^(3/2) log² Qmax) bit operations plus membership tests against
  the data, and nonresidue searches O(m Qmax log³ Qmax). Iterative CRT
  uses O(nm(A+V+1)³) bit operations conservatively. Even scanning every
  pair of ≤C generators after each refinement costs O(C⁶) by a crude
  cubic Euclidean bound. The final modular inverse, products and all
  certificate checks are polynomial too. The data and field are prepared
  once, then d costs n−1 folds and O(n C²) bit operations per incoming
  state. Charge its persistent storage or regenerate it for subsequent
  tests. One scalar decision by reduction and Euler powering costs at
  most O((C+V+1)³) bit operations. Factorized preparation from s need
  not disclose s to a receiver with only norm access.
* Exact rational control uses h=2v/(u+v) for u/v and integer pairs.
  For integer ratios ≤H, any two distinct readings differ by at least
  2/(H(H+1)). Hence 2^(−b)<1/(H(H+1)) suffices for scalar identification
  with absolute error ≤2^(−b). For the actual finite codebook the exact
  condition is 2^(1−b)<min gap; a single fixed setting needs no address
  discrimination. If the endpoint 0 is an allowed confusion, include
  it explicitly. Data settings are bounded by H=P in §§6–7 and by
  H=∏Dᵢ in §8. Thus O(A) or O(C) absolute bits suffice, which can still
  mean exponentially small physical tolerance. The field polynomial
  coefficient F is an exact binary integer. A real approximation of √F
  is not a substitute for the declared field operations. No tolerance
  bound here protects an arbitrary continuous input or faulty control.
* Compare matched formal tasks only. If s is exposed a Boolean competitor
  can compute parity with wt(a)−1 XORs, or compute the same residue tests
  and circuit, with no cost advantage established for the field method.
  Under restricted black-box access both competitors obey §3. Polynomial
  setup and evaluation are Turing claims about the explicit constructions,
  not hardware speed, amplitude dynamics or autonomous occurrence.

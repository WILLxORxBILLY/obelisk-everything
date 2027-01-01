# Adaptive self-production: exact age-three optimum, higher-rank price, and all-age computable variational law
**Continuation of [Delay quantization](README.md), January 1, 2027.** [Exact checker](adaptive-verify.js). The earlier fixed-delay result was conditional on a specified age menu; this note removes the fixed-age restriction, derives rank collapse and a finite F22 continuation model, and solves the first new ineligible age-three case exactly.

## 1. General native-grade update and invariant rank

Consider the original `produce` guard and addition. At step n one may select an older grade of age 1≤d_n≤D, if B(q_n,q_(n−d_n))=1, and append q_(n+1)=q_n+q_(n−d_n). The declared menu retains the last D+1 grades. No metric, probability, scale or clock is used in this section. State G records the comparison matrix in order (current, age1,…,ageD).

The exact deterministic update on permitted d is:
G'_(0,j)=G_(0,j−1)+G_(d,j−1) for j≥1;
G'_(i,j)=G_(i−1,j−1) for i,j≥1, diagonal zero and symmetry.
The guard is G_(0,d)=1. This is the native F18/F8 comparison update, then a shift of the retained roles. It requires no grade identity and no supplied transition table. Reflection, neighboring zero, or failure of the guard is itself a distinction. On any sufficiently long generated history every adjacent pair in G is positive.

Let W_n be the span of current and D preceding grades. Then W_(n+1)⊆W_n always. With age strictly less than D, the new grade is in the span of the D retained grades; the entire new span is that span. Thus dimension cannot grow and a short step reduces its maximum to D. Rank of the comparison restricted to this span cannot grow.

**Corollary.** If D is not 1 mod 3, an all-positive indefinite run eventually takes a short step (fixed oldest was ruled out by Theorem A). Its surviving comparison rank thereafter is at most 2 floor(D/2). In particular, maximum age three forces rank two or less; positive guards require at least rank two. Even if hidden radical grades survive, their internal comparison quotient is a single charge triangle. The same holds for age two. This is a statement about the actual evolving span, not a presumption of a two-dimensional starting space.

### Exact finite reduction for every D
Every alternating G with adjacent pairs positive is specified by D(D−1)/2 unconstrained bits. The exact transitions above generate a finite directed graph, including observable refusals. An initial alternating matrix is realizable (embed into a separating space if necessary); along every legal word the next actual comparison table agrees by induction. The graph can be minimized for any declared set of target questions by the original F22 continuation equivalence. This is a sufficient finite state for comparison/admission, not automatically for external grade identity or scalar amplitude.

## 2. Full exact graph census

`adaptive-verify.js` independently enumerates every adjacent-positive table and every permitted age for D=1..6, tests nonincrease of comparison rank across edges, and computes complete strongly connected components (SCCs). Rows below list cyclic SCC counts and total nodes per persistent comparison rank, not a count of physically autonomous processes.

| D | All states | Legal edges | Cyclic SCC | Cyclic nodes by rank |
|---:|---:|---:|---:|---|
|1|1|1|1|2→1|
|2|2|3|1|2→2|
|3|8|16|1|2→4|
|4|64|160|2|2→8, 4→2|
|5|1024|3072|2|2→16, 4→101|
|6|32768|114688|5|2→32, 4→1516 (three SCCs), 6→5|

All 33,867 states, 117,940 permitted transition checks (sum of rows: 1+3+16+160+3072+114688=117940). Cyclic entries can be reproduced using arbitrary initial admissible comparison tables. The rank-two cases can also be seeded from original E/U. No claim that rank-four or rank-six starting table is already installable from the original eight.

**Additional exact finite consequence:** D=4 rank-four indefinite operation has precisely one cyclic SCC, two vertices (bit masks 14 and 49, indexing nonadjacent pairs lexicographically), with internal edges 14--4→49--2→14. Its indefinite schedule is necessarily the period 4,2 up to phase and finite transient. D=6 rank-six indefinite operation likewise has exactly five cyclic nodes 31285→21173→23219→23165→22433→31285, ages 6,6,6,6,1. For D=6 rank-four cycles also exist, including 3- and 6-node SCCs and a 1507-node SCC. The high-rank cases are distinct from the optimum rank-two geometry. A direct reproducible query is to call `graph(D)` from the checker, select cyclic components with rank D, and list adj[s] edges whose endpoints remain inside the component.

## 3. Universal computable feedback-rate theorem

Now supply the same conditional scalar lift as in the previous note: s_(n+1)=g s_n s_(n−d_n), 0<g<1, magnitude ≤1 and positive. Set x_n=−log(g s_n)>0, then x_(n+1)=x_n+x_(n−d_n). In recency order v=(x_n,…,x_(n−D)), let M_d denote its (D+1)-dimensional nonnegative integer update. On generated history, v lies in the invariant cone
v₀≥v₁≥…≥v_D>0, v_i≤2v_(i+1); normalize v₀=1 so each coordinate lies in [2^(−D),1].
Any valid feedback word is therefore a product of M_d associated to an actual finite comparison-graph path.

For path p let C(p)=ln[(M_p 1)_0], with 1 the all-ones initial loss vector. Its nonnegative integer value inside the log is computed without optimizing physical amplitudes. Whenever p,q concatenate,
C(p)+C(q)−D ln2 ≤ C(pq) ≤ C(p)+C(q).
This follows by normalizing M_p 1 to leading coordinate 1 and applying the componentwise bounds through nonnegative M_q. Thus the record of actual allowed operations makes the cost almost additive with a uniform error, regardless of path length.

For any cyclic strongly connected component S with K nodes, let m_N be the minimum C(p) over length N paths staying inside S. The optimal asymptotic log-growth rate a_S (infimum of limsup ln x_n/n over infinite paths in S) is bounded by
 max(0,(m_N−D ln2)/N) ≤ a_S ≤ (m_N+(K−1)ln2)/N.
For the lower bound chop any infinite path into N-step blocks; each block contributes at least m_N−D ln2, with a remainder whose effect is bounded for fixed N. For the upper bound close a minimizing path by a shortest path of length at most K−1 back to its start. Each step at most doubles the leading coordinate, so this closure costs at most (K−1)ln2, and repeating the closed word is legal. Subadditivity gives the upper bound; the true denominator N+closure length can only improve it. Nonnegative costs justify the displayed looser denominator. The initial normalized vector changes any finite-word cost by at most D ln2 and does not change an asymptotic exponent.

The gap ≤(D+K−1)ln2/N tends to zero. Hence for every finite D, with arbitrary or specified reachable initial comparison tables, the optimal growth factor exp(min_S a_S) is computably approximable with an explicit error certificate via finite feasible paths, and **periodic feedback words approximate the infinite adaptive optimum arbitrarily closely**. If a starting table is supplied, restrict to reachable cyclic SCCs. Any infinite graph path eventually remains in one SCC of the finite condensation graph. This is not a claim of polynomial synthesis complexity, nor that a periodic optimizer always attains the infimum. It is an exact reduction of an infinite nonlinear adaptive scaling problem to finite native comparison structure plus an explicit uniform convergence guarantee.

### Geometry forced by optimal resource rate

For D≡1 mod3, Theorem B of the preceding note gives the absolute optimal growth factor λ_D. Let f_n be the fraction of shorter-age choices up to step n. Its positive left Perron potential S_n has each step multiplier between λ_D and λ_D+1, and every shorter step multiplier at least λ_D+ε_D with ε_D=2^(−2D)/λ_D^D after the initial generated history. Thus the limsup log-growth rate equals ln λ_D **iff f_n→0**. Necessity uses a subsequence with positive shorter-step density; sufficiency multiplies the upper bounds. A vanishing density of short choices implies arbitrarily long D-only runs. A run of m=D(D+1)/2 positive oldest offers forces the full internal comparison table of that starting window to rank two by Theorem A. Nonincrease of comparison rank then makes the whole subsequent internal geometry rank two. Conversely the charge triangle attains λ_D. Thus under this explicitly supplied scalar law, **attaining the optimal long-run scaling cost forces eventual charge-plane geometry**, even allowing arbitrary adaptive shorter choices and arbitrarily high initial rank. This is stronger than the earlier merely fixed-delay theorem.

This is an optimizing geometry theorem, not a proof of bare lawful selection or an actual physical minimization principle.

## 4. Exact all-schedule optimum when D=3

By §1 eventual rank two, so write the four most recent charge phases in chronological order using canonical renaming. Adjacent phases differ and the four-state normalized quotient is
A=0120, B=0121, C=0101, D0=0102.
(Use D0 for a graph state, D=3 for maximum age.) The exact allowed edges, computed by the positive `produce` rule, are:
A--1→A, A--2→B;
B--1→D0, B--3→C;
C--1 or 3→D0;
D0--1 or 3→A, D0--2→B.

Replacing the shorter of two edges with identical next comparison state by the longer lowers (or preserves) the top loss value and gives same subsequent guard availability. All M_d are monotone on positive vectors and the order of recent x's is preserved, so for the purpose of minimizing loss replace C--1 with C--3 and D0--1 with D0--3. For any original schedule, the dominated-edge replacement reproduces the same charge states and has coordinatewise no larger loss. Thus it suffices to lower-bound every path of the reduced graph. Any endlessly legal run either visits B infinitely often or ends on A--1→A forever. The latter rate is golden ratio > the optimum.

At a completed arrival to B, preceding age was 2, so x_n=x_(n−1)+x_(n−3). Represent the four recent values as (a+c,a,b,c), where a≥b≥c>0, a≤2b, and a≥b+c/4. Last inequality: x_(n−1)−x_(n−2)=x_(n−2−d), d≤3, so this is ≥x_(n−5)≥x_(n−3)/4 after initial transients. Legal B-to-B blocks in the reduced graph are:
  12, 332, 13 1^k 2, 333 1^k 2 for k≥0.
They arise by following B→D0 or B→C→D0; from D0 either return B directly via 2 or take age3 to A, loop on age1, then 2 to B. The output at B after a block again has the same relation. The block matrix Q(w) on (a,b,c) is the last three rows of M_w times the embedding [[1,0,1],[1,0,0],[0,1,0],[0,0,1]].

For the candidate 3332 (equivalently 2333 under rotation) the block matrix is
  Q=[[2,1,2],[1,1,2],[1,0,2]].
Its characteristic polynomial is μ³−5μ²+5μ−2. Its Perron root is μ≈3.831177207208337. Set λ=μ^(1/4)≈1.399049433852372. A positive left eigenvector w=(1,1/(μ−1),2μ/((μ−1)(μ−2))) satisfies wQ=μw.

We certify for every B-return block w·Q(block)v ≥ λ^(length) w·v on the declared cone a≥b≥c, a≤2b, a≥b+c/4. Here is a compact exact finite reduction (implemented with rational root enclosures in the checker, no floating inference):
* Equality for 3332.
* For block 12, write delta=wQ−λ^2w. The certificates delta₀>0, delta₀+delta₁>0, 5delta₀+4delta₁+4delta₂>0 imply positivity by a≥b+c/4 and b≥c.
* For block 33312, use a≤2b and c≤b: if the corresponding lower first and third coefficients are negative, the conservative bound (2delta₀+delta₁+delta₂)b is positive. All signs of the lower coefficients and strict positivity of that expression are checked.
* For blocks 332, 132, 1312, 13112, 333112, 131112, 3331112, all initial cumulative sums of the row delta are positive, proving positivity on a≥b≥c.
* These finite cases include k=0,1,2,3 for both families 13 1^k 2 and 333 1^k 2. For k≥2 the matrices satisfy Q(k+2)=Q(k+1)+Q(k) by Cayley–Hamilton for M₁ (characteristic t²(t²−t−1)). Since λ²<λ+1, the two successive inequalities induct to all larger k.

The checker uses exact integer arithmetic and enclosures 3.8311772072<μ<3.8311772073, 1.3990494338<λ<1.3990494339, with rational bounds on w. We multiply through positive denominators, never round a required inequality. This establishes the lower bound on every completed block multiplication. A partial block contains at most three initial non-one steps and then a run of ones; positive monotonicity and ordinary Fibonacci growth bound its cost below by a fixed constant times λ^r relative to the starting block, uniformly in its length r. Thus the lower rate also holds between B-return boundaries and for any infinite tail of ones. Repeating 3332 attains the bound by Perron growth and is grade-legal from the original charge triangle. The verified E/U fixture uses 2333 for 12,000 consecutive positive productions on each bank with unchanged comparison masks. Hence **age-three's exact optimal loss exponent is μ^(1/4)** over every adaptive schedule and arbitrary initial ambient rank. This is strictly above the unphysical always-oldest rate ≈1.380277569.

For D=2 the previous theorem gave (2+sqrt3)^(1/3)≈1.551133518. D=1 is golden ratio. D=4 unconstrained optimum λ_4 is the root of λ⁵=λ⁴+1 (equivalently plastic constant), ≈1.324717957 and is forced eventually rank two. Together we now have exact optimizers for every D=1,2,3,4 and general computable variational law for all D.

## 5. The actual price of higher-rank geometry at D=4 and D=6

For D=4 rank-four persistent comparison geometry, the exact native comparison graph from §2 forces periodic ages 4,2. The recurrence matrix product M₂ M₄ has characteristic polynomial t(t⁴−t³−t²−t−1). Its positive growth exponent per production is the square root of the positive dominant root of t⁴−t³−t²−t−1, approximately 1.388366657. This exceeds the rank-two optimum 1.324717957. Thus maintaining richer internal comparison geometry has a strict exact resource price, not just an extra register.

For D=6 rank-six persistent geometry, the finite graph forces periodic 6,6,6,6,1. Its five-step matrix has characteristic polynomial t(t⁶−2t⁵−6t⁴−3t³−1). The positive dominant root gives per-step exponent approximately 1.305498801. The lower-rank optimum is not claimed here. In both cases characteristic polynomials follow by exact products of the displayed M_d; only the decimal presentation is approximate. The cyclic SCC census is complete for all declared initial comparison tables, not physical timing or external source acquisition.

## 6. Why this matters for the proposed substrate

The original question was whether computation can sustain itself through an evolving relational geometry, without putting a metric, clock, or probability law in at the beginning. We now have exact mathematical implications of the primitive grade law:
- admissible temporal feedback is *generated* from the comparison matrix rather than assumed;
- fixed or optimal feedback constrains the dimension of the living internal geometry;
- richer persistent geometry can be selected at a strictly quantified scaling cost;
- the infinite adaptive scalar problem has a uniform finite variational solution method, and the first four memory menus have exact optimizers.

This starts unifying endogenous comparison geometry, F22 causal state, ordinary finite-state computation, resource optimization and the previous raw self-return obstruction. It still **does not prove a physical device, a new time/energy law, physical quantum dynamics, or arbitrary infinite-time acceleration**. The raw conditional scalar product alone only shrinks; a stable absolute scale cannot be recovered by reusing subcritical bounded products. The next substantive research question is a derived complementary supply mechanism: simultaneous lawful comparisons, their grades, and actual possible magnitude coupling, not assumed additive gain. The previous gravitational-wave paper motivates alternating physically held paths; its implementation and energy law remain separate.

Verification: full written proofs, exact V8 census (33,867 states / 117,940 edges) and rational D3 block certificate, 24,000 fixture positive productions; original algorithm and comparison rule pinned. No fresh native engine or Lean execution claimed; the code is not an empirical physical experiment. For antecedents, compare finite-state linear switched-system realization and joint/subradius theory; the constructive approximate optimum is specialized to the monotone bounded-age cone and actual native comparison graph. Worldwide novelty not established. Send as shared dependency to the running entropy, hidden return, original algorithm, and framework work when they reach the relevant cut, not as a replacement of their original mandates.

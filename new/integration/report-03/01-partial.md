# 01 · A finite reversible lift for partial menus

## Contract

Use [the closed device](../capacity/Principle.md) with a finite list of preparable roots. A controller supplies only the next legal letter. One fixed permutation or unitary per letter acts on the entire persistent device. At any permitted stop the controller may request a named terminal channel. Its decoder sees neither the word nor a lost control or receipt. Probabilistic preparations and terminal measurements are allowed. Nothing is read or discarded en route. A joint request has a joint target. Tests of legality, private mandatory choices, weights and earlier branch results are included only to the extent they are actually required outputs or affect subsequent responses. No letter is made legal by completing a physical permutation.

First suppose there is a finite deterministic partial presentation $Q$ of the requested behavior. Each reachable vertex has a partial menu of required terminal states (including distributions), $b\mapsto F_{qb}$, and partial successors $f_a(q)$. Roots can be assigned separately at preparation. A stochastic **target** with infinitely many posterior beliefs is handled in [02](02-conditioned.md). A request name fixes the channel, including its output space, across every occurrence. Use compatibility only on shared requests. A requirement to report unavailable requests is an additional observation. If two presentations share a compulsory initial state use a common root with all obligations, or require its profile to contain both.

## Theorem 1 · Finite profile test

A profile is a subset $S\subseteq Q$ with no two different prescribed values for the same terminal name. Include the empty set. Put
$$
 S\longrightarrow_a T\quad\Longleftrightarrow\quad
 \{f_a(q):q\in S,\ a\text{ legal at }q\}\subseteq T .
$$
Find nonnegative weights $c_S$ and, for every letter separately, nonnegative transport matrices $x^a_{ST}$ supported on these arrows with
$$
 \sum_T x^a_{ST}=c_S,\qquad \sum_S x^a_{ST}=c_T,\qquad
 \sum_{S\ni q} c_S\ge1\quad(q\ \text{a root}).
$$
The last constraints can use all reachable vertices. Then the following conditions are equivalent.

1. This finite linear program is feasible over the reals.
2. A finite deterministic classical register with reversible updates and possibly probabilistic terminal response realizes every legal history.
3. A bounded classical or quantum dimension works on unbounded horizons with errors tending to zero.

Minimizing $\sum c_S$ with **integer** variables gives exactly the minimum deterministic register size. Feasibility does not price a stochastic encoder or quantum compression by this integer objective. Their exact size tests are below.

**Sufficiency.** A feasible rational point exists by rational linear programming. Scale to integers. Make $c_S$ copies of each profile. For each letter independently, route the prescribed numbers between classes by a bijection, possible by the two margins. Initialize in a copy containing the root. Induction keeps the required vertex present. At a stop use the prescribed value for the requested name, preparing it by the terminal channel. An omitted incoming constraint does not imply that anything has been reported. Conversely, label every deterministic register state by all specification vertices reached there, including across times. These sets are compatible. Count copies and permutation edges, including unreachable states with empty profiles. This proves the minimum claim.

**Necessity even for quantum encoders.** Pad to a common dimension. Compactness of finitely many preparations, unitaries and channels gives one exact all-horizon limit by taking a subsequence. Work in the real normed space of Hermitian matrices with half trace norm. For each $q$ let $K_q$ be the closure of all reached physical states there. Then $U_a K_q U_a^*\subseteq K_{f_a(q)}$ on legal edges. Different values of a shared request at $q,r$ separate $K_q,K_r$ by at least the target trace distance by contractivity.

Thicken every $K_q$ by the same small open ball of radius $r$ less than half the least nonzero shared discrepancy (any radius if there is none). Intersect with the invariant ball of radius $1/2+r$ about zero. The thickened sets remain disjoint at every conflict and transport **forward** by the same inclusions. A point of this ambient ball has the profile of all thickened sets containing it. Push Lebesgue volume onto profiles, and onto pairs of profiles before and after each unitary. Conjugation preserves volume and distance. We get both required margins, exact support and strictly positive root coverage. Rescale. The thickening avoids any assumption of positive volume of the actual orbits. Ambient points are used only in the proof. Classical mixtures embed diagonally. This completes the equivalence.

This proof gives a uniform error obstruction too. For a fixed finite presentation let $\gamma$ be the smallest positive trace discrepancy on a common request. A bounded device even at fixed worst error $e<\gamma/2$ would give the same feasibility proof with separation $\gamma-2e$. Thus small fixed error cannot rescue an infeasible finite presentation.

### Quantitative divergence without prescribing a failing loop

Normalize the total transport mass to one. Allow all profile pairs and let $B$ be the sum over letters of the mass on forbidden pairs. Let $u$ be minimum root coverage. For an infeasible instance there is a finite computable $L$ such that $u\le L B$. Indeed the marginal polytope with $0\le u\le1$ and the coverage inequalities is compact, and at every vertex with $B=0$ one has $u=0$. Take the largest ratio at the other vertices. If there are several roots one may use a ball about each root without demanding intersection, as in the preceding theorem.

For a horizon $T$ device use the thickened sets of states reached **through depth $n$** for $n=0,\ldots,T$. The normalized ball volume covering each root is at least $(r/(1/2+r))^{d^2}$ in quantum dimension $d$. At level $n<T$, a forbidden pair requires the image to be in some level $n+1$ set but outside that vertex's level $n$ set. The sets increase, so summing forbidden mass over $n<T$ costs at most $|\Sigma||Q|$ by volume invariance. Hence
$$
 T \left(\frac{r}{1/2+r}\right)^{d^2}\le L|\Sigma||Q|,
 \qquad 0<2r<\gamma-2e .
$$
Classically use exponent $d$ on the diagonal space. This gives a finite-horizon lower bound on whole classes of incompatible promises. It need not be sharp on a particular instance.

## Exact cost, hidden copies and inverses

* For an exact deterministic code with one code per predictive vertex (no history refinement, identification between vertices allowed), look for a partition into compatible blocks. At each letter the enabled images in one block must fall in one block, and distinct enabled source blocks must have distinct image blocks. This is necessary and sufficient by partial injection completion. A tie is **not** allowed merely because the legal suffix intersection is empty. A failed partition test with feasible profiles forces a split of some vertex for deterministic codes. For quantum states the no-split test is one density per vertex, a shared CPTP map per name and one conjugation per letter on all enabled pairs. A merge of two unequal states by the same letter is impossible even without sharpness.
* In the bounded case the exact minimum for a general mixed device is the first $d$ passing the [history kernel](../capacity/Principle.md) for every finite horizon, by compactness. For a **finite test at fixed $d$ on this presentation**, it actually suffices to match words of length at most $|Q|(d^2+1)$ for quantum or $|Q|(d+1)$ for classical devices. Embed the device state and constant in the block of its reached specification vertex. A letter maps each enabled block linearly into the successor block, summing contributions, and kills disabled blocks. Start with all root vectors and close their span by letters. It stabilizes by the stated dimension. A linear functional for a named effect subtracts the prescribed coordinate times the constant on each requesting block and is zero elsewhere. It vanishes on the span iff all requested equalities hold. Use tomography for state outputs and impose actual shared channels. This is an exact finite real-algebraic feasibility test for algebraic data. No dimension runaway search is needed after a feasible integer construction. The test also compares the optimum with any proposed static budget.
* If every pair of vertices has a **common legal future distinguishing them perfectly**, the reached spans are mutually orthogonal, by pulling the distinguishing test back. Put $c_q$ equal to span dimension. Then $\sum_{q:f_a(q)=t}c_q\le c_t$ for all $a,t$, with $c_q\ge1$. Conversely disjoint copies and partial injections realize any such integers. Thus the least sum is exact even for quantum memory. This recovers the receipt-free case of [Blueprint 02A](https://github.com/WILLxORxBILLY/obelisk-everything/blob/70145bab/new/blueprint-realization/LIFT.md) under a sufficient physical separation hypothesis. Its external receipts and live commands are additional resources. For mere nonzero distinctions the orthogonal dimension argument is invalid.

**Inverse discipline.** An unused part of a permutation must be filled to make it physically reversible. That filling makes no new command accessible. If a named reverse letter is actually prescribed to act as the global inverse, use a single transport and impose both the forward condition and the reverse condition on the transposed pair. The proof works in both directions, using the adjoint unitary for the reverse. A self-inverse letter uses a symmetric transport. After scaling, off-diagonal copies pair, and diagonal copies may be fixed points. In the fixed-size test impose the actual inverse equations on the matrices. If instead a reverse is only another supplied command with its own promised responses and no physical inverse equation, keep a separate transport. Even an admissible physical inverse need not be callable at the present node.

### Exact examples

1. Roots $p,q$ with different sharp labels both go by $a$ to a third sharp label $r$ with no further moves. The minimum is four, realized by two transpositions to two copies of $r$. Three future labels cannot implement the merge. No inverse is promised. Requesting the old label after a legal inverse would distinguish the two future rows there. One must then represent those two histories separately in the specification.
2. At $p$ demand zero and allow $a$ to $r$ demanding one, then allow $a$ forever at $r$ with value one. All loops at their own vertices act trivially on the specified future, yet the transport fails. The $r$ loop exhausts the $r$ capacity. For exact horizon $T$ the $T+1$ reached states are pairwise orthogonal by undoing their common powers in the proof and comparing time zero with a positive time. A cycle attains $T+1$. This refutes sufficiency of a purely local loop test.
3. Keep the same arrows but ask only $b$ at $p$ and only $c$ at $r$, demanding zero and one respectively. One stationary state with two named decoders works. Adding an unavailable-test flag would change this conclusion. This refutes applying the live copy inequalities directly to distinct legal domains.
4. For two sharp states let the first command send zero to one, defined there only. Let the second hold one, defined there only. A swap and identity suffice. If the second must be the actual inverse of the first, its action on the image of zero is already fixed to return zero. There is no solution even with hidden copies. The reverse promise applies at every reached one.

The [verified finite comparisons](profiles.py) cover these cases, the return, and 435 map/menu combinations. Real LP optima are compared with the integer size as lower bounds, never rounded up to claim feasibility. In the reverse example the forward matching enforces both directions. The redundant separate reverse matching can always be its transpose.

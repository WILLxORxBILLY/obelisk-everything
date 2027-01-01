# 26 · A symbolic compiler for paid Obelisk fragments

## 1 · What is forced

**One reusable rule composes a guard in three binary products. On the complete comparison graph, a second rule decides whether the resulting fragment can actually occur in linear word work, even with binary quotas.** A different graph with just one neighbour per actor makes a single shared cut NP-complete. The distinction is the set of possible starting depths, which can have large gaps.

[Interactive experiments](visual/index.html) · [Print plates](visual/plates.pdf) · [Compiler](compiler/domain.py) · [Actual Rust gate](generated/service.rs) · [Formal checks](lean/README.md) · [Cost and input ledger](LEDGER.md)

### 1.1 Start at the eight

I used [Blueprint 25](../blueprint-derive/REPORT-25.md) and the pinned [two-sided](pins/TWO-SIDED-FRAGMENT-REDUCTION-20270101.md), [paired-hit](pins/PAIRED-HIT-STRUCTURAL-REDUCTION-20270101.md), [address](pins/ALGORITHM-DERIVED-CONTROLLER-20270101.md) and [rank](pins/FORWARD-BACKWARD-RANK-DEFECT-20270101.md) proofs. The earlier proofs establish the quota-two trap, grouped counts and a polynomial domain test. The changes below include a compiler that consumes actual returned formulas, a binary-length feasibility test, a general equivalence key, and tractability and hardness results.

**F12.** The cases are the supplied E/U installations and legal words or the specified parametric generalizations. Readings are the active comparisons, explicit counts and stationary status, plus signed history and late evidence only when demanded. Targets are admission, signed counting, two-sided replaceability and exact unlabelled return. Constructions are the existing dictionary and historical Core operations. Integer algorithms, Rust custody and numerical encodings are adjacent language. The price counts products, observations, compiler work, storage and actual requests separately.

**F14.** For this fragment service, a context is an ordered pair of words $l,r$. Its answer on $v$ is failure if $lvr$ cannot complete exactly as written, and the terminal sign otherwise. The unsigned variant keeps only validity. Equivalently, an atomic trial returns denial or the reached productive derivative. Emitting the first failed substep, internal path or exact inverse requires stronger observations.

![Two occupied installations and their comparison graph](visual/source.svg)

[CommissionE](guard/run/CommissionE.obl) and [CommissionU](guard/run/CommissionU.obl) form the commissioned profiles from their own eight roots. The path opens 3, combines with held 64 to obtain 67 and applies five positive installation turns. The occupied write at the zero guard remains a separate host authorization. Both programs return the same paid axes 36, 96, 67, 99, marker 100 and initial comparison vector $(1,0,1,0,0)$ with every off-diagonal comparison one. We carry the installed actor sockets from the commissioned layout. A grade expression by itself supplies no socket.

### 1.2 Compile the local operation once

For each paid actor retain a wire $(a_0,a_1,d)$. Bit $a_b$ says that this block accepts incoming guard $b$. A successful block leaves guard $b\oplus d$. The empty wire is $(1,1,0)$. A payment of that actor tests one. A different payment toggles this wire exactly when the actors cross. Sequential tests with contradictory requirements are impossible.

[The synthesizer](compiler/synthesize.py) begins with the eight raw summaries of tests and toggles. It obtains each small product by scanning representative concatenations. Core `finite` observes only acceptance from bit one. That observation collides on rows zero and one. `protection` requires two further probes in the given menu. Two-slot closure under `table` discovers seven behaviors. Indeed the two impossible descriptions differ only on their irrelevant displacement. Every other pair differs on acceptance from some entering bit or on a surviving outgoing bit, detectable by a subsequent test.

Core `applyDecision` executes its **returned binary compose graph** on 64 raw operand pairs. [Compose.obl](native/Compose.obl) applies `force` to 192 bits and `derive` to the three answer columns. In an impossible cell preserve the XOR displacement as a total extension. The raw shared circuit has four `change` nodes and six `other` nodes.

For a shared conditional exchange of the two right channels, constrain an affine selector in the left and right displacements. Of eight possible assignments, seven fail returned values. Core `force_compile` and `force_graph` give $(0,1,0)$, meaning the left displacement. A single combined exclusion query exceeded the historical work limit. The implementation derives the three coefficients from the basis evaluations and refutes their individual opposites in three bounded switches. No limit is increased. The result, confirmed again on the full domain by [Join.obl](native/Join.obl), is

$$
t=d(b_0\oplus b_1),\qquad
(a_0,a_1,d)\cdot(b_0,b_1,e)
=\big(a_0(b_0\oplus t),\ a_1(b_1\oplus t),\ d\oplus e\big).
$$

**Three binary products are optimal** with affine inputs, free XOR and constants, and these two admission outputs on the full raw domain. Their cubic parts $a_0d(b_0+b_1)$ and $a_1d(b_0+b_1)$ are independent multilinear polynomials. The first product of affine bits has degree at most two. Each later product contributes at most one new dimension modulo degree two, since all other operations are affine. Two independent cubic parts need at least three products. This argument concerns the unconditioned two-channel interface. A restricted panel may be cheaper.

The generated [Python](generated/wire.py) and [Rust](generated/wire.rs) functions have no switch table. Every actor uses the same function. The one finite compiler problem has constant size as the paid alphabet grows. It does not build the transformations of the whole language.

### 1.3 The exact productive key

Take arbitrary exact terminal multiplicities, an alternating comparison matrix $B$, fixed initial comparisons $P$, and guards requiring specified incoming bits. A paid $i$ changes the $j$ guard by $B_{ij}$. Permit also exact additive cut tests and a fixed oriented binary sign crossing. For the original service each distinct marker occurs once at its declared paid depth, pays nothing and must pass its zero guard.

A block $v$ has histogram $f$, internal sign $p$, and a demand at every used label. Each occurrence requires the desired guard minus the displacement already made inside $v$ at that position. The same subtraction gives a required entering depth for a cut. Disagreeing demands on one label imply impossibility. Call the block **productive** if some $l,r$ give an accepted word $lvr$.

**Theorem.** All unproductive fragments give a single failed action. Two productive fragments are interchangeable in every left and right terminal context exactly when their histograms, normalized demands on used labels, and internal signs agree. Drop sign for unsigned acceptance.

*Necessity.* Fix a working context for the first block. The same context must work for the second. Subtract the two outside histograms from the exact terminal quota, obtaining the same internal histogram. The common left word forces every used demand and every prescribed offset. For concatenation the phase is

$$
p(uv)=p(u)\oplus p(v)\oplus K(f_u,f_v),\qquad
K(c,f)=\bigoplus_{i>j}(c_i\bmod2)(f_j\bmod2)B_{ij}.
$$

All exterior terms and crossings are equal. Cancelling them forces the same internal sign. *Sufficiency.* Each common left context meets the same requirements, after which the histogram supplies the same displacement to every right context. All crossings and the answer agree. The criterion applies to productive words, where the internal demands are consistent.

Thus a pairwise comparison needs **only nonemptiness, then key equality**. Even for the equal-histogram case one can eliminate the joint domain-difference search. Any working start of the first fragment separates unequal keys by failure, different increment or different sign. If necessary exchange the two fragments. [Lean exactKey](lean/Fragments.lean) proves both directions in the additive demand model. [Crossing](lean/Crossing.lean) checks the sign algebra.

A product adds histograms, translates the right demands by the left displacement, combines wires, shifts right marker offsets, XORs the two signs and $K$, then checks productivity. A failed operand is absorbing since every factor of a productive word is productive. Associativity follows from concatenation and the proved two-sided equivalence. When a mandatory transparent marker may instead float anywhere, retain its multiplicity and drop its offset. This is a different explicitly tested grammar.

![Two blocks and a comparison candidate](visual/fragments.svg)

On the E/U bank `AA` joined with `CB` is interchangeable with `CBAA`. Both pay exactly two A, one B and one C, and both have inversion bit one. Their actual final actors differ. `ABC` and `CBA` agree on legal placement and have opposite signs. `AACC` and `EE` are both impossible. **No productive replacement can be shorter in paid letters** because the whole paid histogram is forced. This is independent of any time spent discovering the replacement.

### 1.4 An exact binary-quota domain test

Assume complete cross-hit within one component. Actor $i$ has quota $Q_i$ supplied in binary. At counts $c$ and paid depth $k$, its guard is

$$
P_i\oplus(k\bmod2)\oplus(c_i\bmod2).
$$

Hence its successive payments request an alternating stream of even and odd paid positions, starting at $1-P_i$. Take stationary markers transparent at their stated cuts. The original E qualifies because its guard there equals $4\bmod2=0$.

**Stream criterion.** A family of remaining alternating streams fills alternating positions from the present phase iff the excess of odd-length streams beginning now over odd-length streams beginning in the opposite phase equals the total remaining parity, and a matching first stream exists unless the remainder is empty. Necessity counts positions. For sufficiency, take a matching payment that leaves a next payment whenever the remainder is nonempty. If any opposite stream exists it becomes available. Otherwise take a matching stream of length at least two, if one exists. If all matching streams are singletons, balance permits only one. A payment preserves the required balance in the reversed phase. Induct. [Lean proof](lean/Streams.lean).

Consequently a prefix with prescribed counts can be realized iff

$$
\sum_i(2P_i-1)(c_i\bmod2)=k\bmod2
$$

and, unless empty, some positive actor has $c_i>0$. Check the full-quota balance once. Because a fragment executes exactly as guarded, subtracting the actual prefix and block leaves the correct colour inventory for the suffix. Only availability of its first hit remains to be tested. For quota two this specializes to the pinned trap. The reverse availability check is still needed when the entering counts themselves are unknown.

![Exact feasible lengths at arbitrary quota](visual/capacity.svg)

**Construct the set of possible starting depths without scanning the depths.** Fix starting parity $r$ and let $D_i=Q_i-f_i$. A negative capacity fails. Every used actor forces the parity of $c_i$ by its entering guard. Every coordinate lies in $[0,D_i]$. Split off empty prefix or suffix as separate cases binding $k=0$ or $k=\sum D_i$. For nonempty outsides use these two witnesses.

1. A positive actor $i$ starts the prefix, so impose $c_i\ge1$.
2. Actor $j$ starts the suffix, so impose $c_j\le D_j-1$ and the parity making $P_j\oplus(r+|f|)\oplus(c_j+f_j)$ odd, with sums taken modulo two.

They may be the same actor. Round forced intervals to their allowed parity. Split free coordinates by positive and negative initial colour. A free group has intervals $[L_i,U_i]$ allowing both parities. For exactly $t$ odd coordinates, its attainable sums are **every second integer** from

$$
\sum L_i+\left|t-\#\{i:L_i\ {\mathrm{odd}}\}\right|
\quad\text{to}\quad
\sum U_i-\left|t-\#\{i:U_i\ {\mathrm{odd}}\}\right|.
$$

The extremes follow by changing the fewest endpoint parities. At fixed assignments, increments of two independently fill the entire interval. All assignments of the same weight are connected by swaps of an odd and an even choice. A swap changes the minimum by at most two, so no lattice gap occurs. Follow swaps from a minimizing to maximizing assignment, stop at the first upper endpoint covering the desired depth, and distribute increments of two. This constructs the actual count witness.

Subtract the forced colour balance. The remaining positive and negative odd counts differ by a fixed amount. Scan one count and deduce the other. Adjacent choices change the minimum by at most two, with the same sum parity. Their union is again a step-two interval. Intersect with legal cut windows. With no marker inside the block it fits between adjacent fixed cuts. With markers inside, they must be consecutive, each must demand the same start depth, and the outside neighbouring cuts must fit. Equal-depth named cuts retain their declared order.

**Only a constant number of witness pairs need testing.** Group actors by initial bit, entering parity constraint including free, parity needed for suffix availability, $\min(D_i,4)$ and $D_i\bmod2$. Keep two representatives per type. Changing a first or last witness affects only a lower trim by one, an upper trim by one and possibly a forced parity. For capacities below four the exact value is retained. For larger capacities every compatible endpoint trim still leaves the same parity options. All changes to endpoint sums, parities and the categories forced, fixed or free depend only on type. Moving a witness between such actors changes neither feasibility nor the sum extrema. Two representatives realize equality and inequality of witnesses. Their actual capacities remain in the sums.

Thus [the compiler](compiler/domain.py) takes $O(n+b)$ word operations and linear space for a descriptor with $n$ paid labels and $b$ named cuts, on words holding counts and their sum. A dense arbitrary quota vector requires $\Omega(n)$ probes in the worst case. For example, with all positives and all quotas two, changing one quota to one can be caught by a block using every actor twice and no other changed entry. With explicit marker obligations one must also inspect their schedule. A raw length-$L$ scan costs $O(n+L\log(n+1))$ operations via parity prefix sums, plus marker input. Joining dense keys uses a running parity to evaluate $K$ in linear time. The numeric bound is in the bit length of quotas, without a loop through their values.

### 1.5 How many histories survive with each sign?

The terminal count, signed imbalance, two signed populations and legal support answer different questions. For complete cross-hit with transparent tests, let $T$ count words of histogram $c$, and let $\Delta=T_+-T_-$. The even and odd populations are $(T+\Delta)/2$ and $(T-\Delta)/2$.

**A cancellation theorem independent of quota sizes.** For at least three paid letters,

$$
\Delta_P(c)=\sum_{d:c_d\ge2}\Delta_P(c-2e_d).
$$

Reverse the first three when they are distinct. The guards require initial bits $1,0,1$ in their displayed order. Reversal preserves validity and the suffix while reversing three crossings, so the pair cancels in the difference. A pattern $iji$ with different $i,j$ is impossible. The remaining triples have a repeated adjacent letter $d$. For each shorter legal word beginning with $i$, insert $dd$ before $i$ for positive $d$ or immediately after $i$ for negative $d$. The all-equal case belongs only to the former. This is a bijection with the uncancelled terms and preserves sign. [Lean recurrence](lean/Imbalance.lean) proves the finite-sum identity.

Put $m_i=\lfloor c_i/2\rfloor$, $s=\sum m_i$, $F=s!/\prod m_i!$, and let $O$ be the odd labels. The empty case has difference one. Otherwise the answer is $F\sum_i P_i m_i/s$ for no odd labels, $P_i F$ for one odd label, $(P_i-P_j)F$ for two odd labels $i<j$, and zero for more. This follows by ordering the removed pairs and retaining the last one- or two-letter base. For the original four actors $F=24$ and $\Delta=12$. This proof evaluates a sum. Deleting an actual pair would change the service.

![Signed counts without enumerating the labelled grid](visual/counts.svg)

**Both counts at unrestricted quotas in an additional family.** With exactly one initially disabled actor $h$, an enabled $i$ can be followed by $i$ or $h$. The first pair restores the missing label. The second moves it to $i$. Give each hit a counting variable $x_i$ and put $S=\sum_i x_i^2$. The two-step matrix is

$$
T_{hk}=(S-2x_h^2)\mathbf{1}_{h=k}+x_h x_k .
$$

The formal series inverse of $I-zT$ reduces to diagonal equations and a single common scalar. [Full coefficient proof](lean/COUNT.md) and [executable extraction](lean/hole.py) recover the total with $O(n+(L+1)^4)$ integer transitions and $O((L+1)^2)$ rolling cells for explicit paid length $L$. When there are exactly two positives, condition on either first payment. The other positive becomes the sole disabled actor. With all positive, one positive or no positive, the base cases reduce directly. The result covers arbitrarily many different quotas. In the 48-label tests both counts were computed on a family with $105^{16}$ formal count vectors. The totals take 524 or 530 bits depending on the initial mask. Lean proves the local transfer decomposition. The series extraction is a written proof checked against independent recursions.

**Quota two, all initial masks.** The simpler paired compiler uses only numbers of open and closed actors of each type, in the order positive then negative. Restoring original label order flips the bit once for each odd negative preceding an odd positive. This is the renaming lemma: an inverted pair changes its contribution by $c_i c_j$ modulo two.

At total $k$ with $k$ odd, the last payment opened P or closed N. For even $k>0$ it opened N or closed P. Subtract one from the appropriate bucket, adding an open actor back on deletion of a closing hit. In canonical order the sign toggle for deleting an opening alternates across the open actors of the same type, with an additional toggle of the open-N parity for type P. Every deletion of a closing hit of the same type gives the same toggle, open-N parity for P and zero for N. Group by this bit. These four predecessor types give a constant number of arithmetic terms per cell. Balance leaves at most three independent bucket counts and hence $O(n^3)$ reachable aggregate cells including an order-equivalent number of rejected neighbours. A fixed transparent E is inserted deterministically. The two states exactly at the opportunity, before and after commitment, each receive the same count when admitted.

The browser computes grouped terms. The four-actor Rust specialization loops over at most two members per type. The count recurrence includes every legal path to a requested profile. The service separately tests whether that profile can still finish.

![Explicit grid and measured aggregate cells](visual/growth.svg)

| Paid actors | Formal grid size | Aggregate cells | Grouped terms | Total count bits |
|---:|---:|---:|---:|---:|
| 4 | 81 | 20 | 24 | 6 |
| 16 | 43,046,721 | 517 | 880 | 74 |
| 32 | 1,853,020,188,851,841 | 3,401 | 6,240 | 205 |
| 64 | $3^{64}$ | 24,465 | 46,784 | 529 |
| 96 | $3^{96}$ | 79,577 | 154,400 | 902 |

These are exact terminal queries with equally many initial positives and negatives. [Source data](visual/scale.csv) contain the full integers. They measure a count query, excluding installation, compilation, admission challenges and rollback.

### 1.6 Dropping completeness while retaining exact counting and rollback

A second tractable class allows arbitrary comparisons **between** a fixed number $t$ of actor types. Within each type the initial bit, quota, stationary pairing and every comparison away from the swapped labels agree. Such a transposition preserves all guards. The implementation discovers these classes by direct row comparisons. There is no requirement that different classes cross. Use maximum quota $d$ fixed here. [Permutation-class compiler](compiler/twins.py).

For each type keep the histogram of current counts $0,\ldots,d$ and one marker flag. Canonicalize to sorted counts on each type's original slots. When permuting, XOR $c_i c_j B_{ij}$ for each inverted label pair. This follows by counting the swapped occurrence pairs once each. It works when types are interleaved. Canonical prefix recursion subtracts one possible final letter at a time, tests its guard and adds the appropriately signed canonical predecessor population. Markers contribute a distinct predecessor at their required slot. A selective stationary test with one affine zero guard is permitted. Its pairing bit participates in the type partition.

Reversal uses the full-quota guard as its initial guard and the complementary cut. A paid actor does not alter its own guard. Reading the original transitions backwards therefore gives the exact suffix test, including the stationary guard. For a fragment additionally split each type by its paid multiplicity in the fragment and its entering mask. Within one such class any permutation of starting counts preserves forward existence, fragment admission and endpoint completion. It suffices to try the aggregate histograms of these refined types. The actual label-specific phase remains in the key. A comparison with another fragment requires only their separate productivity tests.

With class sizes $n_i$, the forward count cache has at most $2\prod_i\binom{n_i+d}{d}$ cells. Refined domain search has at most $4t(d+1)$ classes as a crude bound. Each histogram needs polynomial work for sorting, testing, relabelling and adding signed counts. These bounds are polynomial for fixed $t,d$. When every label is distinct this method can lose its savings. A bounded-type promise is different from bounded graph degree.

**Packing without enumerating the grade fibre.** Suppose the available comparisons recover the parity vector $o$ of counts. To rank in lexicographic count order, decide one digit at a time. For a fixed leading string and all remaining parities, multiply truncated per-type histogram polynomials, one factor per remaining actor. Its choices are exactly the counts of that parity through quota. Each coefficient counts assignments of those labels to the terminal histogram. Multiply it by the aggregate number of histories when the histogram is productive and sum over marker states. Signs can be summed here because sorting merely swaps them. When all count digits have been fixed, resolve phase and actual sign separately. Decoding subtracts these same branch sizes. The dynamic state has the same fixed-parameter polynomial bound. The [paired Rust specialization](compiler/processor.in) uses binomial weights for how many even actors are closed, instead of constructing a general polynomial.

Within a signed cell use disjoint final-letter intervals of widths equal to the signed populations of the respective predecessors. Push adds the widths of earlier letters. Pop determines its own letter by interval membership, then subtracts the lower endpoint. Each legal history has one last letter, so induction establishes the inverse on all attained keys. The marker consumes its own interval even when the grade stays fixed.

![The two different last actors in the same predictive cell](visual/rollback.svg)

## 2 · What is supplied, and where each removal fails

### 2.1 Admission precedes projection

![A dead and a live candidate have exactly the same projected destination](visual/admission.svg)

The first falsification uses the peer collision. On E/U, `AACBEB` followed by C passes the positive guard and quota and reaches counts $(2,2,2,0)$ with no remaining enabled actor. `CDDC` followed by E reaches $(0,0,2,2)$ and can finish. Both proposed results have grade 128 and the previous four-bit forward code 1111. The source gate rejects the former before projection. [E control](guard/run/CollisionE.obl) and [U control](guard/run/CollisionU.obl) compute the comparison, inversion and projected bits. Replacing actual admission by membership in the image of the destination code would admit a dead end.

The native holdout programs reproduce all 1,155 choices at 231 prefixes on each roster, including the 18 trap-only denials. The optimized admission mask consumes 20 `change` and 28 `other` nodes on the supplied trits and issue flag. The initial generated variant used 43 and 66. The [gate proof](guard/README.md) details the algebra and the separate sharp order bound.

### 2.2 Changing one assumption at a time

| Change | What survives | What fails |
|---|---|---|
| Replace quota two by arbitrary binary quotas | Linear-word complete-cross domain test and closed signed difference | Quota-two trap and four-bucket counts no longer apply. Exact total counting needs a separate method. |
| Remove one comparison edge | The histogram, used guard constraints and phase characterization | Two initially positive actors with two hits each have two words when they cross and six when they do not. |
| Remove the fixed position of an everywhere-transparent marker | Its paid histogram remains observable. Placement inside the fragment can be forgotten. | One actor with quota two makes `EA` and `AE` equivalent when free, distinguishable at a cut of one. |
| Make the marker selective | The bounded-type compiler handles an affine zero test | On two independent positive actors the guard testing whether actor zero has even count at cut one drops six words to three. Transparent insertion overcounts. |
| Keep many ordered transparent cuts | The depth-window test still works, including consecutive markers | A paid-only record cannot tell which of two simultaneous required tests was already committed. |
| Demand literal history | The predictive compiler still answers legal continuations | `AACB` and `CBAA` have different pops. A shared terminal sign does not authorize exchanging their actual receipts. |

### 2.3 The sharp gap introduced by a shared cut

![A single global cut couples otherwise independent pairs](visual/boundary.svg)

On disjoint complete components, project the fragment onto each component. With no cut coupling them, any independently feasible left contexts and right contexts can be interleaved while retaining the fragment intact. The decision stays linear in descriptor size. For fixed global cuts the exact test is membership of a legal window in the sum of the local sets of start depths. [Implementation](compiler/domain.py) uses a backpointer dynamic program over attainable sums. It is polynomial in explicit total paid length and pseudo-polynomial for binary quotas.

**Theorem.** With binary quotas, one transparent prescribed cut makes fragment productivity NP-complete already on a matching. All initial installations in the reduction have a successful word. On a graph with no comparison edges, actors of positive quota must all start enabled, and the allowable starting counts are just independent integer intervals. Their sums fill an interval. Thus maximum degree zero versus one is sharp for this binary-quota problem.

For edge $i$, take positive $A_i$ with quota two, negative $B_i$ with quota $2w_i$, $w_i>0$. The sole complete local word is $A_i B_i^{2w_i} A_i$. Initially only A is enabled. After its first payment, another A can occur after any even number of B hits, but closing early strands every remaining B. The second A must be last. Consider the block $E A_1\cdots A_n$ with E at paid depth $m$. Each local A is either the first or last. Its local start is zero or $2w_i+1$. Any such choices give a real left context and completion by independent interleaving. The block is productive exactly when a subset of these odd lengths sums to $m$.

To see hardness for odd lengths directly, take positive SUBSET SUM weights $v_1,\ldots,v_n$ and target $b$. Adjoin $n$ zeros and add one to each entry, obtaining $u_i$. Encode each as $(2n+2)u_i+1$, and target $(2n+2)(b+n)+n$. Reduction modulo $2n+2$ forces exactly $n$ choices. Their original weights sum to $b$. Any original solution can be padded to $n$ choices. The encoded lengths are odd and at least three. Bounds outside the original range are immediate no-instances. A subset is a polynomial certificate. More generally, a matching-instance certificate supplies the binary starting count vector and the local stream and placement tests. Comparing with a permanently denied fragment proves coNP-hardness of equivalence, and on this class inequivalence has a polynomial separating context descriptor. No exponential word certificate is needed.

### 2.4 Hardness with constant quotas, even on sparse graphs

**Theorem.** With every paid quota two, one transparent cut and maximum degree three, deciding whether a given block is productive is NP-complete. This uses the classical NP-completeness of restricted exact cover by 3-sets where each element occurs three times (Gonzalez, 1985, “Clustering to minimize the maximum intercluster distance”, Appendix, RXC3).

Use a positive choice actor per set and a negative tester per element. The only edges are set membership. There are $3k$ elements. Set a transparent E at paid depth $k$ and ask for the fragment E followed by both copies of each tester consecutively, in fixed element order. The entire prefix must consist of choices since every tester is reserved in the fragment. Testers stay enabled for their second hit because the self-pairing is zero. Different testers never change one another. Thus each element must have been hit an odd number of times by the $k$ choices. Exactly $3k$ incidences are available, forcing each element once and excluding repeated choices. Conversely an exact cover in any order enables the tester block. The paired testers restore all choice guards, so all outstanding choices can finish.

The parent language remains nonempty even on a negative instance. Pay each choice once, insert E when required, pay the testers in pairs since every degree is three, then issue the remaining choices. Membership in NP follows from explicit linear paid length. The four-actor completeness assumption is therefore doing real work. The proof concerns the general family of declared alternating tables, with no claim that a fixed eight-slot installation already realizes arbitrary graphs. Any such finite table can be represented as a restriction of a nondegenerate alternating form by adding dual coordinates with identity cross-block. Those additional coordinates and actual installations would be supplied resources.

There is also a counting consequence. Add singleton choices to guarantee a complete parent language on arbitrary three-set instances. They cannot appear in a successful length-$k$ prefix by the same incidence budget. Every exact cover contributes exactly $k! (2s-k)!/2^{s-k}$ full words containing the specified block, where $s$ counts all choice actors including singletons. Testers have a single fixed order inside the block, and E occurs once. Thus counting such words is #P-hard under an elementary scaling reduction and is in #P. For an explicit starting problem, turn each bipartite edge $(u,v)$ into the triple $(u,v,d_u)$ with one distinct dummy per left vertex. Covers are perfect matchings, whose count is #P-complete by Valiant's theorem. This counting variant has no degree-three promise. It is a count of the declared constrained histories, independent of any probability law or selected history.

[Boundary tests](evidence/strips.log) include 1,564 shared cuts on matchings and all 330 simple six-element degree-three triple systems. The latter give 30 negative and 300 positive cases. These tests check the constructions. The reductions establish the general bounds.

### 2.5 The other side of the threshold

![Degree two versus three and measured placement widths](visual/threshold.svg)

**Theorem.** Fix a maximum quota $d$ and an actor order of vertex separation at most $w$. This means that at each cut in this order at most $w$ processed actors have an unprocessed neighbour. For one prescribed stationary cut with any affine bit guard, exact fragment productivity, placement counts by terminal sign and the signed or unsigned pair test are polynomial for fixed $d,w$. This covers disjoint paths and cycles, even with arbitrarily many different neighbourhoods. Walk one component at a time, retaining just the most recent actor and, on a cycle, the first. Thus with fixed quota two and a transparent prescribed cut, the maximum-degree boundary is exactly two versus three, subject to P versus NP. With binary quotas even paths of two vertices in disconnected components suffice for hardness by §2.3.

**Construction.** The [sweep](compiler/sweep.py) uses only the local block descriptor and actor data. Write $L=\sum_i Q_i$. Reserve the fragment as one indivisible token F. Reserve E separately, trying the two possible orders with F, unless E already lies in F or was never required. In the internal case initialize E's cut count and guard from its position within F. For an empty fragment pin F at the very beginning, so the answer counts each complete word once. Reject inconsistent demands, repeated markers and quota excess first.

Introduce all $Q_i-f_i$ outside copies of a label at once in every possible interleaving with the retained order. Keep these data.

1. The relative order of the anchors and the at most $wd$ exposed outside copies. For each exposed occurrence store its current guard, including the initial comparison, all earlier processed neighbours and the full displacement of F if F precedes it.
2. For each exposed label keep its partial incoming bit at F, including payments by processed neighbours before F. Even a label with no outside copy may need this bit. Update new and old labels in both directions. At the last neighbour, check every outside hit of this actor and apply its compiled F wire to the accumulated entry bit. Only now discard the actor.
3. Count paid letters before E and accumulate its affine comparison. Charge the fragment contribution once. Check both on exit. Start with the internal sign of F. On insertion XOR the crossing of each new outside copy with F and every previously introduced outside copy, oriented by order. Identical copies have zero pairing. An earlier forgotten actor cannot be adjacent to a new actor.

**Why this is exact.** Restriction of any valid placed word to processed letters gives such a state at every stage. Conversely a transition in the reduced order lifts through every hidden gap. A new copy can be interleaved there without changing any forgotten comparison or crossing because all its processed neighbours are exposed. The markers never disappear. The completed checks are therefore final. This proves exactness for the two Boolean sign supports. It also allows a witness by retaining a successful chain and choosing any consistent gap splits.

**Multiplicity needs more information.** Retain the number of forgotten occurrences in each gap, including both ends. If $u$ new identical copies enter a gap holding $g$ hidden events, try every weak split of $g$ into $u+1$ parts. Each split gives exactly one extension of every earlier order counted there. Deleting all copies of the newly introduced outside label recovers that earlier order and the insertion positions uniquely. On forgetting a copy merge its adjacent gap lengths and add one. Sum the two integer channels, interchanging them on a sign flip. This counts distinguished placements, so a word with several matches contributes once per match. If the fragment contains the unique E there is at most one match. The empty convention gives the ordinary total. No hidden factorial enters the recurrence.

**Cost.** For fixed $d,w$ the active labels are prescribed by stage. Only the cut count ranges up to $L$ in the support calculation. Thus there are $O_{w,d}(L+1)$ states per stage with bounded branching, or $O_{w,d}(n(L+1))$ word operations after preparing the order, adjacency and fragment. Precompute each label's last neighbour in the order and its oriented incidences to F in a matrix pass. The reference script recomputes the frontier by direct scans, adding $O(n^3)$ work. For integer counts there are at most $wd+3$ gaps, at most $O_{w,d}((L+1)^{wd+4})$ states per stage and $O_{w,d}((L+1)^d)$ splits per state. Thus $O_{w,d}(n(L+1)^{wd+d+4})$ additions on $O((L+1)\log(n+2))$-bit counts suffice, a conservative bound from all marked words. Two layers suffice for counts. The exponent depends on width and quota.

[Independent replay](tests/sweep.py) checks the 820 historical factors plus two controls, then 1,739 small mixed queries against explicit placements. On a ten-cycle with the marker and a paired hit fixed at the centre the answer is 13,225,386,880 placements using 6,875 peak keys. The [measured path and cycle costs](evidence/sweep.log) separate support from integer counting.

## 3 · Minimum repairs and actual resource prices

**Representation.** On a complete graph with all actors initially positive and quotas $2m_i$, take any $0\le j_i\le m_i$. Pay $j_i$ adjacent pairs of each actor. Every pair returns the same comparison profile and all these prefixes can finish. Their different histograms require different codes. [Lean boxes](lean/Bound.lean) injects the full product into every sufficient representation. Thus even at one comparison profile there are at least $\prod_i(m_i+1)$ explicit states. Fixed-width storage needs at least $\lceil\sum_i\log_2(m_i+1)\rceil$ bits. For positive $m_i$, count fields plus a guard demand per used actor and one phase bit match this **order** on the no-marker family. A literal table already needs $2^n$ entries at quota two. This separates the size of the program description from the size of the set it acts on.

**Admission.** At quota two and an even cut the full permission vector has linear product complexity given trit bits and the marker flag. Shared reductions compute count phase, cut equality, all local guards and the last available positive. For the converse take XOR sums of outputs over attained input rectangles whose four trit vectors sum to zero. Every affine term disappears, and each product supplies at most one additional dimension. The [explicit rectangles](guard/README.md) give at least $n-1$ independent columns for $n\ge5$ and any nonempty positive set. On the original panel the lower bound is five products, and the implemented joint mask uses 20. Three products for two-channel composition is a different, exactly attained optimum.

**Return.** Pairwise normalization does not retain history. The original 44 words give 60 nonzero count blocks and 85 signed futures. Exactly 25 blocks contain both signs. Complementary quotas give disjoint terminal suffix supports, and each signed block has rank one by the crossing formula, consistent with [the forward/backward proof](pins/FORWARD-BACKWARD-RANK-DEFECT-20270101.md). Restoring an unknown last actor repeatedly, with a distinct root answer, separates all 231 prefixes. At grade 128 the 59 distinct paths need six bits. With unknown initial target orientation and both late sign flips permitted, one signed bank supports 15 proper obligations plus 88 terminal obligations. This forces seven protected bits in the [prior channel](../blueprint-derive/REPORT-25.md). We use the same high-bit capture and repair. It is tested again after changing every rollback address to the arithmetic ordering.

### 3.1 What actually ran

| Obligation | Check |
|---|---|
| Synthesis stripped of old data | Removed previous case bank, layouts except commissioned paths and sockets, prior controller, old circuit and fragment classes. Eight generated files remained byte-identical. |
| Native acquisition and admission | Two root models, seven native gate programs, 80 individual inversions, 1,155 proposals on each bank. |
| Core and native composition | One eight-row local presentation, 64 applications of the compiled binary decision, 192 native force answers and 18 additional single-judgment inversions across two programs. |
| Historical factors | 820 factors and four controls, 190,344 prefix tests, 1,745 successful placements, 114 distinct domains. |
| Signed and unsigned actions | 328 legal and 453 signed behaviors including zero. All 107,584 legal and 205,209 signed products checked. The 7,092 same-histogram pairs are tested in both modes. |
| Live challenge | Both banks issue all 1,155 proposals each. Exactly 230 succeed per bank and 925 are denied. Every success is immediately reversed. |
| Signed return | 704 full runs, 12,672 forward and inverse events matched after numerical tag relabelling. The four peer rank examples match exactly. |
| Independent arithmetic | Two permutation classes reproduce all 231 Rust addresses. 432 complete-graph banks, 27,155 small fragment decisions and 3,937 cut checks. Binary quota witness at 2,048 actors, quota $2^{200}$ each. |
| Formal and previous tests | 54 new Lean theorem receipts, five pinned Node programs, 77 original historical programs, full Blueprint 24 and 25 control replays. |

Enumerations in this table are falsification and regression work. [Blind synthesis](tests/blind.py) does not run them to derive the program. [Instrumented totals](evidence/work.log) count the previous driver workload. The arithmetic controller calls the optimized admission mask 232,832 times and the separate trap 246,832 times. The emitted Boolean parts account for 5,890,800 products. The old full Boolean evaluator used 33,568,832 on the same number of invocations. Exact integer work, indexing and control now occur separately. These figures do not prove a wall-time improvement. See the [resource ledger](LEDGER.md).

## 4 · Next irreducible reduction

For every exact-quota guarded instance in the additive class, productive equality reduces to equality of the normalized key. The residual decision is

$$
\exists l,r\quad lvr\ \text{is a complete admissible word}.
$$

For complete cross-hit, binary quotas and transparent cuts, this has the linear-word witness algorithm. Independent components can reintroduce a hard joint placement constraint through one fixed cut. At constant quotas, a bounded number of interchangeable types permits a different polynomial calculation, even with a selective stationary comparison. At fixed quotas a bounded vertex separation order suffices for exact signed placement counts. At quota two even a transparent cut gives an NP-complete productivity problem at degree three, while degree two remains polynomial. The unrestricted complete-graph **total** count for arbitrary growing quotas and both colour classes growing also remains open here. Its signed difference has the closed formula above.

Every statement is conditional on the declared tests, initial comparisons and permission to use the named residents. The constructed answer is an admissible continuation relation, an exact signing and a means of reversing an invoked transfer. A stopped installation has the same conditional program. Nothing in the calculation issues the next request or authenticates an unobserved source.

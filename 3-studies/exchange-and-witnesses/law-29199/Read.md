# Arbitrary width under strict generation

[Explore](index.html) · [Native step equations](Strict.obl) · [Orbit readings](Orbit.obl) · [Kernel proofs](Probe.lean) · [Receipts](receipts.json)

## Statement

Fix any positive integers a,b and m=a+b. There exists a preparation of 5a+4b distinct three-block partitions on 1+25 ceil(log₂ m) points with these properties under the [earlier strict rule](../generate-29199/Result.md).

1. Apply the rule once. Either retain no extra input or add one original seed for this generation only. Then apply the unchanged rule forever. The recurrent populations at any synchronized late step form a bottom, a incomparable lower states and b incomparable upper states. Every lower state lies strictly below every upper state. All initial seeds are eligible. None are filtered out.
2. Each of the m nonbaseline principal comparisons is readable from productive encounters without a phase label. Over arbitrary menus of these alternatives the ideal record has 2^a + 2^b − 1 possible values and 2^m−1 nonzero XOR differences. This is the [previous extremal family](../exponential-29199/Read.md) under its original principal coding. Keeping the old four-seed cap instead bounds the nonbaseline width by four.
3. Separately, permit any subset of m designated seeds to receive the one-step delay simultaneously. Every ideal is now physically represented in the finite set dynamics. No stochastic activation rule is used. This changes the preparation budget. The one-delay theorem does not depend on this extension.
4. On these prepared trajectories the recurrent state map consists only of two-cycles and fixed points. Elapsed-step averages are uniquely determined on each. Their mixing weights are completely undetermined by stationarity. The positive ideal never changes along a recurrent trajectory.

The proof below is a hand reduction to bounded finite checks, not an all-width Lean verification of partition generation.

## Construct the points and seeds

Use local labels 0,1,2,3,4,5. A block below is the sum of 2^i over labels i in the block. Each triple is one partition. The indices come from the [existing order](../generate-29199/rival.json).

| Role | Index | Blocks |
|---|---:|---|
| Lower, designated | 26 | 39,8,16 |
| Lower | 28 | 37,18,8 |
| Lower | 29 | 37,10,16 |
| Lower | 92 | 13,34,16 |
| Lower | 65 | 21,34,8 |
| Upper | 11 | 49,10,4 |
| Upper | 21 | 41,18,4 |
| Upper | 38 | 33,26,4 |
| Upper, designated | 58 | 25,34,4 |

Give copies distinct binary addresses of length d = ceil(log₂ m). Use one point * and the 25d points (k,u,v) for bit positions k and 1 ≤ u,v ≤ 5. The coordinate of * in every copy is 0. The coordinate of (k,u,v) in copy i is u if address bit k is zero and v otherwise. Pull each local partition back along its coordinate. Use the lower seeds in a copies and upper seeds in b copies. There is no preferred address in the update. The address is a construction of a finite point set.

Any two different copies see the pair (0,0) and the entire ordinary 5 by 5 rectangle, since their addresses differ somewhere. They see no mixed zero-ordinary pair. All rules depend only on the nonempty cells of this incidence relation. Except for the indiscrete partition T and H separating * from all other points, partitions in different copies are distinct. Indeed a partition common to both must identify all ordinary points by the complete rectangle. The point count is logarithmic in width. Conversely 5a+4b different three-block seeds require at least log₃(5a+4b) points by counting labelled colourings.

## Why the copies interact exactly as claimed

Compute J by joining equivalences. Compute S(P,Q) by splitting each P block B according to connectivity through Q and the other P blocks after removing B. Generate J,S(P,Q),S(Q,P) and discard both parents. Take the union over all distinct pairs. This is the original simultaneous D. The operator on a single copy commutes with the surjective coordinate pullback.

For a local partition other than T,H call it marked when 0 is a singleton. Its ordinary blocks are the blocks touching labels 1 through 5. For two different copies, these ordinary blocks form a complete bipartite graph. The additional point * either connects two ordinary blocks, attaches a leaf to one ordinary block, or gives an isolated edge. Therefore the join is T except when both are marked, in which case it is H. On deleting a vertex, ordinary incidences at that vertex remain connected through the rest of the rectangle. Each nonshared partition has at least two ordinary blocks. If precisely one parent is marked, the other splits off its 0 singleton. This is precisely the local strict output against H, apart from T. If neither or both are marked neither side changes. T as a parent generates nothing new. H as a parent generates the same local split against an unmarked partner and nothing against a marked partner, with parent exclusion.

This argument explains the two shared flags and why no mixed-coordinate partitions enter. [address.py](address.py) also checks all 201² ordered cross-copy inputs, every local pair and direct unsimplified global generations. The global test uses block connectivity without the earlier table. [Results](address.log).

## Finite certificate for arbitrary sizes

Number the first post-delay population step zero. Before a delay the first update generates T and no H across the copies. No seed is marked. For an ordinary local state s, use the local strict update excluding T,H and add the local split outputs against H if H is present or any other copy is marked. H is generated by a local join or two distinct marked copies. The shared T flag is tracked separately. [verify.py](verify.py) implements the equations. A dormant upper copy becomes empty at step two, before it can receive any signal. A delayed 58 first supplies a marked local type at step two. This triggers the lower copies in the following update. The global H partition first appears at step four in the one-upper-delay example. It was never introduced as an extra seed.

The following are complete local populations excluding T,H, with phase 0 meaning even step.

| Lower copy | Phase 0 | Phase 1 |
|---|---|---|
| Baseline | 5 15 27 31 53 125 135 | 26 28 29 65 92 135 |
| Delay 26 | 5 15 26 27 31 53 125 135 | 26 28 29 31 65 92 125 135 |
| Any upper activated | 24 types, same both phases | 24 types, same both phases |

Both baseline and enhanced lower phases are strict subsets of the 24-type state. The active upper has 52 local types and is fixed. The [full certificate](cert.json) gives their indices and intermediate steps. T is present, H precisely indicates an active upper at recurrence. The lower productive contacts (26,27) OR (28,125) distinguish the enhanced and saturated states from the baseline in both phases. The upper productive contact (4,9) detects that upper independently. The contacts are tested on a common state before the OR.

To verify all widths, group copies by identical initial role and delay. When computing a successor for one copy, only existence of another copy in each marked category matters, including a second copy in its own category. Whether two marked copies exist is likewise determined by counts capped at two. Copies in one category stay identical by induction. Identities across copies cannot collide outside T,H. Thus counts 0,1,2 represent every multiplicity for each category at all times. For a single delay enumerate a,b from 1 through 3, which covers zero, one or at least two remaining peers, and test every seed, including auxiliaries. For simultaneous designated delays use independently capped counts for ordinary lower, delayed lower, ordinary upper and delayed upper. This gives 64 nonempty two-role combinations. [certificate.py](certificate.py) checks the asserted form at steps 10 through 13, including repetition. [Counts](cert.log). The single-delay enumeration has 162 delayed placements plus nine baselines. All auxiliary delays reach baseline. Without an active upper the two-cycle starts at step 2. With one it reaches a fixed state by step 10.

For the simultaneous version let S be the lower and V the upper delayed indices. If V is empty the record is S. Otherwise the record is all lowers and exactly V. This is the complete ideal map. The single-delay version gives only bottom, individual lowers and individual uppers as realized recurrent classes. The exponential count there concerns menus.

## The actual probability law

Let c index an attained recurrent orbit, with states y(c,0),...,y(c,k−1). Count one unit per strict generation. For any indicator f, the average along a run entering c converges to the sum of its k readings divided by k. Split the run into a finite prefix, complete periods and a remainder. The prefix and remainder divided by elapsed time vanish. The result does not use a random phase.

Every stationary probability on the prepared reachable states has the form

    μ(y(c,j)) = w_c / k_c,   w_c ≥ 0,   Σ_c w_c = 1.

A sufficiently large iterate sends the finite reachable domain into the recurrent states, so a stationary measure assigns transients zero. On cycles stationarity equates masses at successive positions. Conversely any mixture above works. [Probe.lean](Probe.lean) checks the recurrent involution, conserved record, exact orbits, invariant weights, factorization through the record and two-step counts. The normalization argument is elementary arithmetic. [Orbit.obl](Orbit.obl) checks actual phase readings with identical initial seed sets and distinct allowed delays. A seed set alone cannot determine which outcome occurs. Specifying the delay gives deterministic evolution.

A lower copy contains type 5 on every even recurring step and never on an odd step without upper activation. All copies share that phase. With any upper activated it contains 5 permanently. For the bare no-delay run the time frequency is therefore 1/2, but the positive record is the baseline with frequency one. The full phase state has one bit of time-sampled entropy and zero entropy rate. A fixed upper outcome has zero of both. In general for a stationary mixture, H(state) = H(w) + mass on two-cycles in bits. The record entropy is H(w) and every Rényi moment of the full state is Σ_c w_c^q k_c^(1−q) for q>0.

No invariant law on the record is preferred. In the extended model the earlier independent fair law assigns 2^(−m) per lower-only record and 2^(−b) per nonempty upper record. It is stationary when distributed uniformly within each cycle. Uniform mass on all recurrent microstates is also stationary and instead gives weights proportional to periods. Both respect permutations of copies and give full support. For a=b=2 they put total mass 3/4 and 3/11 respectively on the upper outcomes. No probability over delays, independence, physical energy scale or stochastic sampling mechanism is present in D. The earlier minimum Shannon claim is conditional on the activation law. The structural critical width and record counts require none.

## Reproduction

Run python3 -B on address.py, certificate.py, native.py and view.py. Then node check.cjs and bash ../force-return-29199/lean.sh with tmp present. [Strict.obl](Strict.obl) compiles the actual productive pair equations over 46 local input rows and compares 74 output columns. External contact presence, local rows and relation wiring come from the host. [Orbit.obl](Orbit.obl) tests the observed branches. [Native results](native.log). Both programs were evaluated twice with identical values and receipts. The search code is exploratory. The proofs and checks use only the explicit two seed lists and the preceding local partition relation.

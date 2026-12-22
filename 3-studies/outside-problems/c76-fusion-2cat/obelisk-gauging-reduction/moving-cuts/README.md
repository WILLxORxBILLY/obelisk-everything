# Moving the cut on the C76 boundary

**Two overlapping, classically sampled returns separate C76 if the boundary can add two ordinary cup diagrams coherently and use the matching cap.** Neither transport label has to be retained. With a single wiring shared by the two interfering paths, moving the cut alone is blind at every finite depth in the paired wire calculus below.

The minimum of two counts sampled calls in the enlarged operation set. The construction uses eight live wires. Its width is an upper bound. The distinction between a linear combination of morphisms and an instrument built by classical scheduling is essential here.

[Main Lean proof](Moving.lean#L4319) · [Guarded bridge](Probe.lean) · [Exact arithmetic](verify.py) · [Native results](verify.txt) · [Audit](audit.log) · [Manifest](SHA256SUMS)

![The two planar matchings on eight oriented wires and both cuts](layout.png)

## The boundary experiment

The target t is 0 or the C76 class on Q₈ × C₂, in the same odd crossing and two-site graph boundary as the [sampled return study](../classical-returns/README.md). The original guarded product is (n,e)(m,f) = (n + (−1)^e m + 2t e f mod 4, e XOR f). Probe.lean checks the guarded decoration and multiplication hypotheses. The experiment does not query this table. We use the prior free-wire path semantics. We write g = (−1)^z i^X j^Y, in order 1,i,j,k,−1,−i,−j,−k. On an arrow with label a and exchange bit e, g acts by left translation with sign (−1) raised to t e X(g) X(a). The matched dual keeps its index and reverses its endpoints.

Take four blocks W,X,Y,Z in cyclic order, each U = R R*. Context distinguishes the blocks X,Y from the two quotient characters. A basis block u = (a,b,m) goes from site Y(a) to Y(b) through m. Its reversed dual u* = (b,a,m) has the same type. Its exchange and charge bits are

    e(u) = Y(a) XOR Y(b)
    A(u) = (Y(a) XOR m) X(a) XOR (Y(b) XOR m) X(b).
    gu = (ga,gb,m XOR Y(g)).
    A(gu) = A(u) XOR X(g) e(u).

Prepare two possible cup tensors, always summing over all composable inputs with coefficient one.

| Diagram | W | X | Y | Z | Condition |
|---|---|---|---|---|---|
| Nested N | u | v | v* | u* | source(v) = target(u) |
| Disjoint D | u | u* | v | v* | source(v) = source(u) |

N is the cup of UU and D is two U cups. A one-block cyclic rotation maps the N sum to D by renaming v and u*. Prepare (N+D)/√16640. The two tensors each have squared norm 8192 and their inner product is 128. There are 128 possible first blocks and 64 compatible second blocks. Their common basis terms have v = u* in N. The sum keeps those terms twice. In particular the two diagrams are not orthogonal control labels.

The experiment uses the following seam operations. Every call is an incoherent sum of Kraus branches. A branch has amplitude 1/2 on its compatible support and zero outside. A rejected cut is a failure event. Treating rejection as zero in the success probability avoids renormalizing on the hidden offset.

1. On the closed interval WX, sample g with Y(g) = 0. Translate both blocks with no turn, parking YZ. There are four compatible draws.
2. On the now closed interval XY, sample h with Y(h) = e(X). Translate both blocks and turn by one block. The turn restores the original site after translation. It is a cyclic turn of this closed interval. The composite cut order after rotating the entire circle is Y,X,Z,W.
3. Test the normalized cap (N+D)†/√16640 in that order. No control uses g or h.

Thus the output on a term (w,x,y,z) is (hy,hgx,z,gw), with exponent

    t [ X(g)(A(w) XOR A(x)) XOR X(h)(A(gx) XOR A(y)) ].

The cuts overlap at X. Their endpoints can move even though distinct g and h never interfere. Both actions are signed partial permutations within a branch. The four allowed draws at each seam implement the classical sampler. The first operation is a same-site block without a turn and the second has a turn. Neither requires the optional mixed central shift of the earlier two-wire example.

The extra coherence is specific. Linear closure under addition of parallel cup diagrams permits N+D. A classical coin choosing N or D does not give that preparation. The construction also uses the matching coherent sum at readout. No claim is made that the original fixed diagram generators implement the sum without linear closure or an equivalent resource.

## Where the observable changes

Consider the event g = i, h = j and a successful cap. For this event all four blocks must be odd. The output has two possible closures. Nested readout requires its first and fourth blocks to be dual and its second and third to be dual. Disjoint readout pairs the first two and the last two.

| Preparation to cap | Exact closure | Raw untwisted | Raw C76 |
|---|---|---:|---:|
| N to N | v = k u | 64 | −64 |
| N to D | impossible | 0 | 0 |
| D to N | impossible | 0 | 0 |
| D to D | v = i u | 64 | 64 |

There are 64 choices of odd u. For N the relation A(ku) = A(u) XOR 1 makes the first action odd. For D the first two charges coincide. The second action has X(j) = 0. The two positive amplitudes therefore add at t = 0 and cancel at t = 1.

![The same classical draw has opposite signs between the two nested contributions](cancel.png)

The joint probability is the squared sum divided by (4 × 16640)². It is **1/270400 versus 0**. The observed bit is the zero test of an exact probability. This does not confer single-shot discrimination.

Moving.seams and siteReturn check the support and final seam. Moving.closedForm, rowPhase, slice and components prove the four amplitude sums from the raw tile formulas. Moving.realized constructs both paths inside the preceding Sampled.Run grammar using cups, cyclic turns, two draws, spectators and caps. Moving.breaks supplies the earlier missing witness. Both logs are [1,2] in quaternion indices. Their lift difference is zero, the residue difference is one and the signed exceptional mass of the singleton is one. The explicit [raw paths](paths.json) are additional Python examples.

The lower bound is independent of width. Moving.below uses Sampled.single to prove equality on every matched history with at most one draw after balancing the two lift conventions. Moving.minimum uses Obelisk.recovery_iff_constant_on_fibres for the collision and gives the attaining decoder for two draws. This lower bound retains the previous unknown-lift convention, common coefficients, and absence of external tag controls. Our two-draw witness has no lift dependence.

## Discarding the labels

![All draw pairs and the exact marginal probability gap](draws.png)

For every other pair of labels, all untwisted raw path weights are positive. If a and b count the positive and negative twisted paths, the two squared sums are (a+b)² and (a−b)². The difference is 4ab ≥ 0. Moving.forgotten proves recovery after adding any finite list of these common-denominator outcomes to the separating event. The exact list and the marginal fractions are an independent Python calculation. The totals are probabilities per initial preparation including the seam support conditions.

| Measurement | Untwisted | C76 |
|---|---:|---:|
| Joint cap event at i,j | 1/270400 | 0 |
| Successful cap, labels discarded | 237/27040 | 1181/135200 |
| Difference with labels discarded | 1/33800 | |

The eight changing outcomes are g in {i,−i} and h in {j,k,−j,−k}. The remaining 24 give zero contrast. The exact replay enumerates both cups as sets of eight-wire paths, checks cyclic composability, verifies each supported branch is injective, tests both caps and retains signs before summation. See [all 32 rows](draws.json).

The native controls use integer encodings of equalities. A classical marker at either endpoint removes the gap in this specific circuit. We also varied the two relative signs independently. Matched signs retain the i,j zero test. With unknown independent signs the i,j event alone collides. Comparing it to the −1,j event recovers the bit by inequality. Even the fully pooled scalar separates the eight normalized sign and bulk cases in this finite test, with the same prescribed unit magnitudes. These extra checks are [finite real-sign tests](relative.json). Arbitrary independent complex phases are outside that conclusion.

## Why classical changes of geometry alone fail

The distinction is between moving a cut on a shared wiring and adding different wirings inside one probability amplitude. The following obstruction is for the paired wire calculus Moving.Shared. Ket and bra may have different labels and offsets. Each strand has a common route. Its endpoints carry site pairs a and b. Its two X labels are x and y. The operation set permits a permutation of paired strands, insertion of a word with its reversed dual, adjoints, composition, tensoring any spectators, and common translations on any interval which forms a closed walk in both copies. Consecutive intervals can overlap, move and change size arbitrarily. Distinct hidden labels are allowed within one draw. Central translations leave these coordinates unchanged.

Write δ(a) for the XOR of the two sites at a, treated as an integer, and f for the bra exchange bit. Define a potential per paired strand modulo four by

    d = δ(b) − δ(a)
    P = d x + 2 f (x XOR y) x.

Under a common sampled translation with X bit r, the change of P is r d plus twice the difference of the two twist exponents modulo four. The r d terms telescope around any closed active subword, even when the segment parities differ on the two paths. A dual pair contributes zero modulo four. Summing P over the whole word now proves the total twist difference vanishes on every return from empty to empty. Moving.strandRule is the finite local identity, Moving.sheet proves the sum rule and Moving.invariantH proves the result inductively. Moving.sharedZero closes the diagram. Moving.traced permits a remaining matched register under the explicit terminal conditions in that theorem.

A controller that classically chooses the next cut from earlier observations retains a shared wiring on each branch. Equality of every paired sign implies equality under common coefficients, sums over discarded outcomes and finite adaptive processing. The statement concerns this wire calculus. The interpretation in terms of traced probabilities is a path expansion. The formal proof does not assert a completeness theorem for all physically natural interactions or arbitrary coherent sums of diagrams. The example evades the obstruction because the paired amplitudes use different cup and cap matchings. Even though their sampled labels agree, their wiring cannot be paired from start to finish by the constructors of Shared.

## Reproduction and limits

The [search](special.py) varies two interval positions and lengths, the second turn and both planar matchings. [different.py](different.py) checks the common orientation condition and reduces a candidate to loop parities. An earlier orientation-blind six-wire candidate was rejected. The restricted search first succeeded at width eight. The proof and raw replay use the resulting explicit circuit, independently of the search reduction. No global width lower bound is inferred.

The [Lean log](moving.txt) covers 471 theorems including 423 inherited theorems. The [guarded log](probe.txt) covers 22. Only propext, Classical.choice and Quot.sound appear. The [audit](audit.log) checks both logs, the frozen manifests and the native receipts. Both Lean files ran one at a time using version 4.36.0, -j1 and -DwarningAsError=true. No builds were run. The stated unit conversion is arithmetic in Moving.units. The normalization by basis counting, the complete 32-outcome census and the extra binary-sign variants are checked independently in Python.

The [13 probe families](cases.json) were run through the pinned core finite engine and local recovery. [expected.json](expected.json) pins the core digest e14f686cf222c4f1cfd58f8b8aad319a9ea7efa5da6e6fd3a4139c43b79fdac0. [checked.json](checked.json) is the checked reply. Native minima count scalar menus, while the Lean minimum counts sampled returns. Both input and output bits in the first four case names mean whether the respective diagram choice remains coherent. Incoherent weights are unnormalized equality tests. The probability table above uses normalized coherent tensors.

Run `bash audit.sh` to check saved results. Run `bash replay.sh` for the single-file Lean checks, [118 earlier fixtures](fixtures.log), search, exact replay and figures. Use the existing pinned Lean cache and binaries. Python uses the standard library and the macOS system graphics frameworks for figures. All new artifacts are confined to this study.

## What the record forced

Two overlapping classical returns and the linear sum of the two planar cup diagrams with its cap distinguish the two bulks. One exact cap probability suffices after both sampled labels are discarded. With shared wiring the modulo-four potential rules out separation by classical changes of cut at any finite depth.

## What it did NOT force

The unknown-lift records at zero or one draw agree after balancing for 0 and C76. The explicit N-to-N terms at i,j have signs +64 and −64, whose squares agree. D-to-D gives +64 twice. Every fixed pairing choice collides in the 32-event check. A classical mixture cannot supply the missing cross term. The physical ability to implement a coherent sum of wirings, the seam support rule, and the specified cap remain assumptions. The argument gives no universal eight-wire lower bound, arbitrary-phase robustness or finite-shot certainty.

## Exact minimum repair

With the stated coherent linear combinations allowed, the exact minimum is two sampled local returns. The attaining experiment uses no coherent average over the quaternion outcomes and needs no adaptive feedback. In the demonstrated pairing menu one must keep both preparation and readout coherent. Without any coherent change of wiring in Shared there is no finite repair by moving the cut alone.

## Next foundational reduction

Remove the supplied linear addition of boundary diagrams. Determine whether a boundary-generated operation outside Shared, such as a physically justified projection onto a cyclically invariant subspace of the four U blocks, produces the interference between N and its one-block turn. A positive result must implement the operation without inserting the desired sum as an input. A negative result must extend the paired-strand invariant to every additional generator claimed to be available.

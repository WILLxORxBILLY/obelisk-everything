# Obelisk · When does an act happen?

[Interactive atlas](Atlas.html) · [STEP assembly](cad/FourReads.step) · [Foundations and branches](Foundations.md) · [55 manuscripts](papers.md) · [Earlier comparison](prior/README.md)

**A receiver can know what sign a successful run would have before it can know that the run succeeds.** With the same two sensors, eight locally legal dead ends are indistinguishable from completed returns. Even reading the entire final grade fails to resolve them. The missing information concerns the execution of two invisible acts.

Try **Stream** with the first word, `AACBEBDDC`. Move to nine commits. Then allow locally legal dead ends. The lower row stays `AACBBC`. One candidate now stops at `AACBEBC` with both D hits outstanding. Both grades are 128. In **Agency**, choose a target and then enable indefinite waiting. These are two different failures. One hides what happened. The other removes the guarantee that anything happens.

## 1 · What was run

The [Obelisk algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5916a44cee81ec9ebc35de7abfbc3126b5c01e90/algorithm-20261223/ALGORITHM.md#L1283-L1329) starts by specifying cases, observations, joint questions, permitted continuations and costs. I used [the requested frontier](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e0bec729ef48cdebdecca142ad4bb9af8d9504c7/new/joint-acquisition-frontier/ALGORITHM-FIRST-NEXT-WAVE-20270101.md) and [Blueprint 25](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/REPORT-25.md#L5-L43). The [source map](Foundations.md) distinguishes the December recovery, the 32 words, the Lean results and open acquisition questions. This experiment examines one finite contract.

For cases x and y, a record R answers q exactly when equal records always give equal answers. A conflict is a pair with R(x) = R(y) and q(x) ≠ q(y). A probe repairs a conflict if it separates the two cases. A fixed panel must hit every conflict. A decision tree may choose different probes after different answers. Within a nonempty record class, one answer is **forced**, multiple attained answers are **free**. An empty class is **infeasible**. This is logical entailment. Eventual occurrence requires quantifying over runs.

For continuation, begin with the current partition and repeatedly split cases if an allowed next operation takes them to different classes. Include refusals. For a composition with two variable inputs require stability in both positions. [Reuse.obl](evidence/Reuse.obl) tests a genuine turn of a two-port model. Its Boolean meet needs three reusable classes even though the present answer is binary. [BothSlots](evidence/BothSlots.input.json) uses the four unary Boolean functions. If two differ on input 1, precomposing by constant 1 makes the difference visible at input 0. All four classes are necessary.

**Execution boundary.** The [upstream Swift finite compiler](src/core/README.md) ran the finite records, repairs and closure tests. The archived Rust interpreter ran the [native programs](evidence/run.txt) with the repository's supplied `obelisk-core-stand-in` dependency. It is separate from the Swift execution. Python generated the cases and performed the minimax searches, projection calculations and independent checks. The generated .obl vectors often encode observations supplied by those steps. They test implications on their rows. They cannot establish the physical hypotheses or certify the preprocessing by themselves.

## 2 · Acquisition after removing the clock

The [contract](src/contract.json) supplies eight binary coordinates, start x = 128 and the alternating form B. Actors A,B,C,D,E have masks 36,96,67,99,100. Distinct actors pair to 1, each pairs with itself to 0 and the initial comparisons read 1,0,1,0,0. For an issued turn by a, the grade becomes x ⊕ B(a,x)a. The grammar requires two positive hits each of A–D and one stationary E on comparison zero at slot five. That slot and those quotas are assumptions. The form allows E at other even paid depths too.

The [generator](src/check.py) gives 44 complete words, 28 positive and 16 negative. Paired hits cancel in the terminal grade, leaving 128 every time. The sign bit is inversion parity in the paid word ordered A < B < C < D, since each crossing of distinct paid actors changes sign. See the [paired-hit reduction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e0bec729ef48cdebdecca142ad4bb9af8d9504c7/new/joint-acquisition-frontier/PAIRED-HIT-STRUCTURAL-REDUCTION-20270101.md#L22-L31) and [all grades](src/bank.csv).

| Acquisition model | Cost unit | Sign | Exact complete word |
|---|---|---:|---:|
| Fixed A–D tests | sampled bits | 6 | 8 |
| Adaptive A–D tests | worst sampled bits | 5 | 6 |
| Fixed arbitrary binary anchors | sampled bits | 4 | 7 |
| Adaptive arbitrary binary anchors | worst sampled bits | 4 | 6 |
| Clockless A–D monitoring | continuous channels | 3 | 3 |
| Clockless arbitrary anchors | continuous channels | 2 | 3 |

The first four rows have free stage access, increasing stage order, optional repeated probing within a stage and free feedback for adaptive rows. The last two assume continuous observation from the root, simultaneous changes grouped correctly, no missed events and no record of silent steps. A continuously installed channel can return many bits. Costs across the two groups are incomparable.

**Scheduled acquisition.** At stages 2,3,6,7 use 68,103,103,68. Calling the bits a,b,c,d gives

    q = a ⊕ b ⊕ c ⊕ d ⊕ ((a ⊕ d) ∧ b ∧ c).

All 16 inputs occur. The cubic term requires at least two ANDs with XOR free, and the displayed expression attains this. [ReturnSign.obl](evidence/ReturnSign.obl) and its [receipt](evidence/ReturnSign.json) test this construction. Add (1,A), (2,A⊕C), (6,A⊕B) for exact identity. The largest four-read class contains six words, so any unrestricted fixed-width supplementary record needs three bits. [Fixed enumeration](src/verify.py) and [adaptive trees](evidence/adaptive.json) give witnesses. The [second search](src/audit.py) tests all 256 anchors for the adaptive sign lower bound, allowing a skipped stage or a split at the current stage. Six identity bits are necessary since 32 < 44.

**Clockless acquisition.** For a positive hit u, the change in sensor p equals B(p,u). With masks A⊕B and A⊕C the paired changes are A = 11, B = 10, C = 01, D = 00. E always has zero change. The receiver sees the word with D and E erased. A single sensor merely toggles a fixed number of times because all quotas are fixed. It cannot separate the two signs.

Why is D dispensable? Each time D fires, its comparison is 1. It started at 0 and toggles exactly on A, B or C. Thus each D has an odd number of visible predecessors. There are six visible letters, so each D has an odd number of visible successors. D is largest, and its two contributions to inversion parity sum to zero. **More generally**, for any even number of hits of a last-ordered actor whose comparison toggles on every other paid hit, its predecessors have fixed parity at firing. In a given word its successors therefore have fixed parity too. Erasing all those hits preserves inversion parity. This argument needs the common firing comparison and even multiplicity. Pure deletion on an arbitrary word need not preserve sign.

The five visible letters determine the sixth by quota. Four do not suffice, since `ABBDECADC` and `ABBDECCDA` share `ABBC` and have opposite signs. Six visible letters certify completion **among prefixes with a successful extension**. A successful run cannot end in D since the terminal comparison with D is zero and a turn preserves its own comparison. There are 28 full streams. [Stream](evidence/Stream.obl) · [StreamEnd](evidence/StreamEnd.obl)

The [clockless enumeration](evidence/clockless.json) reduces 256 anchors to the 15 nonzero four-actor patterns. Of 105 distinct pairs, 12 give the sign and none give the full word. Three single channels A,B,C code the four paid hits as 011,101,110,111. All are visible. Insert E at the supplied slot to recover the complete word. Removing that slot convention loses its position.

## 3 · Continuation, control and actual occurrence

**Remove successful completion.** [Local expansion](evidence/policy.json) checks guard, quota and slot alone. There are 251 prefixes, 44 successful leaves, two dead ends at depth five and 16 at depth seven. Backward reachability from successes recovers 231 viable prefixes. At grade 128 after four commits, `AACC` is doomed and `ABBA` can complete. Equal time plus equal grade cannot decide viability. [Viability.obl](evidence/Viability.obl)

[Eight dead ends](evidence/ambiguous.csv) already have six visible changes. Each matches three successful words on the visible stream and final grade. Each is missing both Ds. For example, `AACBEBC` is stuck since D compares to zero. In the successful `AACBEBDDC`, both Ds fired before the last C. In the enlarged bank the exact test is **six visible hits AND two Ds issued**. The latter bit is available only from a further sensor or execution record. The [native test](evidence/FalseFinish.obl) finds a conflict even with stream plus grade, and [FinishGate](evidence/FinishGate.obl) checks a one-AND repair on all four distinct indicator rows. [Swift repair](evidence/FalseFinish.result.json)

**Remove the time index.** On the viable tree there are 187 proper prefixes with 150 singleton menus, 31 double menus and six triple menus. Including all five actor commands and a refusal sink, [Swift](evidence/Legal.result.json) gives 60 viable continuation classes for legality and [85](evidence/Signed.result.json) when terminal sign also matters, plus the sink in each case. The independent check compares the complete allowed suffix languages with or without signs. These are semantic classes, with no guarantee that their IDs are available as measurements.

Even a full change-only grade log has just 207 classes on the 231 prefixes. Its nonzero XOR increments recover every paid actor. Exactly 24 pairs differ only in whether E has fired. At `AACB` and `AACBE` the grade is 163, but the only viable next actor changes from E to B. A deterministic observer fed identical changes cannot tell these states apart, regardless of memory. An issued-E bit repairs all 24 pairs. [Boundary.obl](evidence/Boundary.obl) · [Swift repair](evidence/Silent.result.json)

**Remove progress.** Give each proper viable prefix one wait edge in addition to its children. Over 417 one-step cases, even full starting identity leaves commitment free. Movement is sufficient evidence of a paid hit under trusted, exclusive update rules. It misses E. The offered sensors “moved” and “E issued” are both necessary and their XOR is the commit bit. A direct trusted commitment bit would be one sensor. Knowing a commit happened leaves actor identity open at 37 prefixes. [Commit.obl](evidence/Commit.obl) illustrates the cases. [Occurrence](evidence/Occurrence.input.json) and [Actor](evidence/Actor.result.json) use the whole bank.

For a finite graph, an event is inevitable on every maximal run precisely when avoiding it from the initial state permits neither a reachable cycle nor a reachable original terminal that missed it. To see this, stop on success. A cycle permits indefinite avoidance and a bypass terminal permits finite failure. Otherwise the avoiding subgraph is a finite DAG, and the longest remaining path supplies a decreasing rank. An edge into success counts as success, not a bypass. On productive steps E occurs at step five and completion at step nine. An unlimited wait loop defeats both. Eventual progress permits arbitrary finite waits. A bound of b waits before each commit gives sharp deadlines 5(b+1) and 9(b+1) from the root.

**Remove free selection.** The following game is an extra operational assumption. At each local prefix let any enabled actor fire at zero cost, or spend one override to specify exactly one enabled actor. Execution is guaranteed, the full prefix is known and all uncontrolled choices are adversarial. Give a successful target leaf cost zero and any other leaf infinity. Then

    V(h) = min( max over children V(child), 1 + min over children V(child) ).

The two terms exhaust the controller's options. Induction on remaining depth proves optimality. A [separate Boolean budget recursion](src/audit.py) checks all 753 state-goal pairs. The [policies](evidence/policy.json) use 99 for infinity.

| Target | Worst-case overrides needed |
|---|---:|
| Any completion | 2 |
| Positive completion | 2 |
| Negative completion | 4 |

These prices are for guaranteed **selection given execution**. If any selection may be indefinitely deferred, no finite selection budget suffices. If only a paid pulse compels an act and each pulse can compel one selected legal letter, an adversary who always waits requires nine pulses to finish. Following a valid target word attains nine. That pulse is an added primitive.

**Strip the last assumptions.** At the root the paid comparison profile admits A and C. Exchanging them preserves the abstract actor pairing, guards and quotas. A selector using only that symmetric data and respecting every symmetry would need a fixed enabled actor. Neither candidate is fixed. A name order, coordinate preference, measured difference or external choice can break the symmetry. Even with a selector, the static form and turn functions are consistent with issuing no turn at all. For a model of actual occurrence one needs a transition law excluding nonexecution, or an observed event under a trusted coupling. A receipt evidences the act only if the system ties the two together. See [Choice.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/lean/Choice.lean#L19-L40) for the repository's separate common-choice criterion.

## 4 · Four papers, four ways a record can fail

The [December 31 release](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md#L5-L82) reports research claims. The [repository introduction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/README.md#L1-L21) and [formalization catalogue](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/formalization.yaml) give the provenance. The earlier inventory found 27 exact PDF path matches among 55 manuscripts. That count is about coverage. I did not rebuild the OpenAI Lean library or verify the manuscript series. The following implications state where a paper is being assumed, where a mathematical deduction is made and where only a finite example is tested.

### 390 · Vacuum collapse and acquisition after a horizon

[Paper I](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L143-L155) distinguishes the unique maximal globally hyperbolic development from inequivalent extensions. [Paper VI](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-VI-Black-hole-formation-and-the-concealment-of-vacuum-singularities-December-30-2026/build/main.tex#L136-L152) separately studies visibility in a regime with a black hole. In the [smooth futures theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-I-Failure-of-weak-and-strong-cosmic-censorship-in-vacuum-December-30-2026/build/main.tex#L3360-L3409), under the branching hypothesis, fix a qualifying observer and one parallel rest axis. The tidal scalar F = W(v,e,v,e) has identical crossing derivatives to every order across the Hilbert cube of labels. For each distinct pair the positive-time coincidences are locally finite in a common small interval. At a fixed such time the whole derivative sequence embeds the cube.

Three deductions sharpen the acquisition question.

1. **Finite known cohort.** The union of coincidence sets over finitely many pairs is locally finite inside the interval. Thus there exist arbitrarily early positive times when one exact scalar separates that cohort. A prescribed time can miss a particular pair. Any dense time sequence separates all pairs jointly.
2. **All labels, exact.** No continuous measurement into a finite-dimensional real vector can be injective. Restrict to an (m+1)-cube inside the label space. If its interior injected continuously into m real coordinates, appending zero would contradict invariance of domain in m+1 dimensions. This rules out finite fixed jet panels, even with perfect real numbers. It says nothing about a discontinuous oracle.
3. **All labels, bounded error.** Choose a compatible metric and a desired label tolerance ε > 0. Pairs at distance at least ε form a compact set. For each such pair some post-crossing jet coordinate separates it by a positive gap. Continuity gives an open neighborhood retaining half that gap. A finite subcover gives a finite maximum derivative order and a common positive gap η. With errors below η/2 in those coordinates, compatible labels have diameter less than ε. This is an existence result. It gives neither an effective order nor a practical error budget.

In the **Vacuum** view take F(t) = exp(−1/t²)(a + bt + ct²) for t > 0 and zero otherwise, with a,b,c binary. Every crossing derivative vanishes. At 1/2 the calibrated value 4 exp(4) F is the integer 4a+2b+c. The raw minimum gap is exp(−4)/4. [Horizon.obl](evidence/Horizon.obl) works with the eight codes. Swift finds [three binary probes](evidence/Jet.result.json) or [one eight-valued reading](evidence/Later.result.json). These curves illustrate the quantifiers. They solve no Einstein equations. Observing an extension later does not explain which extension occurs.

### 388 · Navier–Stokes and passing a boundary

[Paper IV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-IV-Stability-of-a-self-sustaining-cascade-December-28-2026/build/main.tex#L42-L83) claims unforced blowup for smooth initial data. Its [stopped comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-IV-Stability-of-a-self-sustaining-cascade-December-28-2026/build/main.tex#L1165-L1256) distinguishes an arrival from the operation immediately after it. Several ordered operations can share one physical time while leaving the velocity unchanged. An essential supremum over an interval can miss failure at a single specified operation. This is a precise analogue of the two sides of E.

Assume a single consistent solution reaches every finite epoch, unit phase duration, length ratios between 1/(2n) and r = 2/n < 1, physical clock rate between ℓ²/2 and 2ℓ², and entry drift at most Pℓ. Summing geometric series gives

    ℓ_q²/2 ≤ T − s_q ≤ 2ℓ_q²/(1 − r²)
    |z − x_q| ≤ Pℓ_q/(1 − r).

The lower time bound uses the first remaining epoch. The upper bounds sum the remaining time and distance. The paper's separate gradient witness supplies a phase in each completed epoch with supremum at least 1/(Pℓ_q²). These peaks diverge. Localization and the speed claims use additional estimates in the paper. In particular a peak somewhere per epoch is weaker than a bound at every instant.

Strip the clock and constant durations give infinite total time. Strip arrival and strict continuation through operations and the list may stop. Strip the growth witness and a shrinking schedule can accompany zero velocity. In the last example the full paper hypotheses are deliberately absent. [Transfer.obl](evidence/Transfer.obl) checks only the two-input conjunction of clock and passage. The rings show normalized geometric sums. [Paper V](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/build/main.tex#L285-L315) further motivates keeping phase and orientation when a profile is known only up to a transformation. A reusable record must preserve whatever the next operation queries.

### 391 · Newtonian observation and the cost of resolving a reflection

The [six-body claim](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Sharp-phase-volume-thresholds-for-Newtonian-explosion-and-superhyperbolic-escape-December-29-2026/build/main.tex#L96-L147) concerns positive phase volume. An actual probability depends on a launch law. The [one-plane reconstruction theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Tidal-observation-and-steering-in-the-Newtonian-N-body-problem-December-29-2026/build/main.tex#L398-L435) offers a clean acquisition test. For known site count, distinct nonzero projected nodes and the stated independence of position and velocity in space, it uses values and derivatives of projected moments. Its ambiguity includes independent reflections of each path.

    M_m(t) = Σ β_i (Π X_i(t))^m / |X_i(t)|^(2m+1),   m ≥ 2.

In the **Gravity** view take β = (1,2), X₁ = (3,t,±4), X₂ = (t,4,±3). The XY projection and every norm survive either independent reflection at all t. No number of XY moments or derivatives can distinguish the four choices. At zero, Im M₂ for XZ and YZ equals ±24/3125 and ±48/3125 respectively. Each isolates a different sign because the other site's relevant in-plane coordinate vanishes. A common absolute error strictly below 24/3125 preserves both signs. The XOR answers whether the sites occupy opposite sides. Either single sign leaves both answers possible. [Tides.obl](evidence/Tides.obl) · [Swift](evidence/Reflection.result.json)

These are prescribed linear paths for the observation theorem. Independent reflections need not preserve an interacting gravitational trajectory. A directly supplied parity sensor could answer the one-bit target in one read. The minimum of two is relative to the specified menu.

A deeper distinction comes from [Paper IV](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/build/main.tex#L125-L148) and [Paper V](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Newtonian-explosions-and-superlinear-escape-in-the-semiclassical-limit-December-29-2026/build/main.tex#L6696-L6724). Under the latter's assumptions, finite windows are computable relative to the stipulated oracle while for six or more bodies with positive continuous density a convergence modulus computes its jump relative to that oracle. Thus “some finite detector works” and “choose one effectively for any requested accuracy” have different content. This also explains why the compactness argument above supplies no detector algorithm. The paper gives no undecidability result for this finite Obelisk bank.

### 389 · Arithmetic tensor curve and joint questions

[Paper VII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.tex#L191-L211) claims a zero statement for completed standard L-functions of unitary cuspidal representations. [VIII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L119-L132) addresses reciprocity and functoriality, and [XXIX](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIX/paper.tex#L203-L228) discusses data lost by traces. The direct methodological link is [Paper I on simultaneous measurements](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/I/paper.tex#L6422-L6468). A site holds a function if its records determine it. Joint separation of all letters is stronger. The [rank example](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/I/paper.tex#L1029-L1045) gives matrices [[1,4],[4,16]] and [[1,4],[4,0]] of rational ranks one and two, identical modulo 16. In every tensor power a coordinate using the lower right entry once and top left elsewhere still differs by 16. [Residue.obl](evidence/Residue.obl) checks the finite ambiguity. The arithmetic theory is not needed for the following calculation.

**Joint acquisition formula.** Split the actual sign panel into early ab and late cd. All combinations occur. Evaluate (−1)^q with both axes ordered 00,01,10,11.

    + − − +
    − + + +
    − + + −
    + − + +

Consider k independent copies, a deterministic early sender, a late receiver with the late bits and zero error. Let H be a binary matrix whose rows specify desired parities of sign bits. Delete unused columns, leaving m active positions. The minimum number of possible early messages is

    N(H) = Σ over subsets S of the m positions   2^(m−|S|) · 2^rank₂(H restricted to S).

**Proof.** Two early words can share a message exactly when every late word yields the same target. Normalize each sign row by its first entry. There are three types. One occurs with both orientations, the other two each have one orientation. Varying a single late coordinate while holding the rest at baseline exposes its normalized type through any query containing that coordinate. Hence different type tuples can never merge. Fix the positions S with the flexible type. The other positions admit two type choices each. Within such a tuple orientations contribute precisely the image of the restricted binary matrix, which has the displayed power-of-two size. Sending that type tuple and image attains the bound.

For k active copies, all signs require 4ᵏ messages. One global product needs 2·3ᵏ − 2ᵏ. At five copies that is 454 messages or nine fixed-width bits instead of ten. All adjacent pair products need 4ᵏ − 2^(k−1) for k ≥ 2 because the path incidence matrix has only the all-ones nonzero kernel vector. Every proper column subset is independent. For k = 1 there are no adjacent questions. [Joint.obl](evidence/Joint.obl) tests two-copy composition. [Exhaustive comparisons](evidence/tensor-checks.json) match the formula for all 135 nonempty families of nonzero parity queries through k = 3. Correlated copies, feedback and tolerated error would change the problem.

## 5 · Reproduction and open boundary

The [eight views](Atlas.html) use embedded data and Three.js. Drag, zoom, switch to plan and export PNG. Without WebGL the stills remain fixed while the numerical panels update. The [CAD model](cad/FourReads.step) is a teaching assembly, 218 × 88 × 18 mm. [Reimport and intersection checks](cad/validation.json) found 109 solids and no pairwise overlap above 0.00001 mm³. Its dimensions and colors are illustrative. No transducer, tolerance stack, force path or working physical reader has been established.

The reproducibility pack contains [all finite inputs and outputs](evidence/summary.json), [build instructions](REPLAY.md), reversed judgments and hashes. The questions left open concern how comparison access could be acquired without a supplied sensor, how much control is possible with only the stream instead of full prefixes, and which physical interaction couples an issued operation to a durable record. The four paper families sharpen these questions. None supplies that coupling for Obelisk.

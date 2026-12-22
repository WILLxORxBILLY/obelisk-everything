# Does generated, reusable admissibility force frame symmetry?

[Explore the 4,096 menus](Explore.html) · [23 Lean results](proof/Probe.lean) · [Core .obl calculation](obl/Crossing.obl) · [Verification](Verification.md)

**No in general. There is an exact criterion on the previous four-charge crossing domain.** A reusable record Q fails to determine the orientation χ precisely when some nonzero simultaneous frame turn fixes Q everywhere. Then every permission generated from Q respects the same turn. If Q already determines eligibility, the ability to generate a nonempty permission confined to one orientation is equivalent to Q determining χ.

This addresses the symmetry needed for the [earlier two-sector theorem](../reciprocity-01a290db/Report.md). The result concerns an offered interaction on Γ. [Two-setpoint site admissibility](../../obelisk-v7/core/Obelisk/Primitives.lean) has its own definition. Neither activity nor a selection law has been inserted into the primitive geometry.

## 1. The exact formulation

The [32-word dictionary](../reciprocity-01a290db/Dictionary.md) was matched against the [installed evaluator](audit/dict.json). [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) separates five inputs to the question.

|Input|This formulation|
|---|---|
|X|One side at a time, all 18 ordered triples containing Z and two distinct nonzero profiles. There are 12 eligible contacts and six local intermediate configurations.|
|S|A stated record Q. The tests below vary the available anchors, readings and authorized futures. Q is specified before asking whether a permission factors through it.|
|T|Eligibility, permission, or the orientation of the product of turns. These are three separate questions.|
|𝒜|Both adjacent F19 crossings as local continuations, with their order retained. Admission of a transfer and its inverse is a separate choice. No silent attempt, hidden clock or external scheduler is used.|
|C|Number of quotient classes, paid changes relative to a specified reading bank, additional probe bits, or maximum continuation length. Each is reported separately.|

The model uses E = is, Z = neither, M = is not, F = both, displayed as 0,1,2,3 respectively. In the two-generator plane Z = other(E,E), F = other(E,M). The neutral profile can occupy a slot. It is not an additional geometric boundary end. Two different nonzero charges compare positively. B is the alternating comparison. T_a(b) = b + B(a,b)a is turn, with + denoting other. The local crossings C₀ and C₁ apply braid to the indicated adjacent positions. This is the F19 factor passage, distinct from the earlier FourStates Bq map.

For t=(x,y,z), form the three quantities

    l = B(y,x), r = B(y,z), e = l + r
    P(t) = T_x T_y T_z                   (rightmost acts first)
    χ(t) = B(F,P(t)E).

The bit e indicates eligibility. The product P is one of the two three-cycles on the nonzero charges. The bit χ names which. It is computed from actual compare and turn expressions. A simultaneous frame turn g_c applies T_c to each slot for one fixed c in {E,M,F}. It conjugates the product by a transposition, reversing its orientation. Every g_c preserves the neutral slot, eligibility and all three pairwise comparisons. The presence of any one such symmetry is sufficient for the earlier transfer argument. Full invariance under all three is stronger.

## 2. Why generation and reuse have different consequences

[F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md) identifies recovery with constancy on fibres. [F17](../../../ArkenOS/qntm-oblsk/obelisk/spec/F17/text.md) gives the finite derivation equivalence for jointly available Boolean readings with constants. For any proposed grant b the precise requirement is

    Generated(Q,b)  iff  Q(t)=Q(u) implies b(t)=b(u).

For the two total local continuations the exact reuse requirement is

    Stable(Q)       iff  Q(t)=Q(u) implies Q(C_i t)=Q(C_i u) for i=0,1.

The first condition restricts answers on indistinguishable inputs. The second permits an operation to permute distinguishable record classes. Neither says Q(t)=Q(g_c t). That latter equality says the frame change is invisible to the record. The [guarded witness result](../../obelisk-v7/core/Obelisk/Readings/WitnessExchange.lean#L151) yields the simple general implication from an invisible pair to equality of generated answers, used in [noLeak](proof/Probe.lean#L10).

**A counterexample with a pre-existing record.** Take Q=(l,r,χ) and then form b=eχ. The record uses three readings and has six attained classes. Its two crossings descend to permutations. The grant is derived from Q with one paid change. On 102 and 120 the incident readings are identically (0,1). The simultaneous turn by F exchanges the triples. The χ values are 1 and 0, so the grant accepts 102 and refuses 120. Every nonzero frame turn flips χ, so none preserves this grant. [Crossing.obl](obl/Crossing.obl) checks derive, build, force, reuse, compile, covers and reversible. In particular this example does not bootstrap the grant by handing it to compile as the only initial reading.

**The grant itself as the record.** On all 18 configurations a binary permission refusing every neutral-middle case and reusable *by itself* under both crossings must be constantly false. Each C_i³ just swaps the two possible neighboring positions of Z, fixing the third. On a binary quotient this involution has a fixed value because the underlying permutation has a fixed configuration. A binary involution with a fixed value is identity. The cubes therefore preserve the permission and can move any Z to the middle. [Lean proof](proof/Probe.lean#L163). Nontrivial self-reuse in this formulation requires a richer state or a change of domain.

**A nonconstant, literally self-reusable counterexample on the promised domain.** If the cases already exclude neutral-middle triples and the allowed future is the completed passage 010, χ itself is a reversible two-class permission, invariant under that passage. It fails every nonzero frame symmetry. Side B takes the complementary orientation. The simultaneous shared turn W flips χ, so the return is granted exactly for the admitted forward transfers. [Live.obl](obl/Live.obl). This is a different menu. Refusals of individual intermediate moves are not observed here.

## 3. A collision forces a global symmetry

For every target type and any Q stable under both adjacent crossings, the following equivalence is proved in [Lean](proof/Probe.lean#L136).

    ¬ covers(Q,χ)  ⇔  ∃ c ∈ {E,M,F}, ∀ t, Q(g_c t) = Q(t).

The implication from right to left uses χ(g_c t) = 1 + χ(t). The other direction is the substantive step.

1. Choose a collision Q(t)=Q(u) with χ(t)≠χ(u). Stability propagates it through any common word.
2. A crossing on a positive pair has order three. A crossing next to Z is an ordinary swap. Its cube therefore permutes only the neutral position while retaining the order of the other charges. Both adjacent cubes generate all slot permutations of Z. If t and u have different neutral positions, use one permutation fixing t's position and moving u's to the third, and another fixing u's and moving t's to the third. The fixed-position triple stays unchanged. Equality through the original collision aligns two opposite orientations at a common neutral position.
3. At a fixed neutral position, a pair of distinct nonzero charges determines a full ordered frame. Two such frames of opposite orientation differ by one transposition, hence one g_c. We now have Q(v)=Q(g_c v).
4. Each g_c commutes with both local crossings. A sequence of adjacent cubes reaches any neutral position. The word 010101 cycles the three choices of first nonzero charge with the orientation fixed. This transports the collision to all nine configurations of one orientation. Since g_c squares to identity and interchanges orientations, the same equality holds on the other nine.

There is no enumeration of possible Q in that proof. It quantifies over arbitrary record types. The carrier, two local actions and the orientation comparison are checked in [coordinates](proof/Probe.lean#L45).

## 4. Necessary and sufficient condition for an incomplete transfer menu

Suppose e is generated from Q. Call b incomplete here if it accepts some configurations, accepts only eligible ones and accepts only one orientation on side A. With inverse transfers on B this is exactly a nonempty menu missing one of the two prior sectors.

    some incomplete b is generated from Q  ⇔  covers(Q,χ).

For the forward direction a turn fixing Q would also fix b, giving an eligible grant of the other orientation. The collision theorem excludes every opposite-orientation collision. Conversely use b=eχ. This proves the equivalence and the common-symmetry criterion for all generated queries. [criterion and testOfQueries](proof/Probe.lean#L226).

**Sharp state count.** If eligibility is visible now and after C₀, those two answers distinguish all three possible neutral positions. Any stable Q that can also support an incomplete grant must distinguish χ. All six pairs (position,χ) occur. The six-class construction above attains the bound. The corresponding minimum with eligibility only is three. [slotFromFuture, sharp and attained](proof/Probe.lean#L256).

Compiling only the grant b=eχ gives four classes, because all nine configurations of the rejected orientation collapse. Eligibility cannot be recovered there. This explains the smaller number. The four-class machine, six-class machine and bare binary output impose different obligations.

## 5. What generates the reference?

[Anchors.obl](obl/Anchors.obl) and [Relative.obl](obl/Relative.obl) address this without treating the base frame as invisible input.

|Supplied readings|Compiled classes|What is forced|
|---|---:|---|
|Both incident comparisons|3|All three simultaneous turns fix the record.|
|Incident comparisons and B(E,·) at each slot|9|Turn by E still fixes it. Orientation remains free on each class.|
|B(E,·) and B(M,·) at every slot|18|Each triple is distinguishable. χ is forced on every class.|
|Neutral position and χ|6|Eligibility and the possibility of an incomplete permission are both retained.|

For expressions generated without a named profile, simultaneous relabelling of every argument commutes with other, turn, produce and braid. Compare is invariant under simultaneous relabelling. Boolean constants, other, change and branch preserve invariance of Boolean operands. Induction through an equivariant continuation menu preserves it at every future, including refusal if defined equivariantly. For one fixed nonzero anchor a, the same argument applies to g_a. Two independent fixed directions remove that guarantee. This proof does not assume that arbitrary case columns, ordered line addresses or signed phases have the same symmetry. Such additional values require their own transport test.

A second ordered positive pair (u,v) supplies a more informative control. With no named external probe in the expression, calculate

    d(t;u,v) = compare(P(t)u, turn(u,turn(v,u))).

The language evaluates all 72 choices of pair and eligible triple. The two products send u to the same charge exactly when their orientations agree. The gap is invariant when the reference and the target transform together. It flips when only the target changes frame. Under W it flips as well, so XOR with side gives a reciprocal permission. If (u,v) is simply the two current nonzero entries in their existing order, the gap is identically zero. More generally any equivariant reference formed solely from the current triple and co-transformed with it preserves global symmetry.

Thus an internal relative comparison can be asymmetric for a subsystem with a held reference. Its global covariance survives. That distinction matters before treating an interior-field relation as a fixed direction. This work supplies no untyped interior register.

## 6. Force, complexity and depth

The force fibre is nonempty and unanimous exactly for a forced answer. An empty fibre is infeasible. A fibre containing both answers is free. [104 direct force evaluations](audit/force.jsonl) and [native minima](audit/native.log) track those distinctions separately from formula cost.

* From the six raw slot probes, all six are necessary to recover orientation in this probe menu, even with neutral position known. Dropping a coordinate at one slot allows two different nonzero values there with equal remaining reading. Use the third nonzero at another slot and Z at the last. This reverses orientation and preserves every supplied value. A single precomputed χ bit is a different probe menu.
* Let X_i=B(M,t_i), Y_i=B(E,t_i). On the 18 triples, χ is the XOR of all six coordinates together with X₀(Y₁+Y₂) and X₁Y₂. [Cost.obl](obl/Cost.obl) checks zero discrepancy and refutes a one-change build. The [independent search](cost.py) tests all affine outputs and all single products of affine forms modulo affine output corrections. Minimum two changes, with these six columns as inputs. A pre-existing turn/comparison expression can instead name χ directly. This is a change of available operations.
* A nonempty one-sector permission can cost just one change from that same bank. Put a=Y₀+X₂, b=Y₁+X₁. The grant b+ab admits exactly 021 and 102. These two have the same χ and opposite silent placements. None of the 126 incomplete grants is affine in the raw bank. Moreover the linear reading Y₀+X₁ alone compiles to 18 classes. Its current value does not determine χ. Future use can expose orientation even when the initial expression costs zero.
* For the grant accepting exactly 031 and 102, the distinct answer profiles through depths 0,…,5 number 2,4,9,14,17,18. At depth four the pair 132 and 231 agrees through all 31 words of length at most four. The word 00010 sends them to 031 and 123 respectively. [Depth.obl](obl/Depth.obl) checks the threshold and the two passages. [Independent refinement](depth.py) verifies the supplied future columns as partitions. Word length counts compositions. It is not a clock.

## 7. All reversible contact menus

On side A choose any subset of the twelve eligible triples. For each granted t, grant the inverse on B at W(t). No other side change is present. On each side compile the offered reading against both local braids. This census uses the A-side query and the [earlier reachability theorem](../reciprocity-01a290db/Report.md) for the resulting reversible menu. The word tests do not grant an attempted W to an otherwise unauthorized participant.

|Menu on A|Some nonzero frame turn fixes the grant|None does|Total|
|---|---:|---:|---:|
|Empty|1|0|1|
|One orientation only|0|126|126|
|Both orientations|183|3,786|3,969|
|Total|184|3,912|4,096|

Each nonzero turn exchanges the twelve candidates in six pairs, so 64 menus are fixed. Any two distinct turns generate all permutations of the nonzero charges and hence have just two orbits of contacts, one per neutral placement. Any two fixed-menu sets therefore have four members in common, as do all three. Inclusion-exclusion gives 3·64−3·4+4=184. A frame turn fixes the compiled response exactly when it fixes the initial grant, by commutation with the two local operations and inclusion of the empty continuation.

The [64 .obl banks](obl/banks/) compute and test all 4,096 quotients. [sweep.py](sweep.py) checks every class and transition, matching the finite collision theorem. The [full table](audit/menus.tsv) records the first depth that determines χ. The positive-depth counts for 1 through 5 are 50, 1,264, 1,542, 1,038 and 18. The other 184 never reveal χ. Exactly one menu permits its output bit alone to serve as a reusable record over all 18 inputs, the empty menu.

## 8. What is still independent?

The current result identifies precisely the observation needed to prevent one-sided loss of reachability. In the three-record realization, find any opposite-orientation pair with identical complete observable futures **before the permission being derived is added**. This single collision certifies a common frame symmetry for every query formed from that record. With one real contact, it supplies both transfer sectors under the stated local closure. If the old record already reveals orientation, selection of a smaller permission remains possible. This does not oblige a participant to execute the contact, nor does it identify which references the original interior field actually makes available.

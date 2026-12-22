# Γ • Does reciprocal evidence have to survive?

[Explore the arrivals and the seven labels](View.html) · [Lean proofs](Probe.lean) · [Reproduction log](verify.log) · [Exact groups and endpoint sets](closure.json)

**A positive comparison survives the turn that it enables. The ability to infer that earlier comparison from the outcome alone can disappear.** The distinction matters at the fusion boundary because the F19 crossing actually carries the actor. Forgetting that factor changes which questions F16 can answer.

There is a further constraint once the retained record itself participates in determining what is available. Adding evidence changes the set of questions that can be answered. A record can satisfy all the original requirements and immediately fail its own test. In the receiver D experiment the unique minimum pair of original comparisons changes from **B,F** to **E,F** when the test is repeated. If elapsed length is never given, the minimum fixed label of the starting preparation grows from **four to seven**. Seven suffice even for all 119 positive contacts of viable senders.

These minima belong to different observation models. The seven values are labels attached to a designated start and held through its continuations. They are neither seven senders nor seven primitive charges. No rule selecting a designated start, no physical storage mechanism and no global clock is inferred.

## 1 · What the algebra already forces

I used [F2](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md), [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md), [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) and [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md). Write xᵢ for the current comparison of port i with the preparation and Mᵢⱼ for port comparison. The F18 turn by a is Tₐ(v) = v + B(a,v)a. For an admitted positive send the new profile is yᵢ = xᵢ ⊕ Mᵢₐ. Self-silence gives yₐ = xₐ = 1. This statement concerns the actual interaction.

[F16](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md) requires agreement throughout a nonempty fibre of compatible cases. If another arrival z by b gives that same y, then

    zₐ = yₐ ⊕ Mₐᵦ = 1 ⊕ Mₐᵦ.

**Exact criterion.** The unlabelled y forces the original positive comparison with a exactly when every possible arriving actor b is silent to a. Equivalently the unrestricted F18 turns by a and b commute. Expand both products when Mₐᵦ is zero. When it is one the products applied to a give b and a+b in opposite orders, which differ. This uses no commutativity of the admitted execution relation. Admission may prevent the reverse interaction.

F19 gives (Tₐ(v),a). With both factors, Tₐ² = I recovers v. With only y, even two mutually positive ports suffice for a collision. Acting on 10 by the first and 01 by the second gives 11 both ways. The first incoming answer differs. [Lean](Probe.lean) proves survival, the all-arrivals criterion, that counterexample, the impossibility of repairing a collision by postprocessing, and the general separation and common-endpoint lemmas.

There is a direct link to [the 32 × 1,680 experiment](../gamma-reciprocal-01a2913b/Report.md). Every supplement Z there satisfies Z(y) = U(Z(x)) on every edge for the same injective U within that supplement. Two arrivals to y therefore have identical Z at their starts. Even retaining all those supplementary values together cannot resolve such an ambiguity. This deduction uses the earlier verified family and the new general lemma, without rerunning its full cross product.

## 2 · The finite boundary and the additional question

The [origin comparison tables](../origin-29078/Origin.lean), [guard](../witness-29078/Read.md), [continuation reduction](../gamma-necessity-01a2913b/Report.md) and [reconstruction](../gamma-reciprocal-01a2913b/model.py) specify this example. The leaf A at receiver D is fixed. In increasing bit order B C E F G H I J, the eight rows are 76, 84, 59, 181, 110, 156, 147, 104. A sender must be present with exactly one present neighbor of smaller degree. Apply the row by XOR. Remove masks without a continuing successor to a fixed point. This leaves 97 preparations and 119 interactions. Those guard and wiring data are inputs. Coordinates encode a comparison table and carry no distance, drawing or clock.

Let A(x) be the viable senders. Each i in A(x) asks only whether xᵢ was positive. This is one necessary ingredient of admission. It does not assert that the whole guard or the identity of the sender is reconstructible. For an observation R of a path e starting at x, let

    F_R(e) = { i in A(x) | every path e' with R(e') = R(e) starts at z with zᵢ = 1 }
    Q_R(x) = union of F_R(e) over paths from x
    L_R(x) = intersection of F_R(e) over paths from x.

The actual path guarantees nonemptiness. The union lists evidence retrievable by some interaction. The intersection lists evidence retrievable through every interaction. **The proposed requirement is Q_R(x) = L_R(x) for every x.** It derives its questions from the available interactions and the record. Its universal quantifier is an added requirement. [D4](../../../ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md) and [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md) test specified demands. [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) leaves selection open. [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) takes an observable view as an input. None makes this union equal to this intersection for every view. The admissible graph supplies a direct counterexample.

|From 77|Outcome|Other compatible arrival|Earlier active positives forced by outcome|
|---|---:|---|---|
|E|118|234 by H|F, I|
|F|248|150 by G|E|
|I|222|176 by G|none|

Thus Q is E,F,I and L is empty. Even the weaker demand that **one** of these sends carry the entire union is infeasible without retaining something more. These statements use the entire viable relation as the set of explanations. An observer who already knows a policy may rule out some of those explanations.

## 3 · What happens if we restrict the controller instead?

A weaker rule asks for a send whose outcome certifies its own earlier positive comparison whenever any such send exists. The all-arrivals criterion finds 55 sends at 51 preparations. Keep those where possible and otherwise keep the full menu. Starting with every ordered pair of preparations, keep a pair exactly when a common named send takes it to a pair retained at the preceding iteration. The counts are 9,409 → 2,387 → 931 → 775 → 765 → 761. The limit here is an equivalence with the original 29 classes and one uniform send per class. Of the original 32 policies exactly **23** passes, giving **I E H H I** at classes 11, 18, 20, 22, 25 in that order. The relabelled wiring gives policy 28. The numbers label enumerated policies.

At 77 the rule itself is vacuous. The shared class constrains the choice. The selected outcomes at 69, 77 and 220 still lose some answers in Q. On those policy-selected events a single actor comparison with F, H or J separates the offending rivals. This differs from the earlier 30-class requirement to recover a whole origin. At 220, the send I reaches 79 and the rival 116 also had positive I.

**Removing alternatives changes the result.** Remove one uncertified send at a source with a certified alternative, recalculate certification against the remaining relation and continue. [The component calculation](kernel.py) and [independent fixed-point check](stable.py) give three terminal menus over 33,792 reachable relations. Factoring the independent components and counting their interleavings gives 871,782,912,000 complete deletion orders. The surviving original policies are {23,31}, {23}, and ∅. These are possible orders of a mathematical elimination procedure, with no physical update schedule imposed.

Only 77, 150, 176 cause the discrepancy. At 77 the E send is always blocked by 234 via H. The F send is blocked exactly when 150 via G remains. The I send is blocked exactly when 176 via G remains. Keeping only the first blocker forces I, keeping only the second forces F. No fixed choice works under independent nonempty restrictions at other preparations. One bit reporting whether 150 via G remains suffices here. Choose I when present and F otherwise. The two masks differ by 38 = M_F ⊕ M_I. F and I are mutually silent and both compare positively with G, so F+I is silent on their three-generator span. Only C,E,H among the original generators see the difference between the masks. This does not report which menu was retained.

## 4 · The record changes its own test

Start with R₀ equal to the endpoint. For a **fixed** list Q, two events ending together must receive different tags if one starts at x and the other at z with some i in Q(x) absent at z, or conversely. Necessity is immediate from the negative rival. Sufficiency follows by inspection of every same-tag arrival. This is the coloring lemma in [Probe.lean](Probe.lean). When Q is recomputed from the candidate tag itself, the conflicts can change.

At one send Q₀ contains 70 start and port pairs. Endpoint 109 receives 86 by E, 216 by F, and 241 by H. The three conflict pairwise, so even a context-dependent side record needs at least three values for that fixed list. For a tag of the actor alone the conflicts are EF EG EH EI FG FH GI. The EFG triangle uses all three colors. H must join G and I must join F. The unique minimal partition is **E | FI | GH**. Of the 28 unordered pairs of original comparisons, only B,F realizes it. With bits in that order E gives 11, F and I give 10, G and H give 01. Across all nonzero generated comparisons, 768 unordered pairs realize three values. The primitive restriction matters.

|Retained actor comparisons|Used values|Events losing an original answer|Recomputed questions|Events losing a recomputed answer|
|---|---:|---:|---:|---:|
|none|1|17|70|17|
|B,F|3|0|107|2|
|B,J|4|0|119|2|
|E,F|4|0|107|0|

At **78**, E reaches 117. B,F distinguishes it from 27 by G and 233 by H. This newly certifies the earlier E contact. The I outcome 221 still agrees with 104 by F, which lacks E. The second failure is 94 by I to 205 versus 120 by F. The [native tests](Closure.obl) cover all active questions on every arrival for both B,F and E,F.

All 52 partitions of the five actors were checked. Exactly three pass the repeated test, **E | F | GH | I**, **E | F | G | HI**, and all five separate. The second already preserves all 119 positives. The first is the only passing partition realized by a pair of the eight original comparisons, uniquely **E,F**. [Compare these ports directly](ClosedFrame.obl). E gives 01, F gives 10, G and H give 11, I gives 00. Their mutual comparison is one. Thus an unordered positive [F5](../../../ArkenOS/qntm-oblsk/obelisk/spec/F5/text.md) frame and all four profiles occur without imposing positivity in the search. No ordering of the two poles is derived. The 00 actor is active. Silence to this pair does not mean absence of interaction.

The E,F record still leaves 12 active contacts unavailable through every choice at their respective starts. Each has only one viable send there. Equal availability can be vacuous. The minimum of four in this paragraph is for tags depending only on the actor. Retaining a compressed tag also does not assert the full factor-preserving F19 rewrite can be inverted from that tag.

## 5 · No reported length gives a higher-order obstruction

Choose a start x and retain a static label c(x) alongside the evolving preparation. Observe (y,c(x)) after **any positive number of viable sends**. Competitors may have different lengths. This uses a designated starting interaction and persistent memory. Updating (current,label) to (successor,label) is Markovian. There is no elapsed-length field. This is a preservation test for a designated start, without claiming simultaneous recovery for every past start or an autonomous choice of when to create the record.

At six sends every start has one endpoint regardless of choices, already on one of eight disjoint four-cycles. Each recurrent vertex has a single successor. Hence lengths 1 through 9 exhaust all 491 reachable start and endpoint pairs. Write P(x) for those endpoints. Within a basin every start can reach every member of its cycle. Different basins never meet.

**Common endpoint theorem.** Fix one label group S inside a basin. An available positive contact at x in S is preserved through every continuation exactly when it is positive throughout S. In one direction observe any shared cycle member. In the other direction every compatible start belongs to S. The proof in [Lean](Probe.lean) needs only the common endpoint. Consequently S is a valid label group precisely when

    for each x in S and each i in A(x) missing somewhere in S,
    every y in P(x) has some z in S with y in P(z) and zᵢ = 0.

This criterion determines admissible groups without choosing a list of questions in advance. It can demand a third participant to keep an answer unresolved. Splitting a valid group need not leave valid groups.

**Exact lower bound.** The basin of 241 → 109 → 254 → 98 → 241 contains 14 starts. Directly testing its 16,383 nonempty subsets leaves [229 valid groups](closure.json). The six starts **42, 56, 86, 141, 164, 216** are pairwise unable to share any valid group. Of those six, only 42 can accompany either 75 or 98. Six labels therefore put 42,75,98 together.

Here is the obstruction even allowing extra members of their group. The only starts reaching 159 are 42,56,141,164,182,216. Four already require other labels. If 182 is absent, endpoint 159 certifies F for 42, while 98 lacks F at the common cycle. If 182 is present, only 182 in that group can reach endpoint 42. That certifies H for 182, while 75 lacks H. Both possibilities fail. Each pair of the triple can coexist in some valid group. Even the graph of **all** pairwise impossibilities in this basin admits six colors. The seventh label is forced by a joint constraint that pairwise separation misses.

**Exact upper bound.** The minimum counts by basin in [the data](closure.json) are 2,4,5,3,7,2,2,3. Labels can be reused across disjoint basins. For each basin the exact cover recursion takes the first uncovered start and minimizes one plus the optimum on the remainder over all valid groups containing it and lying in the remainder. Only whole groups are tested. Independently a stronger seven-label code preserves **every** active positive, by requiring that the union of active bits in each group lie inside the intersection of its positive bits. [Seven.obl](Seven.obl) verifies the 119 corresponding force claims. The code is a finite assignment, with no uniqueness or minimum gate count claimed.

For a fixed observation, the original list, the recomputed list, and all participating contacts are different demands. The seven-value upper bound shows that once the repeated requirement is imposed, preserving all active contacts costs no additional label values in this model. Some optimal assignments still preserve fewer answers.

## 6 · Why no actor record can select a unique original policy

**The obstruction survives arbitrary changes of the actor alphabet.** Take any deterministic tag t of the actor, and observe (endpoint,t(actor)). Compute Q against all 119 arrivals with their tags. Require only the enacted send at each start to retain every member of this recomputed Q. This is weaker than requiring every viable send to pass. A successful original 29-class policy always has a distinct successful partner.

* If class 11 sends E, then t(E) differs from t(F). At 86 the I outcome 197 is unique, so E is available as a positive answer. The E outcome 109 also has 216 via F, which lacks E. Equal tags would make the chosen E fail. With differing tags, **class 20 can flip freely**. Its starts are 164 and 172. At 164 the only rival for E is 42 via F, separated by the tag. H has a unique origin. Both sends at 172 have unique origins.
* If class 11 sends I, then t(G) differs from t(I). At 69 the E outcome 126 forces earlier I even with its rival 226. The I outcome 214 has rival 184 via G, which lacks I. With differing tags, **class 22 can flip freely**. Its starts are 176 and 184. Their G outcomes have only I rivals, now separated. Both H outcomes have unique origins.

The original five choices are independent across classes. The list Q is computed from all viable sends, so flipping a choice leaves that list unchanged. These two cases exhaust class 11. [Lean](Probe.lean) verifies the implication from the local conditions, and [the enumeration](choice.py) checks the flip at every passing tag and policy. Any tag of five actors induces one of 52 partitions, whatever its target set. Exactly 20 partitions permit no original policy. The other 32 each admit at least two. The bound is attained by the single comparison with H, giving policies 21 and 23.

|Observation|Policies certifying the chosen contact when possible|Policies retaining the entire recomputed list at each chosen send|
|---|---:|---:|
|endpoint|1|0|
|endpoint plus B,F|32|16|
|endpoint plus B,J|32|16|
|endpoint plus E,F|32|32|

The added evidence can remove the reason to choose one send over another. This rules out recovering a unique enactment just by varying which actor comparisons survive under this requirement. Any unique selector must discriminate at least one of the partner policies. An observation depending on the preparation as well as the actor, a different candidate relation, or a constraint coupling decisions across classes changes the hypotheses. None is asserted to be necessary individually or sufficient. At the algebraic level the missing premise is why the result must answer the incoming question at all. At the execution level, even imposing that premise leaves a specific independent choice.

## 7 · Controls on composition and cost

The following controls fix the demand **before** adding a label. They explain why lower counts can coexist with the seven-label result. They use [F9](../../../ArkenOS/qntm-oblsk/obelisk/spec/F9/text.md) with binary product as change and XOR as other.

|Which incoming positives are demanded|Rivals|Incompatible unordered start pairs|Minimum label values|Fewest uncombined source bits|
|---|---|---:|---:|---:|
|Recompute from the bare endpoint separately at each length|same length|23|3|2|
|Original one-send list through every length|same length|46|4|3|
|Compute from the bare endpoint over all positive lengths|any length|95|4|4|
|Original one-send list through every length|any length|275|5|4|
|All active positives|any length|408|7|4|

The graph lower bounds use explicit cliques and the upper bounds use proper colorings. Length indexes the proof. For the first row the source coordinates B,F separate all conflicts. Equivalently carry the XOR of successive actor comparison pairs, then combine with the final B,F bits. This need not achieve the three-value source minimum. In the second row 48 via GI and 228 via HF both reach 205 with identical ordered B,F actor profiles. A sufficient two-bit source record is (E, H ⊕ (B ⊕ C)(B ⊕ H)). No two linear source readings work.

In the third row the original union has just 23 start and contact pairs at 12 starts. The four starts 77,150,176,234 must all differ. [Clockless.obl](Clockless.obl) computes a sufficient code with exactly two products on source bits.

    p = (C ⊕ E ⊕ F)(F ⊕ G ⊕ H ⊕ I)
    t = B ⊕ F ⊕ G ⊕ J
    code = (E, F ⊕ H ⊕ p ⊕ t(G ⊕ H ⊕ p))

No two linear readings suffice among all 32,640 unordered nonzero pairs. With one shared product, invertible output recoding leaves one linear reading and a second linear reading plus that product. Constants drop out of differences or are absorbed into linear terms. On the 95 conflicts [proofdata.py](proofdata.py) tests all 32 distinct linear difference vectors against all 30,226 distinct product difference vectors. On edges missed by the first vector no possible second linear difference fills the product's exact deficit. This minimum counts only encoding products for two output bits. It excludes storage, obtaining inputs and decoding. It does not price the seven-label solution.

**A separate invariant.** For each exact length build the simple bipartite graph between starts and attained endpoints, merging paths with equal endpoints from the same start. All these graphs are forests, verified by full leaf removal through the recurrent period. With each start supplied once, endpoint multiplicities determine the entire assignment of starts to endpoints. A leaf forces the weight on its only edge. Subtract it at the neighbor and repeat. This is a collective reconstruction, unavailable to a single observer of one output. The finest distinction common to start and endpoint without a label is the connected component, since an agreed value is constant along every edge.

|Sends|Distinct pairs|Endpoints|Components|Distinct maps among 32|Distinct endpoint sets|
|---:|---:|---:|---:|---:|---:|
|1|119|72|50|32|32|
|2|112|56|41|16|16|
|3|107|43|33|6|6|
|4|100|35|32|2|2|
|5|98|33|32|1|1|
|6 and later|97|32|32|1|1|

For this policy family even the unweighted set of attained endpoints distinguishes all distinct maps at each length. That last statement was enumerated separately. It does not follow from the forest theorem for arbitrary families.

## Verification boundaries

Run [verify.sh](verify.sh) in this study folder. It checks the pinned compiler and Obelisk Core hashes, runs the native controls, reconstructs the previous graph, executes the exact host enumerations and native force tests, checks [Probe.lean](Probe.lean) with the frozen imports, and rebuilds and exercises the viewer. [Core inputs and receipts](native/core.json) cover the three separation tests with coordinate ablations and all 32 operating records. The graph generation, minimum searches, masks supplied to the force checks, and truth tables for admissible policies are host computations. The .obl compiler checks [incoming force](Incoming.obl), [selection](Selection.obl), [selection with retained comparisons](SelectionAgain.obl), [crossing evidence](Closure.obl), and [all active positives with seven labels](Seven.obl). These tables are checkable certificates, not a claim that the language itself searched over partitions. Lean verifies the general lemmas and the conditional policy argument. The finite graph and enumeration have not been formalized in Lean.

Unless explicitly stated the counts use the first wiring. The alternative wiring independently reproduces the weak selector, the deletion counts and the three-value primitive pair under relabelling. The [interactive tables](View.html) run locally with embedded data. The test exercises the JavaScript against a simulated document for 97 starts and 29 observation settings, all basins and the six lower-bound witnesses. Layout was not browser-tested.

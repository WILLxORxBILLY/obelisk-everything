# Does reciprocal composition select the five sends at Γ?

[Explore every pairing](View.html) · [53,760 linked results](cross0.csv) · [53,760 alternate results](cross1.csv) · [Lean proofs](Probe.lean) · [Native force tests](Selection0.obl) · [Executable repaired controller](Compose.obl) · [Replay log](verify.log)

**No.** Every one of the 32 controllers composes with every one of the 1,680 reversible supplements. Even the entire future of the reversible record is identical across the alternatives from any fixed preparation. Conversely, requiring the unlabelled joint update to have an inverse rejects every controller. Neither result picks a sender.

**A specific additional obligation has a sharp consequence.** When some admitted send leaves an outcome with exactly one possible source, require the controller to preserve that capability. On the original 29 classes, exactly one policy simultaneously retains every such opportunity attainable by any of the 32 controllers. It still misses one preparation. Separating that preparation gives a unique coarsest 30-class realization. The same 30 classes and the same policy arise if the reverse observer is never told how many positive interactions elapsed. Stronger tests on known-length compositions give different results below.

This is a study of the concrete operating and reversible records at receiver D. Their identification with ontological fields in every Obelisk system is not assumed.

## What is supplied by the language

[Otherness F2](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md) gives symmetric comparison and self-silence. [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) extends comparison bilinearly. [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) makes a fixed turn reversible. [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) preserves total transformation through the crossing. [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) expressly leaves the selection of an enacted interaction open. [D4](../../../ArkenOS/qntm-oblsk/obelisk/spec/D4/text.md) and [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md) check whether the distinctions required by a query survive. [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) supply continuation and state relative to the admitted operations and view.

The frozen [Reciprocity](../../obelisk-v7/core/Obelisk/Readings/Reciprocity.lean) supplies Arrow.permanent, floor and exactRepair. Its scheduling result uses separate safety hypotheses. [Reciprocal wiring](../action-01a290db/Report.md) uses a symmetric relation with the two leads specified. Those stronger readings are tested separately here. No source I found identifies symmetric comparison with a policy for choosing among admitted sends.

## Reconstruct the actual experiment

I rebuilt the [two comparison tables](../origin-29078/Origin.lean) and used the [original guard](../witness-29078/Read.md) and [prior reduction](../gamma-necessity-01a2913b/Report.md). For fixed comparison rows M, L_i is the set of neighbors of i with strictly smaller degree. A contact mask x allows i when bit i is present and exactly one position of L_i is present. The changed mask is x XOR M_i. Positions use B C E F G H I J in increasing bit order. The fixed leaf at D is omitted.

Pruning states with no continuing successor leaves 97 masks and 119 directed interactions for each wiring. Let E denote these edges with their sender names. The whole-fibre common continuation test recovers C, the 29-class record directing one continuing send. There are 24 forced classes and five binary choices. R is the earlier 33-class record preserving all named requests with unavailable requests acting as identity. [model.py](model.py) rebuilds the graph, C and the common eight-send endpoint P, and checks the earlier data. R labels are imported from the [previous verified table](../gamma-necessity-01a2913b/ready.json).

The 32 recurrent states are eight four-cycles. On recurrence, each of two operating classes contains 16 preparations. A 16-value reversible supplement Z completing C must pair a member of one class to a member of the opposite class and commute with rotation. It must exchange cycles. Pairing inside a four-cycle would require an odd shift that is an involution, which is impossible. Thus there are 105 pairings of eight cycles and two possible odd shifts per pair, giving 105 × 16 = 1,680. Values elsewhere follow by P. Label permutations are ignored. Every partition was regenerated and deduplicated. Each has its own reversible update U.

The full experiment covers 5,214,720 preparation evaluations per wiring, in addition to checking every viable edge on every supplement. The second wiring is an isomorphic control with different port assignments. There is no metric, time variable, probability distribution, cost weight or sampled pairing.

## The obstruction is a theorem

For a policy π let gπ be its update on preparations and fπ the induced map on C. Every admissible edge x → y has

    Z(y) = U(Z(x)).

Thus for every π, ρ, x and finite n,

    Z(gπⁿ(x)) = Uⁿ(Z(x)) = Z(gρⁿ(x)).

Induction proves the same result even for history-dependent choices. Moreover, if D decodes the preparation from the pair, then

    D(fπ(C(x)), U(Z(x))) = gπ(x).

The equality persists through any number of compositions. The reversible field carries information about the present preparation while being insensitive to which outgoing branch was taken. In fact, every other reading with **one deterministic update shared by every branch** has this same insensitivity, with or without reversibility or minimality. No larger supplement of that type can fix it. This is [blind and paired](Probe.lean). The result allows a controller to consult Z. It gives no prescription for which answer to prefer when the outcomes are equivalent on Z.

|Test on the linked graph|Pairs passing out of 53,760|
|---|---:|
|Joint update is defined on every attained pair and gives the actual successor|53,760|
|Recover the prior preparation if the sender is retained|53,760|
|Recover the prior preparation after forgetting the sender|0|
|Selected evolution itself is a symmetric relation|0|
|Updating either coordinate separately always stays on an attained pair|0|
|All five ambiguous classes lift their target classes exactly|0|
|Four of the five lift exactly, the maximum|3,360|
|Preserve every one-send unique source attainable by a 29-class policy, measured against all viable edges|1,680|
|Preserve all one-send unique sources attainable before imposing the 29 classes|0|

The alternate wiring has identical counts. The F18 and F19 identities were checked on every viable edge, including the crossing on all 256 input profiles. The fixed-letter inverse is algebraic. Its use does not certify that the reverse send passes the physical guard.

**Unlabelled inversion is impossible.** Three forced interactions in wiring 0 already agree on the exact output.

    75  —F→ 254
    109 —I→ 254
    197 —E→ 254

No processing of that output can recover which input was present. At least three auxiliary values are necessary. The sharp one-step price is three for 24 policies and four for eight. For the latter, 19, 70, 200 and 225 all reach 125. Number the incoming edges separately at each target to attain the maximum-fibre bound. This is a per-send auxiliary answer, with no claim that a finite closed register can store every past. The 32 policies have 29 common predecessor-pair collisions, yet each policy has at least 35. There is no policy preserving every pair that some rival distinguishes.

**Independent writes are stronger than simultaneous composition.** Let S_c consist of the Z values attained with C=c. A simultaneous step gives U(S_c) contained in S_f(c). A separately exposed write must also admit (f(c),z) or (c,U(z)) before the other coordinate is written. Both mixed pairs exist for only 36 to 48 of 97 preparations, depending on the pairing. Neither ordering works everywhere. At the singleton class containing 150, U cannot fix the only Z value, and both possible successor classes have size two. This rules out a universal Z-first step and exact reverse lifting there.

**Exact lifting** means U(S_c)=S_f(c). Since Z separates members of each class, this is equivalent to equal class sizes. Each fixed sender injects the whole source class into the target. The count is independent of which supplement was used. Requiring exact lifting where possible forces I, H, H, I on four classes. At 150, E and G both give 1 → 2. The two maximizing policies also achieve the largest first image of 67 states. This extra requirement has no support in F2 alone.

## Which extra obligation actually resolves the choices?

For each output y, compute its possible sources **before** selecting a policy.

    B(y) = {x | there is a continuing edge x → y}.

Call an edge x → y uniquely recoverable if B(y)={x}. This is D4 on that attained output fibre, with the source as the query. In this graph the source also determines the acting row given y. The additional principle tested is

> If at least one allowed send from x makes the source recoverable from its result, retain that ability.

It uses neither weights nor a prescribed answer. It still supplies the obligation to preserve this particular capability. Applying D4 to a query and demanding that the query be preserved wherever possible are logically different.

|Class|Members|Candidates|Sources uniquely identified by first choice|By second|
|---|---|---|---|---|
|11|69, 70, 77, 78, 85, 86, 93, 94|E / I|none|70, 85, 86, 93|
|18|150|E / G|150|none|
|20|164, 172|E / H|172|164, 172|
|22|176, 184|G / H|none|176, 184|
|25|200, 204, 216, 220|F / I|none|216|

Each winning set strictly contains its rival. All five preferences hold simultaneously. This is inclusion, so no sum or weighting of successes is involved. The answer in this chart is **I E H H I**, zero-based policy 23. The five independent certificates can be taken at 70, 150, 164, 176 and 216. [Selection0.obl](Selection0.obl) computes the conjunction from the source tests and uses force on each choice. All five are free without it.

### Why the fifth choice disappears if the comparison is made too late

150 can send E to 173 or G to 248. Only 150 reaches 173. Both 150 via G and 77 via F reach 248. Yet 77's F is suppressed by the 29-class controller since other members of its class lack it. Compute possible sources after deleting nonuniform sends and this witness vanishes. Two policies survive, I E H H I and I G H H I. They agree again after three sends from 150.

    150 → 173 → 49  → 95
    150 → 248 → 100 → 95

The full interaction relation and the selected relation answer different reverse questions. Counting only edges of the tested policy also changes the answer. [filters.py](filters.py) finds twelve inclusion-maximal policies under that latter unique-source test. No step in the original forward theorem requires choosing among these notions of source.

### Why every 29-class policy is still deficient

At 216 only I gives a unique source, via 75. At 220 only G does, via 178. Both are in class 25. The other available outputs at 220 are 105, also reachable from 245, and 79, also reachable from 116. The best 29-class rule retains 31 of 32 possible unique-source opportunities. The unreachable one is 220.

Restrict each source with a unique-source option to such options, **then rerun the whole common-continuation construction**. The surviving ordered pair counts are

    9,409 → 2,401 → 927 → 769 → 759 → 755 → 755.

The final relation is an equivalence and every class has a single common action and successor class. It splits only 220 from class 25. Thus 30 classes are necessary and sufficient. The stationary policy is unique at this minimum. An independent enumeration of 768 compliant policies gives a single 30-class policy. No legal viable edge enters 220, so no further split is needed upstream. On the alternate wiring the corresponding split is 179 and the 29-class winner is policy 28. Port names matter. These results do not choose a wiring.

### Remove knowledge of the elapsed interaction count

Replace B(y) by every possible source of **any positive-length path** ending at y. On the full relation this stabilizes by length four. Exactly eleven starts can still leave a uniquely identifying result in one send. Ten can do so under the 29-class restriction, and policy 23 attains all ten. The same six witnesses 70, 150, 164, 176, 216 and 220 remain. Rerunning continuation on this weaker constraint again gives the same 30 classes and the same unique action in each. This test uses no external step count. It concerns an immediate output whose reader might not know its age. It does not promise indefinite historical retention.

## Where actual feedback enters

On class 25 the four masks have distinct Z values for every supplement. Ask whether Z equals the supplement value of the uniquely excluded mask. Inside class 25 this one answer selects the exceptional send G. Outside that class use the original winner. The comparison point is computed from the exceptional fibre for that supplement. No universal meaning is assigned to a numeric Z label.

This is a minimal feedback bit, read on demand. If the answer itself must update autonomously without consulting Z again, there is an additional restriction. The supplement has four cycles of length four. A nonconstant binary factor can only stay fixed or flip. Enumerating all 16 possible starting assignments under each update verifies the following partition.

|Possible self-updates of the separating bit|Supplements|
|---|---:|
|Fixed only|576|
|Flipping only|576|
|Either|384|
|Neither|144|

For the 144, one cycle pairs the exceptional state with another of the four relevant states at odd offset. That forbids a fixed bit. A different cycle pairs the two remaining states at odd offset. They must give the same answer, which forbids flipping. Alternate two values on the exceptional cycle and use a third fixed value elsewhere. This attains three. The obstruction is about an autonomous answer on Z, independent of the operating class. It does not increase the size of the original supplement. After including the full request record R, only 216 and 220 need separation within their R class. A toggling bit then works for every supplement.

## Compose the return obligation through all lengths

A stronger test supplies a known probe length n. Compute all possible starting preparations that can reach an observed endpoint in exactly n sends along **any** viable path. If some length-n path from x uniquely identifies x, demand that the selected length-n path does too. The policy never receives n. Every path from a given start has the same endpoint by depth six and then follows the same permutation. Checking through six therefore settles every length.

|Length|1|2|3|4|5|6|
|---|---:|---:|---:|---:|---:|---:|
|Sources with a unique-source option|32|20|12|6|4|3|

There are 77 obligations through six. Policy 23 attains all 68 available to the original 32. The 30-class repair misses six. For example, 93 → 206 → 245 loses the source to 46 and 250. The alternative 93 → 232 → 116 identifies 93 at depth two. The initial send must change.

[future.py](future.py) uses necessary first-letter constraints, reducing the 1,327,104 stationary policies to 96 candidates, then checks each composed path. Exactly 48 meet every obligation. Equality of infinite sender streams is decided by eight letters. Six suffice to reach recurrence and two more cover the alternating tail. Any deterministic operating record for a fixed policy must distinguish different streams. Conversely the stream quotient updates by dropping the first letter.

Two policies need 33 operating classes, sixteen need 34, and thirty need 35. The two smallest are also the only maximal identifications by inclusion. They are incomparable and differ only at 77, sending F or I. Neither is the earlier 33-class permission record R.

If the original all-request record must also remain recoverable, joining the operating partition with R costs 34 classes with F and 35 with I. The 34-class join is exactly R with 220 split off. Every compliant joint record refines it. This follows by checking all 48 and independently by the conflicting requirements at 216 and 220, which share R. The split is stable under all named requests because 220 has no incoming edge. One other policy also has joint size 34 but uses 34 operating classes. Thus **only the F policy simultaneously attains both minima**. This last conclusion uses both requirements. Minimum joint size alone does not select it.

[Compose.obl](Compose.obl) implements the simultaneous minimum on wiring 0. It computes R and a single comparison on the original supplement from contacts, then uses those values for selection and writes the next contacts. The Boolean expressions were synthesized offline and checked on all 97 viable masks. No external time or prior contact input is present. This is a finite implementation of the tested requirements.

## Reproduction and scope

Run `bash verify.sh` in this directory with the adjacent studies, Python 3.12, Node, and cached Lean 4.36 available. No Lake build is used. [Probe.lean](Probe.lean) proves the general blindness and composition claims and uses the frozen Arrow results on permanence and repair cost. [audit.py](audit.py) runs the complete Cartesian products. [core.py](core.py) passes each actual Z table and the tuple of all 32 policy outcomes through native Core finite recovery and separately checks joint decoding. It also checks the 32 sender stream partitions, inverse failures, named recoveries and repaired stream sizes. The receipt lists record the SHA-256 from each batch, whose results and hash were checked by a second invocation. [native_check.py](native_check.py) executes the original compiler, uses force and covers, and verifies F18 and F19 on the entire finite domain. The finite enumerations are executable checks. The Lean results are not a kernel formalization of those enumerations. [test.cjs](test.cjs) tests the viewer with a simulated DOM and canvas.

The two graph completions, consistent port identities, original guard, indefinite viability and deterministic stationary controllers are the inherited regime. The positive conclusions concerning selection state their additional preservation requirements explicitly. Neither D4 nor comparison symmetry asserts that physical interactions must prefer recoverable origins. What is missing is a law making that reverse question operative, including which histories may rival an answer and whether the controller is required to keep every available return.

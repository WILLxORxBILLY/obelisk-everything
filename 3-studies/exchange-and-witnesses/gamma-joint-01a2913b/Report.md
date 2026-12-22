# Γ · What follows when both factors must cross again?

[Interactive guard and wiring tests](View.html) · [Lean lemmas](Probe.lean) · [Direct braid computation](Orbit.obl) · [Replay log](verify.log) · [All extensions](joint0.json)

**For the original receiver D, the answer is no. Repeating the actual ordered F19 crossing admits zero of the 119 viable first moves through the next crossing. Allowing another admitted sender at D instead leaves all 32 controllers.**

There is a stronger positive result. On **any finite simple undirected comparison graph with the same guard**, a receiver has **at most one** partner for which the ordered F19 crossing can repeat indefinitely. Three guard checks are necessary in general and sufficient. The old example fails existence. A different result emerges if each possible interaction is evaluated by the least wiring extension that makes repetition possible in both starting directions. The 97 viable preparations then each have a unique least candidate, and those choices agree exactly with original controller **31**. This last result is a conditional selection theorem. Requiring the least such extension and allowing it to depend on the current preparation are additional choices.

## 1 · What is specified

[F2](../../../ArkenOS/qntm-oblsk/obelisk/spec/F2/text.md) supplies symmetry and self-silence, [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) fusion by disagreement and [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) bilinear comparison. For a positive pair, [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) changes x into x+a. [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) preserves the product of transformations through the ordered replacement σ(a,x) = (x+a,a). F19 explicitly requires admission for execution. [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) leaves admission A1 and enactment A2 open. [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md) places the operations and costs in a formulation. [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) define a continuation query relative to the observation.

I use the actual [selector definition](../participation-trace/selector/Probe.lean#L168), [contact wiring](../witness-29078/Read.md), [degree reduction](../origin-29078/Read.md), [controller reconstruction](../gamma-reciprocal-01a2913b/model.py), and [previous partner theorem](../gamma-witness-01a2913b/Report.md). This guard is a supplied realization of admission. The [frozen field predicates](../../obelisk-v7/core/Obelisk/Primitives.lean) by themselves do not identify their boundary with this graph or imply this degree test. No metric, probability, global clock or tie-breaking port order enters the calculations.

The guard admits a → x precisely if they are adjacent, x has a neighbor of degree one, and exactly one common neighbor has degree strictly less than the degree of a. The send toggles the links from x to the other neighbors of a. To repeat σ, the updated x becomes actor and a becomes receiver. One can instead swap slot names and keep the actor in the first slot. Both descriptions give identical guard values under relabelling.

## 2 · Exhaust the joint crossing without a clock

For a positive pair,

    (a,x) → (a+x,a) → (x,a+x) → (a,x).

Each displayed pair compares positively by self-silence. Every external port w has two comparison bits (u,v) against the ordered pair. They update by (u,v) → (u XOR v,u). The nonzero profiles cycle 10 → 11 → 01 → 10. Profile 00 stays fixed. All external-external comparisons stay fixed. The whole comparison graph therefore returns after three crossings in slot coordinates. With physical port names one also exchanges the positions at step three. The guard is invariant under that exchange. The orbit supplies its own period.

A bare positive pair passes the algebra forever. This fact alone treats all positive alternatives alike. The following theorem uses the actual execution guard as well.

### The three checks

Partition the outside ports by comparison with (a,x).

|Group|Touches|When it supplies the receiver leaf|When it supplies the shared neighbor|
|---|---|---:|---:|
|U, profile 10|a alone|third|second|
|V, profile 01|x alone|first|third|
|W, profile 11|both|second|first|

Write u,v,w for the group sizes and d(z) for the degree of z **among the outside ports**, excluding both endpoints. The exact necessary and sufficient conditions for unbounded forward repetition are

1. Each of U,V,W contains exactly one port with d = 0.
2. Every other member has d at least the following bound for its group.

|Group|U|V|W|
|---|---:|---:|---:|
|Forward lower bound|u+v−1|v+w−1|w+u−1|
|Both starting directions|u+max(v,w)−1|v+max(w,u)−1|w+max(u,v)−1|

**Proof.** Each receiver leaf must touch that receiver alone in that phase and have outside degree zero. Thus all three groups are nonempty. At the phase when a group is shared, its zero-degree member has total degree two. The actor has degree at least three. Exactly one smaller common neighbor is required, hence each group has exactly one such member. Every other shared member has total degree d+2 and must reach the actor degree. Actor degrees at the first, second and third tests are 1+u+w, 1+u+v and 1+v+w. Rearranging gives the first row. Conversely these conditions supply the exact leaf and single lower common neighbor at every phase. Reversing the initial order exchanges U,V. Taking the stronger bound in each group gives the second row. This last row imposes the additional requirement that either factor can start. Repeating the forward orbit alone does not imply it.

### Uniqueness at a fixed receiver

A repeating a → x has a degree-two neighbor m of x whose other neighbor is a. It is the sole outside-degree-zero member of W. Both a and x have degree at least three.

Suppose b → x could also repeat, with b distinct from a. Its corresponding degree-two neighbor n must differ from m. Now x has at least four neighbors a,b,m,n. Since n touches only x and b, it belongs to V for the pair (a,x), with outside degree one. But the third check requires that positive outside degree to reach v+w−1 = deg(x)−2 ≥ 2. Contradiction.

In fact x has a unique degree-two neighbor in a repeating pair. No other member of W can have degree two, and a degree-two member of V would require deg(x) ≤ 3. At degree three the receiver already has exactly the actor, the shared marker and its leaf. **Read the degree-two neighbor of x and take its other endpoint.** This is an attaining local decoder on the domain of existence. With both starting directions required the successful undirected pairs therefore form a matching. Multiple disjoint pairs can still exist. The result does not designate a global receiver or orient an undirected pair.

**Sharpness.** Five ports suffice. Take the pair, one leaf at each endpoint and one port touching both, with no other edges. Both orientations repeat. Fewer than five ports cannot supply the three groups. Two consecutive tests alone do not give uniqueness. On vertices 0 through 7 take edges 01,02,03,04,05,14,25,16,27. Both 1 → 0 and 2 → 0 pass twice and fail the third check. [Independent graph checks](check.py) compare the degree criterion against literal crossings on every labelled simple graph of sizes two through six and test the eight-vertex witness.

## 3 · What happens on the actual wiring

The fixed A is D's only leaf. All other potential actors have at least three neighbors even after deleting D and A. No actor can have the required shared degree-two marker. More directly, a first crossing cannot give its actor a leaf. D keeps A and remains the only possible receiver. Waiting through other allowed sends to D cannot change that invariant.

For the first wiring, the static comparison rows in increasing bit order B,C,E,F,G,H,I,J are 76,84,59,181,110,156,147,104. Exhausting the 256 contact masks gives 182 with at least one send and 256 permitted sends. Pruning to indefinite ordinary continuation leaves 97 masks and 119 viable sends. The three literal guard values are **100 on every one of the 256 sends**, including all 119. Checks after a failed step evaluate algebraic candidates only. The native [Orbit.obl](Orbit.obl) independently evaluates the F19 braid on all 119 original pairs in the eight-comparison representation. The heads have profiles Mₐ, x XOR Mₐ, x, Mₐ. The guard is computed separately on the full ten-port graph, including the leaf.

|Meaning of continued admission|Result on the 119 events|
|---|---|
|Positive joint comparison and F19 transformation identity|All pass|
|Next legal send to D, actor retained with each event|All 32 policies pass|
|Repeat σ on these same two factors|No second legally executable crossing|
|Same sender immediately sends to D again|Zero. The lower-neighbor sets have size one or three and taking the complement of one selected lower neighbor never leaves exactly one|
|Next sender must compare positively with the last, indefinitely|119 → 63 → 41 → 26 → 11 → 2 → 1 → 0 under viability pruning|
|Next sender must leave the last contact positive, indefinitely|119 → 56 → 44. No policy covers all 97 starts|

The last two tests add distinct restrictions on the handoff. For the second, self-silence gives positive contact immediately after a sends. The next send b preserves it exactly when Mₐᵦ = 0. The two recurrent senders H and I are mutually silent. Requiring positive participation between every pair of consecutive senders would eliminate the recurrent behavior.

The previous partner theorem concerns an actor-only tag and evidence after a chosen send. Its 52 partitions were rechecked. It cannot be applied directly to the joint crossing. A new obstruction applies to the original policies even if ordered actors can be retained. Classes 11 and 25 offer E,I and F,I respectively. In each class the two offered actors are silent to each other. Whichever sends first, the other is the only viable next sender. Both orders are admitted and have the same two-step endpoint and total turn product. Every continuation from that common preparation remains available. A view that keeps only this completed product and preparation cannot orient either diamond. An ordered record can distinguish them, which by itself supplies no preference. The previous 1,680 reversible supplements were rechecked on every viable edge.

### How much of the ordering is actually available?

In [trace.py](trace.py) each of the 97 starts follows a policy. Record the set of distinct patterns across starts, discarding the start names and multiplicities. The table counts distinct such sets across the 32 policies. A span k retains comparisons between actors separated by at most k positions in their ordered trace. This observes retained actors jointly. It does not add any permission to execute a rewrite.

|Sends|Unordered actors with multiplicity|Total transformation|Span 1|Span 2|Span 3|All comparisons|
|---:|---:|---:|---:|---:|---:|---:|
|2|1|1|1|1|1|1|
|3|1|12|2|3|3|3|
|4|1|12|3|8|8|8|
|5|1|8|4|16|16|16|
|6|1|8|4|16|32|32|

Comparisons at separation three over six sends distinguish all 32 policies without reading absolute port names. Yet an arbitrary whitelist requiring every six-actor comparison pattern to be admitted can isolate only policies 8 and 25. Their sets are the two inclusion minima. Every other policy contains one of those sets. In particular an allowed-pattern rule of this type cannot select policy 31. The six-send test is a sufficient mathematical probe, with no elapsed time in the primitive graph update.

## 4 · Exact minimum extensions

This calculation asks a new question for each candidate edge. Keep all ten ports and their induced graph unchanged, allow new ports and links, and ask what the smallest additions would be to pass the crossing test. This is a hypothetical extension evaluated separately at a preparation. It can change degrees and the identity of the lower common witness. No rule allowing the graph to acquire these ports has been assumed in the original execution.

The receiver already has its dedicated leaf A in V. The candidate sender needs a new leaf in U and a new marker touching exactly the two endpoints in W. Every old outside port except A already has positive outside degree. Thus two new ports and three links are compulsory. No helper used for either of these two roles can also raise another outside degree. Let the three sizes include those mandatory additions. For each remaining original outside port z define

    h(z) = max(0, bound for its group − original outside degree).

Set h to zero on silent ports and pad the eight-position list by zero at the sender. Use the appropriate row of the theorem. Every extra endpoint contact can only increase a bound. Each additional helper can supply at most one edge to a given original port. Every deficit is therefore a lower bound. The exact minima are

    added ports = 2 + max h
    added links = 3 + sum h.

Both are attained together. Add max h ports silent to the two endpoints. Attach each original z to h(z) distinct helpers. Sharing helpers across different z is allowed. Their external degrees do not enter the crossing guard because their pair profile is 00. This construction supplies a certificate for every case. Helper indices are arbitrary.

|Repair test|Five extra ports|Six|Seven|
|---|---:|---:|---:|
|Forward only|56|58|5|
|Both starting directions|37|75|7|

### The unique pointwise choice under two-way repair

Sort the eight deficits at each event in descending order. Compare two lists component by component. This is a partial order on anonymous demand counts. Different entries may be attached to different physical ports. It makes no claim of literal inclusion of named wiring. No weights, averages over starts, lexicographic priority or cost exchange rates are required.

On the 97 viable preparations, 79 have only one viable send and 18 have more than one. At **all 18** there is one candidate weakly smaller at every rank and strictly smaller at some rank than every rival. Selecting these candidates before consulting any class numbers gives the following uniform choices.

|Class|Options|Selected|
|---|---|---|
|11|E or I|I|
|18|E or G|G|
|20|E or H|H|
|22|G or H|H|
|25|F or I|I|

This is policy 31. It also uniquely minimizes the number of links separately at every preparation. The second wiring yields the relabelled policy 30. The inputs to [Demand0.obl](Demand0.obl) are the calculated rank thresholds. Native change and other operations compare every ordered rival pair. [Policies0.obl](Policies0.obl) checks the restrictions and the force of each branch across all 32 original policies.

**The critical distinction at 150** is a single extra attachment.

|Candidate|Sorted deficits|Added ports|Added links|Original endpoint|
|---|---|---:|---:|---:|
|E|4 4 3 2 2 2 0 0|6|20|173|
|G|4 3 3 2 2 2 0 0|6|19|248|

E uniquely certifies the source of 173. The G outcome 248 also has the explanation 77 by F, which lacks G. The earlier rule preferring certification of the enacted contact from the unlabelled result therefore selected E. These are genuinely different demands at the same preparation. If the earlier rule and the new least two-way extension rule are both required as hard conditions, no policy qualifies.

### Remove the additional premises

|Test|Passing original policies|
|---|---|
|Minimize added ports at every viable start, forward or two-way|23 and 31|
|Minimize added links at every viable start, forward only|None|
|Least anonymous deficit list at every viable start, forward only|None|
|Least anonymous deficit list at every viable start, two-way|31|
|Require only that some two-way repair exists separately at each event|All 32|

Viability also matters. Before pruning, the 97 preparations have 141 locally permitted sends. On these raw menus the least-list result differs at 13,44,110,126,206,213,221,222. Among all 182 masks admitting some send, 171 have one least list, eight have two tied minima and three have no least list. The universal unique outcome is specific to the continuing relation here.

## 5 · The missing physical distinction is reuse

A fixed added graph, independent of the preparation, cannot make D repeat with more than one original sender in this family. The degree-two marker at D would have to be fixed. No old candidate can become that marker by adding edges. Two distinct added markers violate the uniqueness argument. The pointwise constructions therefore cannot be read as one permanent enlargement passed through the whole trace.

For a collection of preparations using the same sender, a single shared extension is obtained by taking the maximum h(z) **for each named original port** over that collection. The same lower bound applies to every shared extension, and the silent helper construction attains it. This gives three exact regimes.

* **One template per sender.** Even the classes whose sender is already forced attain all the per-port maxima. All 32 policies have the same five template demands. Summing separate template sizes gives 34 ports and 144 links for every policy. These are counts for five alternative templates, not a simultaneous wiring.
* **One template per operating class.** Minimizing added links separately for each class again selects 31. The two choices in class 11 have sorted demands 44322200 and 44421100. They are incomparable by ranked demand. Thus the stronger cost-independent conclusion requires the preparation-specific scope.
* **Exact minimum template for each preparation.** Output the actor and the vector h in original port order. The same 29-class state can require different outputs. At 19 and 23 class 2 sends G, but the sorted deficits are 43332200 and 43322200. A current decoder must separate at least 50 attained template outputs for policy 31. If it must reproduce those outputs through all future original sends without rereading the graph, repeated refinement on the next output gives 50 → 79 → 90 → 92, then stability. The 92-class quotient itself is an attaining Markov realization. Obelisk Core independently returns 92 for every original policy on both wirings. The template is an output of the original controlled process. Updating a physically enlarged graph by continuing the same pair instead gives the three-step orbit described earlier.

This locates the remaining premise. The crossing equations do not require a fresh minimum extension to be available at a decision, require the least one to be enacted, or supply the operation that replaces one extension by the next. The supplied continuation alone does not decide how much of the joint support is persistent and how much can depend on the current contacts. The different outcomes above show why that choice affects selection.

## Verification

Run [verify.sh](verify.sh) here. The script checks pinned hashes, runs the native controls, executes the graph calculations and original counterexamples, replays the native receipts, checks the Lean file with the existing cache and rebuilds the viewer. [Native receipt](native/receipt.json) · [Continuation receipts](native/reuse0.json) · [Second wiring](joint1.json) · [Memory computation](memory.py).

The Lean file proves the binary orbit, the fixed profile, uniqueness and D4 recovery from the displayed degree consequences, a partial-order uniqueness lemma and a deficit lower bound. The derivation of the degree consequences from the guard and the extension theorem are written proofs. The finite searches use exact host code. The braid computation uses the native language. The force programs consume host-calculated graph or demand data. All 714 viewer settings were exercised in a simulated document, without visual browser inspection. No frozen checkout was modified.

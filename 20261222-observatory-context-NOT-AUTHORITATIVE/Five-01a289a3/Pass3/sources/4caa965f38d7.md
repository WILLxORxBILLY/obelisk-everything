# Does a lost distinction have to go somewhere?

[Interactive laboratory](index.html) · [High-resolution diagram](poster.png) · [Lean source](Probe.lean) · [Kernel log](proof.log) · [Native calculations](run.log)

**Otherness alone does not imply reversibility.** An interaction can erase a real distinction between participants without creating a single new positive relation, without separating any previously identical comparison rows, and without leaving any information about which of two different worlds preceded it.

There is a positive theorem nearby. **In a connected world that retains some otherness, deleting links without adding any must make two previously equal answers at some participant different.** That new contrast need not carry even one bit about which of the old worlds occurred. It can be present in the identical endpoint of both.

![Two histories in which different links disappear](preview.png)

## 1. What is being assumed?

Take a set V and a relation D that is symmetric and false on the diagonal. A link is a positive comparison. There is no assumed order, metric, naming scheme in the law, probability, privileged site, measure of time or information conservation principle. Ordinary logic, equality and the ability to refer to the same participant twice are used. This follows the weak relational formulation in the [otherness study](../../otherness/OTHERNESS.md).

Bare otherness gives no update. To refute a universal implication it suffices to exhibit one admissible update. The countermodel supplies a fixed carrier, takes its entire mutable state to be D, and applies the rule below to all links using the same input. Labelling the vertices lets us ask even the strongest named questions. Every relabeling commutes with the rule. The two inputs differ in shape even if names are forgotten. An actual machine might have more state than this model. Nothing in bare otherness requires it to have more.

A different reading fixes D as literal inequality of immutable objects. Then D cannot change while those objects and their identities are held fixed. That is a restriction on the allowed dynamics. For an equality-induced model with mutable values and surviving otherness see the seven-charge construction in [F62](../../encounter-bridge/erasure/README.md).

## 2. What erasure necessarily creates

Write E for the comparison table after one interaction. First allow any legal E on the same V. Say no participant acquires a new contrast when

    for every i,j,k,   D(i,j) = D(i,k)  implies  E(i,j) = E(i,k).

Comparing with the diagonal shows that every old zero must stay zero. If any answer at i is positive afterward, all its old positive answers must remain positive. Hence each row either stays exactly as it was or falls entirely silent. Symmetry propagates this decision along every old link. **Each connected component is preserved intact or erased in full.** This is an equivalence. Either choice separately on every component gives no new local contrasts.

In particular if D is connected, E has a positive pair and E differs from D, some local contrast is new. In the deletion-only case we obtain three distinct participants i,j,k with

    D(i,j) = D(i,k) = 1,       E(i,j) = 0,       E(i,k) = 1.

This statement needs neither finiteness nor a particular transition law. One can prove it by following incident links from a deleted link to a surviving one. Lean instead uses closure of the set of participants with a surviving link. See [quietRows through newContrast](Probe.lean#L124).

Three boundaries matter.

* **Any two links anywhere.** Whenever one old positive link is lost and another survives, their answers now differ. This observation needs no connectedness. It need not correspond to a comparison any one participant can perform.
* **Local comparisons.** With disconnected components, a path can survive unchanged while another component falls entirely silent. [disconnected](Probe.lean#L378) supplies two different changing inputs with that same outcome and no new local contrast.
* **Extinction.** If nothing must remain positive, the complete graph can become empty, with every answer identical. [allGone](Probe.lean#L403) checks it. No local or global contrast between positive and negative answers remains. Excluding extinction requires a survival condition.

These are statements about answer patterns. A new contrast between answers does not by itself imply a physical register capable of reading, comparing or keeping them.

## 3. A law that erases exactly one distinction in each of two worlds

An active pair i,j survives exactly when some third participant k distinguishes its endpoints.

    E(i,j) = D(i,j) AND (there exists k distinct from i and j
                           with D(i,k) XOR D(j,k) = 1).

Equivalently remove every link whose endpoints have identical closed neighborhoods. A closed neighborhood consists of the participant and its positive neighbors. This equivalence is [stepCriterion](Probe.lean#L39). The rule uses only comparisons already in the input. On the two example inputs precisely one link qualifies for deletion, so no selector chooses among simultaneous erasures. Evaluating eligibility can inspect third participants. A strictly isolated two-body gate is a different model.

Let A and B each connect to C, D and E. These are the six common links.

| Input | Only extra link | Degrees before | Universal participants | Output |
|---|---|---|---|---|
| World I | AB | 4,4,2,2,2 | Two | Six common links |
| World II | CD | 3,3,3,3,2 | None | Six common links |

In World I, A and B initially distinguish each other. For example, A's answer about A is zero while B's answer about A is one. No third participant can tell them apart. After erasure their entire comparison rows agree. In World II exactly the same thing happens to C and D. The graph remains connected and all ten answers, including negative answers, agree between outputs.

The initial disagreement about the existence of a universal participant is intrinsic. No permutation changes the answer. Afterward every function of the complete endpoint has the same value for both pasts. This includes arbitrary adaptive or recursive continuations with the same initial auxiliary state and the same laws. Under common randomized continuation kernels the resulting laws coincide as well. Supplying a correlated choice or external history would change the experiment.

The rule has several general properties checked in [Probe.lean](Probe.lean).

* Every output remains a simple graph. Every output link was already present.
* If two input rows were identical, their output rows are identical. A deleted link forces equality of its endpoints' output rows. The sites remain present.
* Every permutation preserving the input also preserves the output. Thus no formerly equivalent rooted participants or tuples split into distinct symmetry orbits. Closed neighborhoods can become different, since they explicitly include the root. Other predicates such as being triangle-free can change truth.
* A third participant that distinguishes the ends of a surviving link still distinguishes them after the step. Reapplying the rule therefore changes nothing. Every genuinely changing input has **no predecessor under this same rule**.

Now compare A's answers about B and C. World I goes from (1,1) to (0,1). World II goes from (0,1) to (0,1). The same final contrast arose in one case and already existed in the other. Knowing whether it was newly acquired would require information about the input.

## 4. Exact recovery costs

Every collision and minimum here applies [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean:7). An observation recovers a target exactly when the target is constant across equal observations. A supplement must separate precisely the conflicting pairs, and may also separate others.

With exactly one deletion ending in this named graph, the lost edge could be AB, CD, CE or DE. The four inputs have one final graph.

| Target | Unrestricted fixed-width supplement | Individual link tests before erasure |
|---|---|---|
| Current graph and every repeat | 0 bits | 0 |
| Predecessor shape | 1 bit | 1 |
| Exact missing edge | 2 bits | 3 |
| Shape across all nine predecessors, allowing any number of deletions | 3 bits | 4 |
| Named graph across all nine predecessors | 4 bits | 4 |

In the four-input case the AB test alone identifies the shape. Two freely encoded bits can index four cases. Two direct edge questions always leave two unasked alternatives giving the same all-negative response. Three suffice by exclusion. This applies to worst-case adaptive tests too, since an all-negative path remains possible until three distinct candidates are excluded. Direct questions are about the input. After the merger, no number of endpoint-only tests can recover this information.

[Lean](Probe.lean#L265) proves the shape collision, exact bit bounds, direct panel condition and minimum. The six pair conflicts are irredundant. [futurePanels](Probe.lean#L338) applies the guarded ObeliskSearch.memory_iff to arbitrary subsequent additions of direct tests. The [written fibre argument](Fibre.md) counts every predecessor of a complete bipartite graph. For sides a,b ≥ 2 the number with fixed names is B(a)B(b)−1, where B counts set partitions. The five-site example has 9 named predecessors and 5 anonymous shapes.

## 5. What can force reversibility?

A sharp additional premise can be phrased without an inverse operation. Let f act on a nonempty **finite** set of complete states. Suppose every state has some possible predecessor under f, even if initially identified only up to a relabeling commuting with f. The relabeling carries that predecessor to a predecessor of the exact state. Thus f is onto. On a finite set it is one-to-one, so [noOrigin and shapePredecessors](Probe.lean#L168) give exact predecessor recovery via the fibre theorem.

Conversely every finite merger leaves some possible state with no predecessor. This is a statement about the whole space of possibilities. It does not say that state was actually first. In the present idempotent example every changing input has that property, even without finiteness. A law with unlimited past along one orbit does not guarantee a predecessor for every possible state. On the natural numbers the map n ↦ floor(n/2) is onto and merges distinct inputs, so finiteness matters. For a single finite permutation, repetitions can execute the inverse if arbitrary repetition is permitted.

In a larger implementation that can reverse its entire update, distinct faithful initializations must go to distinct complete outputs even when the displayed graphs agree. [liftSeparation and inhabitedLift](Probe.lean#L430) prove this and exhibit a reversible phase toggle that keeps the origin and displays the erased graph for the first update. Its second step restores the original display. Simulating the permanently settled display through longer horizons is a separate cost from [H34](../four-sessions/REVERSIBLE.md).

**The distinction forced by erasure can be a changed relation between surviving answers. It need not be a record of the erased cause.** For physical reversibility one still needs an independent reason that the dynamics preserve predecessor information or that every complete state has a predecessor in a finite domain.

## 6. How the five threads changed this attack

The [200-turn ledger](turns.tsv) covers the original segments from their beginnings to the [recorded review cutoffs](snapshots.json). Five readers covered the sessions, followed by three independent reviewers of [reversibility](Boundary.md), [inverse fibres](Fibre.md) and [countermodels](Audit.md). All eight used Sol 6.2 medium. The 191 completed turns, four interruptions and five then-active turns are indexed separately. Prior study claims are attributed to their original records.

* [JOINT RECORD, F62–63](F.md) already deleted links and cleared internal correction instructions. The new test requires one lost link in each changing input, merger of its endpoints' rows, and an exact account of second comparisons.
* [HERE, H32–34](H.md) distinguishes a compelled response profile from an implementation. A same-rule merger removes the loophole of comparing different reversible words.
* [OTHERNESS, O24–26 and O51](O.md) separates a uniquely selected product from retention of its factors, and highlights the gap between coded labels and fixed questions.
* [CLOCK, C18 and C30–33](C.md) gives a fixed-write merger and a conditional cancellation theorem with endpoint composition. Synchronized implementations remain a control.
* [ONE BIT, B14–16](B.md) requires present distinctions for future effects that actually separate the histories. Here the merger leaves no such effect in the complete graph model.

## Verification

[Check script](check.sh) · [Probe](Probe.lean) · [Proof log](proof.log) · [Native procedure](engine.py) · [Full update receipt](native/update-receipt.json) · [Repair receipt](native/repairs-receipt.json) · [Browser tests](browser.log)

The native Boolean circuit uses the third-participant criterion. Python separately computes the closed neighborhoods. All 1,024 tables on five named sites agree. The independent smaller-size enumeration finds no common connected one-link-loss output with two nonisomorphic predecessors for this rule on fewer than five sites. This last size bound and the general partition count are outside the Lean proof. The frozen binary checked the SHA-256 receipts. The local compiler independently agreed on nine recovery tasks. The [prior controls](prior.log) and [ten pinned replays](pins.log) include the earlier masks, erasure and actuator models. The registered reversible transport control addresses a different claim about a product law. No transport, cone, phase or quantum assumptions enter this graph result.

Use bash check.sh from this folder with the shared Lean 4.36.0 cache. The computation and browser checks are python3 -B engine.py and python3 -B browser.py on this workstation. The lab is self-contained in index.html. Its three-dimensional view is a projection of exact differences of binary graph vectors. No space or dynamics is inferred from the drawing.

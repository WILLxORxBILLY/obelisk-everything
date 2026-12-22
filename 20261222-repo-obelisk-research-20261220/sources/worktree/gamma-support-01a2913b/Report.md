# The first connected eleven-port system with two repeatable pairs

[Explore the actual legal moves](Index.html) · [Whole-session concordance](Concordance.md) · [32 words](Dictionary.md) · [20 complexity entries](Complexity.md) · [Verification](Checks.md)

**An admitted turn can generate the missing comparison needed for another pair to keep crossing. Once the first pair becomes repeatable in the system below, all legal continuations preserve at least one repeatable pair. When both pairs are repeatable every admitted move releases exactly one. The full current structure can force this result while leaving the identity of the surviving pair free.**

This is a theorem of the [receiver admission rule](../participation-trace/selector/Probe.lean#L168) combined with F18–F19. The author register [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md) and [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md) leave admission A1 and selection A2 to the formulation. The [field predicates](../../obelisk-v7/core/Obelisk/Primitives.lean) distinguish Γ, Γ₀, interior, exterior and two-setpoint admissibility. They give no identification of an arbitrary finite graph with physical field sites. Here Γ refers to the studied port realization. The shared port is one item in the supplied comparison relation. Identifying it with the interior field itself would need another map and a preservation proof.

## 1 · Fix the formulation

Use [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md). In each experiment X is a stated finite family of symmetric, self-silent, nonzero binary comparisons. S supplies named comparison bits and, where used, one. T asks whether a designated pair can repeat the ordered crossing indefinitely starting either way, and what every admitted move does to this ability. The observation rights are stated separately for the memory results. A permits D2 disagreement and D5/F9 product, plus the following admission and update law. C counts distinct shared products under F11. We separately count raw questions, labels, contacts and ports. No metric, global clock, random variable, hidden priority or optimization objective is used.

Let D(i,j) be a positive comparison when i and j touch. Degree counts positive comparisons. An actor s may act on t exactly when D(s,t)=1, t has a degree-one neighbor, and exactly one common neighbor has degree strictly smaller than s. Eligibility is recomputed on the present graph. A comparison sum is XOR in F7. Degree sums are ordinary integer counts. [Agreement.obl](Agreement.obl) constructs threshold bits by updating the predicate for at least k successes from its old value and the predicate for at least k−1. With new bit x the update is `other(oldK,change(x,other(oldK,oldPrevious)))`. Exactly one means the thresholds for one and two disagree.

By F8 bilinearity the physical recipient update is `other(D(t,j),change(D(s,t),D(s,j)))` for each unchanged j. Apply it symmetrically, keeping the diagonal zero. This is the graph overload of `turn`. F19 places the updated target first and the actor second. Repeating F19 therefore alternates the named recipient. At positive comparison a third crossing restores ordered profiles in slot coordinates and exchanges the two physical rows under relabelling. Six restore even the original physical representatives. An algebraic turn on a failed guard is only a counterfactual. Trace length is a proof index.

## 2 · Why eleven ports and one common contact are forced

A repeatable pair has three outside groups U,V,W with profiles 10,01,11. Denote group sizes by u,v,w and count each outside port's other contacts, excluding the endpoints, as d. The three profiles rotate under (x,y) ↦ (x XOR y,x). Each group must supply a receiver leaf once and a shared lower neighbor once. Therefore each contains exactly one port with d=0. When shared it has degree two and is the unique lower neighbor. Every other member of U must have d ≥ u+max(v,w)−1. Rotate this inequality for V and W. It is necessary and sufficient by comparing each shared degree d+2 against the actor degree in both orders. [Full three-check proof](../gamma-joint-01a2913b/Report.md#2--exhaust-the-joint-crossing-without-a-clock).

Two different repeatable pairs cannot share an endpoint by the earlier uniqueness argument. Their six degree-one or degree-two markers are distinct and cannot be endpoints, whose degrees are at least three. Hence ten ports are necessary for two pairs.

At ten only the four cross comparisons between the two pairs are free. In each sector, every non-marker has external degree three from its own partner and two markers. There are only two possible extra members in total, so every required bound is at most three. All 16 matrices qualify. A turn within one pair keeps its three markers, permuting the roles, and changes only the free cross comparisons outside those markers. It can never release the other pair. [Ten.obl](Ten.obl)

At eleven let h be the one remaining port. If it touches one pair, it must touch the other or it would duplicate a zero-degree marker. Its external degree for the first pair is at most two, and the bound for its group is at least 2+1−1=2. Equality forces both contacts to the other pair, its own group of size exactly two and the other groups of size one. Apply the argument from the second pair as well. Thus h touches all four endpoints and the two pairs have **no direct cross contact**. If h touches neither, it is isolated.

Consequently the connected eleven-port configuration with two repeatable pairs is **unique up to renaming**. Normalizing the six marker names leaves 256 matrices. Exactly 17 support both pairs. Sixteen have an isolated port and one is connected. [Classify.obl](Classify.obl) uses the ordinary guard circuit and the transported second-pair column from [Left.obl](Left.obl). [verify_pair.py](verify_pair.py) constructs the side exchange. [Probe.lean](Probe.lean) checks the arithmetic equality case. The graph classification is a written proof with exhaustive checks.

After any turn of a repeatable pair, that pair remains repeatable because the six phase tests are permuted. A second pair becoming repeatable or losing repeatability under such a turn therefore requires a configuration with both. This proves minimality at eleven **for one repeatable pair switching another**. It also derives the common port from the requirements of this minimal case. No interface was postulated in the classification.

## 3 · The executable reduction

Name the endpoints L=(0,1), R=(5,6). Give L three markers 2,3,4 and R three markers 7,8,9 with respective profiles 10,01,11. Each pair is positive. Let the remaining port 10 have one of the three nonzero profiles on each pair. The markers can permute independently. This gives 9 × 6 × 6 = 324 labelled preparations. Every legal move stays in the family. A marker has no leaf neighbor and cannot supply a lower common neighbor as actor. Port 10 has no leaf neighbor. When it contacts both endpoints its degree is at most four and the other endpoint has degree four, disqualifying it as actor. When it contacts only one there is no common neighbor with that endpoint. This leaves only the two orientations of each pair.

Write x,y for the left comparisons to 10 and z,w for the right. A nonzero profile is double precisely when its bits agree. Define u,v as left and right repeatability respectively.

```
read u = other(unit,other(z,w))
read v = other(unit,other(x,y))
read both = change(u,v)
read permitL = other(unit,other(v,both))
read permitR = other(unit,other(u,both))
read someReady = other(other(u,v),both)
```

**Each pair's repeatability is the other pair's double contact.** For L the extra port belongs to a group of size two. Its exterior degree equals the number of its R contacts, which must reach two. For immediate L admission the extra port can only spoil the shared-neighbor test if L is double and R single. Then it has degree three against actor degree four. When both are double it ties at four. All other cases have only the required lower marker. This derives both permission bits.

|Contacts with 10|Repeatable|Ordinary permission|All possible effects of one legal move|
|---|---|---|---|
|Single, single|Neither|Both pairs|Remain without repeatability or create one repeatable pair|
|Double, single|R|R only|Keep R alone or enable both|
|Single, double|L|L only|Keep L alone or enable both|
|Double, double|Both|Both pairs|Keep exactly the acting pair|

[Relay.obl](Relay.obl) is the reduced program. [Agreement.obl](Agreement.obl) compares it with all 110 ordered candidates per preparation and the full recrossing test. [Events.obl](Events.obl) evaluates F16 on 1,008 ordinary legal alternatives. [Proof log](lean.log) checks the reduced invariant for paths of arbitrary length. The logged kernel checks cover the stated reduced lemmas. They do not formalize the whole 324-graph translation.

## 4 · Generation, maintenance and release in one trace

Begin with 10 touching only 0 and 5 among endpoints. Neither pair is repeatable. The actor 0 can turn 1, creating 1–10. R alone is repeatable. Actor 5 turns 6, creating 6–10. Both now qualify. Actor 0 turns 1 again, removing 1–10. L alone qualifies. Every marker comparison changed by each turn is included in the native replay. The graph drawing shows those changes.

Starting from the first single-supported state, the interleaving of pairs **R L L L R R R L L L R R** executes six successive ordered F19 turns of each pair, with the local order alternating at each visit, starting at 5 and 0 respectively. It restores all original labelled rows and formal actor sums. Any number of repetitions is possible. [Interleave.obl](Interleave.obl) evaluates each physical update. [Shuffle.obl](Shuffle.obl) checks all 924 shuffles preserving these two local orders. Only three pass. The proof uses the first failed prefix, so counterfactual later labels cannot restore a rejected word.

This removes per-event supplements. It also exposes two limits.

* The first move out of no support is ordinarily permitted but lacks repeated reciprocal admission itself. If every move must already be repeatable, no such first move exists. This follows directly from the definition of the restricted menu.
* Under ordinary permission alone a single-contact pair can repeatedly use the actor that misses 10, avoiding generation. Under successive ordered F19 visits that actor has to give way to its partner. From single support the unique available pair reaches double support in at most two consecutive ordered turns. From double support the very next admitted act releases exactly one. Neither condition selects an individual actor, and the same pair can keep acting forever. Requiring both pairs to participate indefinitely is an additional progress condition.

## 5 · The concurrency obstruction

At double support the two pairs have disjoint endpoints and their senders compare silently. Applying both algebraic turns gives the same graph in either order. The first act lowers the degree of 10 from four to three and destroys permission for the other send. **Neither serial order is legal.** An atomic application of both algebraic rewrites would leave two single contacts and lose all repeatability. That atomic operation would enlarge A1.

[Concurrent.obl](Concurrent.obl) gives both next-readiness bits free, their XOR forced true and their product forced false. [integrate.py](integrate.py) checks all four pairs of orientations on actual graphs. Independent marginal force statuses would also fit the completions 00 and 11. The joint attained answers are exactly 01 and 10. This is the physical port instance of [the joint force support calculation](../concord-29078/Read.md). It also distinguishes preserving the algebraic output from preserving intermediate permissions under F14.

At the joint configuration, swapping the pairs and independently exchanging either pair's endpoints with the corresponding leaf exchanges are automorphisms. They act transitively on all four sends. No deterministic equivariant selector can choose one. Distinguishing an individual move there requires four distinguishable settings if all four are to be selectable. One bit suffices for the surviving pair, two for its orientation as well. This is a local labeling statement. A chosen orientation is an additional input, and storing two anonymous invariant bits cannot break a symmetry.

## 6 · What survives more demanding questions

At fixed L profile, R=10 and R=11 give identical L readings and opposite L repeatability. Dropping the other remote bit similarly collides on R=01 and 11. Two raw remote reads are necessary. One parity supplied across the cut suffices. [Core receipt](receipt.json) · [local raw probes](local2.json) · [parity](local1.json). The exact two-label repair is checked using the guarded Arrow theorem in [Probe.lean](Probe.lean).

On all nine profile pairs, observe both readiness bits and future named legal acts including refusals. A left single and its reverse are distinguishable because turning 0 into 1 makes L double only when 0 touches the hub. The right side is symmetric. Different double statuses already differ at the empty query. Thus nine classes are necessary and sufficient. There are six reachable from one named initial pair of singles, and five once either pair is ready. From one such preparation, the underlying graph counts are 24 and 20. [State.obl](State.obl) also obtains nine classes for total algebraic turns. Partial permission is verified separately by refinement of [the actual graph](Paths.json). Coincident counts do not permit substituting the two machines.

The related [Fusion.obl](../substrate-29078/Fusion.obl) has the same eight values as [Concordance.obl](Concordance.obl) for `other(other(u,v),change(mode,change(u,v)))`. Interpret the requested question as exactly one when mode=0 and at least one when mode=1. This is an explicit equality of functions. The other experiment's geometric route is not a physical identity with these two pairs.

For a persistent mode, the distinction is visible exactly at double support. On this graph every case can reach double support in at most two permitted actions. Act on each single side from its touching endpoint. Either order works if both are single. The choice of L first in [Access.obl](Access.obl) names a diagnostic, not an autonomous schedule. From two singles no single turn can make both double, so the worst-case depth is exactly two. An experimenter with narrower access may need a different test. This explains why the bit hidden at present **must** survive in a reusable record for this query family. The other [continuation program](../substrate-29078/Continuation.obl) leaves a silent zero profile on which its route remains unobservable. The new family excludes 00 on each side by a declared preparation and an invariant.

|Domain|Current graph count|Classes for readiness and permissions|Classes including the persistent question and its answers|
|---|---:|---:|---:|
|All marker assignments|324|9|18|
|One initial single-single preparation and its continuations|24|6|12|
|One supported preparation and its continuations|20|5|10|

[Persistent.obl](Persistent.obl) · [Refusal-aware check](future.py) · [Exact counts](future.log). Nothing here implies a mandatory external query. F15–F17 force retention after the future question and admissible access have been fixed.

## 7 · The original wiring and two controls

The new construction cannot be reached from the original receiver wiring by any sequence of these updates. Each graph turn is a binary change of basis on both rows and columns, with invertible shear. It preserves rank and the number of items. The three required marker rows of a repeatable pair sum to zero. Distinct repeatable pairs give independent dependencies on disjoint triples. For k simultaneous pairs, nullity is at least k and the carrier has at least 5k items. These are necessary conditions. The original eight-by-eight exterior matrix has trivial kernel by [Original.obl](Original.obl). The leaf equation forces the D coefficient to zero, the exterior equations then force all eight others to zero, and the D equation forces the leaf coefficient to zero. All 256 original ten-port masks are nonsingular. Even arbitrary positive turns cannot give one repeatable pair there.

Two controls separate the stronger mutual result from simpler effects.

* [Return9.obl](Return9.obl) starts without the target edge. All 72 reachable graphs and 216 actions are checked in [All9.obl](All9.obl) and [Choices9.obl](Choices9.obl). Every action from an unsupported state opens the target. At most eight ports cannot open one from an unsupported predecessor. Enumerate supported targets, normalize the two endpoints and their three markers, sort the remaining vertices by sector and exhaust their mutual edges. Reverse each possible last shear and retest the predecessor guard. [Enumeration](invariant.py) · [Counts](invariant.log).
* [Return11.obl](Return11.obl) leaves all comparisons incident to both target endpoints unchanged during the supporting write. At the start, 8→10 is the only move. It flips the contacts of 10 to 6,7,9 from 100 to 011. Across the eight counterfactual settings x,y,z of these three contacts, availability of 8→10 is x XOR y and target repeatability is z. Thus 9–10 alone is the decisive reading on this slice. It is created, usable through six repeated turns and released by another legal 8→10, restoring the input. [Full guard](Support.obl) · [Reduced circuit](Reduced.obl) · [826-state audit](All11.obl). Other paths in this control include dead ends. The closed two-pair result has a different preparation.

The exact missing inputs are therefore separable. Static D1–D7 need an admission law. The nonsingular original requires a different carrier or a write that can change the required dependencies. The eleven-port witness supplies fixed items and three markers per pair, then generates the changing contacts internally. A strictly repeatable-only admission rule needs an already repeatable seed. Deterministic individual enactment still needs a symmetry-breaking distinction at the joint configuration or a different output type. These are different failures with different witnesses.

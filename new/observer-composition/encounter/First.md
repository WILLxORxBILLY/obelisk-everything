# A new contact on the very last hit

[Report 51](../REPORT-51.md) · [Executable explorer](index.html) · [Exact tree](edge.py) · [Data](evidence/edge.json) · [Native programs](edge_native.py)

The first, ten-hit service has a weakness. A newly available offer relative to launch may have hit earlier in the walk. On V one can even delete the six principal hits entirely in the raw word and recover the whole endpoint. The stronger experiment below requires the *raw comparison itself* to switch on for the first time at the sixth principal hit. It must stay off if all six principal offers are removed while the other offers are replayed. This also yields a method of reversing an unknown admitted history from current comparisons alone.

## 1 · Two unsigned numbers at the proposed contact

For the same openings let $w=M^4\mathbf 1$ be the ordinary fourth walk counts. Construct two sets F and P using the following words. Put $(w_i,w_j)$ in F immediately before the printed hit $ij$ and in P immediately after it, with the same direction of measurement in both cases. Include the final use. The three words are a finite specification of the constants. A caller never supplies their indices.

| Orbit | Through first activation | Use |
|---|---|---|
| E | 01 12 52 10 01 54 05 10 01 57 10 | 07 |
| U | 01 12 43 10 06 14 01 10 46 63 10 | 03 |
| V | 07 41 01 35 70 07 06 70 07 61 13 70 | 03 |

The sets are **disjoint**, with 36 and 37 entries. For an incident proposal inspect its two numbers. F permits an advance. P permits a retreat. If neither applies, hold. The reversible service admits both, while its forward restriction admits F alone. This is a new permission relation. Do not combine its grants with the earlier 65 triples. The source uses a trailing zero field for compatibility with the earlier compiler.

**Theorem.** The reached graph of comparisons for a fixed installation, after suppressing stationary proposals, is a rooted tree. Each noninitial state has exactly one P offer, even after an arbitrary number of reversals and changes of proposal. Following P to exhaustion recovers the entire reduced history in reverse and restores every grade. Every F-only effective run reaches a leaf after either 12 or 13 hits if it continues while possible. There is no hidden direction bit in the tree. Restricting to F or P is a choice of service. The union permits immediate undo at every step.

On every simple launch-to-leaf path take the last contact $i\to z$. Its actor is the very first actor. The preceding hit is the opposite direction on the opening pair. Up to that hit the comparison between i and z has been **zero at every earlier cut**. The hit completes the sixth alternating contact, restores the original pair, and changes the comparison to one. The last contact now changes z by ordinary F18. Deleting the six pair hits and issuing precisely the same other offers on the raw plant leaves that comparison zero. The deletion control charges silent offers. It is an intervention in the raw model, outside the guaranteed admission relation.

**Proof.** The [enumeration](edge.py) extends all currently permitted directed offers, checks inverse incidence, and compares the P decision with the actual incoming edge. It checks that every non-parent edge goes one level farther from launch and that the whole reduced word agrees on every repeated cut. Each reachable shape is an opening-symmetry orbit, and stabilizers fix the entire reduced word. Alternatively, P determines a unique equivariant parent map, so following it from an unlabelled cut recovers all earlier contacts up to that same relabelling. Every edge traversed backwards cancels a real prior update. Since the parent map decreases level, there are no cycles except walks with immediate cancellations. This proves the assertion on arbitrarily long histories. Pauses, unsuccessful proposals and cancelled subwalks are unrecoverable.

| Launch | Ordered cuts | Directed arcs | Full paths |
|---|---:|---:|---:|
| E | 553 | 1,104 | 48 |
| U | 2,793 | 5,584 | 128 + 128 |

There are 39 shapes. All 304 root-to-leaf paths are checked for the activation and deletion conditions separately. The first positive choice can be any opening incidence. After it, the numbers of forward choices at successive levels before unique continuation are 2 in E, 2 then 2 in ordinary U, and 8 then 1 then 2 in V. Starting at depth four at the latest, precisely one forward contact remains at every non-leaf. The [ledger](evidence/edge.log) tests these counts by extension from the launch. A walk containing detours can have visited an earlier activated branch and undone it. The first-appearance assertion applies to the reduced path. No claim is made that an uncontrolled walk has never seen a response.

The physical calculation at closure is just bilinearity. Suppose the final returning grade of i is x and the other partner now has y. Immediately before restoration i holds $x+y$. The two actual incidences with the intended next operand z obey

$$B(x+y,z)=0,\qquad B(y,z)=1,\qquad B(x,z)=1.$$

Thus the ordinary return step supplies the entire change, with no read of the lift. In E the last pre-return state has grades 3 and 2 on the opening pair and 162 on slot 7. Grade 3 misses 162. Grade 2 hits it. The final 10 changes 3 to 1, and **07 takes 162 to 163**. If the constitutive six offers are removed, the grade of 7 becomes 160, silent to 1. The long-range causal condition is that the other writes have brought the resident into the right incidence class at this very contact. The sixth step does not act directly on that resident.

## 2 · Sharp strengthening at E

Require the shortest successful paths of the anonymous service in Section 4 of the report to have an intrinsically identifiable ordered opening pair at completion, with an outgoing contact from its first actor to another resident. Require that contact to be raw-silent on every proper prefix, raw-positive at the goal, and raw-silent under deletion of the principal six. The goal is the activation cut before use. Every shortest successful route must satisfy the contract, and success is recognized by graph shape.

Then **eleven hits are necessary and sufficient on E**. The earlier splice argument excludes lengths below ten. The extra endpoint requirement now fixes both opening vertices also at the last cut. Test all placements of four other contacts, with arbitrary actors, targeting any resident outside the pair. Prune on exact recurrence or failure to fix the two vertices. Of 2,174 simple surviving ten-hit candidates, 22 choices of path and target have the required first appearance. **Every one still hits after deleting the six.** The [search](edge_lower.py) uses all six possible targets at each completion. [Counts](evidence/edge_lower.log). The eleven-hit E trajectory attains the bound and the same law serves U. V takes twelve hits through activation. No lower bound of twelve is claimed on V.

## 3 · A second control with equal numbers of real hits

Deleting principal contacts changes the number of events. For a different causal test keep all 12 pre-use contacts positive, keep the six spectator writes at the same positions with the same directed slot pairs, keep the opening direction and both original grades at the return. Change only the orientations of some of the six pair hits. The following raw F18 comparisons use no permission table. They are separate controlled words.

~~~text
E odd    01 12 42 10 15 01 10 15 01 57 24 10   | 07
E even   01 12 42 01 15 01 01 15 01 57 24 01   | 07
U odd    01 12 43 10 06 14 01 10 46 01 63 10   | 03
U even   01 12 43 01 06 14 01 01 46 01 63 01   | 03
V odd    07 02 70 07 75 26 70 02 07 72 23 70   | 03
V even   07 02 07 70 75 26 70 02 70 72 23 70   | 03
~~~

Each odd word has first activation on its last hit. Each even word gives a miss at the indicated test. In the V even control the test is positive one step earlier. [Exact traces](evidence/matched.log) · [Independent path check](matched.py). In E the 15 writes explain the mechanism directly. In the odd path they apply two different grades to slot 5. In the even path the two identical writes cancel. Slot 5 subsequently acts on 7. The effective distinction propagates through an intermediate resident. It is possible to control duration, positive count and auxiliary addressing while still changing the next encounter. One cannot conclude that winding alone determines this signal under arbitrary interleavings. The isolated six give the opposite conclusion.

## 4 · One continuous native expression

The [compiler](edge_native.py) constructs a fresh incidence term on the *current* eight outputs at every proposal. It computes the two fourth walk counts and tests the union of the disjoint sets. On this support 14 selected positions from the two counts suffice. Shared gate construction is described in the [atlas](ATLAS.md). The permission predicate has no sign input or phase index. Each evaluation has 2,458 turn and 4,693 other expressions. The measured peak with all eight outputs is 168 named values. Bit-parallel arithmetic checks all 2,184 representative proposals including 1,166 positive raw contacts. Each continuous source then evaluates the predicate and the update together at **every** step and verifies the entire output roster in the pinned Rust interpreter.

- [E continuous](controls/EContinuous.obl) and [U continuous](controls/UContinuous.obl) each compute 85,812 expression results through use.
- [V continuous](controls/VContinuous.obl) computes 92,963 results. [Per-program peak, alphabet and checksums](evidence/edge_native.json).
- The other controls in this set test raw full undo, deletion, use one hit too early, and both matched histories. [Results](evidence/edge_native.log).

These are actual language evaluations with a printed stream of proposals. The source does not implement an autonomous physical issuer. The tree theorem says what holds for **any** such stream delivered to a common installation. In an F-only version, if some enabled forward proposal is committed whenever one exists, the service completes without prescribing any tie break. That progress condition remains independent. In a reversible installation that permits both directions the grade state itself identifies the retreat. There is still no physical obligation to take either option. The cost of evaluating a collective law and of ensuring that it governs the actual cut remains visible.

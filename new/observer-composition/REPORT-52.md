# 52 · Can the original eight enforce their own rule?

[Live laboratory](interlock/index.html) · [Plates](interlock/evidence/plates.pdf) · [Full group](interlock/Group.md) · [Sharp obstruction](interlock/Metric.md) · [Replays](interlock/ATLAS.md) · [Releases](releases/README.md)

**No, under unrestricted live contacts.** Even the successful first-activation experiment permits two conflicting laws. The same eight can compute the complete reversible permission update using exactly their eight writable grades. They can do so with a fixed word of ordinary F18 offers and no working grade outside the roster. But the word has an order. If every live contact is possible at every stage and the actual intermediate states count, the result fails even when the internal code and the meaning of an individual move can be redesigned. Here is the shortest way to see what goes wrong on the actual operands.

## 1 · The first two contacts already disagree

At either installation 02 is allowed. First let 01 hit. Now 02 is refused by [the precise first-activation rule](encounter/First.md). Its actual actor and recipient still have **the very same grades and mutual comparison**. The change occurred at 1. A decision confined to the two participants must give the same answer. At E, running 02 anyway immediately changes grade 4 to 5. A future repair cannot make this intermediate change disappear from what another resident could have encountered.

The point extends to the full record. At U compare the two histories

~~~text
01
34 01 34
~~~

In the second, 34 and 01 are lawful in that order. The last 34 is a positive refused contact. The two 34 calls cancel on their own residents. Both histories end with precisely the same ordered grades, even the same recipient transports. From there a common continuation has identical inputs. No terminal calculation on the eight can establish that the first opening was 01 or that the service was respected.

This refutes an enforcement claim made solely from the opening and F18. It leaves open whether **other encodings** can make the service work. That is where the main theorem begins.

## 2 · Even successful operation leaves the law undecided

Here the service being tested is precise. Write M for the adjacency matrix of current comparisons and $w=M^4 \mathbf 1$ using ordinary integers. The proposed contact ij must hit and its ordered pair $(w_i,w_j)$ must belong to one fixed set. Report 51 builds 36 forward and 37 backward pairs by sampling just before and just after the hits in three traces. The union permits reversal at any time. V denotes the second type of U opening.

**Source correction.** The printed U row in Section 1 of [First.md](encounter/First.md) differs from the [executable definition](encounter/edge.py) and [saved data](encounter/evidence/edge.json). Its fifth, sixth and eighth proposals are refused by the executable rule. It contains only five hits on the opening pair. The actual checked U word through use is `01 12 43 10 01 16 10 01 46 63 10 03`. All counts and the first-activation claim here use the executable specification. The old evidence is preserved.

**Two-law theorem.** Even fixing the rules to these stationary anonymous fourth-walk tests, requiring first activation on the sixth exchange, deletion sensitivity, unique backward recovery of every reduced path, the same depths, the same branching counts and every one of the same ordered leaf rosters does **not** determine what to admit next.

Take the following E traces and retain both U traces unchanged. Rebuild the sets of pre-hit and post-hit pairs separately for the two specifications.

~~~text
Shared prefix   01 12 52 10 01 54 05 10
First law                               01 57 10 07
Second law                              57 01 10 07
~~~

At the fork the exact grades are $(3,1,39,8,48,34,64,128)$. Both 01 and 57 are positive. In the first law the sole forward contact is 01. In the second it is 57. The two raw changes affect disjoint pairs and commute. At their common join the two laws require *opposite choices of which hit to undo first*. All eight grades agree again. The remaining 10 and 07 agree.

**Finite proof.** [Exhaustion](interlock/alternatives.py) · [Counts](interlock/evidence/alternatives.log) · [First native path](interlock/controls/ELegal.obl) · [Second native path](interlock/controls/EAlternate.obl). The check regenerates the first specification and requires equality to the saved data. For the second it changes four of the 73 pairs, computes every available edge including reversals from both launches, and reruns all the activation and deletion conditions. All 2,793 U cuts and their reduced paths agree. The two E trees agree on 505 ordered cuts. The 48 remaining cuts in each are precisely the alternative intermediates at depth nine. Swapping positions nine and ten in each longer E path matches the actual rosters. All 48 E and 256 U leaves match. This proves the claim for the complete services. Changing a single printed trace without checking the other possible hits would be insufficient.

One bit is necessary and sufficient **if the promise is that one of these two laws has been selected for a run** and the receiver needs to apply that law or perform its exact undo. The common fork or join proves necessity even for a receiver that sees all grades. With a supplied persistent choice bit, invoke the indicated rule at every cut. This supplies no mechanism for choosing or retaining the bit. Under a single fixed law the choice is in the specification. If one simply admits both orders, the join loses its unique parent. Even imposing success cannot turn these two equal-grade alternatives into one forced causal order.

## 3 · Computation by a word and execution under arbitrary encounters

Use the E and U charged bases and alternating comparison form from [Report 51](REPORT-51.md). Write $T_{ij}$ for offering the current grade in slot i to the current grade in slot j and replacing only j by

$$g_j+B(g_i,g_j)g_i.$$

Digits denote positions in a printed trace. Assume no actor sign, distinguished receiver, additional physical label, clock, probability or progress law. Silent offers are permitted and stationary. The **unrestricted test** admits every directed offer at every prefix and allows stopping there. This is a lawful competing model of the primitive update. No claim is made that the primitives compel this entire menu either. The question of logical force requires the proposed conclusion to survive this model.

Three conclusions follow on one and the same orbit.

**A. Programmability.** With a supplied finite order, the group of grade transformations is exactly the group of all isometry-equivariant table-fibre permutations with even permutation of the comparison tables. Within each table the frame transformations are unrestricted and independent. There are 31,671,671 reached ordered tables and 348,364,800 frames over each. [Proof of the full group](interlock/Group.md).

**B. Closure at every hit.** If the next decoded state is determined by the present decoded state and the raw directed offer, every nonconstant such quotient has at least **31,671,671 states**. The table quotient attains this bound. In particular no code realizes the 553-state E tree or the 2,793-state U tree this way. This is true even if we choose a different deterministic transformation for each raw offer. A separate [hexagon and commutation proof](interlock/formal/README.md) handles fixed command interpretations with arbitrarily many extra raw grade slots and even a coarsened target quotient.

**C. Dynamically interpreted hits.** Drop the fixed interpretation. Allow a physical hit to do nothing logically or to advance to any neighbouring service state, ignoring which contact was proposed. With actual calibrated ordered service rosters, no such decoder exists. Even a decoder allowed to jump several service edges must sometimes jump at least **six in E and twelve in U**. These are exact optimum worst jumps. The [extension theorem](interlock/Metric.md) constructs a decoder attaining them. These jumps are failures of faithful causal execution.

Even throwing away the previous coding and retaining only the depth question cannot repair this in the anonymous comparison interface. Its entire reachable graph has diameter nine. Starting from E any shape can be obtained in at most nine hits and from U in at most eight. A one-step-safe depth beginning at zero therefore cannot reach eleven or twelve. Reading extra comparisons of algebraic expressions on the same basis does not defeat this bound.

## 4 · The concrete gap at equal ordered grades

The E activation from Report 51 took eleven hits. The new word below reaches exactly the same ordered eight grades in five. None of the six contacts between 0 and 1 occurs in it.

~~~text
Lawful    01 12 52 10 01 54 05 10 01 57 10
Raw       02 54 15 57 52
Both      1   2   39   8   48   34   64   162
Next      07 takes 162 to 163
~~~

The five-hit price is optimal for this ordered endpoint under raw F18. [Literal program](interlock/controls/EFastReturn.obl) · [Shortest words](interlock/evidence/dist.log). Thus the next encounter really does change on the lawful trajectory. Its numerical success cannot establish **which causal route** made it change. The rule was doing essential work in the inference from the endpoint.

There is a stronger example than returning to a single endpoint. Two U histories with opposite opening directions lie 24 service edges apart, yet their exact ordered states are connected by two positive offers, 76 and 06. Assign any intermediate meaning. At least one physical hit must then span twelve logical edges. The metric result survives stuttering, branching in the choice of action, and unrestricted terminal computation on all grades. [Compare both native paths](interlock/controls/UAcross.obl) · [Second path](interlock/controls/UOtherSide.obl).

## 5 · The 168-value requirement can be removed

Here is the constructive part. All data transformations in the new word are ordinary live F18 offers. There is no permission bit or comparison sensor in the data path.

- Hold the actors fixed and write one recipient. The product of two actor transvections has order dividing two or three according to whether the actors miss or hit. Suitable powers and commutators make an action that vanishes when a required incidence is wrong.
- Use two such words on different recipients. Full rank determines the one comparison missed by their joint list. Their commutator cycles exactly three comparison tables, fixing every roster outside those fibres.
- Transport two of these cycles to an intended pair of service tables. Each is taken to a spare table on which the proposed contact misses. For their product r and raw offer a, execute $a\,r\,a\,r^{-1}$ in chronological order. The first a survives on the intended tables. Elsewhere on the service the two a calls cancel.
- Compose disjoint supported swaps. One word now handles the actual proposed pair in the first two argument positions and every order of the remaining six, for both banks and all 39 reachable shapes.

[Detailed proof and constructor](interlock/inplace/README.md) · [Native verification ledger](interlock/evidence/native.log).

| Resource | Count |
|---|---:|
| Mutable resident grades | 8 |
| Extra persistent or scratch grades in the in-place semantics | 0 |
| Permitted table pairs for one proposed ordered contact | 23,985 |
| Distinct word templates | 37 |
| Packed program bytes in this construction | 644,868 |
| Raw offers per full evaluation, including misses | 357,180,390 |
| Offers for the E final-use table pair alone | 16,606 |

The universal word is an upper bound, with an enormous control cost. It has a fixed instruction stream, repeated access to operands and specific routing at each instruction. The mutable data state is eight grades. A named-expression evaluation of the shorter words peaks at nine values when the new value is counted before the old recipient is released. The source files include separate audit instruments. No physical realization of the tape or of a binding to an external site follows from this count.

The full program begins with the raw proposed hit. On the E refusal fixture, the correct final roster is unchanged even though **192,157,510 intervening offers change a grade**. Deleting any one of those effective calls changes the final result since the remaining suffix is injective. Stopping after the first one exposes the refused update itself. In fact the same single-deletion argument applies to **any** fixed sequence of reversible raw turns. Invariance to every single omitted offer on a given input forces every offer to miss on that input. No longer fixed word can buy that missing guarantee.

## 6 · What is indispensable?

There are three mathematically different interfaces.

1. **The actual ordered grades are public at every cut.** Safety requires every available positive change at a reached cut to be an admitted one. Conversely this local inclusion gives safety by induction, and equality of the positive successor sets gives the full possible-move service. No claim of eventual movement follows. At the original opening even a bilateral grant with access to both whole grades fails after one outside update. In fact [Report 51](REPORT-51.md) forces dependence on all eight at launch for a service retaining its first pair.
2. **An encoding is allowed.** With attached proposal labels the exact safety test is the [binary clause criterion](interlock/Metric.md). Its cut bits must be constant on the components reachable without the corresponding carriers. Without labels the sharp condition is the distance test there. On the unrestricted eight both tests fail for this service. If the decoder is hidden during internal motion, any raw path between two recognized boundaries must still have enough actual steps to cover their service distance. The short bridges violate this unless the same physical boundary can be suppressed on some visits. Such suppression needs extra distinctions.
3. **Only the endpoint after an issued block matters.** The in-place theorem answers this version positively. Its premise is exactly the supplied execution experiment. Granting unobservable intermediate changes, enforced completion or an atomic gate would change the original question.

For recovery after a single stray hit, [the sharp opening theorem](interlock/repair/README.md) bounds a recoverable directed menu by the clique number of the initial comparison graph, two in E and four in U. No nonempty permutation-equivariant launch menu on the two given installations guarantees recovery of the first pair against even that fault. There is no rescue by longer computation on the same final data.

The independent logical gap is the **availability of actual alternatives at the instant of change**. Arithmetic can compute which alternatives would preserve the service. It does not remove the others. Pausing forever is still lawful under the stated primitives, and every admitted reversible hit admits immediate retreat. The theorem therefore separates an executable endpoint with supplied order, the stronger right to constrain all live continuations, and occurrence itself.

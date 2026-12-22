# Which disagreement should survive?

[Historical evidence](Lineage.md) · [Interactive construction](index.html) · [Finite checks](checks.txt) · [Source](verify.py)

**A conditional theorem for the four investigations.** Five ports are necessary and sufficient in the complete signed network below to preserve an unknown common triangle sign and locate one altered link. Five simultaneous binary triangle tests are necessary and sufficient. Every successful five-test panel is a triangulated Möbius band. An unoriented cyclic order provides a panel without a privileged port. A second kind of observation separates physical change from reporting error in six adaptive tests versus nine fixed tests.

These are deductions for this synthesis. The existing studies supply ingredients. I make no claim of literature priority or verified physical implementation.

## 1. What is given and what has to emerge?

Take interchangeable sites. Each pair carries one binary relation, written as a sign bit. Transport along a path adds bits modulo two. Reversing a site's private convention flips every incident link. The observable on a triangle is the XOR of its three link bits. A change of convention touches two edges, hence disappears. Equivalently compare the direct path with the indirect path. This uses the pure two-path comparison of [v4](/Users/will/Developer/obelisk-v4/context/01-invariants/verification/number-free/lean/ObeliskCore_NumberFree.lean) and the sign convention of [v7 Switching](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/Dynamics/Switching.lean). It assumes that these operations are available and the relation persists during measurement.

**Added premise.** Before disruption all triangles give the same unknown answer b. We do not specify which. This is a substantive redundancy assumption. It also follows if the unperturbed switching class is invariant under every permutation, since permutations act transitively on triples. Equal triangles in turn imply that invariance. Interchangeable *names* alone do not imply a permutation-invariant *state*.

There are exactly two such classes for at least three sites. In bits every healthy link is

    xᵢⱼ = aᵢ ⊕ aⱼ ⊕ b.

To prove it, use an arbitrary vertex 0 in the proof, set a₀=0 and aᵢ=x₀ᵢ⊕b, and apply the triangle equation at 0ij. Conversely every such assignment has triangle parity b. The aᵢ can change with the private conventions, b cannot. This assigns no observer the power to read aᵢ. It produces two possible collective answers once the binary path algebra and symmetry of the healthy class are supplied. It does not derive binarity from existence.

Here b=1 means every direct route disagrees with every two-step route. **Perfectly systematic disagreement is a valid memory.** Enforcing agreement on every triangle would destroy an entire class.

## 2. A sharp obstruction and a repair rule without a designated leader

Allow no error or one persistent inversion on any link. Demand both the original b and the exact link to toggle, if any. This restores even the original link table in the original local frames.

At three sites all faults have the same triangle report. At four, one observed table has a single 1 on edge 01. It could have started all-zero, with edge 01 altered. It could instead have started with 1s on 01 and 23 and zeros elsewhere, with edge 23 altered. In the latter healthy state every triangle is odd. The received tables agree **even if all edge values are handed over**. A single earlier trusted sign would change this problem.

For n≥5, each edge lies in n−2 triangles among n(n−1)(n−2)/6. One fault reverses a fraction 6/[n(n−1)] below one half. Majority recovers b. The disagreeing minority consists of exactly the triangles through the bad edge. Their intersection locates it. With none, do nothing.

There is also a fully symmetric rule that does not need a vote on b. Compare pairs of triangles sharing a side. XOR cancels the common side and leaves a four-cycle. All healthy four-cycles are even under **either** b. An edge should toggle exactly if every four-cycle through it is odd. The damaged edge passes. For any other edge, choose a four-cycle through that edge avoiding the damage. One can omit an endpoint of the damage outside the tested edge and still retain four vertices. In the healthy case no edge passes. Only the actual defect enables a change. The rule is equivariant under any relabeling. Given atomic reliable checks and eventual execution of an enabled change, no leader or arbitrary choice of the first edge is needed. No enabled change exists in either healthy class.

This is an answer to the earlier selection obstruction on a *changed state*. The law of repair is supplied, but the location of the intervention is determined by the event. A fully symmetric state has not selected a unique member spontaneously.

## 3. How far can the apparatus be reduced?

For five ports there are 22 possible demands, namely two signs times eleven damage locations including none. Four binary replies cannot distinguish them, even adaptively. For a fixed minimal panel take ports in cyclic order 0,1,2,3,4. Ask the five triangles

    013    124    230    341    402

or, equivalently, for each neighboring pair take the third vertex opposite that side in the pentagon. Every boundary edge occurs once. Every diagonal occurs twice. The five pairs of tests containing a common diagonal are distinct. Read the majority of the five bits as b. A lone exception identifies the boundary edge belonging only to that triangle. Two exceptions identify their shared diagonal. This works for all private frames. The acquisition panel is fixed before knowing the sign, defect, or future request.

### Why the strip is forced among fixed five-triangle panels

Represent each edge by its column of memberships across the five tests. The ten columns must be nonzero and distinct. A zero evades detection, and repeated columns give ambiguous locations. There are fifteen memberships. At most five columns can have weight one, and every other column needs at least two. Equality forces all five singleton columns and five doubletons. Thus every tested triangle has exactly one private edge and two shared edges.

At a port i let dᵢ count its shared edges and rᵢ its tested triangles. Counting incidences gives 2rᵢ=4+dᵢ. A vertex with dᵢ=0 would require a triangle with two private edges. Consequently all dᵢ are even and at least two. Their sum is ten, so each equals two. The shared edges form a five-cycle. Each test is forced by the two shared edges meeting at one port. The private edges form its complementary five-cycle. Conversely such a cycle gives the working panel above. There are 5!/(2·5)=12 of them, among 252 subsets. Repeated tests cannot improve this count. This proves the characterization without relying on exhaustive search.

To see the surface, label the **shared** cycle consecutively v₀,…,v₄. Glue the five triangles (vᵢ,vᵢ₊₁,vᵢ₊₂) along consecutive shared edges, with indices modulo five. Unroll them first as a strip with vertices v₀,…,v₆, alternating lower and upper rails. Closing identifies v₅ with v₀ and v₆ with v₁. The upper rail meets the lower one. The result is a Möbius band with one boundary, the five private edges. This conclusion concerns fixed triangle panels. A branch-dependent protocol or a different primitive query need not be a surface.

### Exactly where geometry earns something

With no prior order, full permutation symmetry acts transitively on triples. A nonempty deterministic invariant set of triangle tests then contains all ten. A persistent **cyclic order up to reflection** selects five. It needs no origin or handedness. Each side has a unique far vertex. Among five distinct points of the real projective line, side pairs can be recognized intrinsically as pairs interleaved by no disjoint pair. A nonside has other ports on both arcs, producing an interleaving. This connects the projective port test in [PortCrossRatio](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/PortCrossRatio.lean) and [the shared/linked distinction](/Users/will/Developer/obelisk-v7/OPEN.md) to an acquisition task. Reading the crossing relation is an extra capability. The unordered five-element set does not contain it.

If a scheduler can label sites, randomize or break ties by some external means, it too can select one of twelve optimal panels. The geometric advantage is conditional on the symmetry and access rules. It is not an advantage over any five-label classical processor.

There is a precise topological correspondence and an important limit. Unordered pairs on a circle are parametrized by the pair of unit complex numbers exp(iπ(t±d)) with 0≤d≤1 and (t+1,d) identified with (t,1−d). The product fixes t modulo one, and with a choice of lift of t the sum fixes cos(πd). This gives a bijection from the compact strip quotient to the Hausdorff pair space, hence a homeomorphism. Coincident pairs lie on its boundary. Our five-test complex has this topological type. Its vertices index sites, its faces index tests. The continuous pair space instead has whole pairs as points. No canonical realization map or physical deformation retraction in [v7 T6](/Users/will/Developer/obelisk-v7/THEORY.md) follows from the coincidence of topological type.

## 4. Did the instrument change or did the relationship change?

A broken link and a persistent inversion in the entry reporting that link give exactly the same ordinary table. They also give identical transcripts under arbitrarily many adaptive ordinary tests. Even perfect identification of the anomalous edge leaves the correct action unresolved.

Supply a second route. R measures triangle parity by combining the three recorded relations. P is an independent end-to-end traversal of the underlying triangle that bypasses the reporting entries. Admit at most one persistent error, either in one physical link or one record, across both layers. A physical inversion affects both readings, a recording inversion affects R alone. P has no independent fault. This is a falsifiable model of a sensor. A second software calculation on the same log does not implement P.

There are 2(1+10+10)=42 required decisions. Each decision includes the stored sign and the exact restorative act. At least six binary answers are necessary. Take the five R readings above. If no error is found, stop. Otherwise make **one** P traversal through the suspect edge. If it differs from b, restore the link. If it agrees, recalibrate the record. For any suspect pair, reflection in the pentagon that exchanges its endpoints fixes a unique third vertex. It supplies this witness triangle without an orientation. The method uses five or six readings, exactly six in the worst case.

**Fixed schedules need nine.** Fix b. For ten possible record faults and none, P returns the same answer everywhere. The R columns must therefore distinguish all eleven positions. Four R tests have twelve memberships. Ten distinct nonzero columns in four bits require at least 4+2·6=16 memberships. Thus five R tests are necessary. Every edge needs a P test somewhere, or damage in its two layers remains indistinguishable. This takes at least four P tests. The four triples 012, 013, 014, 234 cover all ten edges. Adding them to the five R tests attains nine. If fixed schedules must also respect pentagon symmetry, each layer needs at least one five-element orbit, so ten suffice and are necessary.

Here feedback changes **where to spend the independent physical test**. Fixing the panel before the purpose is known and adapting the diagnostic after a discrepancy are compatible. The count assumes one unit per returned bit. With respective costs r,p and a common restoration cost w on a damaged round, the adaptive bill is 5r+p+w against 5r+4p+w for the best fixed unrestricted panel. A separately acquired order or controller must also be charged.

## 5. The first return is a test of renewal

Let the later purpose be any request to traverse a path or use a stored relation in the original frame. Physical restoration returns exactly the original link table. Recalibration returns exactly the original record. For a correct initial state, a disturbance within the envelope and a successful intervention, both are restored *before the next request*. Induction therefore handles any finite sequence of such rounds. If one only needs to print b, no intervention is necessary. Those are different objectives.

Here is where that induction stops. It assumes new disturbances are separated by completed repairs, stable conventions, a physical bypass, a correctly located actuator and enough resources. It neither creates an energy source nor guarantees a next clock tick. Without P an ordinary controller can report b forever for a frozen single fault, yet cannot guarantee the correct one-shot repair of both layers. Without a budget the intervention may be knowable and impossible.

With exogenous replenishment B per damaged round paid only after successful restoration, and adequate initial reserve, 5r+p+w ≤ B < 5r+4p+w gives a regime in which this deterministic feedback loop can repeat and a fixed full diagnostic cannot pay its recurring bill. This is accounting under an explicit convention. [Governor’s renewal study](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/renewal-frontier/index.html) separately prices a noisy six-sign problem with a supplied payoff. Neither calculation derives the source of replenishment. In a finite one-way ledger assign weights 3,2,1,1,0 to unused, mismatch, engaged, constraint and spent. Each allowed move strictly reduces their sum. If every encounter consumes a move, perpetual activity requires fresh obligations, recycling outside that order, or a failure of the finite-stock assumption. A repaired relation can be useful again even as the ledger paying for the repair runs down.

**Identifiability limit.** A deliberate one-edge innovation and a one-edge accident have identical state and reports under this model, including P. Correcting one and protecting the other requires a different observation, such as an independently accessible authorization or an outcome on a new partner. If the only rule is to restore the old pattern, evolution is suppressed. That is the next foundational question.

[Exact independent checks](verify.py) enumerate 352 one-layer frame/error preparations, all 252 five-triangle panels, 120 label orders, 42 diagnostic states and fixed menus through size nine. At four ports the ambiguity is exact. At five, allowing two link flips already produces 480 received tables compatible with opposite stored signs. The assumptions are load-bearing.

## 6. Can this memory ever change its mind?

Suppose writes use the same links as faults. Freeze private frames. To move between opposite healthy signs the changed links are exactly those **within** the two blocks of some bipartition. Subtract the two link formulas. If a block contains k of the five ports the number of changes is 10−k(5−k), with minimum four at a 2+3 split. Staying at the same sign but changing frames costs k(5−k), also at least four for a nontrivial change. Hence a one-link step toward any other healthy state has a unique correction, straight back to the origin.

**General obstruction.** If a recovery map returns every permitted single perturbation of every healthy state to that state, and each proposed elementary write is one such perturbation, alternating one write with full recovery can never change the healthy state. This follows by induction without binary signs, a graph, or a metric. The result survives randomization when exact recovery is required with probability one. It fails if the writer can mark a different channel, if recovery can wait, or if several changes arrive as one event. The same argument applies when the healthy object is an equivalence class and the recovery condition holds for every representative.

### The other three ports have a distinguished role

Let 01 change first. The six links from the pair to the rest are still untouched. Leave those six fixed and ask what would make the initial change part of a new healthy state. Every triangle 01i has already changed sign. Every triangle 0ij with i,j outside the pair must now change too, forcing ij to flip. The only completion is precisely 23, 24, 34. The remaining triangle 234 flips three times, which works. The argument uses no labels beyond the first event.

Even without freezing the six links, require the completion to respect every permutation keeping the first pair as a set. The remaining edge orbits have sizes three and six. Flipping the six alone after 01 is only a frame change superimposed on the original error. Flipping both orbits also works but costs ten links in total. Thus the complementary triangle is the **unique shortest symmetric completion**. Without this symmetry or the six fixed links there are other four-link completions containing 01.

    state                changed links from the original           reaction of the square rule
    original             ∅                                         stable
    proposed             01                                        undo 01
    midway               01, 23                                    no toggle
    almost rewritten     01, 23, 24                                complete 34
    new                  01, 23, 24, 34                            stable at opposite sign

At halfway the received word is two changes from each endpoint. No static classifier can recover which endpoint was the source under arbitrary two-link corruption. The last pending edge after three writes is diagnosed as damage relative to the destination. Thus a protected interval of three targeted changes suffices for this particular repair law to finish the fourth. The word after just two gives it no enabled move. A different law could use additional history.

### A minimal way to let the next encounter decide

Consider two possible dynamics that agree right through the physical change of 01. During a bounded interval one leaves the other three untouched. The second flips their three internal links as a group while preserving the six links across the split. The initial physical bypass cannot tell these histories apart. Retain the old sign and address, delay repair for that interval, then read the parity of 234 by independent traversal. Its old sign means restore 01. Its opposite means the second pattern has completed. Every permitted initial report is identical between these two histories, so one later binary distinction is necessary and this one suffices. This count is additional to diagnosis above and applies only to the stated alternatives. It costs a retained address, a clock or completion signal, an additional read and exposure to further disturbances.

The triangle is disjoint in its links and ports. That fact alone does not make its evidence independent. A controller that writes 234 on seeing 01 and then congratulates itself on the match will pass the entire test. So will a correlated four-link disturbance. To test whether the rest actually responds, hold the first report fixed, intervene on the physical relation versus its report alone and compare the rest with the coupling intact versus interrupted. Even a genuine response can be harmful. Evaluating its value still needs a consequence on a later use that the writer cannot set by definition.

The checker covers 32 starting link tables × 10 marked edges × 6 orders of the remaining triangle. It also checks both stipulated continuations on all 320 marked starts. These are exact calculations for finite alternatives, not evidence that a physical third party will respond.

## 7. What can force continuation?

For any allowed observations let two histories be equivalent when all admissible tests up to the decision return identical records. Let A(h) be the actions that preserve the required future for history h. An observation-based decision that is guaranteed correct exists exactly if every nonempty record class H has a common action in the intersection of A(h) over h in H. Necessity follows from having to take the same action. For finite records sufficiency follows by choosing one common action in each class. For an anonymous deterministic decision the action must also be fixed by every symmetry of the record. This last condition is sufficient under a compatible symmetry action on histories, observations and actions, with equivariant acceptable sets. Choose a fixed representative action per orbit and transport it. The stabilizer condition makes the result independent of the transport. Here the record means the transcript actually obtained under one feasible policy. An omniscient list of mutually exclusive tests can give a falsely positive answer.

This criterion can be applied before a task arrives by intersecting over all admitted later uses as well. If the decision is only to retain a state from which later action will be possible, take the actions to be those retention choices, with the later decoder included. If the promised uses demand incompatible futures even for a fully revealed history, no better instrument can help. One must change the object preserved, permit branching, or narrow the promise.

A missing distinction can therefore **force a need for another test conditional on successful continuation**. It cannot force the test to happen. A halted extension of the same past preserves all its past observations. Ruling that extension out requires a transition law, a condition excluding halt, or an independently established physical instability. Even granting motion leaves a second question of whether the motion separates the histories. A deterministic echo of the existing record cannot split an equivalence class. An intervention selected by that record and applied to a still-distinct hidden state can. This is the precise point at which disagreement can guide the production of evidence without itself being new evidence.

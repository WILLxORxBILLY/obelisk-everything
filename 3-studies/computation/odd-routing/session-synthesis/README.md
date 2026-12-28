# What survives an encounter?

**Obelisk · A synthesis of the full session, 16–18 December 2026**

[Read every turn](Session.html) · [Turn ledger](turns.tsv) · [Coverage](coverage.tsv) · [New Lean certificate](TwoReports.lean)

The same small interaction explains how a vacancy moves, how a record can help read a second record, and why a report can become more useful when it participates in its own formation. It also exposes the limit of the classical-to-quantum argument. A sign that remembers order, a quantum degree of freedom and an answer that cannot be read twice are three different claims. We now have examples that separate them.

**The central distinction is between what must stay different and what every machine must remember in the same way.** Every machine passing the strong return tests separates doing nothing from writing AA. Yet there is no universally readable quantity on arbitrary completed words that separates those two histories. At minimum size a particular organization of the differences becomes compulsory. With more space that organization can disappear entirely.

**The constructive result is about who can act next.** A record can become the only live participant on one side of the boundary and still mediate every visible distinction. Allowing a developing report to become a source also changes the cost of learning those distinctions. With no probe allowed to read its own developing report, nine fixed binary readings are necessary. Allow one such probe and the minimum falls to seven. Allow two and it reaches six, the information limit. [See the proof and work the example](index.html#s8).

## 1. The smallest objects, in dependency order

[Opening premise and proof](Session.html#t1) · [The first bridge question](Session.html#t2) · [The research brief](Session.html#t3) · [The wider survey](Session.html#t4)

Start with two fields and the boundary where they meet. The dualities emerge. To make this mathematically precise we must say which model supplies each operation. Here is the shortest reconstruction that keeps the successful deductions intact.

| Object | What is given | What follows |
|---|---|---|
| A site and two setpoints | Ordered arithmetic, a meridian label, radial and vertical projections | An admissible pair of boundary contacts gives an ordered interval |
| A record and a question | A possible input, what remains visible and what must be recovered | A precise test for sufficiency and an exact cost for missing distinctions |
| A mixed write | A four-label reading, two opposite sources and a distinct destination | Translation of the destination, an involution on a varying input and a binary alternating comparison |
| A history | A word of actual commands, a starting state and reversible lifts | Visible XOR. Extra tests can force more states and, at minimum size, a specific group |
| A participant | A site capable of supplying a later input | Vacancy transfer, active mediation and reversible comparison on specified wires |
| A physical question | A specified family of preparations, operations, outputs and allowed continuations | A state or operation cost. Probabilities, coherence and contextuality require their own experimental definitions |

### The geometric boundary

The [locked primitives](../../../obelisk-v7/core/Obelisk/Primitives.lean) use (r, θ, h). On a meridian the two setpoints have coordinates (1−h,h) and (r,1−r). A cell is exterior with both setpoints admissible. Put a=1−r and b=h. The exterior inequality gives a≤b, and the two setpoints bound the endpoints. Conversely the site (1−a,θ,b) realizes any allowed pair 0≤a≤b<1. Equality puts the site on the lateral interface. The apex is the separate endpoint at h=1. No distance between meridians enters.

This matters because it supplies an actual family of possible questions. Choosing finitely many heights supplies ordered intervals. Choosing an Ising path realization then gives those intervals actions on charges. The [four-label register](../../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) is a separate reading. Neither its binary labels nor the Ising representation follows just by writing down the two projections.

### The theorem used throughout

All deterministic collision and minimum-repair statements below use [`Obelisk.recovery_iff_constant_on_fibres`](../../../obelisk-v7/core/Obelisk/Recovery.lean) directly. For inputs X, record R and requested answer t, a decoder on attained readings exists exactly when

    R(x) = R(y)   implies   t(x) = t(y).

Call the set with a given record a fibre. With a menu of delayed questions take t to be the whole tuple of their answers. A sufficient record may be finer, but the answer tuple itself is the coarsest sufficient description, up to relabelling. For repeatable deterministic use include every permitted continuation and its outputs in the tuple. If an action may be refused, include that refusal when it is observable. Equality of these profiles survives a common next command by prefixing it to each future test.

Here is the exact finite repair formula used to compare studies. For a nonempty finite domain and unrestricted supplementary labels assigned before loss,

    minimum alphabet = max over attained r of |{ t(x) : R(x)=r }|.

Necessity follows from the fibre theorem applied to (R,supplement). Two different answers in one old fibre need different new labels. For sufficiency, number the distinct answers separately inside each fibre and reuse the same numbers elsewhere. Fixed-length bits cost the ceiling of the binary logarithm. A laboratory with restricted probes may have to spend more. A probe separates a specific set of pairs. A fixed menu succeeds exactly when these sets cover every pair with unequal targets. A binary decision tree may use a different cover in each branch.

This one distinction explains a recurring difficulty. A proof that one bit repairs a record supplies a function on the original inputs. It says nothing yet about how to form that bit after two inputs have already become identical, or how to execute an inverse with a required source missing.

## 2. The algebra inside one encounter

[The pasted proposals and their correction](Session.html#t5) · [State and operation counts](Session.html#t6) · [The screenshot](Session.html#t7) · [Which input varies](Session.html#t8) · [Calibration](Session.html#t9)

Use V={0,A,B,C}, with A⊕B=C and two independent binary directions. For the registered [mixed write](../../../obelisk-v7/core/Obelisk/Readings/MixedWrites.lean), zero on either input gives zero, a match gives the matched label, and distinct active inputs give the third label. The destination becomes d⊕F(x,y). Only that destination changes.

| F | 0 | A | B | C |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| A | 0 | A | C | B |
| B | 0 | C | B | A |
| C | 0 | B | A | C |

The early derivation used exact preparation Dₓ(0)=x, an idle value, at least two active values, exclusion of a blank result on active inputs, and a fixed pattern of changes to trigger bits. The change set for the comparison in question is {y,sₐ(y)} in the active case. Counting those changes gave the three active labels under the stated conditions. Weakening calibration to a bijection leaves a five-state counterexample. Completing the table uses further return, change and exclusion hypotheses. Treating this as an automatic consequence of two unnamed fields loses the very assumptions that made the derivation work.

### One formula for three different actions

A useful compression of the entire table is to write V as the four-element field with A=1, B=ω, C=ω² and ω²+ω+1=0. Then

    F(x,y) = (xy)².

This is a coordinate identity. Zero annihilates, x⁴=x gives the diagonal, and the product of two different nonzero elements is the inverse of the third. Squaring that inverse returns the third. Every active element has cube one. In characteristic two squaring distributes over addition, so F is binary bilinear and Tₐ(v)=F(v,a) satisfies Tₐ²=I for every active a. In particular TᵦTₐ(v)=ab²v. Two such controls rotate the active labels or do nothing. One exchanges two of them. No chirality was selected by writing ω.

In binary coordinates B(u,v)=u₁v₂⊕u₂v₁ is one precisely on distinct active inputs. Then Tₐ(v)=v⊕B(v,a)a for active a. This is the same involution used in the vacancy and retained-answer experiments.

- Fix the sources and vary the **destination**. A nonzero command translates all four destination labels without a fixed point. These translations form V₄.
- Fix one active **source** and vary the other. Tₐ fixes 0 and a and swaps the other two. These maps generate S₃.
- Apply a common affine change to two trajectories. Its translation cancels in their difference. Its linear part remains. Together the affine maps give V₄ ⋊ S₃ ≅ S₄.

This resolves the early disagreement with the Gemini proposals. A shared translation cannot itself produce a nontrivial change of the difference. The alternating form belongs to the comparison of inputs. The fixed-point-free destination action alone would mark every nonzero write as movement.

## 3. When a history becomes quaternionic

[The disputed argument](Session.html#t10) · [Its correction](Session.html#t11) · [State minimization](Session.html#t12) · [Removing renaming](Session.html#t13) · [Delayed routing](Session.html#t14)

Let H be all finite words of nonzero commands delivered to one destination. A reversible realization has a complete state, permutations Uₐ and a visible projection π with π(Uₐs)=π(s)⊕a. Start visibly blank. Zero commands have been omitted. The visible total v(w) is the XOR of the letters. The plain four-state realization already satisfies this definition.

The stronger [persistence experiment](../common/README.md) tests every starting state. Four equal letters return the full state. For distinct a,b,c, each of aa, abc and abab moves it, ab differs from ba, and abc differs from every dd. These are additional comparisons about closed paths.

Under these tests the empty word, AA, ABC and BAC are pairwise distinct at any start. The order test followed by the common injective C separates the last two. Each returns the visible label. Applying the argument over the four reachable labels gives at least sixteen states. In the registered four-slots-per-label model the full tests select the regular marked Q₈ × C₂ action. See [return action](../../../obelisk-v7/research/v7/return-action/README.md), [without renaming](../../../obelisk-v7/research/v7/return-action/WithoutRenaming.md) and [registered bridge](../../../obelisk-v7/core/ObeliskV6/Bridges/ReturnRecovery.lean).

Here is what the extra coordinates mean. In ordinary algebraic product notation let a=(i,1), b=(j,1), c=(k,1), k=ij. Then

    a² = [a,b] = (−1,0)       c(ab)⁻¹ = (1,1).

The first element records the cost of exchanging order. The second distinguishes a direct contribution from the chosen composed contribution. Only two generators would tie the last bit to the visible bits. A third breaks that dependence. For chronological words implemented by left multiplication reverse the written product order. That convention matters for which triangle carries which sign.

### Three mistakes that would make the conclusion look stronger

**Counting states as operations.** The [other minimum](../../physical-minimality/README.md) uses sixteen states and thirty-two transformations. Its three central commutators multiply to the identity. In a simultaneous sign sector they cannot all act as minus one. A sector exhibiting two anticommuting operators is useful representation theory. The sector, state preparation and probability rule remain separate choices.

**Promoting one pair to all pairs.** Turn 10's common-square proof fails. For example iX, iZ and iI square to −I but the third commutes with both others. The [audit](../../../obelisk-v7/research/v7/convergence/audit/Counterexample.lean) is the correction. In the [66 normalized reusable cases](../Local.md) six pass all three direct-versus-composed comparisons and sixty pass precisely one. In that class two suffice. The exceptional pair itself carries extra ordering information.

**Dropping the discriminating test.** A semidirect rival passes the weaker returns and identifies ABC with BB. The added triangle-versus-repeat comparison excludes it in the minimum model. Under a different operational formulation, a shared preparation and matched future choices allow the crossed response after five results to characterize the regular action. Both results require their specified tests.

### The same group from delayed questions

For each allowed routing g ask for the ordered comparison h_g(w)=⊕ over i<j of B(wᵢ,g wⱼ), together with v. Concatenating u and w adds the two old answers and B(v(u),g v(w)). This proves sufficiency for later composition. Different tuples already disagree on a requested answer, so the fibre theorem gives necessity. With e even and o odd routes the [exact record size](../../../obelisk-v7/research/v7/routed-history/README.md) is

    4 · 2^(min(e,2)+min(o,2)).

Each parity class spans two independent matrices and the spans intersect trivially. Only four of the 64 menus select the quaternion group, those with at least two even choices and no odd one. Two active controls explain the even menu. They supply no prohibition on a longer program implementing an odd action.

### What the topological connection uses

The [degree-four study](../../../obelisk-v7/research/v7/convergence/README.md) evaluates the class represented by x∪x∪y∪p/2. On a subgroup of Q₈ × C₂ its restriction is nonzero exactly when the image after forgetting quaternion sign has binary rank three, equivalently when the subgroup is the whole group. The [restriction certificate](../../../obelisk-v7/research/v7/convergence/audit/Restriction.lean) checks the proper-subgroup side. Thus order sensitivity on two generators alone cannot expose this class.

The comparison with the Pauli central product found eight degree-four classes on each candidate, with respectively one and zero nonzero classes invisible on all abelian subgroups. See the [comparison record](Session.html#t7) and [calculation](/Users/will/.codex/visualizations/2026/12/17/01a281f5-850f-7e73-9c8f-3465066d166f/Pauli.md). Requiring such a class selects between these candidates. Its existence leaves the trivial choice available unless a further physical requirement detects the twist. A wall pairing, a representation and a rule for transport each carry hypotheses.

An instructive second sixteen appears here. For arbitrary future additions to an installed subgroup, its image W in binary three-space suffices to predict whether the enlarged image will fill the space. If W and W′ differ, choose a hyperplane containing one and missing a vector in the other. Adding that hyperplane separates the answers. The fibre theorem therefore needs all 1+7+7+1=16 subspaces. This record describes available operations. An element of the sixteen-element group describes an executed history. Equal bit counts hide different questions.

## 4. Why the search for a compulsory order kept recurring

[Routing and transport, turns 15–19](Session.html#t15) · [Privilege and order, 20–24](Session.html#t20) · [Overlap, 25–28](Session.html#t25) · [Availability, 29–32](Session.html#t29) · [The reset, 47](Session.html#t47)

There were three different uses of “preserves composition.” Given a history summary R, a streaming update needs equality of R to survive appending the same letter. Combining two separately compressed histories also needs equality to survive a common prefix. A transport of the marked machine must in addition send **each freshly prepared letter** to the required fresh letter. An abstract product isomorphism may move that letter by a hidden sign.

The differences have witnesses. The [rotating counter](../Arbitrary.md) identifies AA with BB yet distinguishes AAA from ABB. The [414-write circuit](../README.md) implements a visible exchange. Checking the actual borrowed histories found residue on 153 visible inputs. The [1,610-write replacement](../Permissions.md) clears the loans in its model. A [1,630-write reflection](../Composition.md) preserves a product while changing the interpretation of fresh letters. Requiring both executability in this model and preservation of the next fresh write leaves the identity and the two rotations. A one-way restriction that eliminates the offending map in a particular two-register setting also eliminates the desired rotations there. A [swap of ports](../Roles.md) does not give a nontrivial marked transport by itself.

A visible rule invariant under all renamings cannot choose one exceptional pair. The [asymmetric construction](../Privilege.md) can encode such a choice in its lifts. A live ordered encounter can also supply it temporarily. In the [formation experiment](../Emergence.md) the available distinctions went from three to six and back to two as the triangle closed. Recovering its start needed three values. A detector invariant under a hidden offset cannot use that offset to choose the next reading. [Changing contacts during formation](../During.md) can implement the two readings when the requisite choices are available.

### A clock, a count, a cause and a record

A cycle with an odd number of counted events returning to its complete start defeats a parity decoder by the fibre theorem. The [seven-round example](../Autonomous.md) returns individual loans. The [overlap example](../Overlap.md) has seven registrations and eight transfers. Under the stricter replacement by the third active label the ordered pair changes orientation at every step. In the stated autonomous setting the exact parity criterion is a [two-colouring of the graph of observable changes](../Identity.md). The definition of a counted encounter matters.

Replacing a participant by one with the same current label can still change its future responses. Conversely, preserving all available future responses gives no operational means to call that replacement new. An [omitted transfer](../Participation.md) changes a result one round later while leaving the persistent register initially identical. Registering all transfers still need not encode their schedule. Causal influence, writing a register, and recovering a cause from its endpoint are different properties.

### A necessary correction to the availability argument

Turn 29 gave an implication with no witness for its premise. AC and ABA in the [asymmetric machine](../DerivedContinuation.md) share an endpoint and disagree on whether C is available next. Both admit indefinite continuation. **ABCA and ACAB also collide in the quaternion machine** while permitting different next results. Requiring this endpoint to specify the entire next menu therefore removes the proposed winner too.

There is a structural reason. With strict overlap and two choices at every step, a fixed first result gives 2^(n−1) legal length-n words. If the endpoint reveals the last letter, invert its permutation and repeat. This recovers the word backwards. No fixed finite register can do that indefinitely. Live participants can carry information that never had to enter the endpoint.

The repair was to ask a relational question. Start two histories in the same ordered preparation with a fixed first result, and compare only cases with the same next menu. Ask whether

    F(L,R′) = F(L′,R).

Aligned pairs give equal results, opposite assignments give different matches. A simultaneous exchange of both fields changes no answer. In the [reusable sixteen-state experiment](../Review18.md), [crossIff](../Probe.lean#L606) characterizes the marked regular action using histories through five results. Four do not suffice. The matched comparison reads equality of word parities. Forcing equal lengths makes the answer constant. Independent initial assignments lose the comparison. This is exactly the kind of question a small memory can answer without reconstructing a schedule.

## 5. How a participant can become a source

[One encounter, 33–34](Session.html#t33) · [Return, 35–37](Session.html#t35) · [Vacancies, 38–40](Session.html#t38) · [Moving the division, 41–43](Session.html#t41) · [Contributions, 44–46](Session.html#t44)

The [single-encounter construction](../single-encounter/README.md) makes descendants of one pair, compares them and returns both inputs and twelve temporary registers. Of 94 writes, 88 are common to the paths. Four possible handoffs remain physically distinct. By the fibre theorem the complete route needs four possible readings while agreement needs only two. The first handoff supplies a common reference. It uses a specified network and opportunities to hand off.

The [vacancy network](../vacancy/README.md) puts the sequence into local rules. After two choices, occupancy directs the rest. The compact 16-site version needs more than occupancy for control. The 20-site version uses 19 or 23 writes according to the chosen branch. This removes a runtime clock from the construction. It leaves a graph of wires, firing conditions and atomicity. That distinction explains the next three results.

- [Sharing a reader](../exclusion/README.md) can be harmless. Two simultaneous retirements can instead empty one field. Knowing which state to restore does not manufacture an active source.
- With at least three sites per field, unrestricted wires and a diverse live start, [return for a particular batch history](../capacity/README.md) is possible exactly when both fields remain live and at least two active labels survive. For one simultaneous plan with at most one writer per destination, uniform return on every input is equivalent to an acyclic source-to-destination graph. Restore sources before dependents. A directed ring can fail while every proper subset succeeds.
- [Local staged return](../local-return/README.md) can enforce safe choices using current sources without a global cycle detector in that protocol. A different local rule can deadlock. Returning to exactly the same start erases the choice among seven branches, so a separate route record needs three bits if that is the question.

### Formation and reading use the same cancellation

Use a live opposite partner b. Write into w from a, then back into a from the newly changed w. Over visible labels,

    w′ = w ⊕ Tᵦ(a)
    a′ = a ⊕ Tᵦ(w′) = Tᵦ(w).

Thus a′ is vacant exactly when w was vacant. A third write gives w″=Tᵦ(a). This [transfer](../birth/README.md) moves a vacancy by the ordinary interaction, and nine fixed writes create exactly one visible vacancy from all 81 full inputs of a two-by-two board. The sites exist in advance. Visible zero may still carry hidden history.

A vacancy can tell a participant where to go immediately. Once refilled, it need not tell anyone where it came from. A [signed rule](../succession/README.md) permits an eight-step cycle with additional access. In the [compatibility test](../compatibility/README.md) respecting reversible redistribution, exchange and exact matches still leaves two subgroups. The starts (9,0,11) and (0,10,11) both reach (9,10,11) under the visible-source lift. A one-bit side label repairs that collision. No later deterministic operation on the common triple can reconstruct it unaided.

### When the product itself carries the missing bit

Change what a source can contribute. Let the new history be the ordered product uv of both complete histories, with the same-field source first. For distinct active quaternion lifts, u²=v²=−1 and uv=−vu. The two vacancy positions now give

    (uv)uv = −1                  u(uv)v = +1.

Centrality preserves the sign as a division is redistributed by (x,y) ↦ (xg,g⁻¹y), including the specified cyclic moves. [The product](../seams/README.md) carries the missing side without another register. It can read signed inputs that the earlier visible-source command could not. Reversing the product convention swaps the decoder. Distinguishing the original 96 ordered source pairs after arbitrary redistribution is a larger seven-bit problem.

[Grouped contributions](../extension/README.md) can align two local order conventions. Reversing both still preserves the visible evidence. [Provenance](../provenance/README.md) separates net extension from whether an extension ever happened. Even the same endpoint (9,9,10,3) and supplied counts can conceal the latter. Under unknown relative order, the [four-site exchange theorem](../exchange/README.md) gives two boards indistinguishable by the restricted future tree. A successful strategy must let the contribution act back on its producer. The working rule uses more than vacancy and supports repeated cycles. Turn 46 reports a reduced-import Lean check.

This is the first appearance of a precise resource that will recur at the end. A site that has received something can become a source in making the next distinction. The exchange proof concerns an inaccessible sign. The last experiment concerns the cost of reading visible relations. Their common feature is the direction in which a result may subsequently act.

## 6. What is irreducible?

[The challenge, 48](Session.html#t48) · [The universal answer, 49](Session.html#t49) · [Invisible memory, 50](Session.html#t50) · [All reductions, 51](Session.html#t51)

Let Kᵢ identify the inputs that record i cannot separate. The fibre theorem yields three different operations on exactly the same data.

| Question | Exact test |
|---|---|
| Must every implementation separate x and y? | No Kᵢ contains the pair |
| What answer can each implementation decode separately? | It is constant on the equivalence closure of the union of the Kᵢ |
| What answer can a joint observer decode? | It is constant on the intersection of the Kᵢ |

The middle line is just transitivity. An answer decoded separately must agree across each individual collision, hence along chains of collisions even when the machine changes at every step. The last line follows by taking the record to be the tuple. Joint availability is an extra operational question.

### The shortest explanation of the whole session

    empty   =   AABBCC      in the 432-state rival
                AABBCC  =  AA      in the quaternion machine
    empty   ≠               AA      in every strong machine

In the [rival](../common/Independent.lean) each letter advances two mod-four counters by its binary vector and acts by reflections on the relevant mod-three pair coordinates. AABBCC advances each counter by four. Its reflections cancel. In Q the three squares multiply to −1, just like AA. A common answer must follow the two equalities. An individual machine must obey the inequality. There is no contradiction. The intermediate word occupies a different place in each description.

The [general theorem](../common/README.md) uses four prefixes. Empty, AABBCC, ACBACBACBCC and ABCABCABCCC act identically on all 432 starts but traverse the four hidden Q slots above blank. Prepend them to any continuation. They still agree in the rival and cover the Q fibre over that continuation. Therefore **the strongest common answer for arbitrary completed words is visible XOR**, even with the entire transformation on all starts in the record class studied. On visibly closed words it is constant. Restoring Q from that rival costs four supplementary values per attained transformation. This conclusion needs a class containing the two witnesses, the visible output and the stated domain. Restricting admissible words or watching intermediate steps changes the record.

For a particular pair there is a stronger [criterion](../common/Pairs.lean). Close the proposed identification under equivalence, common continuations and insertion or deletion of four consecutive identical letters. If totals differ or the closure violates a forbidden comparison after a prefix, the pair is forced apart. Otherwise use the classes as states. This construction may be infinite.

### Why “discard everything unnecessary” does not recover the minimum

[An invisible coordinate](../dispensable/README.md) flips on crossings between blank and A. ABCCAB and CABCAB have identical counts and quaternion endpoint but different coordinates. An adaptive observer restricted to the specified responses cannot detect it. A reversible operation cannot collapse two full states while returning everything else identically. Discarding the coordinate in a description and erasing it physically are different acts.

There are even reachable machines of size 32·2ᵏ with no nontrivial stable merger preserving visible readback and AA persistence. At blank ACBAA advances a cyclic position by one and AA advances it by half a revolution. Any nonzero separation on a power-of-two cycle generates the half-turn. Stability propagates a proposed identification until it erases AA. Such a machine can be irreducible under its own updates while a different design uses sixteen states. An exact-origin sensor would expose every reachable position by applying the candidate inverse and testing for return. A requirement to return resources does not itself give that sensor.

On the [same 64-state boundary](../classical/README.md) there are 27 stable visible reductions. Six pass all persistence tests, including the full state. Among the ten pairs of proper passing views, nine admit no common further simplification preserving the tests. Those same nine jointly recover all 64 states. In the example one view merges a particular history with empty and another merges it with AA. This repeats the three-word argument inside one machine. The joint tuple instead has singleton fibres and needs six bits.

Thus the relevant minimum always has an object. The least memory across machines, the coarsest stable quotient of one machine, the common information across all machines and the smallest accessible experiment can all differ.

## 7. What a reversible observer can actually learn

[One chosen reduction](Session.html#t51) · [Exporting answers](Session.html#t52) · [Retaining them inside the boundary](Session.html#t53)

Start with the 64-state machine. For input bits x,y and a fair coin c, set the visible label to zero, the quaternion slot to x+2c and the extra counter to 2(x⊕y). In the [one-view experiment](../classical/README.md) one proper reduction gives x perfectly, another gives y perfectly, and each proper reduction separately hides parity under the preparation mixture. The complete classical tuple contains parity. If equivalent mixtures must receive the same hidden distribution, perfect decoding of both bits is impossible, since both hidden answers together determine parity. This is preparation contextuality relative to the stated access restriction.

Now ask what a participant can actually read. Ordinary mixed contacts see zero in every one of these preparations. Every visible future stays coupled if the other initial visible sites and choices agree. The perfect projections were mathematical functions that the specified port could not implement. Changing to a preparation with readable visible labels changes the problem.

| Experiment | Correct requested bit | What happens to parity |
|---|---:|---|
| Original hidden encoding, visible mixed contacts only | 50% | The two bits themselves are inaccessible |
| Same encoding, one chosen proper reduction | 100% | Each allowed view hides it |
| Same encoding, the two chosen reductions together | 100% | Their tuple gives it exactly |
| Different, parity-hidden preparation with reusable outputs | 75% | Even the prepared-state distributions agree between parity classes |
| Quantum parity-oblivious code for two bits | ≈85.36% | Concealment applies to the quantum state available to the receiver |

The operational benchmark comes from the [preparation-contextuality experiment](https://arxiv.org/abs/0805.1463) and the [optimal quantum code theorem](https://arxiv.org/abs/1404.5153). Probabilities here concern uniformly selected input bits and questions under the specified preparations. The one-view result exceeds the quantum value because it changes the access rule.

### An identity that localizes the obstruction

For jointly obtained guesses let p be their mean accuracy, q the accuracy of their XOR as a parity guess, and d the probability both guesses are wrong. With zero, one or two errors the number of correct answers is respectively two, one or zero. Parity is correct in the first and third cases. Averaging gives the [exact identity](../participation-bound/Bound.lean)

    2p + 2d = 1 + q.

If parity is hidden against this comparison, p≤3/4. The [29-write reader](../participation-bound/Five.lean) attains that value with a supplied preparation, a reusable partner and a clean output. If the sum of the two accuracies can fall by at most D when measured together, then 2p_separate−1≤q+D. For quantum bias 1/√2 and q≤1/2 this requires D≥1/√2−1/2, about 0.2071. If the first accuracy stays fixed, the second must lose at least 20.71 percentage points. This is a necessary condition when the sequential outputs can be compared. It does not predict the quantum optimum.

### The answer itself can keep the boundary alive

After 34 writes in the [five-site construction](../retained-contact/Carry.lean), the retained answer is the only live member of its field. C denotes x=0 and A denotes x=1. Every productive next contact needs it. The following 29 writes all use it without changing its complete state. The second right site finishes vacant for y=0 and equal to the retained label for y=1. The three working sites return exactly. On a raw visible signal both bits and parity are readable. On the separate randomized parity-hidden preparation both accuracies remain 75% and D=0.

The general mechanism is short. Use the retained active a throughout. Into d add Tₐ(s), into scratch s add Tₐ(v), then into d add the new Tₐ(s). Undo the scratch update by three identical forward writes. The visible result is

    d ⊕ Tₐ(s) ⊕ Tₐ(s ⊕ Tₐ(v)) = d ⊕ v.

Unknown scratch cancels. The partner's identity cancels. The scratch returns even in its hidden state by fourth-power return. This is the same T²=I that explained vacancy transfer. The [profile theorem](../retained-contact/Profile.lean) goes further. Given named right labels, three successive changes of the report recover all three left labels because each difference is Tₐ of one source. The scan itself is invertible.

**The infimum of unavoidable accuracy loss from retention alone is zero in this class.** An answer can be indispensable and still transmit every visible distinction. Demanding ever more faithful return of borrowed resources cannot by itself force the quantum numerical bound in a class that still admits this example.

## 8. The exact cost of letting a report participate

**New deduction and constructions made for this synthesis.** Take the five-site checkpoint with three unknown left labels, an active retained partner on the right and a visibly blank reporting site on the right. Read one bit at the end of each probe, active or vacant, then undo the entire probe. Keep the retained site unchanged throughout. A probe may read the report as a right source during its formation. Count how many probes get that permission, regardless of how often they use it.

| Fixed probes allowed to read the report as a source | Minimum total binary readings | Attaining construction |
|---|---:|---|
| None | 9 | [Original nine comparisons and exhaustive exclusion of eight](../retained-contact/search.py) |
| At most one | **7** | [Six ordinary probes and one using the report](OneReport.lean) |
| At most two, or unrestricted | **6** | [Four ordinary probes and two using the report](TwoReports.lean) |

The earlier [adaptive procedure](../retained-contact/Boolean.lean) also takes six and never needs the report as a source. It chooses later probes using earlier answers. The table above fixes all probes before the input arrives. This is a cost in binary observations with an available transcript. It excludes the cost of storing that transcript and does not minimize writes or claim autonomous execution.

### Why one such probe cannot get down to six

By `Obelisk.recovery_iff_constant_on_fibres`, exact recovery of all relations requires distinct reports for different arrangements up to global renaming. Normalize the retained site to A=(1,0). Write the three left labels as pairs (xᵢ,yᵢ) with x,y binary triples. The remaining exchange of B and C sends (x,y) to (x⊕y,y). Eight boards with y=0 are fixed. The other 56 pair off. There are 36 arrangements, so five binary reports cannot suffice.

For a probe that reads only the retained right source, every visible write adds Tₐ of a left label. Here Tₐ(xᵢ,yᵢ)=(xᵢ⊕yᵢ,yᵢ). Induction from the blank report shows its final value has the form

    (p·x ⊕ q·y, p·y)            p,q binary triples.

The coefficients may vary with the probe. If p=0 the activity bit depends only on y. If p≠0 the two linear coordinates are independent. The report is vacant on 16 of the 64 boards. Four of those 16 are fixed by the residual exchange, since y=0 and p·x=0. Thus exactly (16+4)/2=10 arrangements give vacancy and **26 give activity**.

Suppose six fixed readings identify all 36 arrangements and at least five use only the retained right source. Select five such readings.

1. If at least three have p≠0, those three columns contain 3×26=78 ones. But 36 distinct six-bit strings can contain at most **76** ones in any three columns. Only eight strings have three ones there. At most 24 have two, and the remaining four can have at most one each. The largest sum is 8×3+24×2+4.
2. Otherwise at most two of the five have nonzero p. Choose nonzero y with p·y=1 for each of them. Two different nonzero binary vectors are independent, and repeated equations agree. With no equations any nonzero y works. All five reports are now constant as x varies. There are four arrangements for this y because x and x⊕y agree up to renaming. One more bit cannot separate four answers.

Both cases fail even if the sixth reading could ask any binary question. This proves the lower bound seven with one permitted probe. It also proves that every optimal six-reading fixed protocol needs at least two probes outside the retained-source family. The proof applies to this reset, wiring and activity sensor. Extra constant labels, input-dependent probe choices or access to the hidden history change the argument.

### What attains the bounds

The new [seven-probe wires](seven.json) have lengths 3,4,5,5,4,6,14. The [six-probe wires](six.json) have lengths 4,5,5,6,8,8. Each triple is (left source, right source, destination), with left indices 0,1,2, report 3 and retained source 4. The visible update is XOR with the table in section 2. Inspect the report, then repeat each contact three times in reverse order. The forward costs are 41 and 36 contacts, with three times as many undo contacts for these implementations.

[OneReport.lean](OneReport.lean) and [TwoReports.lean](TwoReports.lean) instantiate the existing device interface. Each verifies the actual wire sequence, the pattern of right-source use, safety through reversal, exact restoration under fourth-power return and a decoder directly by `Obelisk.recovery_iff_constant_on_fibres`. The [seven-bit](decoder7.tsv) and [six-bit](decoder.tsv) tables give three outside tests, three activity tests and three pairwise inequalities. Outside means neither vacant nor equal to the retained partner.

The two new upper bounds are kernel-checked. The 78 versus 76 argument above is a written proof. The original nine lower bound is a finite computational certificate over the 35 nonconstant retained-source truth tables. The [original study](../retained-contact/README.md) reports 23,535,820 excluded eight-element menus and a separate search. No new literature priority claim is attached to this refinement.

The gain has a concrete cause. With one fixed right partner the output before thresholding is linear. When a developing report becomes a source, its value enters the next product with a varying left input. A fixed program can now compute distinctions whose selection previously required an adaptive observer. Every step is still a classical reversible update. The target and the number of arrangements stayed fixed.

## 9. Where the classical and quantum descriptions actually meet

[The opening theorem](../../../obelisk-v7/ObeliskV6/Analysis/Substrate/RadicalFlags.lean) · [Delayed fusion](../../../obelisk-v7/research/v7/delayed-fusion/README.md) · [The public record](../../../obelisk-v7/research/v7/record-future/README.md)

### The same alternating comparison has three realizations

On the visible binary plane the value B(u,v) decides whether v acts on u by the transvection u↦u⊕v. In the quaternion lift, the commutator of two lifts is the central sign raised to B(u,v). For the Pauli operators P(u)=X^u₁ Z^u₂, the identity ZX=−XZ gives

    P(u)P(v) = (−1)^B(u,v) P(v)P(u).

These are exact equations. They connect a change of classical label, order dependence in a history, and commutation of complex operators. The same B survives the change of description. The operators require a representation, and probabilities require an additional rule for states and measurements. A classical permutation machine can realize order dependence too.

There is a useful limit on this bridge. Write z=(−1,0) and e=(1,1). In any finite-dimensional irreducible complex representation of Q₈ × C₂ the ±1 eigenspaces of either central involution are invariant. Each therefore acts by one scalar sign. The four central elements can have at most two different images in one such sector. **No single irreducible sector represents both independent history bits faithfully.** In a sector where z acts as −I, e must act as I or −I. This is a written deduction from the marked group. It explains why seeing an anticommuting pair does not by itself recover direct-versus-composed provenance.

A faithful representation can use the quaternion doublet together with the one-dimensional character of the extra C₂. The first block sees z and the second sees e. Representing all elements faithfully still does not make all signs observable. A global sign on a state vector disappears from its density matrix. Comparing phases between coherent sectors or providing a separate record changes which signs are readable. This is where a physical operation would have to enter the argument.

### The memory theorem from the first turn

Let S⊆T be the initial and final spaces of questions in an alternating space. The radical of U consists of the questions in U pairing to zero with all of U. Put h(U)=dim rad U. For one independent addition v,

- h rises by one if v pairs trivially with the old radical.
- h falls by one otherwise.

Every intermediate U contains S∩rad T inside its radical. Its dimension is the persistent floor. The [flag theorem](../../../obelisk-v7/ObeliskV6/Analysis/Substrate/RadicalFlags.lean#L218) also proves sufficiency. Every unit-step walk of length dim T−dim S with the prescribed endpoint heights and respecting the floor is realized when all independent next directions are permitted. Turn 1 reports an independent check on 12,668 starting spaces and counts of 180 UDUD and 135 UUDD chains in its example. Existence of each walk and the number of flags realizing it are different questions.

In the binary Clifford reading write q=(dim U−h)/2. An up step adds one central binary label. A down step consumes one central label and creates one anticommuting pair. In either case h+2q increases by one. The observable algebra dimension 2^(h+2q) doubles. The [complete index](../../../obelisk-v7/ObeliskV6/Analysis/Substrate/CliffordCompleteIndex.lean) alone misses which kind of memory changed. The smallest example already contains the entire distinction. Starting with the line generated by A gives h=1. Adding B gives the full symplectic plane with h=0 and q=1. In the classical table A and B are still simultaneously specified input labels. In the operator realization they name incompatible questions. The same form constrains both calculations.

### Why the first and last experiments belong together

A flag allows the best exact register to be described at each stage. A delayed measurement requires one encoding **before** anyone knows the question. The last five-site experiment has the same timing issue with a different physical rule. A fixed set of probes and a choice of later probes after reading earlier bits have different costs.

In the [eight-port experiment](../../../obelisk-v7/research/v7/delayed-fusion/README.md) let a_fx=√Pr(f|x) for a classical flag f and basis state x. Exact private basis readback from a k-dimensional register permits at most k supported inputs in one flag. Each column has squared norm one. For the signed transition menu studied there, the optimized worst edge contrast is the maximum of the minimum over required edges xy of Σ_f a_fx a_fy. The requested edges matter even when they generate the same full algebra.

| Eight paths with a qutrit | Required edges | Optimal worst contrast |
|---|---:|---:|
| Adjacent intervals | 12 | √2/3 |
| Every interval | 24 | 1/3 |
| Every nonzero product | 28 | 2/7 |

Three cube vertices cover at most two edges. Five flags therefore miss a required edge. Six can attain the optimum. In the sixteen-port example with three stored qubits, [stabilizer storage](../../../obelisk-v7/research/v7/record-future/Stabilizer.md) reaches 3/14 while a coherent address operation reaches 1/4. The same menu can also distinguish available operations.

The geometric connection now has actual content. Ordered setpoints give interval endpoints. In the chosen Ising vacuum path realization the gap bits xᵢ encode charges zᵢ=xᵢ₋₁⊕xᵢ with fixed zero ends. Composing adjacent gap flips cancels the interior changes and leaves precisely two endpoint charges flipped. That chooses the edge graph in the optimization. With independent public bit noise ε, exact private readback, unrestricted quantum operations and rate R in the stated range, the [asymptotic calculation](../../../obelisk-v7/research/v7/record-future/Rates.md) gives 4u(1−u) for all intervals, where u=min{ε,H₂⁻¹(R)} on the smaller entropy branch. The two limits enter through the tighter constraint. This is a written result within the specified quantum model.

In both experiments a pair of inputs matters. Exact classical recovery demands a permitted response that separates the pair. Preserving quantum interference can demand that some flag still **overlap** on the pair. The strongest public classical separation destroys the corresponding off-diagonal term. This reversal is the substantive meeting point of the two programs. A single physical encoding must specify which distinctions become public, which remain privately answerable and which transitions must stay coherent. Ordinary deterministic recovery only addresses the first two when their answers are classical functions.

### What the remaining programs contribute

The early seven-path survey and subsequent five-program reorganization concerned several experiments. They do not all optimize one number. The [GHZ study](../../../obelisk-v7/research/v7/maudlin/README.md) reported 6, 24, 80 and 240 minimal directed configurations for three through six laboratories under the specified simulation rules. Static success can leave causal order unidentified. [Sequential records](../../../obelisk-v7/research/v7/maudlin/History.md) supply different tests. This is the same reason that next-action permission had to be named in the handoff experiment.

In the [Majorana discussion](Session.html#t6) the occupation benchmark near 1.078066 and the trace relaxation at least 1/ln 2 concern different optimizations. A state-independent reservoir term carried unchanged on both sides of a step cancels. The [follow-up](Session.html#t8) therefore leaves the coherent bound separate. The [phase comparison in turn 6](Session.html#t6) is an especially close relative of the common-information theorem. Single seam readings may leave a phase φ(s) free at every configuration. A paired reading that requires φ(s)=φ(s⊕eᵢ) modulo 2π makes it constant on each component of the graph of available flips. If that graph is connected only global phase remains. In section 6 it was the transitive closure of collisions doing the same mathematical work. Here the extra physical comparison supplies the edges. The existence of a shared calibration depends on those comparisons.

In the [geometric reconstruction example](../../../obelisk-v7/research/v7/gravity-recovery/PROVENANCE.md), a tidal distinction can persist after the instantaneous flux disappears in the supplied gravitational model. Deriving a map from the internal record to spacetime curvature is a separate physical claim. And the retrospective ninth-measurement study reported in [turn 6](Session.html#t6) had zero exact hits among nine unique predictions and 46 wins over the additive baseline in 81 rotations. Those are historical reports, without a new data reconstruction here. An exact decoder on a chosen domain says little about forecasting outside it.

The seven paths in [turn 4](Session.html#t4) became five programs in [turn 6](Session.html#t6). The most useful way to join them now is to give each one a job. The history program identifies which algebra acts. The record program identifies which questions survive. Composition and phase specify which comparisons can be performed together. Compression supplies the costs. Geometry asks which of those comparisons have a physical realization at the boundary. Each handoff needs an explicit map. A coincident dimension or the same minus sign cannot supply one.

## 10. What I would keep as the foundation

The smallest useful description of a particular experiment is an input, the operations that can actually run, a record, a family of future questions and a return requirement. Where probabilities or coherence matter, specify the preparation and the instrument too. The irreducible operational object for an exact deterministic question is the partition into equal future responses. For several alternative implementations, ask whether the aim is a forced separation, a common answer or joint access before taking any quotient.

The two strongest conclusions can be stated together. **Persistence can force distinctions without forcing one code for them. Participation can make a report more powerful without making other answers less accessible.** The first fact explains why the early minimum quaternion theorem survived the later counterexamples. The second explains why all the attempts to extract quantum disturbance from cleanup kept failing, and why those same attempts produced a sharp observation result.

The most defensible classical–quantum bridge here is the shared alternating comparison plus an explicit operational question. The bridge has a classical side with exact costs of 9, 7 and 6, and a quantum side with exact costs for retaining delayed transitions under specified encoders. The actual difference to explain is what happens when the record of a distinction becomes a participant in the next operation. In the reversible table that participation can improve readout at zero loss. In a quantum encoding a released record can suppress a specific transition. Identifying a physical rule tying those two uses of a record together would add content beyond either existing theorem. The session gives no basis for assigning the Born rule or a universal 1/√2 limit to the two fields alone.

## Reading and verification

[Every message in order](Session.html) · [All 54 editorial entries](turns.tsv) · [Message counts and hashes](coverage.tsv) · [New verification log](check.log)

The transcript ends at the [request for this synthesis](Session.html#t54). It includes the 51 user messages, 247 progress updates, 50 final responses, five pasted texts and the screenshot. The interrupted turns 41, 45 and 48 continue in 42, 46 and 49. The turn titles and editorial notes are new. The original messages retain their own Markdown, earlier claims, corrections and local links. Tool execution streams and system instructions are outside the conversational transcript. No other thread is treated as part of this one.

[archive.py](archive.py) matches the message sequence from the local conversation database against the archived session, reads the five linked text files and embeds the original PNG. It verifies round-trip equality of all 353 text items. The [ledger](coverage.tsv) hashes each turn's list of type and text pairs as compact UTF-8 JSON. The separate screenshot SHA-256 is 45f87a8e15f3d6c2d10497adda4d8bb0a5199b2dc394a9be4ba5cda869602b21. Each ledger line gives the first and last message positions in the local rollout, which also contains intervening non-message events.

The study is local and outside the live registry. Earlier proofs and counts are attributed to their linked studies or session reports. I did not rerun all earlier analyses. For the two new witnesses run `sh check.sh` from this folder with the existing adjacent study caches. [certificate.py](certificate.py) derives the decoders, checks all 192 visible inputs per construction and generates the Lean files using the Retained study's existing device semantics. The check uses Lean 4.36.0, one job, warnings as errors and the three standard axioms at most. No build or edits to v7 are needed.

The proof of the new lower bound is independent of search. For the discovery trail, [mixed.py](mixed.py) searches the four-plus-two design, [build.py](build.py) compiles its linear probes and shortens the other words, [frontier.py](frontier.py) enumerates the remaining pairs for six retained-source readings, [hill.py](hill.py) seeks one resolving probe and [reduce_one.py](reduce_one.py) shortens it. The saved wires are sufficient for independent verification.

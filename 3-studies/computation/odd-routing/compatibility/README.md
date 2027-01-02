# What does reversible retirement determine?

[Two actual launches](arrivals.log) · [Launch theorem](Launch.lean) · [Classification](Solve.lean) · [Physical witnesses](Physical.lean) · [Kernel audit](proof.log)

**Reversal alone leaves many choices. Even when a rule respects reversible changes in how histories are divided and accepts exact matches, two rules remain. The two rules return opposite initial vacancies.**

## One experiment that separates the answers

Use the actual 16-state writes with the guarded lifts A = 9, B = 10, C = 11. The packed code 0 is the identity, a completely blank register. L and R share a field. The third register is on the other field. In the table a rule is fixed for a run. The first write has only one productive destination.

| Initial L, R, opposite | After one write under either rule | After eight under rule 0 | After eight under rule 1 |
|---|---|---|---|
| (9, 0, 11) | (9, 10, 11) | **(9, 0, 11)** | (0, 10, 11) |
| (0, 10, 11) | (9, 10, 11) | (9, 0, 11) | **(0, 10, 11)** |

Any fixed continuation starting at the common state receives the same input. To determine the whole policy that restores the supplied start, a record must distinguish the two arrivals. The side of the original blank suffices. This is a one-bit identification result. Maintaining it in a run starting from either seed is an extra resource. No deterministic autonomous rule on the merged state can restore both origins.

## Three meanings of reversal

1. **Undo a single write.** Three more instances of the same write invert it on the full register. One more instance restores the visible label but reverses its signed value. If formation and retirement must be mutual inverses by a single repetition, every productive candidate in the distinct matched regime fails this demand. See [exactInverse](Physical.lean).
2. **Return through autonomous interactions.** Start with a full contact with three distinct nonzero labels. At each full visit choose L or R to retire. The only productive next write refills that same site. Each pair of writes reverses that site's sign. The two possible visits commute, square to identity and form a four-vertex square. A choice at each vertex gives a permutation exactly when opposite vertices choose alike. Each vertex has two possible predecessors, and exactly one must point into it. Four policies per square meet this condition, two that bounce and two that travel. Requiring travel forces a change of choice after either visit by the [prior necessity theorem](../succession/Necessity.lean). The recurrent states then return after eight elementary writes.
3. **Move part of a history across a division.** This is an extra consistency requirement on decisions. It changes two histories together while preserving their ordered total. Ordinary vacancy visits cannot make these changes. They retain the visible labels at full visits. A concrete rival uses the previous signed rule when the opposite register's quaternion is positive and its complement otherwise. It exchanges properly under site swap, alternates and returns, and agrees at both reference contacts. It changes its answer between (1,2,3) and (11,2,13), even though the second is a reversible redistribution of the first. See [rival and exampleContact](Physical.lean).

## Exact classification under the third requirement

Write the three full histories as x, y, z in G = Q₈ × C₂. A true answer selects L, false selects R. Exchanging L and R must exchange the answer. Require the same decision after inserting a letter g and its inverse at any of the three divisions of the cyclic word xyz. At the first division this replaces (x,y,z) with (xg,g⁻¹y,z). The letter is the existing generator 9, 10 or 11 with the visible label of the untouched participant. Use the corresponding operation at the other two divisions. No axis-renaming invariance is assumed. The cyclic order and permission to redistribute histories are supplied.

[Closed](Closed.lean) verifies that the moves preserve the domain and total and that four repetitions undo each move. The total lies in the center, so the division between z and x also works. [PathCert](PathCert.lean) assigns each triple a rank and a move to a smaller rank unless it is already canonical. Lean checks descent for all triples. [Solve](Solve.lean) uses induction to prove that every such rule factors through the total. Site exchange negates that total. This also forces the required change of choice on a physical empty-and-refill visit.

It is convenient to use the residual history r = xy z⁻¹ = −xyz. Its four values are 0, 4, 8, 12 in packed notation. Here 0 is identity, 4 the quaternion minus sign, 8 the independent central bit, and 12 their product. Exchanging the sites swaps 0 with 4 and 8 with 12. The rule must accept one member of each pair. There are four rules, with two independent binary choices.

Require that an exact match xy = z be accepted. Now only two possibilities remain.

| Rule | Accepted residuals | On A, B, C | Original blank restored |
|---|---|---|---|
| 0 | {0, 8} | AB agrees with C after projecting to Q₈ | R |
| 1 | {0, 12} | BA agrees with C after projecting to Q₈ and multiplying by the sign of the C₂ coordinate | L |

Both sets are central subgroups. Both contain the identity, are closed under composition and inverses, and exclude the quaternion minus sign. If literal equality of the entire histories is demanded, neither order at (9,10,11) qualifies. [Residue](Residue.lean) checks these claims. [Inversion](Inversion.lean) exhibits the group automorphism (q,e) ↦ ((−1)ᵉq,e) that exchanges the two choices. It preserves the visible labels and replaces each chosen generator by its inverse with the word order unchanged. This comparison changes the directed lifts. It is not a claimed symmetry of a fixed forward-only generator table.

## The forcing statement

[launchDetermines](Launch.lean#L42) gives an equivalence for each possible initial blank i. For every decision function p satisfying site exchange, invariance under the three divisions, and acceptance at the identity reference, returning seed i in eight writes is equivalent to agreeing with rule i on every full distinct contact. [launchProduct](Launch.lean#L55) specializes this to the signed product itself. The orientation of the initial blank in the table is relative to the generator labels. Merely swapping the names of the sites would swap the two live labels as well. The two supplied seeds have different active pairs.

[exchangeForcesMotion](Launch.lean#L33) derives alternation under these premises. It does not assume a clock or a prescribed list of writes. The construction is conditional on the full history interface. [The prior probe obstruction](../succession/Outside.lean) applies to a site that exports only its visible label. A common initial environment cannot extract the missing sign by adaptive probing at that interface.

## What was counted and what was proved

- The [exact enumeration](count.log) uses 384 full contacts, 96 independent sign squares. Swapping sites pairs the squares. With site exchange, reversible full visits leave 96 free binary choices, travel leaves 48, and travel with the signed projection alone leaves six. The three division moves plus site exchange leave two. Exact match removes one. The extra central coordinate being irrelevant would remove the last one.
- The pinned native algorithm ran its [original reference fixture](baseline.json). The larger generic 3-CNF encoding exceeded the deterministic work budget. [force.py](force.py) expresses equality and inequality directly as three-phase constraints with a shared third phase and two complementary ports per variable. Both phase_fold and force_graph checked the reduced cases. [Receipts](phases.json) and [counts](force.log). The fold counts include three possible choices of common phase. The phase computations concern the constraint systems, with their connection to the physical contact checked separately.
- [Core decisions](decisions.json), [local results](local.json) and the independent [arrival case](arrival.json) check finite records. The Lean proofs apply Obelisk.recovery_iff_constant_on_fibres directly to entire decision profiles. The four possibilities require two bits initially, one after accepting exact matches, and zero after the second calibration. The same one-bit separation holds when the complete post-refill state is available. These costs address identification of a compatible decision function. They do not imply the visible interaction can read or implement it.
- Run `sh replay.sh` here with the prior side-study dependencies present. This replays earlier controls, checks the pinned receipts, regenerates the finite path certificate, runs Lean 4.36.0 one module at a time with warnings as errors, and audits theorem dependencies. The work uses the shared read-only cache and has no live registry changes.

# Causal Boundary Rigidity
## The cost of forgetting an arrival

This study uses the monitored alternating hexagon of Reveal. The inputs are arbitrary vectors in six orthogonal vertex fibres of complex dimension d. A tick takes exactly one of the two alternating edges. Both participants recognize holds as well as changes. A word records which edge color moved at every tick. Monitoring and the choice of tick are supplied. A detector may use the exact support of all word effects. A single sample has no guaranteed deadline.

The source at the start was the consolidated `../lean-clock/ConfinementClock.lean`. There was no separate CoreClock.lean. The new single file imports the compiled consolidated module read-only. The old 5d proof is available through that import. The improved proof uses its definitions and lemmas, without calling its 5d visibility conclusion.

Reproduce from this folder with `sh verify.sh` using the original cache and neighboring study. Lean 4.36.0 accepted all 41 axiom reports with warnings as errors. The three allowed axioms are propext, Classical.choice and Quot.sound. The separate guarded probe also passed. The two sorted SHA-256 snapshots cover 2,995 pre-existing files in SignArrow-3e80 outside this study. No Lake build was used.

## 1. What the record forced

### The Two-Return Horizon Theorem

Write Eₙ for the sum of Kᵥ†Kᵥ over words of length n whose path visits a fourth site. Write S for the sum of the maximal vertex-resolved reducing rooms on individual three-vertex arcs. In the original fair unitary model,

**ker E₄𝑑₋₁ = S.**

The old 5d is strictly improvable. In particular a trapped state and a state outside S cannot have identical word statistics through 4d. The comparison is between states relative to their own devices. A trapped state gives zero escape probability. An outside state gives strictly positive probability by the bound. The reasoning also applies to densities via their supports.

**Proof.** After two moves inside a fixed arc a center start must be back at the center. The nested spaces of center inputs surviving 2n moves lie in dimension d. Equality at one step propagates by taking the same two-step preimages, so by n=d they stabilize. An endpoint needs at most one additional move. This proves the fixed-arc bound 2d+1. The Lean declarations are `midStep`, `midStable` and `bridge`.

Now work perpendicular to S and localize at one site. The parent proof shows that both operations preserve zero escape probability. A switch fixes one arc. If at least 2d+1 moves remain, a nonzero switched branch would be in its stable room and perpendicular to it. Thus, following a selected nonzero first branch, the initial edge is forced through move 2d−2. For d=1 this last requirement is empty.

Unitarity and hexagon routing let us lift that first branch to an input y at its original vertex i producing this branch alone. Indeed, for a different input vertex, the two output neighborhoods share at most one vertex. Orthogonality of whole outputs thus forces orthogonality on that overlap. The inverse image of the selected component lies at i. This is `liftMove`.

On the initial edge let Bₖ be the inputs at i forcing 2k moves on it. B_d vanishes by fairness. Equality of successive spaces propagates. Since B_{d−1} contains y, B₁ has dimension at least d−1. Let W be the inputs forcing just the first move. If W is the whole fibre, switching at i is impossible. Otherwise B₁ = W. Then every arrival from i along that edge must return immediately, by lifting it to W. Switching at the opposite endpoint is impossible. Thus in either case only one center is possible. All the remaining words lie in one fixed arc, including the lifted first move. The fixed-arc bound puts y there. Its selected branch is therefore zero, a contradiction. See `pairCap`, `oneExit`, `oneWay`, `fourResidual` and `fourVisibility`.

The dimension comparison in `exactHorizon` gives an exact per-device test. Take the first n with nullity Eₙ equal to nullity E₄𝑑₋₁. Earlier equalities between consecutive nullities need not certify stabilization. Both local algebras contain the projector by `localFour`.

### The Permutation Delay Theorem

On permutation devices the sharp uniform escape horizon is **2d+1** for d ≥ 2. Before leaving a fixed three-site arc, a path alternates center and endpoint. If 2d+1 moves fit, at least d+1 occurrences are at its center. Two have the same internal slot. Reversibility puts the original input on the repeating cycle. The same argument applies to each basis component because a permutation keeps different inputs distinct. This upper bound also follows from `bridge` on each deterministic trajectory.

For the matching lower bound concatenate site strings, with exponents denoting repetitions. Set

    P = 0 1 2 1 (0 1)^(d−2)
    R = 0 5 4 3 (2 3)^(d−1) (4 5)^(d−1)

Take separate cycles P and R in one device, and the single cycle PR in the other. Slots are distinct occurrences. Each site occurs d times, all joins follow legal edges and each cycle uses at least three vertices. Start at the first slot of P. The first 2d moves agree, including the arrival at 0. The next destinations are 1 and 5, and only the second path has now seen a fourth site. This gives a written all-d lower bound for arbitrary unitary devices as well. The d=3 instance is kernel-checked in `Lower`. `validate.py` independently checks the family through d=100.

| Horizon at d=3 | Exact word test on this pair | Extra binary probes |
|---|---|---|
| d = 3 | collision | 1 |
| 2d = 6 | collision, ABBAAA | 1 |
| 7 | ABBAAAA versus ABBAAAB | 0 |
| 3d = 9 | separated | 0 |
| 4d = 12 | separated | 0 |
| 5d = 15 | separated | 0 |

The local memory witness needs six advance actions because its initial observation already shows move one. The local recovery tool uses the entire prefix. The 3d row concerns this pair only. For arbitrary coherent controllers the proved interval is **2d+1 ≤ H(d) ≤ 4d−1** for d ≥ 2. Sharpness of either endpoint in that class is unresolved here. At d=1 the escape horizon itself is exactly three. A clockwise scalar six-cycle visits its fourth site at step three, so its two-step escape effect vanishes while S is zero. The upper bound gives the converse. This is a statement about the escape effect, even if a promised trapped input does not exist for that device.

## 2. What it did NOT force

### The Invisible Fork Theorem

Keep the routed hexagon, the observed tick and the prohibition on permanent single-edge motion. Replace U by a trace-preserving instrument. In this section a fixed-arc room means the maximal subspace supported on that arc invariant under every monitored branch. This is a forward survival definition. A reducing subspace would impose a condition on the past as well. The two concepts agree in the parent unitary model.

There are nine active slots. Their vertices in slot order are

    slot     0 1 2 3   4 5 6 7   8
    vertex   0 1 2 1   0 1 0 5   0
    clock    − + − +   + − + −   0

Slots 0–3 and 4–7 run around separate four-cycles in increasing order. Slot 8 feeds slot 1 with probability 9/25 and slot 5 with probability 16/25. Each arrow i→j has its own Kraus matrix √p |j⟩⟨i|. In particular the two exceptional amplitudes are rational. The outgoing squares sum to one at every source. The two cycles occupy distinct arcs centered at vertices 1 and 0. Every path switches. The fork cannot belong to any one fixed arc because its two futures jointly visit 0,1,2,5. Individual arrow Kraus matrices isolate the input coordinates, so no interference can remove this obstruction. The sum S of the fixed-arc rooms is exactly the first eight coordinates.

The preparations are the mixture of 0 and 4 with weights 9/25 and 16/25, and the pure slot 8. Both are at vertex 0, take the same first edge to 1, and then have exactly the same density matrix

    (9/25)|1⟩⟨1| + (16/25)|5⟩⟨5|.

The pure superposition (3|0⟩+4|4⟩)/5 has the same output, so even input purity does not fix the collision. Any subsequent experiment on the system alone has identical statistics for the two preparations under the same channel. The monitored vertex or move record including time zero cannot separate them. Environment readout, intervention on the hidden fibre before the first tick and tomography at time zero are additional probes. No such access was supplied.

**Two channels, one pure input.** Let p denote that superposition, t the fork, and W = I − |t−p⟩⟨t−p|. This self-adjoint unitary swaps t and p within vertex 0. Compare Φ with Ad_W ∘ Φ ∘ Ad_W on t. The second geometric room is WS and contains t. The first excludes t. W fixes the two first destinations. After that, W commutes with every vertex measurement, so the conditional state after each word in one device is the W-conjugate of that in the other. All vertex histories coincide. Arbitrary interventions on the hidden fibre of the two different channels need not coincide. The exact native `sameInput` run checks the common output. The conjugation argument is a written deduction.

The nine active slots are sufficient. To realize six equal fibres of size four, put the remaining 15 basis states at the missing vertices and route each by its own Kraus arrow into a neighboring active cycle slot. For vertices 3 and 4 use destinations at 2 and 5 respectively. Choose destinations at 1,0,1,0 for extras at 0,1,2,5. Each new path enters a fair cycle, and reachability from the original inputs is unchanged. The native core instead uses seven inactive identity padding slots solely to meet its power-of-two matrix format. Those slots are excluded from the geometric claim.

### The Clock Leakage Theorem

Pinching along the two local label systems is linear and needs no inverse. For each routed Kraus representative Kₐ its A part equals the right pinching and Kₐ minus the left pinching. A bare CPTP map supplies no canonical single U_A. Unitary mixing of the Kraus index changes the representatives. The instrument of summed A-branch probabilities is independent of such mixing. Access to a Kraus operator algebra is an additional choice.

For the displayed signed clock Z, the adjoint action on the two cycles is exactly −Z. On slot 8 it is 9/25 − 16/25 = −7/25 while Z₈₈ = 0. **No scalar λ works globally** for this zero extension. This example even has a different extension with value +7/25 at the fork that flips exactly. Thus failure of the specified projector clock does not rule out all negative eigenmodes. If holds are admitted as well, the mixture of a flip and a hold with hold probability p gives eigenvalue 2p−1. This is a supplied noise law.

The Lean fork proofs check Kraus completeness, the density collision, four-periodic successors, the arc and edge tests, and the rational diagonal clock calculation. The pullback on diagonals is written as its explicit transition formula. The same-input conjugation and full equal-fibre embedding are not separate Lean instantiations.

## 3. Exact minimum repair

### The Restricted Inflow Theorem

For a routed finite monitored instrument let N be the inputs annihilated by every fourth-site word, at every length, and S the sum of the individual forward arc rooms. Then S ⊆ N and every monitored branch B maps N into N. A bad suffix is already bad with a prefix. Under the finite-switch condition below,

**N = S if and only if every B preserves N ∩ S⊥.**

Equivalently the exact witness for failure is one nonzero matrix block P_S B P_{N ∩ S⊥}. This tests inflow only from the ambiguity left by the record. It is weaker than demanding global reversibility.

Here are the hypotheses behind the equivalence. Use branches resolved by start vertex, move and Kraus index, retaining the starting site in the path calculation. Require a nonzero switched descendant for every nonzero all-covered input. In finite dimension this follows from the same exclusion of a vector certain to repeat a single edge forever. If no switch had nonzero weight, some nonzero first branch would force that edge for every subsequent length. After a switch, three sites have been visited. Every nonzero continuation stays in their unique arc, so the descendant belongs to S. This derives the progress premise of `exactInflow`. With N ∩ S⊥ invariant, a nonzero vector there would have a nonzero descendant in both S and S⊥. Conversely if N = S the tested subspace is zero. This last equivalence is formalized abstractly in Lean.

A faithful stationary density of the **monitored** channel is a sufficient witness. Forward invariance of S and trace preservation give Φ†(P_S) − P_S ≥ 0, with lower block the sum of squared inflow blocks and zero off-diagonal blocks. Stationarity makes its expectation zero, and faithfulness makes it vanish. For example, a dephased permutation is irreversible yet unital and has this certificate. Purity of one input cannot replace the condition. In the fork example N is the whole active space, S has codimension one, and the missing direction flows completely into S in one tick.

**Record cost.** On the two preparations, the binary target is membership versus nonmembership in S. Equal post-tick states force the same decoded answer. The theorem `Fork.repair` instantiates `Obelisk.recovery_iff_constant_on_fibres` and proves that an auxiliary record works exactly when it separates the two inputs. Two symbols suffice. Measure the pre-tick effect |8⟩⟨8| and retain the result. The decoder returns membership for zero. For the same-input channel pair the repair instead needs a device-dependent bit or a calibrated hidden-fibre probe. The common input alone cannot label its channel. For the reversible pair `Lower.minimum` gives the identical two-symbol criterion at depth six. The seventh move attains it. The binary cost concerns each stated two-case experiment.

**Receipts.** The executed scripts are `run.py`, `Native.py`, `conjugate.py` and `validate.py`. Native core requests and exact reruns carrying the returned expected digest are under `runs/`. The local suite supplies memory, recovery, analyze, numerical quantum and stochastic checks. The independent local quantum fork check combines the eight cycle arrows in a single partial permutation because of its Kraus-count cap. It agrees on the two diagonal inputs, not on arbitrary coherent states. The native Kraus run uses all arrows. `Probe.lean` exercises the guarded continuation theorem separately. The prior Reveal and rational clock replays matched. The neighboring opposite-pooling aggregate check reported a source hash difference for IndexEntropy.lean versus Governor.zip. Its three arithmetic checks matched separately. The saved outputs in fixtures carry that narrower scope. No success is claimed for that aggregate source audit.

## 4. Next foundational reduction

The remaining question is whether a coherent controller can delay escape beyond the deterministic 2d+1 bound. Any witness must use both possible arc centers on viable branches. A single fixed center already stabilizes by 2d+1. A precise search target is a device with nullity E₂𝑑₊₁ strictly larger than nullity E₄𝑑₋₁. The formal rank test makes that inequality an exact certificate. The 3d test remains open for the full coherent class. This study excludes 5d sharpness and distinguishes inevitable geometric confinement from a transient that imitates it indefinitely.

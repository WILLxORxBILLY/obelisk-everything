# What must already differ before two outcomes can differ?

## The exact implication

Take histories X, an earlier reading R and a later target T. Directly by [Obelisk.recovery_iff_constant_on_fibres](/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean),

    T(p) ≠ T(q) implies R(p) ≠ R(q) for every p,q
    if and only if T can be decoded as a function of R.

Thus for the full state and its realized successor the proposed law is precisely single-valued evolution wherever an event occurs. It does not follow from the existence of comparisons. Even a single-valued partial map need not act everywhere. The [previous continuation argument](Continuation.md) additionally needed a finite nonempty set with an internal predecessor for each state.

The directed exchange is single-valued once the acting and receiving positions are specified. With actor a, target b and outsider k, the new comparison is G(b,k) XOR G(a,k). Two different answers require a difference in at least one input bit, for this same directed operation. A newly positive comparison can nonetheless appear. Keep separate the birth of a link, the existence of multiple allowed outcomes and which one occurs.

## An identical past with distinct possible futures

Use the [eight-position start](Branch.md) with row masks 102,121,193,130,34,211,167,108. Execute 0 on 1 and 1 on 2. The entire prehistory is the same. The only forward candidates are 2 on 3 and 2 on 4. The graph currently has 15 edges. In both cases the actor has degree 5, toggling four outside links. Target 3 shares two neighbors with the actor and loses two while gaining two. Target 4 shares one and loses one while gaining three. The resulting graphs have 15 and 17 edges respectively. No renaming identifies them.

Directly by Obelisk.recovery_iff_constant_on_fibres the common past fails to determine this edge count. Any supplement must separate the two instances. A binary choice suffices, so exactly two values are needed for this particular question. This does not specify how a choice gets made. The two targets already differ in their relation to 2. The new fact is which possible interaction occurred. A deterministic policy choosing either by their different overlaps is also consistent with the common preparation.

More generally, if a symmetry of the current graph carries one directed opportunity to another, relabeling commutes with the exchange update. Those two outcomes are isomorphic. Hence genuinely different anonymous outcomes must already have inequivalent **opportunities**, even when the **states** before choosing are identical. For example two interchangeable leaves can acquire different roles if one is targeted. The two choices remain isomorphic. An anonymous deterministic rule cannot uniquely select one of two exactly interchangeable leaves.

## Ruling out a hidden change of charge over a lap

The repeating 24-exchange trajectory is the unique infinite continuation under the specified forward handoff. Write each current charge as a binary combination of the eight starting charges. Start with unit coefficient rows and at each step XOR the actor row into the target row. This accounts for all charge components, including directions invisible to the active population.

| Exchanges | Coefficient masks in position order |
|---:|---|
| 0 | 1, 2, 4, 8, 16, 32, 64, 128 |
| 24 | 167, 62, 237, 197, 203, 225, 180, 51 |
| 48 | 166, 60, 233, 205, 219, 193, 244, 179 |
| 72 | 1, 2, 4, 8, 16, 32, 64, 128 |

The comparison graph with the pending contact returns every 24 steps. The full formal transformation first returns after 72. Independent initial charges realizing the graph exist by the paired-coordinate construction in Branch.md. Dependent realizations can return earlier. After any number of 72-step laps, both histories can make the same two further exchanges, then take different legal contacts at the same fork. The entire common past can be arbitrarily long, even extended indefinitely backward by the returning orbit. The repeated orbit is an available history, not a mandate to depart it.

## How much information would deterministic reproduction require?

Fix the visible preparation. Include every legal forward path until it stops or reaches H exchanges. Observe the successive anonymous graphs, one snapshot per exchange. A shorter trace records a stop. Single trajectories and the collection of all possible ones are different prediction tasks.

There are 32 binary and four ternary forks among the 160 reachable pointed states. At **every** fork the children yield different anonymous graph observations after acting. A certificate assigns each vertex the sorted multiset of degrees of its neighbors, then takes the multiset of those profiles. Lean encodes each multiset in base nine with no carry. At the first divergent exchange, this observation distinguishes the two histories. Hence counting paths gives exactly the number of observable traces, without names or access to the chosen edge.

Write F(H) for that number. At one exchange F=1. With more exchanges a terminal contact contributes one trace, otherwise sum the children's counts for the remaining horizon. Lean checks F(24)=37 and F(72)=117. To see the general law, split a path at its first departure from the 24-cycle. All exits from one lap lead to 40 distinct terminal histories in total. The off-cycle trees are disjoint because each pointed state has exactly one predecessor. Each exit takes at most ten further exchanges by the [branch certificate](Branch.lean). Thus for H ≥ 10, a horizon of H+24 includes those 40 complete exit histories plus the traces of H more exchanges after an uninterrupted lap. This proves

    F(H+24) = F(H) + 40   for H ≥ 10
    F(24k) = 40k − 3      for k ≥ 1.

Directly by Obelisk.recovery_iff_constant_on_fibres, any initial supplement determining the trace must distinguish all F(H) targets. Conversely the trace index itself suffices, with a fixed decoder for that horizon. These are exact initial alternatives under unrestricted deterministic decoding. They are not bounds on space for running the decoder.

| Horizon | Initial alternatives | Fixed-length binary bits |
|---:|---:|---:|
| 24 | 37 | 6 |
| 72 | 117 | 7 |
| 144 | 237 | 8 |
| 216 | 357 | 9 |

No closed deterministic extension with a fixed finite number of initial possibilities can reproduce the whole menu across all horizons. An unbounded departure index, or later input, can supply the missing choice. The growth is linear in alternatives, logarithmic in bits. There is no positive asymptotic bit rate forced here. If only the infinite path is required there is a single trace. Nothing in this calculation establishes physical randomness or forbids a deterministic realization of one actual path.

[Lean certificate](Antecedent.lean) · [Replay script](verify-antecedent.sh) · [Independent arithmetic](antecedent.py) · [Results](antecedent.log) · [Lean version](antecedent-lean.log). General arguments about symmetry and arbitrary horizons are written proofs.

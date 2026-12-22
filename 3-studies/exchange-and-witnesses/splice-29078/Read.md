# Which exchanges come from future equivalence?

[Interactive 3 × 5 reconstruction](View.html) · [Lean lemmas](Boundary.lean) · [Study](study.py) · [Execution log](study.log) · [Coupled certificate](Coupled.lean)

## The question left by the sessions

The December 18 [ontology discussion](file:///Users/will/.codex/sessions/2026/12/18/rollout-2026-12-18T04-57-34-01a288cc-d32f-75f3-a792-fdf4486cb123.jsonl#L3706) records “the dualities emerge.” The continuation separates [retaining information](file:///Users/will/.codex/sessions/2026/12/18/rollout-2026-12-18T08-49-46-01a288cc-d32f-75f3-a792-fdf4486cb123_01a289a1-6948-7942-a72f-edbe90d4607f.jsonl#L2061) from an explicit memory object and recovers [the port constraint](file:///Users/will/.codex/sessions/2026/12/18/rollout-2026-12-18T08-49-46-01a288cc-d32f-75f3-a792-fdf4486cb123_01a289a1-6948-7942-a72f-edbe90d4607f.jsonl#L2223). In the [December 19 session](file:///Users/will/.codex/sessions/2026/12/19/rollout-2026-12-19T16-42-13-01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.jsonl#L9043) the configuration itself carries a derivation. The [metric study](../metric-29078/Read.md) adds exchange on two copies.

[PortGraph](../../obelisk-v7/core/Obelisk/Readings/Games/PortGraph.lean#L9) and [Hypergraph](../../obelisk-v7/core/Obelisk/Readings/Games/Hypergraph.lean#L11) use given incidences. [Interchange](../Obelisk-Question-Histories/forcing/grouping/Interchange.lean#L14) assumes splitting of comparisons in each argument. [Reuse](../reuse-boundary/README.md) already showed why identifying a transformation need not provide an executable word. [Shared identity](../identity-arrow/README.md) gives the equivalence closure operation needed below. [UnifiedDots](../fundamental-9d56c052/lean/UnifiedDots.lean#L288) separates forward compatibility from reflection of equality. These distinctions matter here.

## Three levels of substitution

Take a fixed initial state, a finite vocabulary of total deterministic actions, all finite words including the empty one, and the given readings. Write u ~ v if every common continuation gives the same readings. This is a right congruence. It guarantees replacement of a complete past at the current cut. Replacement in arbitrary left contexts requires the stronger test pu ~ pv for every prefix p. For example, from initial bit 0 the empty word and reset-to-zero agree forever. Prefix both by set-to-one and they differ.

The cut studied below means an exact product of independently acting families, relative to this vocabulary. It need not capture every geometric boundary or a subsystem with a coupling that changes both sides. If histories can be illegal, deleting actions may be illegal too. The results use total actions. Adding an error outcome changes the question.

## A test using only the language of histories

For a partition P of the letters let u|B keep just the letters of block B in order. Test

    u ~ v    iff    for every B in P, u|B ~ v|B.                         (1)

Equality on the right uses the original full continuation menu, even after deletion. The forward direction says deleting other participants leaves a well-defined local state. The reverse direction says the collected local states lose nothing.

**Product theorem.** (1) holds precisely when the reachable quotient is a product of reachable local systems in which each letter acts on its own block alone. A local transition is well defined by right congruence. Map [u] to the tuple of [u|B]. The two implications give well-definition and injectivity. To realize any tuple, concatenate the corresponding local words. Projecting this concatenation onto each block recovers its selected word. This proves surjectivity without postulating exchange. Conversely in such a product, keeping only one block evolves just that component with every other one at its initial value. Equality in the product is exactly (1).

For two sides the unique substitution is

    P([u],[v]) = [(u|L)(v|R)].

P(x,x)=x and P(P(x,y),P(z,t))=P(x,t). Consequently (x,y) ↦ (P(x,y),P(y,x)) is an involution. Realizing a state from the origin and transforming two already running copies are different operations.

**Discovery without a supplied split.** If partitions P and Q pass, apply the Q equivalence to each projected pair in the P equivalence. Successive deletions keep exactly the intersection of the two blocks. Hence the common refinement passes. The single-block partition always passes. A finite vocabulary therefore has a unique finest valid partition. A constant letter can give a one-state factor. Count only nonconstant factors as participating sides. A joint action added to the vocabulary can change this partition even if it was expressible as a word before.

**Finite implementation.** On the reachable future quotient, to form the left report identify x with b(x) for every right letter b. Close under equivalence and under applying every common action to equal states. This is the least such congruence. Its classes give the richest autonomous left report ignoring the right. Indeed any autonomous report ignoring b identifies these pairs and respects each closure operation. Compute the right report symmetrically. In either quotient one can delete the silenced letters anywhere in a history. Thus joint separation implies (1), since equality of left-only words implies equality of their left reports, and equality of original states gives equality of projected reports on both sides. More explicitly, if two original states agree, their left projections agree on the left report and both have the initial right report, so joint separation makes the projections equal. Conversely any product decomposition provides two separating reports and these finest reports refine them. Surjectivity follows from the word construction. The program also tests for missing cells, necessary for arbitrary state sets without one generating origin.

## Where persistence enters

The untouched report is conserved under all words of the opposite family. Each active local transition f preserves all distinctions in the full state exactly when f is injective on its attainable local states. For necessity choose the same complementary coordinate for any two local inputs. For sufficiency apply separation. This is exact recovery, with the stronger no-fading question of the [metric proof](../metric-29078/Read.md) still distinct on continuous spaces.

**Counterexample.** From 00, allow set-left-to-zero, set-left-to-one and toggle-right. Read both bits. Every state reaches every other, every substitution exists, and the two families commute across the cut. Set-left-to-zero merges 00 and 10. Core charges one binary probe to restore that distinction. The untouched right bit costs zero. Even conditional preparation of either left value is possible, while the old left value can be destroyed.

**A return at one state becomes a universal inverse.** Suppose the forward action from one origin o reaches every state. For a central word a (commuting with all words), if a word w restores o after a and w commutes with every word, then for any x=t(o),

    w a x = w a t(o) = t w a(o) = t(o) = x.

In a commutative action monoid with every state reachable from every other this works for every a, without counting states. Even without global commutation, a return word within one autonomous block that undoes the step on the entire block automatically works in every complementary context. For a single generator on each side of a product, strong connectivity supplies the return and commutation follows from the split. The counterexample breaks within-side commutation. For finite X the resulting permutations preserve the entire future separation of the previous study. For arbitrary infinite profiles, a real inverse in the menu also forces equality of the supremum distances by nonexpansion both ways.

**Relative control.** In a transitive commutative family, if two words agree at one state, they agree everywhere by the same transport argument. For each x,y there is exactly one induced transformation sending x to y. Its inverse sends y to x. The controller therefore needs only this relative transformation, independent of the absolute origin. For m states there are exactly m such transformations. A deterministic controller selecting a pair of fixed words needs at least m choices, since fixing the first input and varying the second requires m outputs. They suffice. Without any cross-copy information the first output depends only on the first input, which rules out nonconstant exchange. This also proves why a classical controlled exchange cannot be inferred to be coherent on amplitudes.

## Experiments

[Cycle3_5.obl](Cycle3_5.obl) is regenerated from the prior contact rule using the original two send families. [study.py](study.py) takes the 14 contact columns and their two native successors, discards phase coordinates and reconstructs the equivalences. Present wires separate all 15 profiles. The ring constructor supplies the two action names and builds the test instance. The quotient algorithm has no access to its phase labels. [Split.obl](Split.obl) checks that the recombined readings recover each wire and that each local update is reversible. The Python checks verify equality of the untouched bits. Core gives minima 2 and 3 among the respective invariant contact probes.

The 3 and 5 cycles require 3 and 5 controller choices respectively. Equality after a fixed lag selects one offset class per test, so 2 and 4 such nonadaptive probes suffice and are necessary. With individual bits of a supplied offset code the minima become 2 and 3. Core checks one representative per lag. [ThreeControl](ThreeControl.obl) and [FiveControl](FiveControl.obl) check local pairs. Python verifies every pair of full configurations. Counts are for the stated probe menus. The reciprocal positive sends return the swapped pair in 0 or m total sends. The displayed offsets use the cyclic numbering.

[Coupled.obl](Coupled.obl) tests flips 10, 01 and 11 on two bits from 00. The output for letter parities a,b,c is (a XOR c, b XOR c). The empty word and abc agree, yet retaining any single letter separates them. Every two-letter subsystem splits. The complete system has one block despite exact reversibility. This is the same odd dependency that blocks common binary reversal in the [clock study](../clocks-29078/Read.md). An even dependency can obstruct splitting too, e.g. three independent binary flips plus their sum. For binary translations the general rule is that every inclusion-minimal zero sum must lie within one block. Necessity follows by projecting a minimal dependency. For sufficiency repeatedly remove a minimal dependency from the zero sum of the two histories' parity difference. All removed sets lie within blocks. This proves (1). An odd dependency tests grading, a crossing dependency tests decomposition.

The hidden-bit example lets two families flip their private bits and each also flip a shared third bit. The two local reports miss one bit. The missing-cell example uses only 00,01,10 and two local resets. No single origin reaches all three. Finally all ordered pairs of maps on three and four labelled states were enumerated. Of 8 and 42 commuting strongly connected pairs, 4 and 24 respectively failed joint separation. Reversible motion alone cannot select a product.

## Scope and replay

Run bash replay.sh and node test.cjs here. The latter exercises all 450 exchanges and returns using a DOM stub. The [Lean source](Boundary.lean) checks conditional uniqueness, overwrite and involution, local injectivity in both directions, commutation, inversion by transport, refinement and pasting. The general representation argument and binary dependency proof are written above. [Coupled.lean](Coupled.lean) is generated by the language certifier. No claim of literature priority or a physical derivation of an amplitude swap is made.

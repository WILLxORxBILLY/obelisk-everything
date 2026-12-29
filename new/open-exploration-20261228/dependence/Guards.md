# What happens when the comparisons themselves control the next move?

[Lean proof](Guards.lean) · [Sharp order of witness length](Length.md) · [Three-factor crossing](Three.md)

Use the positive ordered contacts of the archived [Native.turn and Native.legal](../../../3-studies/memory-and-records/continuation-readout/actual/Native.lean) on a finite set of positions. Write G(i,j) for the internal comparison of i and j, symmetric with silent diagonal. Every positive directed contact i→j is admitted. It turns j by i, toggling the links between j and the other neighbors of i. Everything else stays fixed. The active link remains positive and the same command restores the old table. This is also the change of pair comparisons under replacement of one factor by its positive F18 turn.

Two resulting tables have the same possible futures exactly when they are identical. The table determines all updates and the one-letter permissions recover every entry. This uses **only information the expression needs for the next step**. All comparisons are needed in the sense that the complete permission function must be correct. No separate payload or external sensor is required.

**Theorem.** For any positive i→j the following are equivalent.

1. Every pair of experiment words legal both before and after that contact, and distinguishable by possible future contacts before, is still distinguishable after.
2. The permission table is unchanged.
3. The actor i has no neighbor other than j.

Every step changing the table also creates a new distinction, by the same theorem applied to the reverse step.

## Proof

Only the implication from 1 to 2 takes work. Choose another neighbor k of i. The two tables disagree on k–j and agree away from j. If necessary make i→j on both as a common preparation to put k–j in the **before** table only. The two experiments below always start from the original before and after tables and include this preparation if needed.

For each position l outside i,j,k linked to k, erase the k–l link on both sides as follows. If i–l is absent, use k→l to create it. Then i→l removes k–l. No contact depends on the disputed link. Every request is positive in both experiments. The process never touches k–j or i–k, and never disturbs a k-link already cleared.

Now compare the preparation alone with the preparation followed by k→i. The extra command is legal on both sides. Before the original step it toggles i–j since k still sees j. After the original step k sees only i and so it changes no entry at all. The two after results are identical. The before results disagree on an actual permission. If a nonempty pair is desired, first prepend two copies of i→j to both experiments. This restores both starting tables. ∎

A smallest witness starts with a triangle. Let 1 act on 2. The result is a path centered at 1. The tests “stop here” and “let 2 act on 1” differ at the triangle and agree at the path. The latter contact is positive even on the path. [Three factors](Three.md) avoids even a comparison-invisible command.

## Consequences

* Any expression with no isolated participants and at least two neighbors per actor must lose capacity on **every** first act. If an interacting pair is required to have a joint consequence itself comparing positively with both parents, every occupied edge is in a triangle, so this applies immediately. For example the complete binary comparison plane on its three live points satisfies even reciprocal joint dependence.
* A nontrivial preserving execution in the permission state is impossible under this law. A leaf actor can perform a legal update without changing the table. A stored list of actual factor values may well change under that same contact. The theorem is for the complete permissions, which are exactly the future questions needed by this law.
* This conclusion is specific to internal **moving** actors. When a single target is turned by a menu of fixed actors, any word positive from two starts translates both targets by the same sum. Equality of the target values after two such words then cannot depend on the start. Including silent requests in that different problem leads to the [earlier criterion](../preserve/Turns.md).

## Verification

[Guards.lean](Guards.lean) generalizes the three-position Native.turn formula from blob 9c708035f83a4ccaa7bb25d3be7bbea70792a90e to any type with a finite covering list. It checks equality of legal languages, the common preparation obstruction, the equivalence for all common positive words and the exact leaf test. The file uses Lean Std only. The archived project is not imported. [Length](Length.md) gives the separate written bounds and an independent search.

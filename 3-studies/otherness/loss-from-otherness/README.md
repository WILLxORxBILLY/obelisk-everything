# Does otherness have to survive loss?

[Interactive diagram](index.html) · [8100 px](gap.png) · [Vector](gap.svg) · [Checks](check.log)

A static relation can have a well-defined identity even when every position is essential in some configuration. Here identity means invariance under renaming positions and reversing the answer labels. Omission means restricting a table, with no time, destructive act, replay or stored backup. All statements concern one binary answer per position at one probe. The indexed record keeps which remaining positions agree. The anonymous record retains only the unordered sizes of the two sides.

## The Indispensable Position Theorem

Take the target “do any two answers differ?” This question needs no ordering or answer labels. For any chosen position i in a family of at least two, compare unanimity and disagreement at i alone. The readout of all pairwise comparisons away from i is identical. The target differs. Thus the distinction is meaningful while any chosen position can be essential. The witnessing configurations can depend on i.

[Loss.collision](Loss.lean) applies [Obelisk.recovery_iff_constant_on_fibres](Recovery.lean) to this reading and target. [Loss.one_edge](Sharp.lean) applies it to the same reading plus the comparison between i and any fixed surviving j. That one bit restores even the full split. The collision gives the matching lower bound. This is the cost when the omitted position is specified for the repair, not a universal bit saved in advance.

For a finite set with every binary assignment allowed, a target recoverable after omitting any one position must be constant. Two configurations differing in only one answer have the same surviving record after that omission. The fibre theorem forces equal target values. Connect any two configurations by changing their finitely many differing entries. This argument requires no chronological process. For a nonconstant anonymous target, renaming moves a collision to any specified slot. See Loss.finite_edit, finite_rigidity and every_slot. This is a worst-case theorem, not a claim that loss alters every instance.

The full family is a stated scope. [Native.realizes](Native.lean) shows that such families occur at actual probes of the earlier absence construction, even for infinite index sets. This does not say that every table realizes every configuration or that the table of probes is countable.

## The Gap Theorem

For n finite, let k denote the smaller side size. Restrict the legal inputs by any predicate on k. Supply only the smaller side size after one omission. A target f(k) survives exactly when it is constant on each consecutive run of allowed sizes. [Gaps.exact, interval and missing](Gaps.lean) instantiate the fibre criterion. Only neighboring sizes can collide, and any legal neighbors k and k+1 share the survivor k | n−1−k. The connected run containing k is therefore the finest recoverable label. The restriction on configurations provides the separation.

For example, if unanimity is possible and there are at least two positions, the presence of disagreement survives every single omission precisely when no legal configuration has a singleton side. [Loss.singleton_iff](Sharp.lean) also treats indexed records and an arbitrary set of legal configurations. In the viewer, enable 1 | 7 and watch both groups join.

Compare [Repair.exact](Repair.lean) from the previous investigation. A bit chosen in advance to recover the original anonymous size after one loss must DIFFER across every neighboring pair. A target that survives unaided must AGREE across every neighboring pair. Both conclusions follow from the same collision. The recovery tasks differ.

## The Inexhaustible Split Theorem

For an unrestricted countably infinite family, keep the indexed comparison record after any specified single omission. Require the target to ignore all renamings and answer polarity. Then every surviving target is a function of just one bit.

    Do both sides contain infinitely many positions?

This bit is equivalent to the statement that after excluding any finite set, some disagreeing pair remains. It is a property of the relation itself. It survives every finite omission. No selection of a preferred side is needed.

Proof. Recovery under each one-position omission forces invariance under every finite edit by the fibre theorem. If one side is finite, change those entries to get unanimity. If both are infinite, any two such configurations are related by a permutation matching their two countably infinite sides. Both possibilities occur, for example on the index set of pairs of a natural number and a Boolean. A constant answer and the second coordinate differ on this target. Hence there is exactly one nonconstant surviving binary target up to reversal. See [Loss.classification and survives](Boundary.lean), [Loss.both_values](Sharp.lean) and [Loss.all_finite](Loss.lean). No uniqueness claim for larger cardinalities is needed.

## The Finite Certificate Theorem

On the unrestricted family, any nonconstant target that survives every single omission has no finite certificate at any configuration. If the answers on finite F certified one value, overwrite F in any other assignment to agree with that certificate. Finite edits cannot change the other value. Thus all values coincide. This applies even if actual answer labels are provided on F. [Loss.certificate and no_finite_reading](Sharp.lean) give the argument and the fibre obstruction. Infinitely many survivors may determine a bit no finite sample can certify. A claim about exact certification does not give an error bound under sampling.

## Replay and provenance

Run ./check.sh under Lean 4.36.0 with Python 3. The script uses lean -j1 -DwarningAsError=true. Set MATHLIB_ROOT to a checkout with matching built dependencies if different from ~/Developer/obelisk-v6. No Lake build is used. Recovery.lean is the unmodified v7 core file. Absence, Pattern, Native and Repair are copied from ../absence-multiplicity. Loss, Boundary, Sharp and Gaps are new. Axioms are recorded in check.log. The optional viewer.cjs test uses Playwright and Chromium with PW_PATH and CHROMIUM if needed.

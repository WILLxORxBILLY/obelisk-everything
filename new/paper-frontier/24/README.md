# 24 · Reversal at sixty stations

**Ground in Obelisk research** · [Offline laboratory](Lab.html) · [Global proof](Gluing.md) · [Counting proof](Density.md) · [Trace proof](Five.md) · [Handoff](Handoff.md)

**A four-dimensional real solution would have to break trace symmetry at at least 60 of 130 specified charge-zero grades. At each such grade five triangle occurrences suffice, hence at most 15 transitions.** The same bound holds at some member of every one of 54,000 explicit quartets, for example **6, 26, 65, 194**. Five distinct letters can be necessary for abstract anchored tuples. The incidence relaxation has exactly five minimum covers. Attainability by actual controllers is open.

This is a necessary condition on **every** real chart of [23.2](../23/Atlas.md), including unstable, nontensorial and trace-asymmetric actions. The previous [30-transition result at grade 52](../23/README.md) remains useful because it fixes the grade. **The unrestricted minimum remains four or eight.** [22.1](../22/Sheets.md) gives divisibility and [17](../17/Construction.md) supplies eight by one signed table for both charges. Excluding a common form at many locations is compatible with existence of a controller that has no such forms.

## What the test uses

Start with the [original algorithm and source register](../19/Sources.md). On the [mounted six lists](../17/Construction.md), take the otherness of two columns and turn only on a hit, preserving charge. The endpoint forgets order. Compare the actions and reuse every step across all declared cases. We impose the same inverse and negative-square contract as 17. A common invertible continuation preserves a sign distinction on a nonzero input. The imposed sign is essential. Endpoint geometry alone permits identity actions. Positive absolute-determinant normalization is applied before taking traces. For a word the comparison is with its group inverse.

| Operation | New implication | Plate |
|---|---|---|
| [Fold copies of four independent local forms](Gluing.md) | Reuse across real squares forces global projective transport on 2,513 edges | [Gluing](Gluing.svg) |
| [Test the missing sign](duality.py) | A six-face dependency prevents a cyclic lift. The pentagon centralizer step and 1,300 triples obstruct the remaining split case | [Twist](Twist.svg) |
| [Intersect the 54,000 tests](Density.md) | At most 70 common-form stations. Equality fixes a single core letter | [Cover](Cover.svg) |
| [Compare with the dual tuple](Five.md) | A common partner saves an insertion. The remaining nilpotent case would compress actual links to a forbidden plane | [Returns](Returns.svg) |

The [offline viewer](Lab.html) uses integer data, small exact matrix numerators and a rotatable projection of the seven grades in the lift certificate. Select a star, change any of the 130 cells, inspect a missed quartet, advance the closure waves or delete a letter in any of 120 orders. SVG export works without a network. [Browser replay](viewer.py) checks all five stars, 60 single deletions on one star, 53 templates, six selected faces and 720 ordered products, exports and narrow layout.

## Counterexample to dropping edge reuse

[Exact construction](counter.py) · [Log](counter.log). Start from the [five-color assignment](../18/colors.json) of 270 names. In the signed basis indexed by two bits, let the matrix with code w shift by the low two bits and sign by the binary dot product of the input with the high bits. Use codes 1, 4, 7, 13, 15 for colors 0 through 4 and denote the matrices by P with the color as subscript. Change the 15 color-2 names without a color-0 neighbor to (5P₂+4P₀)/3. None is a pure name. The square is unchanged since the summands anticommute and have opposite square signs. Every neighbor anticommutes with both summands.

Use the same assigned matrix at every linked placement of its name. All 4,170 link comparisons hold. All matrices have determinant one and trace zero. At every one of the 135 grades a changed name and a color-0 name give product trace 16/3 and inverse trace −16/3. Yet along **2,174 ordinary edges** two equal source returns require opposite conjugate images. External sliding contributes a minus sign. Rebasing uses the identity orientation or inversion, the latter multiplying by the square sign. No invertible transporter can do both. This is a countermodel to inferring transport from the complete link table and short asymmetry. The pure labels here carry no assertion of product face compatibility.

## Cost and scope

With calibrated exact triangle matrices, each station has 197 to 226 linked names [by enumeration](anchor.log). Testing a specific quartet needs at most 904 whole maps if read separately, at most 14,464 entries in dimension four and 2,712 hit transitions for one traversal of each requested return. This is an upper bound in a whole-map interface. A single physical input yields only a vector image. Four basis probes would require corresponding resets, preparation and calibrated output coordinates. The previous [62-map reconstruction](../22/Station.md) is cheaper for full access and allows the tests by computation.

For invariant forms, intersect kernels of 16-column systems incrementally. Maintain at most 16 independent rows and track which letters reduced dimension. For the short word use the [paired trace search](Five.md) with at most 58,308 extensions per station, retaining at most 32 pairs at each depth. Exact field operations have input-dependent bit costs. There is no proved uniform gap, noise tolerance or finite sampling law here. Neither a form test nor a short witness manufactures a preparation, reference, clock or authenticated readout.

## Replay and trust boundary

Run `bash verify.sh` here from the repository with history objects in the [source index](../README.md), Python with assertions, SymPy 1.14, Playwright and system Chromium, Cargo, Lean 4.15 on PATH and LEAN36 pointing to Lean 4.36. The script reports its temporary directory. It regenerates the tables, checks the eight-index action, sheet census and checkpoint 23 Boolean controls, runs Lean, rebuilds the native checker, tests the viewer and audits links. The larger earlier exclusions remain dependencies with [separate replay](../21/verify.sh).

* [Fold.lean](Fold.lean) verifies the six-face contradiction, the triple rule, the two overlap inequalities and the local 15 versus 16 search on the generated masks. [Axiom output](formal.log) records Lean.ofReduceBool where used. [Independent recursion](density.py) takes a different enumeration path. The geometry-to-mask reduction, matrix proofs, folding and exposure argument use written proofs with exact computational checks. They have no end-to-end Lean formalization.
* [Relay.obl](Relay.obl) checks the port controls, the actual incidence cancellation, the odd residual and the competing triple cases with otherness, force and derive. [Generator](native.py) · [Rust receipt](native.json) · [Independent evaluator](independent.log) · [Certificate](Relay.cert.lean) · [Lean output](cert.log). The [pinned runner](../replay.py) uses the core stand-in and omits the unresolved unused StandardComplexity import. It tests inversion of all ten judgments. These are native computations on declared finite cases.
* The proof uses familiar linear algebra, transport of invariant forms, the determinant model of split four-space, binary elimination and exact finite search. The contribution claimed here is a derivation for this specific incidence and access model. No literature priority or general complexity improvement is asserted.

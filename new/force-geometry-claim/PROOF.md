# Native proof: the geometry claim is not forced

## Standard

Force logic admits a finite case list, a record `W`, and a Boolean target `q`. `covers(W, q)` holds only when equal records imply equal answers. `force(W, w, q)` returns `free` when the fibre of `w` contains both answers. `derive` returns a formula or the least twin collision. A claim that needs a distinction the native record does not carry comes back free.

The claim under test is the conjunction:

1. expressions emerge from the cleavage;
2. they then quantum-babble;
3. they wire to ports on the fusion boundary of the conical geometry;
4. the geometry itself is emergent.

## Admitted native fragment

The closed dictionary has 32 tokens. `obelisk-lang dict` returns exactly those tokens. None of `cleavage`, `babble`, `cone`, `cylinder`, `fusion`, `geometry`, or `expression` is among them. Using any of those names as an operation is a parse error. `line(a, a)` is rejected as `NoIdleState`.

The four-case fixture remains the baseline. On profiles `0, A, B, A+B`, `r_a = [0,0,1,1]` does not cover `v_both = change(r_a, r_b)`. Collision `[2, 3]`. Fibre `r_a = 1` is free. Both bits recover `v_both`.

## What the native operators force

On the same four-profile plane, `turn(B, turn(A, A))` and `turn(A, turn(B, A))` are different profiles. A later `compare(B)` separates those two orders.

The original silent record does not force that a turn happened. Idle `A` and enacted `A` share the original record. `force` returns free. A later `compare(B)` still collides idle `A` with the `A`-then-`B` image, because both read `1`.

Shared-port witnessing runs on supplied algebraic lines. The star witness returns `omega = 0`, `sq = 0`. The triangle witness returns `omega = 8`, `sq = 64`. `compose` eliminates the shared port. None of those operands is a cone, a cleavage, or a field.

On eight idle/enacted worlds, complete original comparisons collide with issuance at `[0, 1]`. A complete re-read after a possible `turn(A)` still leaves the fixed locus free. Off that locus, the joint record forces issuance. Detected displacement forces issuance. Silence of displacement does not force idle.

## Twin test of the geometry claim

Eight worlds repeat each native profile twice. Native records:

- `r_a = [0,0,0,0,1,1,1,1]`
- `r_b = [0,0,1,1,0,0,1,1]`
- `native_code = [0,0,1,1,2,2,3,3]`

Each twin pair is given opposite supplied bits for `is_cone`, `from_cleavage`, `babble_wired`, `on_fusion_cone`, `geometry_emergent`, and `cleavage`. Those bits are readings written into the bank. The engine does not compute them.

For every one of those targets, `covers([r_a, r_b], q)` returns collision `[0, 1]`. `force(native_code, 0, is_cone)` returns free with witnesses `least_true = 0`, `least_false = 1`. `derive([r_a, r_b], geometry_emergent)` returns twin `[0, 1]`.

The same collision appears when the labels are Lean predicates rather than bare names. Pair each profile with one point satisfying `IsCell` and one point failing it:

| Profile | Cell point | Non-cell point |
|---|---|---|
| `0` | `(3/4, 1/2)` | `(1/2, 1/4)` |
| `A` | `(1/2, 1/2)` | `(0, 1/2)` |
| `B` | `(1, 1/2)` | `(5/4, 1/2)` |
| `A+B` | `(1, 0)` | `(1/4, 1/2)` |

`IsCell` is then `[1,0,1,0,1,0,1,0]`. Native comparisons collide at `[0, 1]`. Every native fibre is free for `IsCell`. The native record does not force cell membership.

## What a supplied chart does force

The same eight Lean sample points, with quarter-unit coordinate bits supplied as readings, recover `IsCell`, interface membership, and interior membership. `derive` returns a formula. That recovery uses the written chart. It is the locked definition evaluated on supplied coordinates. It is not an output of `compare`.

## Lean kernel

`Primitives.lean` writes the apex, the boundary `r = 1 - h`, the two fields, and two-setpoint admissibility. `isCell_iff_inCellDomain` and `ThreeOrders.cell_iff` derive the cell inequalities from those writings.

`ScaleGauge.contraction_invariant_is_cone` says: if a single-valued radial graph is invariant under common dilation of radius and depth, then `φ d = φ 1 · d`. The source lists the four inputs and states that the theorem does not force constant slope across meridians and does not derive a circular cone from two fields alone.

`SharedPort.shares_one_iff` says two exterior elements share exactly one port iff their commutator is nonzero and squares to zero. The exterior elements are hypotheses.

`dict_exact_32_unique_tokens` depends on no axioms. The geometry and shared-port reports use `propext`, `Classical.choice`, and `Quot.sound`. No `sorryAx`.

## Conclusion

The native engine forces fibre constancy, the four-case repair, turn-order distinction, and shared-port witnessing on supplied lines. It does not force that expressions emerge from a cleavage, that a babble history occurred, that ports sit on a conical fusion boundary, or that the conical geometry is an output of the comparison record. Where those labels are withheld from the native record, the judgment is a collision.

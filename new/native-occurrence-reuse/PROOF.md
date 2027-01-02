# Occurrence, reuse, and the later answer

This note records finite native judgments. It does not supply an occurrence law, a selector, a clock, or a physical source. [A07](../../canonical/registry/THEOREMS.md#a07), [U04](../../canonical/registry/THEOREMS.md#u04) and [U22](../../canonical/registry/THEOREMS.md#u22) remain open.

## Admitted setup

The interpreter is the pinned Fundamental build with the stand-in Space and receipt. The comparison form is the native alternating pairing. A turn is the F18 map `T_a(x) = x + B(a,x) a`. The resource unit is one native judgment on a declared finite bank. No probability law is used.

Four targets are kept separate.

| Target | Native test | What a pass means |
|---|---|---|
| Present answer | `covers`, `force`, `derive` | Equal records force equal answers now |
| Future congruence | `reuse`, `compile`, `reversible` | A permitted continuation preserves the record |
| Later answer after a possible turn | `covers` of the original record against the post-world answer | The original record determines the answer even if the turn may have been idle |
| Issuance | `covers` of comparison records against the issued bit | The comparison record tells whether the turn was enacted |

A pass on one target is not a pass on another.

The idle/enacted banks duplicate profiles. Native `reuse` and `compile` look up a turned profile by first matching coordinate, so those two judgments are not run on a duplicated domain. Occurrence is tested by `covers` and `force` on explicit reads.

## Rank-2 bank

Four profiles `0, A, B, A+B`. Eight worlds, idle then enacted for each profile. On an enacted world the current profile is `T_A` of the original. `T_A` fixes `0` and `A`, and swaps `B` with `A+B`.

### Present answer

On the original four-profile fixture, `r_a` collides with `v_both = r_a AND r_b` at cases `[2,3]`. The complete pair `[r_a, r_b]` derives `v_both`. This is [N04](../../canonical/registry/THEOREMS.md#n04). A constant idle bit does not repair that collision.

### Future memory

`compile(profiles, v_both, [turn(A)])` returns three reversible classes `[0,0,1,2]`. The compiled class covers `v_both` and is reusable under `turn(A)`. That bank has no issuance coordinate. Predictive sufficiency for future answers does not answer whether a turn occurred.

### Issuance from original comparisons

Complete original comparisons collide with issuance at worlds `[0,1]`: both have original profile `0`, issued bits `0` and `1`. The same collision remains after adjoining every current comparison, because `T_A(0) = 0`. Native `force` on the joint record is free on the fixed fibres of `0` and of `A`.

### Issuance off the fixed locus

On original `B`, idle current is `B` and enacted current is `A+B`. On original `A+B` the currents swap. Native `force` on the joint original-current codes therefore returns:

- original `B`, current `B`: issued `0`
- original `B`, current `A+B`: issued `1`
- original `A+B`, current `A+B`: issued `0`
- original `A+B`, current `B`: issued `1`

The displacement bit `other(o_b, c_b)` is `1` only on those enacted moved worlds. Native force then returns issued `1`. On displacement `0` issuance remains free, because an enacted turn on a fixed profile leaves every comparison unchanged.

If original `B` is known and the current profile is read, idle, `T_A` and `T_{A+B}` land on `B`, `A+B` and `A`. Those three currents are distinct, so the current comparisons recover which of those three actions occurred.

### Later answer under unknown issuance

The original complete record determines the original answer `v_orig`. It does not determine the later answer `v_now = c_a AND c_b`. Worlds `[4,5]` share original `B` and original comparisons, while `v_now` is `0` on the idle world and `1` on the enacted world. Native force on that original fibre is free. The current comparisons do determine `v_now`. Unknown occurrence therefore hides a later answer that a re-read would settle, and a re-read still does not settle issuance on the fixed locus.

## Rank-4 bank

Sixteen profiles of two hyperbolic planes, each idle then enacted by `T_A`, give 32 worlds. `T_A` fixes 8 profiles. Complete original comparisons collide with issuance at `[0,1]`. Complete original and current comparisons still collide at `[0,1]`. Displacement of the `B` reading is `1` on exactly 8 worlds, all issued, and issuance is forced there. Displacement `0` leaves issuance free.

A silent second plane on the first four profiles likewise leaves issuance uncovered by the complete current comparisons.

The independent checker rebuilds the same pairing, turns, collisions and fibre statuses without calling the interpreter. The native run is the verdict source. Each judgment was reversed and rejected.

## What remains open

The banks show that comparison records, future quotients, and detected displacements do not force an idle history to become an enacted one, and do not exclude an enacted turn on a fixed profile. Closing [A07](../../canonical/registry/THEOREMS.md#a07) still requires an occurrence law or a proof that the idle history is excluded. A persistent coherent source for [U04](../../canonical/registry/THEOREMS.md#u04) and a source-bound signed reference for [U22](../../canonical/registry/THEOREMS.md#u22) remain further demands. Finite native collisions are not those constructions.

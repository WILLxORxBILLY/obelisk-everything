# Boundary products with the multiplication table removed

The objects stay labeled. What is removed is the rule that says which label is the product of two others. Each object still has a measured transport: how it moves the eight electric lines. The lines are the elementary abelian group of order 8, and transport is translation by a class in that group.

## 1. What the record forced

Transport forces the class of a product and nothing finer.

On the carrier `(F₂)³ × F₂`, write an object as `(v, a)`. The class `v` is what transport sees. The bit `a` is not. The kernel is exactly the two objects of class 0: the identity `e = (0, false)` and one other object `k = (0, true)`. Both move every line by zero. For every normalized cocycle `φ`, multiplying by `k` only flips the kernel bit (`kernel_invisible`).

Every group law whose product has class `v + w` is the central extension
`(v, a) * (w, b) = (v + w, a + b + φ(v, w))`
for a unique normalized cocycle `φ : (F₂)³ × (F₂)³ → F₂`. That is `law_shape` and `lawPhi_cocycle`. The visible sum is not a choice. It is the transport of the factors.

The cocycle is determined by ten binary signs, the kernel bits of these products of classes:

`(1,1), (1,2), (1,4), (1,6), (2,1), (2,2), (2,4), (4,1), (4,2), (4,4)`.

`cochain_determined` writes every other kernel bit as the sum, over `F₂`, of a subset of these ten. So ten signs name the whole multiplication table. The same count is the information bound: a record with values in a set of size at most `2⁹` cannot separate the `2¹⁰` coordinate strings (`nine_signs_fail`, `ten_parameter_count`).

## 2. What it did not force

The kernel bit of a product is not a function of the transports.

The colliding pair is the dihedral law and the quaternion law on this same labeled carrier. Both are groups. Both send `(v, a)` to the translation by `v`. The square of label 2 — the class-(0,1,0) object with kernel bit 0 — is the identity in the dihedral law and is `k` in the quaternion law (`square_collision`, `same_transport_square_class`). Transport reads the same class either way.

These are the two order-16 groups from the endomorphism collision in the previous cycle: 12 elements with `x² = e` on the dihedral side, 4 on the quaternion side (`squares_split`). The same count is what separated `D₈ × C₂` from `Q₈ × C₂` before. With the multiplication table withheld, that count is no longer visible; only the kernel bit of the square remains.

The native group-curvature reading of the two 16×16 tables agrees: support `{0, 16/3}`, Sylow 2-subgroup of order 16, one bit of entropy. Curvature does not see the kernel bit. The finite engine does: records `[0,0]` and targets `[0,1]` are a collision, and one probe repairs it.

A second thing transport does not force: which of the 1,024 cocycles is present. The two named laws are one pair inside that family. They differ in 16 of the 64 class-pair bits. Nine signs, adaptive or not, cannot name an arbitrary member. The proof is the pigeonhole on a 10-bit coordinate, not a special property of these two groups.

## 3. Exact minimum repair

Against the two named laws, one sign is necessary and sufficient. Necessity is the collision: the transport record is the same function of the object on both laws, so `recovery_iff_constant_on_fibres` says no decoder exists (`transport_blind`). Sufficiency is the kernel bit of the square of label 2, which is probe `(2,2)`. The two laws give different bits, and the product label is that bit (`one_sign_recovers`). The local recovery tool reports the same repair: minimum one auxiliary bit, and that probe is the unique optimum.

Against every transport-compatible group law, ten signs suffice, and nine do not if every 10-bit pattern occurs. Sufficiency is the probe formula in Lean: read those ten kernel bits and every other product bit is a fixed sum of them (`cochain_determined`). The coordinate is 10 bits long, so every record of at most 9 bits collides on a pair of coordinates (`nine_signs_fail`). The enumeration in `enumerate_products.out` finds exactly 1024 associative cocycles and shows these ten probes separate them, so the patterns are all realized and nine signs are not enough. That existence count is the Python enumeration, not a second Lean theorem. The attaining decoder reads the ten probes and applies the formula.

## 4. Next irreducible reduction

The ten probes still use the names of the two kernel elements. Swapping the name of `k` with the identity is not a transport symmetry — the identity is named by the unit law — but adding `k` to every lift in a class is a relabeling that preserves every transport and changes the cocycle by a coboundary. The present decoder treats that relabeling as a different law.

Drop those names. Keep a coherence sign only as a character of the kernel, not as a choice of label. Determine which of the ten probe bits are invariant under that relabeling, and whether the dihedral/quaternion square still separates the two laws once the labels inside each transport class are no longer fixed.

## Checks

Lean 4.36.0 via `bin/lean1`, exit 0. No `sorry`, no `admit`, no `native_decide`. Axioms printed for the main theorems: `propext`, `Classical.choice`, `Quot.sound`.

`Obelisk.recovery_iff_constant_on_fibres` is the decoder criterion in `transport_blind`, `one_sign_recovers`, and `nine_signs_fail`. The inhabited laws are `trivialLaw` (the zero cocycle), `dihedralLaw`, and `quaternionLaw`.

Native `finite`, replayed with `expected`:

- collision, no probe: `223cad45a0398ab7beec078bcdc2811b71a68b4d7adc7ef52fadad6455a3852e`
- one probe, repair minimum 1: `e6789b032906102597f83b610ee259a17761b0f16dc71c638980b6b4c1153e2b`
- curvature, dihedral table: `f10feb20a3f6a734733cfce16e9e5068c18aec2a37138fcfb610765de0c46af9`
- curvature, quaternion table: `6243e86577bd91703a7a934ece5aeb5b5063c6bd5fc0fa8d8727f5c8daa2ba24`

Local `recovery` on the same two rows: verdict collision, minimum auxiliary bits 1, optimum probe 0.

## Cross-lane

The boundary lane selects `Q₈ × C₂` by noncommuting lifted triples, which needs the multiplication table. Here that distinction is the kernel bit of a square, and transport alone does not have it. The 12-versus-4 count matches `end_D8C2_not_iso_Q8C2` in `CenterInvariants.lean`. The joint study's unknown-transport minimum assumed this table; removing it replaces that minimum by the 10-bit cocycle coordinate.

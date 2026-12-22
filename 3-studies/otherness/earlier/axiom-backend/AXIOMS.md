# Which axioms does Obelisk v6 state?

These labels identify assumptions used in specific v6 proofs. [Historical evidence](EVIDENCE.md) and [the chronology](ORIGINS.md) explain why the backend keeps them separate from the question of a common foundation.

[THEORY.md §2, Axioms](https://github.com/WILLxORxBILLY/obelisk-v6/blob/ceac0e4a57cbd69af78431688a9c2bbad9e34909/THEORY.md#L31-L115) lists several routes to the results. **P1–P4 suffice for the projective proof of the main theorem.** The text adds P5 and P6 for particular families of corollaries. It gives no proof of irreducibility across the library. [Section 6](../../obelisk-v6/THEORY.md#L2208) explicitly says “C24 needs none of the axioms (pure cohomology)” for [the cyclic cocycle](../../obelisk-v6/THEORY.md#L564).

The tables summarize the cited passages. [Verbatim text and permanent links for each entry](data/axioms.json) come from v6 commit `ceac0e4a57cbd69af78431688a9c2bbad9e34909`.

## System P

The text gives the [ground fields](../../obelisk-v6/THEORY.md#L33) as ℚ and, where complex scalars are used, ℚ(i). It labels each P entry a stated choice.

| Source | Assumption | Scope |
|---|---|---|
| [P1. The line](../../obelisk-v6/THEORY.md#L39) | The four distinctions are distinct points on a projective line. | Main theorem |
| [P2. The dualities](../../obelisk-v6/THEORY.md#L41) | Each duality is a projective map exchanging its own pair and fixing the other two points individually. | Main theorem |
| [P3. Positivity](../../obelisk-v6/THEORY.md#L43) | A state is a symmetric positive semidefinite form of normalized trace. Positivity selects the positive half of the double cone. | Main theorem |
| [P4. Comparison against the invariant state](../../obelisk-v6/THEORY.md#L46) | Compare with ω = I/2 by D = ρ − hω, with 0 ≤ h ≤ 1. The stated chart uses r² = x² + z². | Main theorem |
| [P5. Complex scalars](../../obelisk-v6/THEORY.md#L53) | Work over ℚ(i), set Y = iXZ and read a point with (x, y, z). | 3+1 |
| [P6. Composition](../../obelisk-v6/THEORY.md#L55) | Compose copies by tensor product, with words acting copy by copy. | Many cells |

The [main theorem](../../obelisk-v6/THEORY.md#L121) identifies the locked invariants with signature conditions on D. The [Lean bridge](../../obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean#L11) expressly introduces the P4 chart. [C86](../../obelisk-v6/THEORY.md#L2139) derives a chart up to positive scale under additional conditions, including compatibility with mixtures and the reading of the axis as ω.

## Locked starting invariants

[Primitives.lean, lines 4–21](https://github.com/WILLxORxBILLY/obelisk-v6/blob/ceac0e4a57cbd69af78431688a9c2bbad9e34909/core/Obelisk/Primitives.lean#L4-L21) lists these separately. Its [definitions](../../obelisk-v6/core/Obelisk/Primitives.lean#L27) use coordinates and order without a metric. The P4 length equation enters in [Reads](../../obelisk-v6/core/ObeliskV6/Bridges/FormBoundary.lean#L96).

1. [A](../../obelisk-v6/core/Obelisk/Primitives.lean#L9) is the point r = 0, h = 1 in each meridian.
2. [Γ](../../obelisk-v6/core/Obelisk/Primitives.lean#L10) satisfies r = 1 − h for 0 ≤ h ≤ 1. The part below A is Γ₀.
3. [The fields](../../obelisk-v6/core/Obelisk/Primitives.lean#L11) have 0 ≤ h < 1. The interior has 0 ≤ r < 1 − h and exterior sites have r ≥ 1 − h.
4. [Two-setpoint admissibility](../../obelisk-v6/core/Obelisk/Primitives.lean#L13) makes an exterior site a cell exactly when both setpoints lie in the closed region C.

## Alternatives and extra inputs

- [O1](../../obelisk-v6/THEORY.md#L69), [O2](../../obelisk-v6/THEORY.md#L71) and [O3](../../obelisk-v6/THEORY.md#L76) replace P1–P2 with two sharp binary observables, state-independent next-port probabilities for a given outcome and equal probabilities for the two next outcomes. P3–P4 remain. [Uniqueness of the elementary pair](../../obelisk-v6/THEORY.md#L78) requires controlling multiplicity.
- [Q1](../../obelisk-v6/THEORY.md#L103), [Q2](../../obelisk-v6/THEORY.md#L106) and [Q3](../../obelisk-v6/THEORY.md#L107) give an alternative for the real slice using a unital commutative real algebra satisfying the quadratic law, formal reality and a nontrivial abelian special automorphism group.
- [E](../../obelisk-v6/THEORY.md#L57) is the cited energy-sign input. [S](../../obelisk-v6/THEORY.md#L60) covers specific sandwich identifications. [R](../../obelisk-v6/THEORY.md#L64) covers added structures such as payoff, time and chance tables, or logarithms.

[WALL.md](../../obelisk-v6/WALL.md#L5) records Lean's logical axioms and external hypotheses separately. The [two partner conditions](Paired.lean#L17) belong to this backend's own pairing experiment. They have no entry in the source list.

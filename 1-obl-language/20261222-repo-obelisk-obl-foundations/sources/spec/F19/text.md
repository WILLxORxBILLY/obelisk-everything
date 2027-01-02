## F19. The crossing
When an actor passes through another factor while preserving their total transformation:
`(a, x) ↦ (T_a(x), a)`, with identity

$$T_a T_x = T_{T_a(x)} T_a.$$

This supplies an algebraic rewrite rule. Executing the rewrite requires an admitted interaction. Discharges the D6 row "Crossing" (derived under factor preservation).

**Verified (session cell 37, 263 random D with a positive pair, |U| ≤ 6, 10 random (a, x) each, 8 targets):** the identity holds pointwise in every case. It is conjugation, `T_a T_x T_a = T_{T_a x}`, using `T_a² = I` and B-invariance (F18).
- *Braid relation:* the crossing `σ(a,x) = (T_a x, a)` on triples satisfies `σ₁σ₂σ₁ = σ₂σ₁σ₂` in every tested case: crossings form a braid-group action (a set-theoretic Yang–Baxter solution; background, not source-checked).
- *Status in F14 terms:* both sides of the identity are mechanically equal as transformations, but differ syntactically and in trace. Hence "executing the rewrite requires an admitted interaction": the rewrite is a certified replacement (F14) permitted only where 𝒜 admits it.


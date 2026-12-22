# Kernel certificate: corrected gross-work accounting

## Result

`Certificate.lean` compiles with Lean 4.34.0 and pinned Mathlib commit
`5ed2965256430c3649e86755f9576b54eca72435`. The final verifier exits 0.
`output` (duplicated as `VERIFIER_OUTPUT.txt`) contains the kernel-elaborated
statement of every declaration followed by its exact axiom report. Every
proved declaration depends only on the standard Lean/Mathlib axioms
`propext`, `Classical.choice`, and `Quot.sound`; none depends on `sorryAx`,
and the source contains no `sorry`, `admit`, custom axiom, or
`native_decide`.

Canonical source SHA-256:
`de60539d7cdbb1655130a105cd6c892fbfb494124c567cd8a65c74646c056625`.

## Certified theorems

1. **`local_log_derivative`.** For arbitrary real functions `q,D,P` and a
   point `t`, if `q(t)>0` and
   `HasDerivAt q (D(t)-P(t)q(t)) t`, then

   ```text
   HasDerivAt (log ∘ q) (D(t)/q(t) - P(t)) t.
   ```

   This is the chain rule for `log`, with positivity supplying the nonzero
   denominator.

2. **`gross_work_accounting`.** On the finite oriented interval `a..b`,
   assume `q(t)>0` and the displayed derivative law at every point of the
   unordered closed interval `uIcc a b`. Assume explicitly that `D/q` and
   `P` are interval-integrable. Then

   ```text
   ∫ t in a..b, P t
     = log (q a / q b) + ∫ t in a..b, D t / q t.
   ```

   The proof integrates the certified logarithmic derivative by the
   fundamental theorem of calculus and rearranges the two integrals.

3. **`gross_work_accounting_of_continuous`.** A second interface replaces
   the two integrability premises by `ContinuousOn D (uIcc a b)` and
   `ContinuousOn P (uIcc a b)`. The derivative hypothesis makes `q`
   continuous; positivity makes `D/q` continuous. Continuity on the compact
   finite interval supplies interval integrability, and the same identity
   follows.

4. **`no_reopening_reduction`.** Separately, when `D=0` and
   `q'=-Pq`, positivity and interval-integrability of `P` imply

   ```text
   ∫ t in a..b, P t = log (q a / q b).
   ```

   This is the legitimate one-pass/no-reopening reduction. The certificate
   does not apply this formula to a net inward path with concurrent
   reopening.

5. **`density_mul_gross_removal`.** For `q≠0`,
   `(1/q) * (P*q) = P`. This formalizes that density times the **gross
   productive removal rate** is productive power. It is intentionally not a
   formula using net rate `-q'`.

6. **Outward witness.** `outward_motion_positive_work_witness` certifies for
   every real `t` the explicit functions

   ```text
   q(t)=exp(t),  D(t)=2 exp(t),  P(t)=1.
   ```

   Here `q>0`, `q'=exp(t)=D-Pq>0`, and productive power `P=1>0`.
   Therefore outward net gap motion coexists with positive productive work.
   `outward_witness_accounting` also checks on `[0,1]` that total productive
   work is `1`, the logarithmic net-displacement term is `-1`, and the
   reopening contribution is `2`. Omitting reopening would give the false
   answer `-1`.

7. **Inverse-gap last mile.** `inverse_gap_one_pass_work` proves for every
   `ε>0`

   ```text
   ∫ x in ε..1, x⁻¹ = log(1/ε),
   ```

   and `inverse_gap_last_mile_diverges` proves this quantity tends to
   `+∞` as `ε→0+`. The integration variable `x` is removed residual
   **volume**, not time. This is a static additive pure-removal calculation;
   a time-domain total-work claim would additionally require and use a gross
   volume-removal rate.

The exact elaborated declarations, including all quantifiers and Mathlib
notation, are printed in `output`; that file is authoritative over this prose
summary.

## Accounting semantics and units

The Lean theorem is scalar algebra and carries no built-in physical units.
Its intended reading uses fixed reference volume, work, and time scales and
nondimensionalized numerical variables:

- `q`: positive residual-volume gap;
- `rho=1/q`: required work per unit residual volume removed, after restoring
  the fixed work/volume scale;
- `P`: productive work per time (power), with the fixed conversion scale
  absorbed into its numerical coefficient;
- `P/rho=P*q`: gross productive volume-removal rate;
- `D`: independent gross gap-opening volume rate;
- `q'=D-P*q`: **net** residual-volume rate.

Thus `D/q` and `P` have the same normalized inverse-time dimension, and their
time integrals are dimensionless work in the selected reference units. In
physical units, the reference factors restore work, volume, and time before
addition. No energy is asserted stored in the scaffold, and outward motion
does not imply negative expenditure.

## Assumption classification and scope

- **Author-stated semantic role:** density means required input per unit
  residual region removed; gap contraction/expansion defines geometric
  progress/decay.
- **Editor-added constitutive assumptions:** scalar volume coordinate,
  inverse-gap density, differentiable net law `q'=D-Pq`, regularity on a
  finite interval, and the exponential witness.
- **Proved consequences:** local logarithmic derivative, corrected cumulative
  identity, no-reopening reduction, outward positive-work witness, and
  inverse-gap pure-removal divergence.
- **Not proved:** empirical applicability, a universal social motion law,
  that every divergent density has infinite total work, or any total-work
  formula obtained by integrating density over time without a gross removal
  rate.

This directly closes audit finding F10: cumulative productive work is not net
geometric displacement when `D` is nonzero.

## Verification

Run from this directory:

```sh
./verifier > output 2>&1
```

The checked verifier SHA-256 is
`d1342056ca271c15ff63296c4d67d3f9699f36a2a31e6a6280e4c79596c3af64`.
The final checked `output` SHA-256 is
`62e1e5871f1df42daa292a4a742fdabe2e46e3ac7f368895ddbfb06352add963`.

# Dynamics certificate report

## Outcome

`DynamicsCertificate.lean` compiled successfully under the pinned Lean 4.34.0 / Mathlib project. The final direct kernel run exited **0**. Lean's `#print axioms` reports only `propext`, `Classical.choice`, and `Quot.sound` for each certified result. No custom axioms or proof bypasses occur in the certificate.

This extends the earlier example-only certificate to genuine dynamical restrictions. It does not preselect an arbitrary trajectory and call that a derivation: the principal theorems quantify over arbitrary vector fields and trajectories satisfying the displayed analytic hypotheses.

## Certified results

### 1. `autonomous_equilibrium_rigidity`

Exact scope:

```lean
∀ {K : NNReal} {f q : ℝ → ℝ},
  LipschitzWith K f →
  (∀ t, HasDerivAt q (f (q t)) t) →
  ∀ {t₀}, f (q t₀) = 0 → ∀ t, q t = q t₀
```

This is the scalar autonomous uniqueness mechanism. The proof compares `q` with the constant equilibrium trajectory on each finite interval and invokes Mathlib's actual ODE uniqueness APIs `ODE_solution_unique_of_mem_Icc_right` and `ODE_solution_unique_of_mem_Icc_left`.

The certified hypothesis is **global** `LipschitzWith K f`, stronger than Theorem 9's local Lipschitz condition. This strengthening is explicit. The result does not assume no-reversal, equilibrium avoidance, or stationarity.

### 2. `autonomous_no_critical_point`

A nonstationary solution of the same globally Lipschitz scalar autonomous ODE never has `f(q(t)) = 0` at finite time. This is derived immediately from equilibrium rigidity and an explicit nonstationarity witness `∃ u v, q u ≠ q v`.

### 3. `autonomous_no_reversal`

For the same arbitrary `f` and `q`, there do not exist ordered times `a ≤ b` with

```text
f(q(a)) < 0 < f(q(b)).
```

Continuity of `f ∘ q` and `intermediate_value_Icc` produce an intervening equilibrium; the preceding ODE-uniqueness theorem then contradicts nonstationarity. This certifies the negative-to-positive reversal obstruction needed for the gap interpretation in Theorem 9. It is a consequence of Lipschitz/ODE uniqueness, not a target axiom.

### 4. `positive_gap_barrier`

For arbitrary functions `q`, `dq`, `k`, and an explicitly supplied antiderivative `Kfun`, on any finite interval `[a,t]`, assume:

- `a ≤ t`;
- `q` has derivative `dq(x)` at every `x ∈ [a,t]`;
- `Kfun` has derivative `k(x)` at every `x ∈ [a,t]`;
- `dq(x) ≥ -k(x) q(x)` throughout the interval;
- `q(a) > 0`.

Then Lean proves

```text
q(a) exp(Kfun(a) - Kfun(t)) ≤ q(t)
and q(t) > 0.
```

The proof differentiates the integrating factor `exp(Kfun(x)) q(x)`, derives its nonnegative derivative from the differential inequality, and applies `monotoneOn_of_deriv_nonneg`. Positivity is therefore a conclusion, not an invariant assumed in advance.

This is a stronger regularity scope than Theorem 5's absolutely-continuous / almost-everywhere / locally-integrable statement: pointwise derivatives and an explicit differentiable antiderivative are required on the selected compact interval. Conversely, nonnegativity of `k` is not needed for this finite-interval barrier. If `Kfun(a)=0` and `Kfun(t)=∫_a^t k`, the displayed result is exactly the standard Grönwall/integrating-factor lower bound.

## Nonvacuous witnesses

The source contains and compiles two witnesses:

1. `f(x)=x`, `q(t)=exp(t)`: a nonstationary autonomous solution with globally 1-Lipschitz vector field. The theorem derives no negative-to-positive reversal.
2. `q(t)=2 exp(-3t)`, `k(t)=3`, `Kfun(t)=3t`, on every `[0,t]` with `t≥0`: the differential inequality is equality and the certified lower bound is attained exactly, while strict positivity follows.

These examples establish that the hypotheses are inhabited and active; they are not used as substitutes for the general theorems.

## Source API checks

`DynamicsCertificate.lean` contains kernel-elaborated `#check` commands for the two directional ODE uniqueness theorems, the intermediate value theorem, and derivative-to-monotonicity. `APIQueries.lean` additionally records checks for derivative product/exponential APIs, derivative recovery, positive multiplication cancellation, exponential addition, and Lipschitz continuity.

The successful direct certificate output, exact elaborated result types, and axiom reports are recorded in `VERIFIER_OUTPUT.txt`.

## Assumption classification

- **Author-stated/model direction:** positive gap means nonattainment; shrinking/expanding gap supplies the growth/decay sign interpretation.
- **Editor-added analytic assumptions:** scalar state, autonomous equation, global Lipschitz constant, a classical differentiable trajectory on all real times for the autonomous theorem; pointwise differentiability and a supplied antiderivative on a compact interval for the barrier.
- **Mathematical consequences:** equilibrium rigidity, absence of a negative-to-positive velocity reversal for a nonstationary autonomous scalar solution, the explicit exponential lower bound, and strict finite-time positivity.
- **Empirical claims:** none. No vector field or coefficient is asserted to be measured or calibrated.

## Open obligations and limits

1. **Local-Lipschitz generalization:** Theorem 9's full locally Lipschitz scope was not packaged. The global Lipschitz theorem is valid but stronger. Mathlib's set-local uniqueness API indicates a path to the local statement, requiring a suitable state-set/trajectory localization argument.
2. **Full Theorem 5 regularity:** the absolutely continuous, a.e. differential inequality with merely locally integrable `k` remains open in Lean. The compiled theorem is the differentiable integrating-factor specialization stated above.
3. **General unique-turn criterion:** not certified. In particular, the requested theorem deriving exactly one turn from “all critical points are strict minima” plus a larger future limit would require a separate Rolle/extreme-value argument and a precise eventual-limit formulation. No arbitrary trajectory or target-like crossing axiom was inserted as a substitute.
4. **Theorem 8 as a whole:** global existence, invariant interval `(0,Q)`, uniform asymptotics of heterogeneous allocation, and the complete allocation-model unique turn remain outside this certificate. The barrier proves the key finite-time lower-bound mechanism once its derivative hypotheses are established.
5. The no-reversal theorem is stated in the gap-relevant direction `negative` then `positive`. Equilibrium rigidity and no-critical-point are direction-independent; a separately packaged symmetric sign-constancy theorem is not included.

## Verification note

The direct Lean command recorded in `VERIFIER_OUTPUT.txt` completed with exit 0. A later convenience-wrapper invocation was blocked by execution policy at a command that attempted to change executable permissions; it was not retried. Thus `verify.py` is supplied but its wrapper execution is not claimed as verified. The direct kernel compilation is the authoritative successful verification.

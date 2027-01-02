---
title: Scale–Location KL Decomposition and Paired Predictive Relationships
status: conditional-result
layer: acquisition
sources:
  - canon/geometry.md
  - canon/measurement.md
  - engine/checks_2031/check_scale_location_information.py
  - theory/lenses/symmetry-and-geometry.md
  - reports/20261124-cursor-sessions-closeout.md
  - turn-master-1/history/CODEX_SHARES/crypt/record/files/scale-location-information.md (read-only archive)
  - turn-master-1/history/THEORY_BREAKTHROUGHS/record/turns/turn_010.md (read-only archive)
breaks_ceilings: []
---

# Scale–location KL decomposition and paired predictive relationships

**Plain words.** On the strict exterior of the canonical cone, normalized Euclidean volume splits into an independent exponential scale coordinate and a spatial location law. Any density relative to that reference therefore splits into four nonnegative pieces: mean scale shift, leftover scale shape, location departure, and scale–location dependence. Two laws can match the reference on both marginals while carrying strictly positive scale–location dependence, and opposite-sign relationships can share all four scalar KL terms while reversing a signed paired forecast.

This note records the conditional derivations from the archived `scale-location-information.md` (2026-11-16, developed from `THEORY_BREAKTHROUGHS` turn 10) and maps them to the existing checker [`check_scale_location_information.py`](../../engine/checks_2031/check_scale_location_information.py). It makes no novelty claim, adds nothing to `canon/`, and does not establish an empirical or cone-specific predictive advantage.

## 1. Definitions and declared reference measure

Work on the strict exterior cell domain `E° = { 0 < D < r < 1, θ ∈ [0, 2π) }` where `D = 1 − h` ([`canon/geometry.md`](../../canon/geometry.md) §§4.4, 6.5). Define the logarithmic scale coordinate and spatial location pair:

```
ℓ = log(r / D) ∈ (0, ∞),        Y = (r, θ) ∈ (0, 1) × [0, 2π).
```

Excluding boundary sets of volume zero does not change volume integrals. Declare `q_E` to be normalized 3D Euclidean volume on `E°` (total exterior volume `2π/3`), treated as a geometric reference measure rather than a physical field law or an observed sampling distribution. Any later `ν` is a probability on this geometric exterior, not canon `μ`. Since `D = r e^{-ℓ}` and `dD = −r e^{-ℓ} dℓ`, the volume element `r dr dD dθ` transforms to

```
q_E(dℓ, dr, dθ) = e^{-ℓ} dℓ · 3r² dr · dθ / (2π) = q_ℓ ⊗ q_Y,
```

where `q_ℓ = Exp(rate = 1)` and `q_Y(dr, dθ) = 3r² dr dθ / (2π)`. Thus `ℓ` and `Y` are independent under `q_E`, and `u = e^{-ℓ} = D/r` is uniform on `(0, 1)` independent of `(r, θ)`.

**Reflected interior pullback.** Under the meridional swap `Φ(r, θ, D) = (D, θ, r)` (`canon/geometry.md` §6.5), the 3D cylindrical volume factor is `J_3D = D/r = e^{-ℓ}` and the volume ratio is `vol(E) / vol(C) = 2`. Writing `q_I` for normalized Euclidean volume on the strict interior `I°`, the pullback of `q_I` to `E°` has density `2 e^{-ℓ}` relative to `q_E`. For any admissible `ν ≪ q_E` with finite KL and finite `E_ν[ℓ]`,

```
KL(Φ_* ν ‖ q_I) = KL(ν ‖ q_E) + E_ν[ℓ] − log 2
```

(nats throughout this note). In particular, setting `ν = q_E` gives `KL(Φ_* q_E ‖ q_I) = 1 − log 2 ≈ 0.30685` nats. This is distinct from both the cone-against-`E` height-profile divergence `2 − log 2` (corrected 2026-12-05 from an earlier `5 − 7 log 2`, which compares the cone with the half-ball profile) and the reverse exponential-scale divergence `log 2 − 1/2` noted in [`symmetry-and-geometry.md`](../lenses/symmetry-and-geometry.md) §§2, 5. These are change-of-variables identities and require no dynamics.

## 2. Four-term KL decomposition

**Proposition 1 (hand proof).** Assume `ν ≪ q_E`, `KL(ν ‖ q_E) < ∞`, and `0 < m = E_ν[ℓ] < ∞`. Let `p_m = Exp(rate = 1/m)` be the exponential law on `(0, ∞)` with mean `m`. Then

```
KL(ν ‖ q_E) = (m − 1 − log m) + KL(ν_ℓ ‖ p_m) + KL(ν_Y ‖ q_Y) + I_ν(ℓ ; Y).
```

All four terms are nonnegative, measuring respectively: (1) mean scale shift, (2) remaining scale shape beyond `Exp(1/m)`, (3) spatial location departure, and (4) scale–location mutual information. In particular, `KL(ν ‖ q_E) ≥ m − 1 − log m`, with equality if and only if `ν = p_m ⊗ q_Y`.

*Proof.* Factor the Radon–Nikodym derivative as

```
dν / dq_E = [dν / d(ν_ℓ ⊗ ν_Y)] · [dν_ℓ / dq_ℓ] · [dν_Y / dq_Y].
```

Taking the logarithm and integrating against `ν` yields `I_ν(ℓ; Y) + KL(ν_ℓ ‖ q_ℓ) + KL(ν_Y ‖ q_Y)`. Since `log(dp_m / dq_ℓ) = −log m + (1 − 1/m)ℓ` has expectation `m − 1 − log m` under `ν_ℓ`,

```
KL(ν_ℓ ‖ q_ℓ) = KL(ν_ℓ ‖ p_m) + (m − 1 − log m).
```

Substituting gives the four-term identity. Nonnegativity follows from `log m ≤ m − 1` and nonnegativity of KL and mutual information, with equality in all three remaining terms iff `ν = p_m ⊗ q_Y`. ∎

A location departure `KL(ν_Y ‖ q_Y) > 0` may reflect either physical organization or sampling bias; the identity does not distinguish the two. Holding only the mean `m` fixed does not control the remaining three terms.

## 3. Marginal-blind association and synchronized witness

Put `u = e^{-ℓ} ∈ (0, 1)`, `f(u) = 2u − 1`, and `g(θ) = cos θ`. For `|ε| < 1`, define the strictly positive family

```
dν_ε / dq_E = 1 + ε f(u) g(θ).
```

**Proposition 2 (hand proof).** For every `|ε| < 1`:
1. `ν_ε` is a normalized probability law with exact reference marginals `ν_{ε,ℓ} = q_ℓ` (so `m = 1`) and `ν_{ε,Y} = q_Y`.
2. Consequently the first three decomposition terms vanish and `KL(ν_ε ‖ q_E) = I_{ν_ε}(ℓ; Y) > 0` whenever `ε ≠ 0`. No test based solely on the two population marginals can distinguish any member of this family from `q_E`.
3. The synchronized product witness has exact expectation
   ```
   E_{ν_ε}[f(u) g(θ)] = ε E_{q_E}[f(u)²] E_{q_E}[g(θ)²] = ε · (1/3) · (1/2) = ε / 6.
   ```
4. From `n` independent same-episode pairs `(u_k, θ_k) ~ ν_ε`, the estimator `ε̂ = (6/n) ∑_{k=1}^n f(u_k) g(θ_k)` is unbiased and satisfies the Hoeffding bound
   ```
   Pr(|ε̂ − ε| ≥ t) ≤ 2 exp(−n t² / 72).
   ```

*Proof.* Under `q_E`, `u ~ Unif(0, 1)` and `θ ~ Unif(0, 2π)` are independent, with `E[f] = E[g] = 0`, `E[f²] = 1/3`, and `E[g²] = 1/2`. Integrating out either `u` or `θ` kills the `ε f g` term, giving normalization and exact reference marginals. For `ε ≠ 0`, `dν_ε / dq_E ≠ 1` on a set of positive measure, so `I_{ν_ε}(ℓ; Y) = KL(ν_ε ‖ q_E) > 0`. The witness expectation follows directly from the second moments; since `6 f(u) g(θ) ∈ [−6, 6]` has range `12`, Hoeffding's inequality gives `2 exp(−2 n t² / 12²) = 2 exp(−n t² / 72)`. ∎

Independently pairing the two marginals reduces `E[fg]` to `0`. Finite shuffling is a calibration device rather than literally independent sampling; time-series data require an exchangeability or block argument.

## 4. Scalar KL is orientation-blind; paired forecast toy

The rotation `θ ↦ θ + π` preserves `q_E` and maps `ν_ε` to `ν_{−ε}`. Thus `ν_ε` and `ν_{−ε}` have identical values for all four decomposition terms in Proposition 1, while the signed witness `E[fg] = ±ε/6` reverses sign. Scalar dependence strength does not identify the orientation of the relationship.

**Controlled predictive model (hand proof).** Introduce an additional response model: let `Z ∈ {−1, +1}` be a fair hidden sign, draw `O = (u, θ) ~ ν_{Zε}` given `Z`, and let a later binary response `B ∈ {−1, +1}` be conditionally independent of `O` given `Z` with `E[B | Z] = β Z` (`|β| ≤ 1`).
- The pooled marginal law of `O` is `(ν_ε + ν_{−ε})/2 = q_E`, so the pooled observation has **zero** mutual information between `u` and `θ`.
- By Bayes' rule, `E[Z | O] = ε f(u) g(θ)` and `E[B | O] = β ε f(u) g(θ)`.
- Under squared loss `E[(B − ŷ)²]`:
  - The optimal constant predictor is `0`, with risk `1`.
  - The paired predictor `ŷ = β ε f(u) g(θ)` attains exact risk `1 − (βε)² / 6`, a gain of `(βε)² / 6`.
  - Any single-coordinate predictor (`a(u)` or `b(θ)`) or additive predictor `a(u) + b(θ)` is orthogonal to `f(u) g(θ)` under `q_E`, so its risk is `1 + E[(a(u) + b(θ))²] ≥ 1` (zero gain).
  - Setting `β = 0` (irrelevant hidden sign) or independently resampling `θ` from its marginal removes the gain (risk `1`).

This shows that pooling opposite preparations can cancel unconditional mutual information even when same-episode pairs predict `B`.

## 5. Scope of interval composition

If an invertible endpoint-indexed transport family satisfies exact composition `U(a, b) = U(a, c) U(c, b)`, then `U(a, b) = Q(a) Q(b)⁻¹` with `Q(a) = U(a, 0)` (see also [`symmetry-and-geometry.md`](../lenses/symmetry-and-geometry.md) §5). That rules out independent path dependence inside that endpoint-indexed family alone; it does **not** forbid memory stored in the transported state, dependence on an external control history not indexed by `(a, b)`, or hidden state under a coarse observation (compare [`mediated-relations-and-reflection-memory.md`](../dynamics/mediated-relations-and-reflection-memory.md)).

## 6. Proof versus numerical evidence

| Statement | Proof status | Executable check in [`check_scale_location_information.py`](../../engine/checks_2031/check_scale_location_information.py) |
|---|---|---|
| Four-term KL split & reflected pullback `KL(Φ_* ν ‖ q_I) = KL(ν ‖ q_E) + m − log 2` | Hand proof (§§1–2) | `piecewise_check()`: exact bin integrals on `4 × 12` product bins (`edges = (0, 0.3, 1.0, 2.0, ∞)`, `radii = (0, 0.3, 0.7, 1.0)`), `strength ∈ {0.0, 0.2, 0.7}`. Max identity error `4.37 × 10⁻¹⁷` (tolerance `10⁻¹¹`); verifies all four terms `> 10⁻⁸` when `strength > 0`. |
| Marginal-blind family `1 + ε f(u) g(θ)`, witness `ε/6`, sign flip `ε ↔ −ε`, paired risk `1 − (βε)²/6`, and null / `β = 0` / shuffled controls | Hand proof (§§3–4) | `smooth_check()`: deterministic midpoint quadrature at `n = 80` and `n = 160` (`ε = 0.8`, `β = 0.75`). Verifies `max_marginal_error = 3.77 × 10⁻¹⁵`, `witness = 0.133328` vs `ε(1 − 1/n²)/6`, `paired_risk = 0.9400023` vs exact `0.94`, `kl(ε) = kl(−ε) = 0.056413` nats, `witness(−ε) = −witness(ε)`, and `risk = 1` for `ε = 0`, `β = 0`, and shuffled angle. |

The script prints `"status": "PASS: mathematical controls, not cross-rule transfer"`. Passing it confirms the algebra and quadrature on these synthetic controls; it does not test an empirical dataset or a microscopic physical model.

## 7. Limitations

- **No cone-specific advantage.** An equally informed generic predictor given the same product feature `f(u) g(θ)` attains the exact same `(βε)²/6` squared-error gain.
- **No acquisition mechanism supplied.** Pooled empty/nonempty acquisition interfaces do not expose same-episode `(ℓ, r, θ)` pairs; supplying them without charging acquisition cost changes the problem ([`canon/measurement.md`](../../canon/measurement.md) §§1–2).
- **Continuous-reference estimation gap.** Empirical point measures have infinite KL against continuous volume `q_E`. Any empirical implementation must declare binning, smoothing, or a density model, and discretized KL/MI values remain resolution-dependent with finite-sample bias.
- **Provenance scope.** The original archived lab protocol (`lab/specs/scale_location_transfer_protocol.md`) was not ported to `obelisk-v3`; no empirical transfer experiment is claimed here.

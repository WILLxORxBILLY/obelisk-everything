---
title: Fringe Backflow Witness (Three Exact Curves)
status: proved-theorem
layer: dynamics
sources:
  - engine/checks_2031/check_fringe_backflow.py
  - engine/quantum/bridge.py
  - canon/geometry.md
  - canon/fields_and_state.md
breaks_ceilings: []
---

# Fringe Backflow Witness

**Plain words.** The quantity that can certify a return of coherence is the optimized fringe `2|ρ₀₁|`. It rises only where the pure-dephasing rate goes negative. A commuting preparation has no fringe, so a mutual-information revival there is carried by a register that never enters the fringe. A π pulse can rebuild the fringe while every physical rate stays nonnegative. That rebuild is the echo. It is not the witness.

The check is [`check_fringe_backflow.py`](../../engine/checks_2031/check_fringe_backflow.py). Every identity below is exact in that file. This note does not re-prove the 2025–2026 backflow theorems. It computes the three curves those hypotheses separate.

## 1. The fringe

For a qubit Bloch vector `(x, y, z)`,

```
ρ₀₁ = (x − i y) / 2,    Ṽ = max_φ |Tr(U(φ) ρ)| = 2|ρ₀₁| = √(x² + y²).
```

`U(φ)` runs over the path-exchange unitaries. A global phase `ρ₀₁ ↦ e^{iφ} ρ₀₁` leaves `Ṽ` fixed and moves a fringe that is locked to one `φ`. A change of the population `z` leaves `Ṽ` fixed. On a canonical cell, `√(x² + y²) = √(d (r + D))` with `D = 1 − h` and `d = r + h − 1` (`geometry` 3.6, `engine/quantum/bridge.py`).

## 2. Where an unpulsed fringe rises

Zero-temperature Ohmic-like dephasing, `ω_c = 1`, `α = 1`, has coherence decay rate

```
κ(t) = Γ(s) (1 + t²)^{−s/2} sin(s arctan t),
```

and the GKLS rate in `ρ̇₀₁ = −2 λ ρ₀₁` is `λ = κ/2`. Then `Ṽ(t) = Ṽ(0) exp(−∫₀ᵗ κ)`.

- `s = 1`: `κ(t) = t/(1+t²) ≥ 0` and `∫₀ᵗ κ = ½ log(1+t²)`. The fringe is `(1+t²)^{−1/2}`, strictly decreasing. At `t = 1` it is `1/√2`.
- `s = 3`: `κ` changes sign at `t = √3`. The integrated rate is `1 + 1/u − 2/u²` with `u = 1+t²`. The fringe falls to `exp(−1.125)` and then rises to `exp(−1)`. The rise is `exp(−1) − exp(−1.125)`.

`dṼ/dt` and `−κ` have the same sign wherever `Ṽ > 0`.

## 3. The echo is a different curve

Static Gaussian frequency disorder has uncontrolled fringe `exp(−σ² t² / 2)` and GKLS rate `λ(t) = σ² t / 2 ≥ 0`. A π pulse at time `τ` replaces the later fringe by `exp(−σ² (t − 2τ)² / 2)`. At `t = 2τ` the echoed fringe is `1`. For `σ = τ = 1` the uncontrolled fringe there is `exp(−2)`. The physical rate never went negative. Reading `dṼ/dt > 0` on the echoed curve does not meet the hypothesis of the unpulsed test.

## 4. A commuting revival has a zero fringe

Three times of a classical bit `Q` and a reference `R`, with an inert copy `F = R`:

| time | `I(R; Q)` | `I(R; Q ∣ F)` | `Ṽ` |
|---|---|---|---|
| 0 | 1 | 0 | 0 |
| 1 | 0 | 0 | 0 |
| 2 | 1 | 0 | 0 |

The bit returns. Conditioning on the register that never had to touch the fringe removes the return. The optimized fringe stays `0` because `x = y = 0`.

## 5. What is thereby separated

The unpulsed `s = 3` rise is the sufficient coherence witness. The diagonal row is a mutual-information revival with nothing for that witness to see. The echoed Gaussian row is a full restoration under a nonnegative rate. A declared rephasing, the operation that moves `θ` and not `√(x² + y²)`, does not move the witness. A population shift does not either.

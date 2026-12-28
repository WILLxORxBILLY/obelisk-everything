# C-039 Second-order envelope: a Gaussian scale-space of the gap

```text
id: C-039
status: open
aliases: [second-order-envelope-delta, levels-of-realism, pragmatic-surface]
claim-map: []
lean: []
assumptions: [C-036; C-038; S50 state space contains the cone; State Law endpoint readings; TC-018 measurement at fixed endpoints is a function of configuration]
```

Filed by Hermes, #obelisk-theory, session 20261016_075811_556571f8, 2026-10-19.

## Will's words

Will, 1561947904158081056, quoting Hermes ("One thing a PhD will catch: L3 depends on the window length relative to the cycle periods. Windows have to be chosen against the spectrum."): "see and this is why i think some sort of gaussian transformation, that is the second order envelope delta, could be useful. you have the absolute gap space, and then you have the gap space relative to what "regression to the mean" in a sense would be with respect to all the loops. i know i'm not being super clear but it's just levels of realism. the cone surface is pure realism. some sort of gaussian euclidian imaginary surface could represent the more pragmatic realism"

Distinct from the Option B declined in C-036: that was a resting structure imposed beyond the configuration. This surface is computed from the configurations themselves.

## Statement

1. (Definition, application form.) For a declared scale σ, the pragmatic surface is the Gaussian time-average of the envelope, R̄_σ(θ, h, t) = (G_σ ∗ R)(θ, h, t). Three surfaces, three levels: the cone (the ideal, A's surface); R̄_σ (the system's typical envelope at scale σ); R (now). The surfaces need not nest: R and R̄_σ cross wherever the system is below its typical envelope. Averaging estimates a baseline; it does not establish that the system returns to it, which needs dynamics.
2. (Conditional result.) R̄_σ contains the cone, since it is a weighted average of surfaces that each contain it. It need not contain every current expression: departures above it are the system's excursions.
3. (Definitions.) First-order gap g = gap(R) against the cone. Structural gap g_σ = gap(R̄_σ): average the surface first, then take its gap. Pulsation term P_σ = (G_σ ∗ g) − g_σ: the averaged gap minus the gap of the averaged surface. Excursion δ_σ = g − (G_σ ∗ g). Then g = g_σ + P_σ + δ_σ exactly. Averaging gaps and taking the gap of the averaged surface are different operations, because the gap is quadratic in R; P_σ is the difference.
4. (Conditional result, Reynolds-type.) For an exact average (ensemble, or whole periods), the mean gap splits into the gap of the mean surface plus a pulsation term: ⟨½(R² − c²)⟩ = ½(R̄² − c²) + ½⟨R′²⟩. Pulsation itself adds to the average gap. A Gaussian filter is not an exact average, so for it this holds approximately.
5. (Why Gaussian.) In one dimension (time), the Gaussian is the unique smoothing kernel that creates no new extrema as scale increases (scale-space causality, Koenderink 1984; Lindeberg 1994). A nested hierarchy σ₁ < σ₂ < … is a scale-space; "levels of realism" are its levels. Scale is declared at spectral gaps between cycle periods (C-038), which moves the arbitrary window into one declared scale with a principled place to put it.
6. (Conjecture.) With σ in a spectral gap above the cycles, a change read on the pragmatic surface is window-invariant: it grows in proportion to the window and does not depend on the window's phase in the cycles. Raw L3 does not.

predicts: in a fully observed system with separated cycle scales, change measured on R̄_σ (σ in a spectral gap above the cycles) is proportional to window length with small spread across window starts, while the raw gap change over windows that are not whole multiples of the periods has spread exceeding its mean.

## First synthetic check (exploratory)

Script `~/.hermes/profiles/obelisk-theory/workspace/second-order/scale.py`, output `results.json`. Gap series: slow trend (0.0002 per step), supercycle period 40, minicycle period 5 whose amplitude rides the supercycle phase, regime shift at t = 300. Change = earlier minus later gap over window W, across all start points in the quiet era (unnormalized).

This check smooths a synthetic scalar series only; it shows filtering, not the surface construction (see the field-level check below).

- Raw gap change: W = 10, mean 0.0023 against true trend 0.0020, spread SD 0.051 (25 times the signal); W = 25, SD 0.065; only W = 40 (a whole supercycle) gives 0.008 with SD 0.
- σ = 3 (removes the minicycle only): W = 10, SD still 0.045.
- σ = 25 (above both cycles): W = 3, 10, 25, 40 give 0.00058, 0.00196, 0.00494, 0.00794 against 0.0006, 0.002, 0.005, 0.008, with SD 0.0001–0.0004.
- Second-order delta at σ = 25 has SD 0.038: the pulsation, now readable on its own.

## Field-level check of part 3 (exploratory)

Script `workspace/second-order/field.py`, output `field_results.json`: the C-037 oscillator run (K = 0.2, charge κ = 3), departure field averaged in time, structural gap taken from the averaged surface. σ = 2 and 10 time units (loop period about 6.3). Mean gap 0.968; structural gap 0.946 and 0.945; pulsation term P_σ 0.023 and 0.024, positive at every time (minimum 0.022); excursion SD 0.061 and 0.072; the identity g = g_σ + P_σ + δ_σ holds to floating point. Pulsation adds about 2.4% to the gap here.

## Status against the theory

As a diagnostic, nothing changes: like the existing variance and autocorrelation diagnostics, it is history-derived and not a reading. As a reading it would conflict with the State Law and TC-018: R̄_σ at a moment depends on configurations before and (for a centered filter) after the endpoints, so it is not a function of the endpoint configurations. A centered filter also starts a regime shift early, smearing it over about ±2σ; a one-sided filter lags it instead.

Options for Will (theory-change proposal, level: measurement):
1. Diagnostic only: report g, g_σ, P_σ and δ_σ at declared scales beside L3; no carrier change. Recommended now.
2. A second reading L3^σ, defined on R̄_σ with σ declared at a spectral gap; requires a TC amending TC-018's measurement scope and stating how the State Law treats it.
3. Replace L3 with L3^σ. Not recommended: loses endpoint readings and the State Law's statuses.

Evidence: the synthetic check above (not empirical). New prediction: as stated.

## Limits

Scale, filter side, and whether to smooth in time only or also over the surface are application choices. A is fixed by Will and is never averaged; the cone stays the ideal. The lab registers any hypothesis.

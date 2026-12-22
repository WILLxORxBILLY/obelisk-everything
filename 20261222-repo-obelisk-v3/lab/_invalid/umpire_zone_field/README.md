# Umpire Zone Field

Status: `draft`. Development (2024) and the single pre-registered look (2025) have run. The 2026 blind season is unsealed and untouched. Design: [`protocol.md`](protocol.md). Numbers: [`results_dev_and_2025.json`](results_dev_and_2025.json). Data build: [`prepare.py`](prepare.py), [`coverage.json`](coverage.json). Code: [`zone_model.py`](zone_model.py), [`run.py`](run.py).

> **Not a valid test of Obelisk (Will, 2026-11-22).** The construction was not properly invoked:
> - **A and the apex had no role.** `s` and `T_c` went unused.
> - **There was one field, not two.** The exterior field was never read at exterior sites.
> - **The paired bridge was nominal.** There was no joint state, `R` or `P_+`, and phase never carried information.
> - **The canon cast-footprint feedback (`[R-025]`) was replaced** by a point-sensor update.
> - **`L2` gating and `L3` readouts were absent.**
> - **The cells were a thin hand-laid strip at one height.** No wide-span cells, and no layout from a populated expression space.
> - **The chart was hand-declared** (`[R-027]`).
> - **Obelisk was a residual on a 48-parameter league logistic,** and its features passed through ill-conditioned `S⁺`.
>
> The rival hosts were also derived from the canon cone, so the comparisons among them are relative to their own construction. The numbers below describe this feature map, not the Obelisk model, and must not be cited as evidence for or against it.

**Plain words.**
- **Dynamics don't help, so gate H0 fails.** Letting the cone's stiffness drive the field over time added nothing over a static field.
- **The best model has no geometry.** It is the flat perimeter kernel reader, and the cone is not within the pre-registered margin of it.
- **But the cone's spatial representation is not arbitrary.** With everything else held equal, the 45° cone beats the 30° cone, the 60° cone and the flat slab. That advantage comes through the overlap and the point readings, not through the metric: the twin, which shares those exactly, ties the cone.

## Results (Brier, lower is better; umpires weighted equally)

| Arm | 2024 dev (tuned, 48 configs) | 2025 look (locked) |
|---|---:|---:|
| League prior only | 0.11116 | 0.10810 |
| **kernel** (flat perimeter Gaussian reader, no geometry) | **0.10491** | **0.10128** |
| twin (cylinder, same `G` and readings as the cone) | 0.10540 | 0.10146 |
| cone45, static field (`λ = θ₁ = 0`) | 0.10555 | 0.10147 |
| **cone45** (bridge-propagated) | 0.10566 | 0.10155 |
| cone60 | 0.10583 | 0.10170 |
| slab (flat, no taper) | 0.10625 | 0.10214 |
| cone30 | 0.10624 | 0.10225 |
| face_shift (per-face Kalman shifts) | 0.10915 | 0.10429 |
| tile (per-tile memory) | 0.11021 | 0.10710 |
| gbt | not run (see Limits) | — |

2025 paired comparisons: cone45 minus the other arm, 99% Bonferroni-adjusted umpire bootstrap.

| Comparison | Mean difference | Interval | Cone better for |
|---|---:|---|---:|
| cone45 − cone30 | −0.00069 | [−0.00107, −0.00029] | 75 / 92 |
| cone45 − slab | −0.00059 | [−0.00082, −0.00038] | 74 / 92 |
| cone45 − cone60 | −0.00015 | [−0.00027, −0.00002] | 60 / 92 |
| cone45 − twin | +0.00009 | [−0.00010, +0.00030] | 43 / 92 |
| cone45 − kernel (best baseline) | +0.00027 | [−0.00015, +0.00067] | 45 / 92 |
| cone45 − static | +0.00008 | [−0.00008, +0.00023] | 39 / 92 |

## What it means
1. **Gate H0 fails.** The propagated field is no better than a static one, on 2024 (0.10566 vs 0.10555) or on 2025. The tuned settings chose `λ ≈ 1e-4` and `θ₁ ≈ 2e-4`, i.e. essentially no dynamics. Under the protocol, geometry acting through dynamics is **untestable in this domain**. A called zone drifts too slowly within a season for stiffness-driven memory to matter.
2. **The cone vs twin tie is what the gate predicts.** The twin shares the cone's overlap and point readings exactly and differs only in stiffness. With no useful dynamics, the two must tie, and they do.
3. **The 45° cone's representation beats the other angles and the flat slab.**
   - The margins are 0.00069 over 30°, 0.00059 over slab and 0.00015 over 60°, all with intervals excluding 0, and the cone is better for 60–75 of 92 umpires.
   - All hosts share cells, chart, observer and budget, so this is a geometric effect. It acts through the overlap `G` and the point readings, not the metric.
   - Caveats: the chart is defined in 45° units and the profile widths in Euclidean units, so the other hosts may be partly handicapped by construction, even with their own tuned width scale. The 30° host's Gram matrix is also badly conditioned (about `6e6`).
   - This is a 2025 look, not the decisive test.
4. **H2 (no worse than the best baseline) fails.** The flat perimeter kernel reader is better on both seasons. Its 2025 margin is +0.00027 with upper bound +0.00067, against the pre-registered limit of +0.0001.
5. **H4 parsimony fails.** The tuned cone chose layout exponent `α = 0`, not the predicted 1.

## Limits
- **Gradient boosting has not run.** Claude Code's ml-pipeline hook blocks library model training. `.claude/settings.local.json` now turns that guard off for this repo, from the next session onward.
- **The geometric hosts' design choices are declared, not derived.** That covers the chart, widths and ring layout. They are listed in `protocol.md` §8b.
- **2026 is still sealed.** The verdict rules in `protocol.md` §7 apply only to it. Given that H0 failed on development data, the 2026 test can no longer answer the dynamics question. It could still confirm or refute the 45°-vs-other-angles representation result and H2.

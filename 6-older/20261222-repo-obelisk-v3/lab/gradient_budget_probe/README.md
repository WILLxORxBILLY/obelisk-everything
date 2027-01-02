# Same-Physical-Budget Geometry Test (the revised taper test)

Status: `explore` (synthetic mechanism test; no real or held-out data; no replay). Code: [`run.py`](run.py). Numbers: [`results.json`](results.json). Design source: the shared conversation `chatgpt:6b02e6bd` and its bundle (audit Test 5, Appendix D). Theory: [`theory/dynamics/density-pyramid-cylinder-audit.md`](../../theory/dynamics/density-pyramid-cylinder-audit.md) §8.

**Why this test exists.** A cylinder carrying the cone's cells has the cone's Gram matrix exactly, so no comparison of `G` can favour the cone ([`lab/density_pyramid_probe/`](../density_pyramid_probe/README.md)). What a coordinate change does *not* preserve is the physical metric. Here each geometry builds cells under its own physical gradient-energy budget, and we ask whether that budget is a good inductive bias.

**Setup.**
- **Layouts:** about 121 equal-area cells (counts are odd integers, so totals range 117–130) on depths `[0.037, 1]`.
- **Cell profiles:** Fejér angular bumps, with a meridional hat profile that vanishes at both setpoints so the gradient energy is finite.
- **Layout family:** `m(D) ∝ D^α` with rings evenly spaced in `D^(2−α)`, swept over α ∈ {0, 0.25, …, 2} and 4–10 rings. α = 0 is Arms 2/3, α = 1 is cells of one physical size, α = 2 is Theorem 5's pyramid.
- **Cell families:** *cone-native* (hat in slant length, energy on the cone metric `2dD² + D²dθ²`) and *cylinder-native* (hat in the area-matched cylinder's height, energy on `dz² + R²dθ²`, `R = 1`).
- **Fields:**
  - **Positive control for the cone:** a field stationary in 3D Euclidean distance on the cone surface (λ = 0.10 and 0.20).
  - **Negative control:** a field stationary in the cylinder's coordinates.
  - **Null:** white noise.

## Findings, in plain words

1. **Same `G`, very different physical cost.** The α = 1 cone cells and their area-matched cylinder twin share every Gram entry (`2e-16`). The worst cell needs gradient energy 122 on the cone and 5290 on the cylinder.

2. **Each geometry's budget picks its own layout, with no fitted parameters.**
   - On the cone, the flattest per-cell energy and the lowest maximum come at **α = 1** (5 rings, spread 1.13).
   - On the cylinder they come at **α = 0** (spread 1.00).
   - Theorem 5's α = 2 needs about 18× the per-cell budget on the cone.

3. **The positive and negative controls come out as designed.** The capture-optimal ("learned") layout matches the geometry that generated the data.

   | Field | Learned α | Capture at α = 0 / 1 / 2 (cone-native cells) |
   |---|---|---|
   | physical λ = 0.10 (cone) | **1.00** | 0.696 / **0.756** / 0.598 |
   | physical λ = 0.20 (cone) | **0.75–1.00** (flat optimum) | 0.901 / **0.932** / 0.809 |
   | cylinder-homogeneous | **0.00** | **0.928** / 0.864 / 0.720 |

   Cylinder-native cells learn the same α values (1.00, 1.00 and 0.00). The layout exponent matters far more than whether the hat profile is drawn in depth or in `u`.

4. **A geometry's budget helps on its own kind of data and costs on the other.**
   - Cone budget (admits α 0.5–1.25): it loses nothing on cone-physical data (0.756) and costs about 1.8 points on cylinder data (0.910 vs 0.928).
   - Cylinder budget (admits α 0–0.25): it costs about 6 points on cone-physical data (0.695 vs 0.755; 0.874 vs 0.931) and about 1 point on cylinder data.

5. **Theorem 5's `m ∝ D²` layout is the worst choice for every field.** This agrees with the density probe's field-capture result.

6. **Null check:** every span is full rank, so white noise is captured identically up to budget.

**Scope.** These positive controls were built to obey the cone's metric. Success shows the mechanism can exploit that law, not that real data obey it. The effect is real but moderate: 3–6 points of captured variance.

**Independent check.** [`lab/fem_energy_check/`](../fem_energy_check/README.md) recomputes every energy above by finite elements on the cone and cylinder embeddings. It shares only the cells with this probe, and matches to `2.7e-6`, which is mesh error. The capture numbers are not re-checked there.

## The real-data test this points to

Fit the layout exponent **α̂** on held-out data, keeping the learned map and the cell family fixed while the allocation is learned. The cone's metric predicts **α = 1** with zero fitted parameters, and the cylinder's predicts α = 0. Include all of the following:
- the cone under its own budget;
- the cylinder under its own budget;
- the exact transformed twin, which must tie the cone;
- a freely learned allocation with a matched search budget.

An α̂ near 1 on data the test was not designed around would be cone evidence that a cylinder cannot fake by re-labelling coordinates.

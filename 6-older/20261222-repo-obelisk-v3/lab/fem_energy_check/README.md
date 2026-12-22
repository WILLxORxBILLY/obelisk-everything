# Independent FEM check of the gradient-budget numbers

Status: `explore` (a numerical cross-check; no data, no fitted parameters, no replay). Code: [`run.py`](run.py). Numbers: [`results.json`](results.json). It checks [`lab/gradient_budget_probe/`](../gradient_budget_probe/README.md) and Result 10 of [`theory/dynamics/density-pyramid-cylinder-audit.md`](../../theory/dynamics/density-pyramid-cylinder-audit.md) §8.

**Why.** The cone's one remaining edge over the cylinder lives in the physical gradient energy, not in `G`. Every energy figure behind that claim came from one routine, `surface_gradient_energy`, which works from a hand-derived metric formula. This check recomputes those energies by a different route.

**What is shared and what is not.**
- **Shared:** only the cells. That means the same layouts (`equal_area_family`), the same hat profiles (`meridional_value`) and the same Fejér bumps (`fejer_coefficient`). Testing different cells would test something else.
- **Not shared:** the metric formula, the quadrature and the Gram assembly.
  - The metric is never written down. At every quadrature point it is built from the 3D embedding as `g = JᵀJ`, with `J` taken by central differences. The two embeddings are the cone `q = (D cos θ, D sin θ, 1 − D)` and the area-matched cylinder `q = (R cos θ, R sin θ, √2 D²/2R)`, with `R = 1` as in the probe.
  - Energy `∫ g^{ab} ∂_aφ ∂_bφ √det g` and mass `∫ φ² √det g` are assembled by [scikit-fem](https://github.com/kinnala/scikit-fem) 12.0.2. It uses quadratic (P2) triangles on the `(D, θ)` domain, with mesh lines on every setpoint depth.

**Setup.** About 121 cells in 7 rings on depths `[0.037, 1]`, with α ∈ {0, ½, 1, 3/2, 2}. Three cases:
- cone-native cells on the cone;
- cone-native cells on the cylinder (the twin);
- cylinder-native cells on the cylinder.

There are three meshes, up to 32 elements per depth segment × 512 around θ.

## Findings

1. **Every per-ring energy matches the engine.** The worst relative gap over all 15 cases and all rings is `2.7e-6`. The last mesh refinement changes values by at most `3.5e-5`. A gap of this size is what quadratic elements leave at this mesh, so it is mesh error, not disagreement.

2. **The twin control holds.** The α = 1 cone cells have their worst energy at 122.4 on the cone and 5290.0 on the cylinder. Their Gram matrices on the two FEM surfaces agree to `1e-12`. Both FEM Gram matrices also match the engine's `density_gram` to `2.8e-7` (121 cells, largest off-diagonal entry 0.59). Same `G`, different physical cost, now from two independent computations.

   Two different comparisons must not be mixed up. The twin comparison (same cells, same `G`, different surface) is 5290.0 / 122.4 = 43x. It shows that the cost is not a function of `G`. It is not the cone's advantage under its own budget, because 5290.0 is the cone-native α = 1 layout placed on the cylinder, a layout the cylinder's budget would never choose. Each geometry's own optimum is the fair comparison. The cylinder budget picks α = 0 (spread 1.00), whose worst-cell energy is 324.7, against 122.4 for the cone at α = 1, so the cone's advantage on each geometry's own optimum is 324.7 / 122.4 = 2.7x.

3. **Result 10's spreads are confirmed.**
   - Cone-native on the cone, the per-ring spread is 2.62, 1.60, **1.07**, 3.23 and 16.76 for α = 0, ½, 1, 3/2 and 2, and the worst cell at α = 2 is 2197.4.
   - Cylinder-native on the cylinder, the spread is **1.00** at α = 0.

   So the cone budget picks α = 1 and the cylinder budget picks α = 0, exactly as the probe reported.

**Scope.** This confirms the probe's energy arithmetic, including the cone and cylinder metric formulas and the Fejér energy ratio. It does not re-check the field-capture half of the probe, and it does not turn Result 10's leading-order argument into a theorem. The cylinder is the area-matched lateral surface of radius 1, as in the probe. A different rival cylinder would need its own run.

**Run.** `scikit-fem` is installed in the gitignored `.venv` (`uv pip install --python .venv/bin/python scikit-fem`), then:

```sh
PYTHONPATH=. .venv/bin/python lab/fem_energy_check/run.py
```

It takes about 18 s.

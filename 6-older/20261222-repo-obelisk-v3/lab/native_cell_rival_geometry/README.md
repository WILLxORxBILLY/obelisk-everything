# Native Cells on Four Geometries (full-Obelisk identifiability run)

Status: `completed` (synthetic identifiability test; no real data). Code: [`run.py`](run.py). Numbers: [`results.json`](results.json). 3D Hilbert replay (`[R-028]`): [`replay.html`](replay.html); prototype three.js version [`replay-3d.html`](replay-3d.html) ([`engine/hilbert_viewer/three/`](../../engine/hilbert_viewer/three/README.md)). Theory: [`theory/dynamics/native-cell-profiles.md`](../../theory/dynamics/native-cell-profiles.md).

**Read this first.** Each geometry here generates its own data with its own law. A win shows that the full construction can tell geometries apart when data obey one of them. It is not evidence that any real domain obeys the 45° cone.

## What ran

Every step uses the actual construction from `engine/`; nothing is a stand-in.

1. **Cells.** Two layouts.
   - **Rings:** 7 rings with `d = 0.2` and `D_a = 0.2 … 0.8`, giving 97 cells. One coalesced cell (`a = b`) is added, and 3 cells are silent (`α = 0`). That leaves 94 active cells.
   - **Placed:** 60 cells placed by [`placement.py`](../../engine/learned_map/placement.py) from synthetic 4-feature sensors. The apex is pinned and the map is fit on 40 training sensors, with `native_profile_bound=True`. 5 cells are silent, leaving 55 active.
2. **Native profiles** (`[R-034]`). Each profile peaks at `P_r` and `P_v`, the vertical projections of the axle's ends. Its inward extent is set by `Φ(P)`. It uses piecewise-linear lobes and an angular hat ([`roughness.py`](../../engine/coherent_bridge/roughness.py)).
3. **Exact 3D operators** on four hosts: `G`, stiffness `A`, and `L = S⁺AS⁺`. The hosts are canon's 45° cone, the 30° and 60° cones carrying the same abstract cells, and the volume-preserving cylinder twin of the 45° cone.
4. **Gate and pairing.** The gate `B diag(α)` removes the silent cells, and the coalesced cell drops out of `supp(G)`. The learned cell Hamiltonian `H = θ₁ L/med + θ₀ S` is paired exactly by `K_H`.
5. **Observer.** The [reciprocal observer](../../engine/coherent_bridge/reciprocal.py) assimilates readings at timestamped events. At each event it forecasts the observed cells, then corrects through the same footprints.

**Data (synthetic).** Each host in turn is the truth. Its exterior state follows `i ȧ = (L/med L) a`, the Galerkin Schrödinger equation of the interior field on the native cell span, with small process kicks. Events come every 0.15–0.45 time units. Each event reads a random 30% of the active cells with 5% noise. There are 300 training events and 300 held-out events, over 5 seeds.

**Models.** Each host's family `θ₁ L/med + θ₀ S` is fit on training events only. The fit starts from a coarse grid that includes 0, so the `√G` bridge and the static forecast are inside every family. It is then refined by Nelder–Mead, the same way for every host. The baseline is the `√G` bridge alone (`H = ω S`), which is geometry-blind here because `G` is the same on every host. The score is held-out one-step forecast NMSE.

## Findings

1. **Overlap carries no geometry for native cells; stiffness carries all of it.** All four hosts share `G` to `≤ 1.1e-15` on both layouts (`κ(G) = 46` rings, `208` placed). Stiffness `‖A − A_45‖/‖A_45‖` on the ring layout is `1.12` (30°), `0.37` (60°) and `40` (twin). The twin's apex cells are squashed into thin height slices.

2. **Each geometry's own model wins every seed** (held-out NMSE, mean of 5 seeds; bold = best in row):

   **Ring layout**

   | Data from ↓ / model → | cone 45° | cone 30° | cone 60° | cylinder twin | `√G` bridge only | wins |
   |---|---:|---:|---:|---:|---:|---:|
   | cone 45° (canon) | **0.0062** | 0.0557 | 0.0751 | 0.4512 | 0.4807 | 5/5 |
   | cone 30° | 0.0603 | **0.0062** | 0.1812 | 0.4794 | 0.5060 | 5/5 |
   | cone 60° | 0.0850 | 0.1925 | **0.0062** | 0.4871 | 0.5190 | 5/5 |
   | cylinder twin | 0.4928 | 0.5211 | 0.4752 | **0.0062** | 0.5930 | 5/5 |

   **Placed layout (learned map)**

   | Data from ↓ / model → | cone 45° | cone 30° | cone 60° | cylinder twin | `√G` bridge only | wins |
   |---|---:|---:|---:|---:|---:|---:|
   | cone 45° (canon) | **0.0064** | 0.0676 | 0.0684 | 0.6423 | 0.7441 | 5/5 |
   | cone 30° | 0.0751 | **0.0065** | 0.1204 | 0.6322 | 0.7466 | 5/5 |
   | cone 60° | 0.0717 | 0.1156 | **0.0064** | 0.6584 | 0.7475 | 5/5 |
   | cylinder twin | 0.9562 | 0.9557 | 0.9571 | **0.3818** | 0.9578 | 5/5 |

   The true host's fit recovers the generating scale, `θ₁ = 0.999–1.000`, in every case except two twin seeds on the placed layout (row 4 below).

3. **The closest rival to 45° is 30°.** It costs `0.040–0.059` NMSE on rings and `0.037–0.103` on placed cells, per seed. The `√G` bridge alone is the worst model in every row, as theorems N1–N2 predict: it sees only `G`.

4. **The fit is sharp, and this cuts both ways.** On the placed layout, the twin's own fit stopped at `θ₁ ≈ 0.73–0.78` in 2 of 5 seeds. Its spectrum spans 11 decades (`L` up to `3.6e11` times the median) because of tiny cells near the apex, so its training loss is very rugged in `θ₁`. Those two seeds give NMSE `0.7–0.9`, though the twin still beats every rival in all 5. Two earlier fitting schemes are superseded by the tables above:
   - **First run** (committed in `5eee073`): a coarse grid that happened to contain each host's nominal `θ₁ = 1`, so true hosts reached `0.006`. But several rival fits sat on the grid's edge, which understated the rivals.
   - **Second run** (stopped): a wider grid without `1`. It missed the true scale by about 11%, and the true host's NMSE rose to `0.12–0.15`.

   The data pin each host's scale tightly, so an 11% scale error costs more than the 45°-vs-30° margin.

5. **Gate, coalesced cell and pairing behave exactly.**
   - The fitted `H` gives `‖K_H W − W H‖ = 4.6e-14` and `‖[R, K_H]‖ = 5.9e-14` (rings).
   - After a correction, the silent and coalesced cells' states change by at most `8e-16`. Dropping them changes the interior write by exactly `0`.
   - The coalesced cell is inactive for the reason "support is the single point `P` on `Γ₀`" (`R-008`).

## Limits

- **Synthetic data.** Each truth obeys one host's law exactly, and only that host's family contains it. This measures whether geometries are distinguishable through the construction, not which geometry real data follow. A real held-out run is the next step.
- **Synthetic placement.** The learned map was trained on synthetic features. Placement is wired in, but its accuracy is not tested.
- **Profile and angular choices are declared, not canon.** These are the piecewise-linear arm-diamond lobes, equal peak strengths, and the hat width. Cells with `D_b > 2 D_a` have no native profile in this family.
- **Rivals.** Only cones of other angles and the same-`G` cylinder twin are included. A flat disk or a native cylinder has no two-setpoint cell construction, so neither is tested.

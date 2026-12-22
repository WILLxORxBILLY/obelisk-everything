# Density-Gradient Pyramid: Three-Arm Diagnostic and Controls

Status: `explore` (exploratory probe, no held-out data, no replay). Code: [`run.py`](run.py). Numbers: [`results.json`](results.json). Module: [`engine/coherent_bridge/density_pyramid.py`](../../engine/coherent_bridge/density_pyramid.py). Theory: [`theory/dynamics/density-pyramid-cylinder-audit.md`](../../theory/dynamics/density-pyramid-cylinder-audit.md).

Arms: **Arm 1**, cone with the exact equal-area pyramid (1, 3, 9, 27, 81 cells) and partner-anchored 3-factor density modes. **Arm 2**, cylinder with equal-area cells, 25 per ring at every depth, flat. **Arm 3**, cone with flat angular-width cells on Arm 2's layout. Budgets are 121 / 125 / 125 cells; the rivals get the extra cells.

## Findings, in plain words

1. **The Theorem 6 control works exactly.** Arm 3 and Arm 2 are the same cells written in two coordinate systems. Their Gram matrices agree to `3e-16`, and their bridge dynamics agree to `7e-15` over `s ∈ [0, 20]`. No test can tell them apart: KL is 0 and likelihood-ratio accuracy is 50% at any number of snapshots. Their predictions agree to `2e-17`. A real-data run with flat cells is a guaranteed tie, before any data is seen.

2. **Neither route, as built, gives the cone a Gram matrix a cylinder cannot also give.**
   - Route A alone (the pyramid with flat cells) ties its cylinder twin exactly (`2e-16`). The pyramid is a layout, and a cylinder can carry the same layout.
   - Smooth angular bumps and every meridional gradient tried (ramp, twin, ledger) also tie exactly, once the profiles are written in relative radius. Theorem 6 is much wider than flat cells.
   - Route B's partner-anchored profile is the one ingredient that feels the cone wall. Re-weighting the cylinder's height axis absorbs it. On the canonical pyramid **one number** does it: a cylinder with height `z ∝ D^1.2711` reproduces Arm 1's `G` to `3e-16`.
   - The repo's earlier "verified escape" (a `0.045` gap) only compared the cone against the identity height map. A fitted map closes it to `3e-15`.
   - The only real residual found anywhere is for nested bands with flat gradients, and it is small: `3e-3` in `G`.

3. **The per-ring QFT and the harmonic pyramid are exact and cheap.**
   - With Fejér bumps, `G` splits into 81 independent harmonic blocks of sizes 5, 4, 4, 3, and so on. The apex ring appears only in the `k = 0` block.
   - `√G` costs `3e-4` of a dense solve, and the coherent bridge runs on it with every identity holding to `≤ 1e-13`.
   - Two costs: band-limited bumps make `G` ill-conditioned (`κ ≈ 2000`; `1681` inside the 81-cell ring), and the block structure belongs to the layout, which a cylinder can carry.

4. **Controls with matched cells (C1, C2).** Arm 1 can be told apart from a *naive* cylinder (one fixed natural height map), but only weakly.
   - KL is `0.002–0.05` nats per snapshot, so 100 snapshots give 57–82% accuracy and 1000 give 72–99.8%.
   - Using the wrong `G` to predict held-out cells costs at most `0.12%` extra error.
   - Against the power-law twin, every number is exactly at chance.

5. **Field-capture controls (C3, comparing different layouts on a common field).** The question is what fraction of a random field's variance each arm's cells capture.

   | Arm | cells | physical field λ=0.15 | physical field λ=0.30 | cylinder field |
   |---|---|---|---|---|
   | Arm 1: cone pyramid, partner gradients | 121 | 0.332 | 0.606 | 0.331 |
   | Arm 2: cylinder constant, flat (pulled back) | 125 | 0.258 | 0.301 | 0.280 |
   | Arm 3: cone constant, flat | 125 | 0.258 | 0.301 | 0.280 |
   | Route A only: cone pyramid, flat | 121 | **0.163** | 0.245 | 0.189 |
   | Route B only: cone constant, partner gradients | 125 | 0.484 | 0.615 | 0.471 |
   | `m ∝ D` pyramid, flat | 127 | 0.243 | 0.300 | 0.262 |
   | `m ∝ D` pyramid, partner gradients | 127 | **0.507** | **0.695** | 0.496 |
   | Arm 1's cells on its same-`G` cylinder twin, pulled back | 121 | 0.246 | 0.482 | 0.234 |

   - Arm 1 beats Arms 2 and 3. All of that win comes from the **radial profile**: the partner Gaussians fill the interior, while flat cells cover only a thin shell. It holds equally on the cylinder-homogeneous field (the negative control), so it is not a cone effect.
   - The **Theorem 5 pyramid layout hurts.** With flat cells it captures 0.163 against 0.258 for the constant layout. With partner gradients it captures 0.332 against 0.484 at λ = 0.15, and roughly ties at λ = 0.30. Equal log-span rings crowd the apex, where the cone has almost no volume, and leave one ring to cover the outer half of the depth range. The `m ∝ D` pyramid (roughly square cells) is best.
   - The only cone-specific effect is the **embedding**. Arm 1 and its same-`G` cylinder twin give identical bridge dynamics, yet capture 0.332 against 0.246, because the cells sit in different places in physical space. This control favors the cone by construction, since that field was defined in the cone's physical space.
   - Null check: white-noise capture equals the cell count exactly for every arm.

## What this means for a real-data run

As specified, Arm 1 vs Arm 2 vs Arm 3 would mostly measure **radial-profile and layout choices, not cone geometry**:

- Arm 3 ties Arm 2 by construction.
- A cylinder carrying Arm 1's cells ties Arm 1 on every cell-level task.

A real-data run can only say something about the cone if it is built around what is left:

- **Parsimony.** The cone fixes the layout and the height exponent (`p* = 0.2711`) with zero fitted parameters; a cylinder must fit them. Score held-out performance with the parameter count charged.
- **Embedding.** Use tasks that read the interior at physical locations.

Two design fixes either way:

- Add **Arm 2T** (the cylinder carrying the cone arm's own cells, with a fitted height map).
- Use **`m ∝ D`**, not `m ∝ D²`.

**Follow-up (same day): where the cone does act.** A coordinate change preserves `G`, but not the physical metric (`chatgpt:6b02e6bd`). Under its own physical gradient budget, the cone selects the layout exponent α = 1 (`m ∝ D`), which is the layout C3 found best. The cylinder selects α = 0. See [`lab/gradient_budget_probe/`](../gradient_budget_probe/README.md): on cone-physical fields the capture-optimal layout is α = 1, and on cylinder fields it is α = 0. The real-data readout to build is a fitted α̂.

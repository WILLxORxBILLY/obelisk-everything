# Full-Construction Obelisk on Umpire Calls

> **Invalidated by `[R-037]` (2026-11-22), pending rebuild.** `model.py` rebuilds the construction without `ObeliskSystem` (it fails `tools/check.py`) and sets L2 by umpire history (a cell turns on once that umpire has expressed at it). Under `[R-037]` activation is read from the state, `I_i = Tr(R E_i)`.

Status: `explore` (running). Code: [`model.py`](model.py) (the construction), [`run.py`](run.py) (stages), [`baselines.py`](baselines.py) (non-Obelisk bar, copied unchanged from `lab/umpire_zone_field/`). Data: 2023–2025 regular-season called balls and strikes in the edge band (|δ| ≤ 0.4), already prepared at `/private/tmp/obelisk-umpire-zone-field/` (not in the repo).

## What makes this an Obelisk test

The field itself carries the strike zone. No non-Obelisk model sits underneath: the league field is Obelisk's own prior state, fit on 2023 by the binary cast-footprint law, and the readout is `σ(c_side + Re(row · a))` with one intercept per field.

| Canon element | How it is in the loop |
|---|---|
| **A at the apex** (`R-001`) | The rulebook zone, fixed and external. It defines the frame: rulebook-normalized `(u, v)`, the polarity angle `θ` about A's centre (`R-007`), and the signed distance `δ` to A's edge. A's edge is `Γ`: `δ = 0` ⇔ departure 0. Nothing fits A. |
| **Two fields** (`R-009`, `R-018`, `R-023`) | **Interior (facts):** a pitch inside A is read as the interior field `x = Q a` at its partner point `Φ(P)`. **Exterior (expressions):** a pitch outside A is read at its expression site `P` through the native returns `(S a)_i` of the cells it sits in. |
| **Cells with two setpoints** (`R-004`, `R-005`, `R-033`, `R-034`) | Exterior sites from a populated expression space (k-means on 2023 sites). Smooth two-anchor native profiles peak at `P_r`, `P_v`; exact 3D `G`, stiffness `A`, `L = S⁺AS⁺`. Wide-span cells are allowed. |
| **Learned placement** (`R-027`) | Each call is an expression at `P = (1 − b, θ, a)`, with height `a = h(count, batter side)` and departure `d = κ|δ|`. `h(·)` and `κ` are learned on 2023 by held-out log-loss. |
| **Paired bridge, phase** (`R-031`, `R-032`) | Complex `a`, interior `x = Q a`. Between calls, `a ← exp(−(γ + λL + iθL)Δτ) a` with `Δτ` = days + per-pitch step (classical time). Phase lives in `Im a` and returns to readings through the rotation. |
| **Cast-footprint loop** (`R-025`) | Each call writes back through the same row it was read with, under the persistent evidence-holding binary law (tracked precision: the loop's exact equilibrium, `constraint-field.md` Theorem 1). |
| **L1** | 1 on every regular-season call (A supplied, operative). |
| **L2** (`R-026`) | Per umpire, a cell reads and writes that umpire's deviation only after the umpire has expressed at it. |
| **L3** (`R-008`) | Departure: `d = κ|δ|`, and the field's implied 50% crossings per face vs A's edge. A `d = 0` cell is silent. |

**Ablations**, each tuned with the same configurations: no phase (real `a`), no propagation (`λ = θ = 0`), no gate, write-once (fixed gain instead of the persistent law), and the static league field. **Baselines (not Obelisk):** league logistic per face × side × count, plus the per-face Kalman shift and the flat perimeter kernel reader (the best reader in the zone benchmark).

**Splits.** 2023: cells, placement, league field. 2024: tuning, on a fixed random 30 umpires for compute, with the same 12 sampled configurations for every Obelisk arm. 2025: one scored look, all umpires, umpire-paired bootstrap (99%).

## Results

Pending.

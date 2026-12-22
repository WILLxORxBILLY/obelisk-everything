# The law of motion in Obelisk's coordinates

Agent-written 2026-11-09, about 21:00 CST, on Billy's order of 20:52 CST. It translates `/Users/wrm/Developer/billy/notes/model-update-20261109/UNIFIED-MODEL-20261109.md` §5 (the law), §5.13 (the cells in the cone) and §7.1 to §7.5 (the network and its likelihood) into Obelisk's terms. Code: `py/cone_3d_law.py` and the law files beside it.

Labels: [M] proved (in UNIFIED, or in Obelisk's Lean at `ef50064`); [N] checked numerically only; [R] a reading. On W-050's footing the whole law is a hypothesis under test. It is not a claim of Obelisk's theory.

## 0. Words

| Obelisk | Here | Note |
|---|---|---|
| cell (TC-020) | cell i = 0 … N − 1 | fixed; it does not enter or leave |
| height h, departure d, direction θ | the same | the cell's place |
| A, the unit cone `cone` = {0 ≤ h ≤ 1, ‖x‖ ≤ 1 − h} (`Geometry.lean:179`) | A, the order (inside the cone) | a cell of reality sits outside it, d > 0 |
| the slab 0 ≤ h ≤ 1 (`Interior.lean:189`) | — | the drawing lemmas need it; level motion can leave it (§7) |
| `halfWidth` (`Wedges.lean:197`) | the cell's half-width α | UNIFIED calls it the cell's "window"; Obelisk's "window" is an observation window in time, which here is a **calendar window** |
| `unionGap` (`Wedges.lean:420`), a volume | the **drawing gap** | distinct from the setpoint distance below |
| — | the **setpoint distance** g = d/√2 | UNIFIED's "gap" (R9); the quantity `positive_gap_barrier` keeps positive here |
| poles global 0°, output 90°, local 180°, input 270° | the compass; UNIFIED says outer, output, inner, input | the loop runs global → input → local → output, decreasing angle |
| stance | which unit fires at a cell: the movement M or the counter K | §9 |
| state, configuration (C-035) | state: everything in §2; configuration: every cell's (h, d, θ) | the configuration is a function of the state |

## 1. A cell's place and what follows from it

Cell i sits at (h_i, d_i, θ_i) with h_i ≤ 1 and d_i > 0. Its depth below A is 1 − h_i and its distance from the axis is (1 − h_i) + d_i. Everything below follows with no further choice (R9; UNIFIED §3.5, §3.6, §4).

| Quantity | In Obelisk's coordinates | Source |
|---|---|---|
| level (separation) | σ_i = √(d_i·(d_i + 2(1 − h_i))); 4·Area(A, s*_i, q_i) = σ_i² | R9(c) [M] |
| setpoint | s*_i = ((2(1 − h_i) + d_i)/2)·(1, u_θi): depth and distance from the axis both (2(1 − h_i) + d_i)/2, on A's cone | R9 [M] |
| setpoint distance | g_i = d_i/√2 | R9(d) [M] |
| setpoint depth | \|A s*_i\| = (d_i + 2(1 − h_i))/√2, and g_i·\|A s*_i\| = σ_i²/2 | R9(d) [M] |
| half-width | α_i = arccos((1 − h_i)/((1 − h_i) + d_i)) = arccos(`segA` h_i d_i) = 2·arctan(√2·g_i/σ_i); 0 if the cell is on or inside the cone | `Wedges.lean:197`, `CircleSegment.lean:28`; R9(b) [M] |
| interior share | (α_i − sin α_i·cos α_i)/π | `CircleSegment.lean:632` `interior_share_single` [M] |
| wedges apart | `WedgesApart`(i, j): α_i + α_j ≤ angle(θ_i, θ_j), the unoriented angle in [0, π] | `Wedges.lean:261` [M] |
| drawing gap | for the tent drawing `shadowOf` (`Interior.lean:1403`): volume of cone ∪ the cells' tents, minus the cone's; it adds over groups whose cross pairs are apart | `unionGap`, `unionGap_union` (`Wedges.lean:420`, `442`) [M]; computed here on a grid, slab only |

## 2. The state at moment s

For each cell i and each pole X ∈ {M, K}:
- activity a_X(i, s) ∈ {0, 1};
- refractory count r_X(i, s) ∈ {0, …, R};
- fatigue F_X(i, s) ≥ 0;
- persuadability π_i(s) ∈ [0, 1], shared by both poles;
- place (h_i, d_i, θ_i).

The order keeps A's imprint Q_A and every deposit made so far, and only gains. Cell i reads it **retarded**: a deposit made by cell j at moment u reaches cell i at moment u + |i − j|, where |i − j| is the distance between cell indices round the compass (one cell per moment; R8 under P-Sig′). n_all(i, s), n_M(i, s) and n_K(i, s) are the content newly read at s: all deposits, movement deposits and counter deposits. The configuration is a function of this state (C-035).

## 3. Who exchanges with whom

Cells i and j are **linked** iff ¬`WedgesApart`(i, j): angle(θ_i, θ_j) < α_i + α_j [M, by definition]. Over a link:
- The cell ahead in angle (counter-clockwise, the loop's source side) sends with w_f = w(1 + χ). The one behind sends with w_b = w(1 − χ), where w = 1 and χ is the chiral weight (χ > 0: the loop's direction).
- [R] *Agent's choice, not ruled:* every link carries the same (w_f, w_b), whatever its length.
- The conductance is g_ij(s) = π_i(s)·π_j(s): both sides' channels must open (R7).
- The **exchange current** into cell i from pole X is u_i^X(s) = Σ_{j linked to i} g_ij·w_ij·a_X(j, s). The **uptake** is u_i(s) = u_i^M(s) + u_i^K(s).

[M] With every cell at one half-width α₀ ∈ (π/N, 2π/N] (N = 24: π/24 < α₀ ≤ π/12), each cell is linked to exactly its two neighbours. The law is then the nearest-neighbour ring law, firing for firing (C3D1).

## 4. Persuadability (R7, close-then-open, multiplicative excitation)

At each moment s, before any cell decides:
- excitation E_i(s) = (number of lit units, either pole, among the cells linked to i, + I_i(s))·(1 + κ_π·n_all(i, s)). I_i is the amplitude of any outside event or trigger at cell i, into either pole. A quiet cell with no event has E = 0, whatever it reads;
- close on fatigue: π_b = π_i(s − 1)·exp(−γ(F_M(i, s) + F_K(i, s)));
- relax to its resting value: π_r = π_b + λ(π₀,i − π_b);
- open on excitation: π_i(s) = π_r + (1 − e^(−αE_i(s)))·(1 − π_r).

Each step keeps π in [0, 1].

## 5. The margin and firing (the kinetic Ising transition law)

  m_X(i, s) = u_i^X(s) + G_i + π_i(s)·ext_X(i, s) − θ_i − F_X(i, s),

with
- ext_M = κ_E·n_all + κ_MK·n_K + I^M: the movement reads all new order content and answers new counter content;
- ext_K = κ_K·n_M + I^K: the counter answers new movement content.

These are **symmetric opposing poles**: κ_MK = κ_K by default (Billy, 18:08). G_i is the background load and θ_i the threshold, one value per cell, per quadrant or for all (18:08).

A unit with r_X(i, s) = 0 fires at s + 1 with probability σ(β·m_X(i, s)), σ(z) = 1/(1 + e^(−z)). β = ∞ means: fire iff m ≥ 0. This is a kinetic Ising (stochastic binary recurrent) network: Glauber dynamics updated all at once, with refractoriness (UNIFIED §7.1).

## 6. Given the firings, the rest is deterministic

- **Refractory:** r ← R on firing, else r ← max(0, r − 1).
- **Fatigue:** F_X(i, s + 1) = F_X(i, s)·(1 − 1/τ_F) + φ·a_X(i, s).
- **Deposits:** each firing deposits one unit, tagged with its pole, into the order at its cell.

## 7. Level motion (R9(d), `positive_gap_barrier`)

With rate η_g ≥ 0, after each moment s:

  g_i(s + 1) = g_i(s)·exp(−η_g·π_i(s)·u_i(s)).

The cell keeps its level σ_i and direction θ_i. Its new place follows from (σ_i, g_i): d_i = √2·g_i, 1 − h_i = (σ_i² − d_i²)/(2d_i).
- [M] g_i(s) = g_i(0)·exp(−η_g·Σ_{u<s} π_i(u)·u_i(u)) > 0 for every finite s. This is `positive_gap_barrier` in discrete moments, with k_s = η_g·π·u: the cell never reaches the cone's surface in finitely many moments (R4).
- [M] |A s*_i| = σ_i²/(2g_i) only deepens, and α_i = 2·arctan(√2·g_i/σ_i) only narrows. So links only close (C3D3).
- [M] A cell with π_i·u_i = 0 in a moment does not move in it. An unpersuadable cell (π = 0) never moves (C3D5).
- **Deepening leaves the slab.** As d_i falls on a level, 1 − h_i grows without bound, so h_i falls and soon passes below 0. For example, h = 0.5, d = 0.25 moves to h ≈ −0.51 by d = 0.1.
  - `halfWidth` and `mem_wedge_iff_angle` need only h ≤ 1 (`Wedges.lean:211`), so half-widths and links stay well defined.
  - The drawing lemmas (`unionGap_union`) are stated for cells in the slab. They do not apply to a cell below h = 0, and the code's drawing gap refuses such cells.
- η_g = 0 is the default and keeps every cell in place. No value of η_g is declared; it is for data.

## 8. Two timescales: calendar windows and moments

In calendar window t:
- the uptake is U_t = Σ_i u_i(s) + Σ_{waiting events} π_c·a;
- N_t ~ Poisson(κ·U_t) moments tick, at most S_max (`GatedClock`, k₀ = 0);
- outside events wait and are delivered at the first moment ticked.

After the window's moments, once per window (Billy, 18:08):
- F_X(i) ← F_X(i)·(1 − 1/τ_F^cal);
- π_i ← π₀,i + (1 − λ^cal)·(π_i − π₀,i).

[M] **Quiescence (C-036).** If no cell is lit and nothing waits, U_t = 0, so no moment ticks. Then every cell's (h, d, θ), setpoint, setpoint distance, half-width and links are bitwise unchanged across any run of quiet windows, while fatigue and resting persuadability relax (C3D4). There is no unforced relaxation toward the cone.

[R] *Agent's reading, not ruled:* the calendar relaxation is added to the per-moment one, not put in its place.

## 9. Stance is orthogonal to place

Stance is which pole fires at a cell. Place is (h, d, θ). A cell's motion depends on its uptake from both poles together.
- [M] With κ_E = 0 the two poles are exchangeable. A counter-led episode then moves every cell exactly as the movement-led one does, with the poles' histories exchanged (C3D6, SP3).
- With κ_E > 0 the movement also reads all new content, so the two differ in drive, not in how place responds.

## 10. Declared values (none fitted)

| Symbol | Value | Note |
|---|---|---|
| N | 24 | cell j at 15°·j; global j = 0, output 6, local 12, input 18 |
| θ (threshold), G (load) | 0.9; 0 or 0.3 | per cell or per quadrant allowed |
| R, τ_F, φ | 3 moments, 100, 0.15 | |
| κ_E, κ_K, κ_MK | 0.05, 0.5, 0.5 | κ_MK = κ_K by default |
| χ | 0.5 (directed) or 0 | w_f = 1.5, w_b = 0.5 |
| π₀, α, κ_π | 0.3, 3, 0.1 | |
| (γ, λ) | slow (0.05, 0.05); fast (0.2, 0.2) | |
| κ, S_max, k₀ | 0.25, 6, 0 | the gated clock |
| τ_F^cal, λ^cal | 100 windows, 0.05 per window | agent's values on the 18:08 ruling |
| β | 20, 10, 6, 4 in the noisy runs; ∞ deterministic | |
| η_g | none declared | 0 by default |

[N] At these values the symmetric poles relight each other. One trigger gave about 1,700 movement firings in 300 moments, against 290 with the counter as the only answering pole (UNIFIED §6.8). At κ_MK = 0.1 an episode keeps about its old size.

## 11. The likelihood

- [M] **When every cell is observed** (N2, UNIFIED §7.2), the log-likelihood is exact and concave in the natural parameters β·(w_S, w_K, G − θ, κ_E, κ_K, φ, trigger), with w_S = (w_f + w_b)/2 and w_K = (w_f − w_b)/2.
  - Symmetric poles put the movement's answer to n_K on the same parameter β·κ_K, or on its own β·κ_MK.
  - The baseline may be one per quadrant.
- **Hidden-state score from four quadrant counts** (UNIFIED §7.5).
  - The particle filter is exact when every cell is its own group, and no particle died on 40 records.
  - Its score did not point back to the truth at 128 particles on the symmetric law's busy records; the bias falls with more particles.
- **Not built** for the cone field: pairwise links and moving places in the likelihood or the filter.

## 12. What the law does not contain

- Cells do not enter or leave (C-036's part 3).
- The order's field E (R8) does not drive the motion; only exchange does.
- Departure does not oscillate (C-037's part 1); setpoint distance only closes.
- No phase family, no depth dimension beyond each cell's place, and no perception over window links.
- Not fitted to any data.

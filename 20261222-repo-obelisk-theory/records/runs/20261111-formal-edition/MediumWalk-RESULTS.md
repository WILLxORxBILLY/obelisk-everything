# MediumWalk: results M1, M2, M5, M6, M8 of the theory candidate in Lean

Agent-written (Claude Code, alpha-trion, 2026-11-11), **tracker #160**. Nothing here is adopted and
nothing here is theory text. The module is an ADDED candidate encoding, outside the build root
(not imported by `Obelisk.lean`), Mathlib only, uncommitted.

- Module: `theory/proofs/lean/Obelisk/MediumWalk.lean` (616 lines)
- Axiom report: `theory/proofs/lean/check/MediumWalkAxioms.lean` (81 declarations)
- Source statements: `records/runs/20261111-surface-rule-change/input/handover/swarm/assemble/THEORY-CANDIDATE.md`,
  section 2.3 D (M1, M2, M5, M6, M8), definitions in 2.1 (D1, D3); the proofs it cites are in
  p04-medium and p10-work-and-stirring (read from the snapshot
  `records/runs/20261111-order-and-watch/snapshots/physics-tie-back-20261111T1923Z/swarm/`).
  The j4 draft `J4_06_Medium.lean` (all `sorry`, never compiled) was the starting point for the
  definitions of `init`, `step`, `walk`, `walkRem`.

## The picture first

A place 16 cells out from the cone sends 100 units toward it. The walk sends each unit one cell per
step, down or across, and between steps it may switch heading with chance a. Before (a = 0): the 100
units land in two lumps, at the two right-angle cast points, after exactly 16 steps. After (a = 0.1):
still exactly 100 units land, still after exactly 16 steps, still only on the strip between the two
cast points, but only about 21 of them on the two cast points; the rest are spread over the strip.
The surviving shape changes (two lumps become a spread profile with two small end lumps), the total
does not. Adding removal at the same rate for both headings dims the whole profile by the same factor
without changing its shape. Every "work" measure that is a sum of a convex function of the per-cell
amounts can only fall under the smearing. These are the statements proved below.

## Encoding (the agent's, ADDED candidate encodings, adopt nothing)

- `walk a pD pX t`: amounts on (strip index k, heading) after `t + 1` steps, so cast length
  `d = t + 1`. Index k counts down steps; k = 0 is the across cast point, k = d the down cast point.
  Shares `pD` (down) and `pX` (across) are set at the first step, no switch before the first step
  (the convention that reproduces p04's 73/21/0.1 percent).
- `walkRem a q pD pX t`: the same with every step keeping the share `q` (`q = e^{-γ}`), the same for
  both headings.
- `departure r h = r + h - 1`, restated from D1 (approved) so the module imports Mathlib only.
- `jointSum φ u N` (sum of φ over cell and heading) and `cellSum φ u N` (φ of each cell's total):
  tools only, the work measures of p10.

## Results

| Result | Verdict | Theorems |
|---|---|---|
| M1 Arrival | Proved after correction | `departure_after_steps`, `outside_before_arrival`, `on_surface_iff`, `landing_in_strip`, `landing_on_cone`, `down_point_below_base`, `walk_support`, `walk_ends_zero` |
| M2 Cast-point share | Cast-point share proved as stated (with the emission normalised); full closed form **not proved** | `cast_points`, `cast_point_share`, `cast_point_share_normalised` |
| M5 Factorisation | Proved as stated | `walkRem_eq`, `removal_factorises` |
| M6 What is conserved | Proved as stated (part iii in its corrected form, which the candidate already carries) | `walk_mass`, `imbalance`, `downTot_eq`, `acrossTot_eq`, `downTot_conserved_iff`, `acrossTot_conserved_iff`, `sq_step`, `sq_walk_le` |
| M8 Smoothing never raises work | Proved as stated for smearing; the extension to removal is false as p10 states it and is proved in corrected form | `smoothing_never_raises`, `smoothing_keeps_amount`, `step_convex_le`, `walk_convex_antitone`, `barrier_convex`, `walk_barrier_work_antitone`, `cell_joint_bounds`, `cell_work_rise_le_log_two`, `walkRem_convex_step`, `removal_can_raise_sum` |

### M1 Arrival: proved after correction

Statement in the candidate: "Every two-cast walker arrives after exactly d steps, inside the strip."

Proved, in plain words:
- `departure_after_steps`: after i down steps and j across steps of size ε the departure has fallen
  by exactly (i + j)ε, whatever the place.
- `outside_before_arrival`, `on_surface_iff`: for a place whose departure is n cells (ε > 0), a path
  is strictly outside the cone while it has taken fewer than n steps, and on the cone line exactly when
  it has taken n.
- `landing_in_strip`: a walker that arrives with k ≤ n down steps lands on the cone line at height
  h − kε, between the down cast point's height 1 − r and the across cast point's height h.
- `walk_support`, `walk_ends_zero`: at the level of amounts, after d steps nothing sits beyond
  index d, nothing heads down at index 0 and nothing heads across at index d.

Correction: "inside the strip" means on the drawn cone only when the place has r ≤ 1. With r ≤ 1 and
h ≤ 1 every landing height is in [0, 1] (`landing_on_cone`). With r > 1 the down cast point lands at
height 1 − r < 0, below the base, where there is no surface (`down_point_below_base`). That is
p04's own qualification (its E5, left open on Will's word that he does not want a rule yet on casts
landing on "nothing"); the candidate's one-line M1 drops it.

### M2 Cast-point share: share proved; closed form not proved

Proved, in plain words: after d steps the down cast point holds pD(1 − a)^(d−1) and the across cast
point holds pX(1 − a)^(d−1) (`cast_points`); together (pD + pX)(1 − a)^(d−1) for any split and any
real a (`cast_point_share`); with the emission normalised, pD + pX = 1 and d ≥ 1, exactly
(1 − a)^(d−1) (`cast_point_share_normalised`). The normalisation is the only hypothesis, and the
candidate's "for any split" already assumes it.

Not proved: "full closed form by run counting" (p04 Proposition 1, the binomial sums over runs).
Nothing in the module states it. What remains is the identity, for d ≥ 2 and 0 < k < d,
total at index k after d steps =
Σ_{j≥1} a^(2j−1) b^(d−2j) C(k−1, j−1) C(d−k−1, j−1) + Σ_{j≥1} a^(2j) b^(d−1−2j) [pD C(k−1, j) C(d−k−1, j−1) + pX C(d−k−1, j) C(k−1, j−1)], with b = 1 − a.
The route would be heading-resolved closed forms checked against the one-step recursion with
Pascal's rule; it was not attempted. p04 verify checked it numerically (3e−12 against the recursion).

### M5 Factorisation: proved as stated

Proved: with every step keeping the share q, the state after d steps equals q^d times the
smearing state, at every index and heading (`walkRem_eq`, any real q); with q = e^(−γ) the factor is
e^(−γd) (`removal_factorises`). Hypothesis: removal is the same for both headings, which is the
candidate's wording. p04's further line (heading-dependent removal tilts the profile by
e^(−γ_D k − γ_X (d−k))) is not formalised.

### M6 What is conserved: proved as stated

- (i) `walk_mass`: the total over the strip after every step is pD + pX: smearing keeps the amount.
- (ii) `imbalance`: after d steps the heading imbalance Σ(down − across) is (1 − 2a)^(d−1)(pD − pX)
  (the candidate's (1 − 2a)^(t−1) with t counting steps). Any real a.
- (iii) `downTot_conserved_iff`, `acrossTot_conserved_iff`: the down total (equally the across total)
  is the same after every step if and only if a = 0 or the split is even. This is p04 verify's
  correction of p04's "only for a in {0, 1}", which the candidate already carries; it is proved
  here as an if-and-only-if over all real a. `downTot_eq` and `acrossTot_eq` give the totals exactly:
  ((pD + pX) ± (1 − 2a)^(d−1)(pD − pX))/2.
- (iv) `sq_step` is an exact identity: one step lowers the sum of squares over (cell, heading) by
  exactly 2a(1 − a) Σ(down − across)². `sq_walk_le`: so for 0 ≤ a ≤ 1 it never rises.

### M8 Smoothing never raises work: proved for smearing; removal extension corrected

Proved as stated:
- `smoothing_never_raises` (p10 Theorem 1): for a finite profile, a matrix with non-negative entries
  whose rows and columns each sum to one never raises Σφ, for φ convex on any convex set holding the
  profile. φ(0) = 0 is not needed in this square case; `smoothing_keeps_amount` says the total is kept.
- `step_convex_le`, `walk_convex_antitone` (p10 Theorem 2): on the half-line the walk's step is not a
  square doubly stochastic matrix (index 0 receives nothing heading down), and this is where φ(0) = 0
  enters. Hypotheses: 0 ≤ a ≤ 1, non-negative shares, φ convex on [0, ∞) with φ(0) = 0 (convexity on
  [0, ∞) rather than on all reals, so that x log x is covered). Then Σφ over (cell, heading) after d'
  steps is at most its value after d steps whenever d ≤ d'.
- `barrier_convex`, `walk_barrier_work_antitone`: the barrier work Σ(x − b)₊ with b ≥ 0 is such a
  measure, so it never rises under smearing.
- `cell_joint_bounds`, `cell_work_rise_le_log_two` (p10 Corollary 2.1): counted by cell only,
  Σ x log x over the cell totals lies between the heading-resolved sum and that sum plus
  (amount) × log 2, so it can rise with cast length by at most (pD + pX) log 2, that is ln 2 per unit
  emitted. This is the cell-only "work rises by at most ln 2" with the work written as Σ x log x
  (the free-energy work minus terms fixed by the amount and the reference, which do not change
  under smearing). The p10 entropy normalisation (D = ln N − H) is not encoded.

Correction: p10 Theorem 2 extends the monotonicity to removal ("for every γ ≥ 0", every convex φ
with φ(0) = 0). That is false: `removal_can_raise_sum` takes φ(x) = −x (convex, zero at zero),
a = 0, all emission down, q = 1/2, and Σφ rises from −1/2 to −1/4. The corrected statement,
`walkRem_convex_step`: with removal 0 ≤ q ≤ 1, one step gives Σφ(after) ≤ q · Σφ(before). So the
sum is non-increasing whenever it is non-negative (for example the barrier work, where φ ≥ 0), and
p10's free-energy case goes through only because that measure is homogeneous of degree one, which
this module does not encode. The candidate's own M8 line does not mention removal, so its statement
stands as written.

## What this does not establish

- Nothing about which medium the model has, or whether either candidate is the medium; nothing about
  the surface rule acting on what arrives.
- Not M3, M4, M7, M9, M10, M11, nor the closed form in M2.
- Not the equality cases (strict decrease of the free-energy work for 0 < a < 1).
- Nothing for strips past the base under any of the "lands on nothing" conventions.
- No real-world reading: amounts, headings and work are encodings with no measurement attached.

## Carriers and staleness

Nothing here touches `theory/CLAIMS.jsonl`, `theory/APPROVALS.jsonl` or any registered module. D1 is
the only approved input and is restated, not imported. No definition here is motivated by Canonicle
or any other application. The shared checkout had other sessions' uncommitted changes when this was
built (`theory/APPROVALS.jsonl`, `theory/CURRENT-POSITION.md`, `theory/changes/README.md`,
`theory/claims-bindings.json`, `Obelisk/CastGeometry.lean`, `Obelisk/InteriorStore.lean`, a TC-039
file); this module does not import or read them.

## Build record

- Toolchain: Lean 4.34.0 (commit 293d5d0c0c3f, arm64-apple-darwin), Mathlib rev
  `5ed2965256430c3649e86755f9576b54eca72435` (lake manifest, tag v4.34.0); no cache download, no
  network.
- Repository commit: `2ebf0a848f00c68395918949b3229418498e520d` (working tree, module uncommitted).
- Commands, from `theory/proofs/lean`, with `~/.elan/bin` on PATH:
  - `rm -f .lake/build/lib/lean/Obelisk/MediumWalk.olean; lake build Obelisk.MediumWalk`:
    exit 0, "Build completed successfully (8924 jobs)", 0 warnings, 0 errors.
  - `lake env lean check/MediumWalkAxioms.lean`: exit 0; 81 declarations reported: 68 on
    [propext, Classical.choice, Quot.sound], 11 on [propext, Quot.sound], 1 on [propext], 1 on none.
    No `sorryAx`, no other axiom.
- Forbidden tokens: `grep -nE "\bsorry\b|\badmit\b|sorryAx|^\s*axiom "` over the module and the check
  file finds nothing.
- The check file lists every constant with prefix `Obelisk.MediumWalk` from an environment scan
  (`run_cmd` over `env.constants`, run with `lake env lean`; the scan file lived in the session
  scratchpad and is not kept).
- SHA-256: build log `8e137dd7f54b4626e6ba847e47f890c5e40c93870dc15375730f9bc7642734a8`; axiom
  output `4896ecfef507c73747087f784a6a403f1b18fa306631ba68770176f2d715b7c6`; module
  `c2de648baed17f1dae5939cfe67a3cf9599fd3ffc90f7dab868359cbeb6d466a`; check file
  `f2f7df8afedb3bfb22e0dec59ef913ab00c97f830f9d249dac662d4ec5173262`. The logs themselves were
  in the session scratchpad and are not kept; rerun the two commands to reproduce.
- Not done, per the brief: no step in `theory/proofs/reproduce.sh`, no import in `Obelisk.lean`, no
  commit. The step the lead would add, matching the PlaceLattice one:
  `lake build Obelisk.MediumWalk` then `lake env lean check/MediumWalkAxioms.lean`.

## How to check

From `theory/proofs/lean`: `lake build Obelisk.MediumWalk`, then
`lake env lean check/MediumWalkAxioms.lean` and confirm every line names only propext,
Classical.choice and Quot.sound, or none. Read each theorem statement in the module against the
plain-words line above; the statements, not the proofs, are what a reviewer should challenge.

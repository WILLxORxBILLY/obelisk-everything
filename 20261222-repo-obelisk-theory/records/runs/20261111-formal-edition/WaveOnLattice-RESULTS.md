# WaveOnLattice: the wave reading of the cast in Lean (W2, its continuous counterpart, M4 and M6 on a line)

Agent-written (Claude Code, alpha-trion, 2026-11-11), **tracker #160**. Nothing here is adopted and
nothing here is theory text. The module is an ADDED candidate encoding, outside the build root (not
imported by `Obelisk.lean`, no step added to `theory/proofs/reproduce.sh`), Mathlib only, uncommitted.

- Module: `theory/proofs/lean/Obelisk/WaveOnLattice.lean` (376 lines)
- Axiom report: `theory/proofs/lean/check/WaveOnLatticeAxioms.lean` (47 declarations)
- Source statements: section 2.3 B (W2) and section 2.3 D (M4, M6) of
  `records/runs/20261111-surface-rule-change/input/handover/swarm/assemble/THEORY-CANDIDATE.md`
  (another session's scratch work; it cites p03 S4.4 and p04 Prop. 3 and Prop. 5).
- Does not import `Obelisk.MediumWalk` (another agent's module on the strip walk); the line walk here
  is a separate, symmetric encoding, and the two are compared below.

## The picture first

Lay the grid of places along the two cast directions, one cell per step down and one per step across.
Before: an arbitrary field of values on the grid; at each unit square the four corner values are
unrelated. After imposing the lattice rule (far corner = two near-side corners minus the near corner),
the surviving shape is rigid: the whole field is fixed by one row and one column. Every value is "how
far along the down direction" plus "how far along the across direction", so a bump placed on the row
slides unchanged along its column and a bump on the column slides unchanged along its row. Nothing
spreads. This is what "wave" means here: two profiles that pass through each other without changing.

Now let the medium switch heading. Before (a = 0): a lump heading right and a lump heading left move
apart one cell per step, unchanged; total occupancy is exactly the two-profile split above, in the
rotated coordinates x − t and x + t (`walk_zero_split`). After (0 < a < 1): the total amount is still
exactly conserved, but each lump bleeds into the other heading, the two-lump shape fills in between,
and the excess of right-heading over left-heading amount shrinks by the factor 1 − 2a every step. The
volume readout (total amount) is unchanged; the surviving shape is not: two travelling lumps become a
spread profile with decaying end lumps. The exact law of that change is the discrete telegraph
recurrence below; at a = 0 it is the lattice wave rule, at a = 1/2 it is the plain random-walk average.

## Results

| Brief item | Standing | Lean theorems |
|---|---|---|
| (1) W2, lattice rule iff split, integer grid | proved as stated | `latticeRule_iff_split`, `latticeRule_explicit`, `split_unique`, `latticeRule_determined`; quadrant grid `latticeRuleNat_iff_split` |
| (2) Continuous counterpart | proved, both directions, with weaker hypotheses than "twice differentiable" | `split_of_mixed_zero`, `exists_split_of_mixed_zero`, `mixed_zero_of_split`, `mixed_zero_iff_split` |
| (3a) Exact second-order recurrence for total occupancy (discrete telegraph, compare M4) | proved (exact form derived here; the candidate gives only the continuum law) | `telegraph`, `telegraph_difference`, `telegraph_heading`; bridge `walk_zero_split`, `occ_walk_zero` |
| (3b) Conservation of the total amount (M6 i) | proved, needing a hypothesis: finite total in each heading | `total_conserved`, `occ_tsum_conserved` |
| (3c) Heading imbalance decays by 1 − 2a per step (M6 ii) | proved after correction of the exponent (convention), needing finite totals | `imbalance_decay`, `heading_totals`, `imbalance_tendsto_zero` |

### (1) W2, the lattice rule

`LatticeRule φ` for `φ : ℤ → ℤ → ℝ`: for all integers i, j,
φ(i+1, j+1) = φ(i+1, j) + φ(i, j+1) − φ(i, j).

- `latticeRule_iff_split`: the rule holds at every unit square if and only if there are F, G with
  φ(i, j) = F(i) + G(j) for all i, j. **Proved as stated**, no further hypotheses.
- `latticeRule_explicit`: under the rule, φ(i, j) = φ(i, 0) + φ(0, j) − φ(0, 0).
- `split_unique`: F and G are unique up to moving one constant between them.
- `latticeRule_determined`: two fields obeying the rule that agree on the row and column through the
  origin agree everywhere.
- `latticeRuleNat_iff_split`: the same equivalence on the quadrant grid ℕ × ℕ (a grid with a corner).

Not established: the candidate's further remarks that the rule "equals the Courant-number-one
leapfrog" and the mirror form φ(p) + φ(p*) (which the candidate itself conditions on the field inside A
obeying the same rule) are not formalized. The leapfrog link appears only in the form proved in (3a):
the a = 0 telegraph recurrence p(t+2, x) = p(t+1, x−1) + p(t+1, x+1) − p(t, x) is the lattice rule
written in the rotated coordinates, and `walk_zero_split` gives its two-profile solution. The grid here
is the full grid or the quadrant; the cone's law region (a triangle bounded by the surface) is not
encoded, so nothing here says which edge values the surface supplies.

### (2) The continuous counterpart

Hypotheses in plain words: at every point the field φ(r, h) has a rate of change in h, called ψ(r, h);
and that rate ψ has rate of change 0 in r at every point.

- `split_of_mixed_zero`: then φ(r, h) = φ(r, 0) + φ(0, h) − φ(0, 0) for all real r, h.
  `exists_split_of_mixed_zero`: so φ = F(r) + G(h).
  This is **stronger than the brief asked**: no second derivative in either variable alone, no
  continuity of the mixed derivative, and no equality of the two mixed orders (Schwarz) is assumed. A
  twice continuously differentiable φ with vanishing mixed derivative is a special case.
- `mixed_zero_of_split`: conversely, if φ = F(r) + G(h) with G differentiable (F arbitrary, not even
  continuous), then the h-rate of φ is G′(h) and its r-rate is 0.
- `mixed_zero_iff_split`: for φ differentiable in h everywhere with h-rate ψ, "ψ has r-rate 0
  everywhere" iff "φ = F(r) + G(h) with G differentiable".

Not established: the order taken is ∂_r ∂_h (first h, then r); the other order is not treated. The
domain is the whole plane; on the cone's law region (not convex in the relevant sense near the
boundary pieces, and not a product of intervals) the argument would need to be redone region by
region. d'Alembert's formula with data on the surface (W1) is not formalized.

### (3) The two-heading walk on a line

Encoding (ADDED, adopts nothing): a state is an amount heading right R(x) and an amount heading left
L(x) at each integer cell x. One step: each amount keeps its heading with chance 1 − a and switches
with chance a, then moves one cell in the heading it now holds:
R′(x) = (1 − a) R(x − 1) + a L(x − 1),  L′(x) = (1 − a) L(x + 1) + a R(x + 1).
Total occupancy p(x) = R(x) + L(x). Switching happens at every step, including the first.

**(3a) Discrete telegraph law.** `telegraph`: for every real a, every initial state (no summability,
no sign condition), every t ≥ 0 and every cell x,

p_{t+2}(x) = (1 − a) [p_{t+1}(x − 1) + p_{t+1}(x + 1)] − (1 − 2a) p_t(x).

`telegraph_difference` gives the same as
(p_{t+2} − 2p_{t+1} + p_t) + 2a (p_{t+1} − p_t) = (1 − a)(p_{t+1}(x+1) − 2p_{t+1}(x) + p_{t+1}(x−1)),
the lattice form of ∂_tt p + 2β ∂_t p = c² ∂_xx p with damping a per step and squared speed 1 − a.
Why it holds: one step has trace (1 − a)(shift right + shift left) and determinant (1 − a)² − a² =
1 − 2a, so every linear reading of the state satisfies this recurrence; `telegraph_heading` shows the
heading field R − L obeys the same one. At a = 0 it is the lattice wave rule, at a = 1/2 the memoryless
random-walk average. `walk_zero_split`: at a = 0, R_t(x) = R_0(x − t) and L_t(x) = L_0(x + t).

The candidate's M4 states the continuum law ∂_tt p + 2β ∂_t p = ∂_xx p with Bessel-density solutions;
this module does **not** prove the continuum limit, the Bessel form or the atoms e^{−λ}/2. The
recurrence above is exact and is new relative to the candidate's text, which gives only the limit.

**(3b) Conservation.** Hypothesis added: the initial amounts in each heading have a finite total
(summable over the integers; `FiniteTotal`). Sign is not needed and a may be any real.
`total_conserved`: total right amount plus total left amount is the same after every number of steps.
`occ_tsum_conserved`: the same for the summed total occupancy. Without the finiteness hypothesis the
statement is not meaningful (the sums are not defined), so this is "needs a hypothesis", not "false".

**(3c) Imbalance decay.** Same hypothesis. `imbalance_decay`: (total right − total left) after t steps
= (1 − 2a)^t × (its initial value). `heading_totals`: right total = (T + (1 − 2a)^t I)/2 and left total
= (T − (1 − 2a)^t I)/2, with T the conserved total and I the initial imbalance; so each heading's total
is separately conserved (for t ≥ 1) iff a = 0 or I = 0. `imbalance_tendsto_zero`: for 0 < a < 1 the
imbalance tends to 0.

Correction: the candidate writes (1 − 2a)^{t−1}. That exponent belongs to the strip walk's convention
of no switch before the first step (as in `MediumWalk.imbalance`, where t + 1 steps give (1 − 2a)^t).
In the line walk here switching starts at step 1, so the exponent is t. Both are the same factor
1 − 2a per switching step. Also note it is the heading *totals* whose difference decays; the
cellwise heading field R − L does not decay cell by cell (it obeys the telegraph recurrence instead).
For a > 1/2 the factor is negative: the imbalance flips sign each step while shrinking; for a = 1 it
flips sign without shrinking.

## What this does not establish

No claim is adopted. Nothing says the cast field obeys the wave reading, that the medium is this walk,
or that switching is symmetric between headings. The line walk is not the strip walk of the cone (it
has no surface, no stopping on arrival, no removal); the strip walk's results are in `MediumWalk`. The
continuum telegraph law, its Bessel solutions, W1 (d'Alembert with surface data), W3 to W6 and the
mirror form of W2 are not formalized. Whether any recorded field shows the split or the 1 − 2a decay
is a test (p04 H1 and the corner-sum test in the module docstring), not run here.

## How to check it

```bash
cd /Users/will/Developer/obelisk/theory/proofs/lean
lake build Obelisk.WaveOnLattice
lake env lean check/WaveOnLatticeAxioms.lean
grep -nE "sorry|admit|sorryAx|^axiom" Obelisk/WaveOnLattice.lean   # expect nothing
```

## Build record

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f), Mathlib at manifest rev
  5ed2965256430c3649e86755f9576b54eca72435 (tag v4.34.0), from the local `.lake`; no cache fetch, no
  download.
- Checkout: `/Users/will/Developer/obelisk`, HEAD 2ebf0a848f00c68395918949b3229418498e520d (branch
  `claude/session-e13cf057-20261111`), the two new files untracked and uncommitted.
- Command: `lake build Obelisk.WaveOnLattice` after removing this module's own outputs so it compiled
  fresh: exit 0, "Build completed successfully (8924 jobs)", 1 module compiled (13 s), 0 warnings, 0
  errors. Log SHA-256 d82e1ebe51d1dd6fa4fc7eb76907cabe78a8876158bdc756751cf8ed32c1fbfd (scratch log,
  not committed).
- Axiom report: `lake env lean check/WaveOnLatticeAxioms.lean`, exit 0. The 47 listed declarations are
  every public declaration from an environment scan of the module (equation lemmas and auxiliaries
  included); 45 depend on [propext, Classical.choice, Quot.sound], 2 (`lineWalk.match_1`,
  `lineStep_finite._simp_1_1`) on no axioms. The three private match auxiliaries of `lineWalk` are not
  nameable from outside and are covered through `lineWalk.eq_def`. Report SHA-256
  88a1f90238a0099dbef386181ea2369131c3c239cedb5ef4100d0b85a966a935.
- No `sorry`, `admit`, `sorryAx` or `axiom` declaration in the module.
- File SHA-256: module 26d9e9df9a99d2c7fe99ccb35973855b04bf4bd7f3db707bdd1bcde4d4240ea0, check file
  54979a5237bc6063bfe29bd4f9dc34649c1e3979c41ccb58d5bd4c5b7a3f9520.
- Not done (per brief): the module is not registered in `Obelisk.lean`, no step was added to
  `theory/proofs/reproduce.sh`, nothing was committed.

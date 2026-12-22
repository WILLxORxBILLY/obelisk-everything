# CoupledMemory: a hardening patch coupled to one answering place, in Lean

tracker #160. Agent-written (alpha-trion, Claude Code session e13cf057), 2026-11-11.
Module: `theory/proofs/lean/Obelisk/CoupledMemory.lean` (outside the build root, not imported by
`Obelisk.lean`, not registered). Axiom report: `theory/proofs/lean/check/CoupledMemoryAxioms.lean`.
Nothing committed. Header of the module: "ADDED candidate encoding, adopts nothing".

Source of the statements, read only: the research session's folder
`.claude/worktrees/activation-l2-answer-0de6a4/records/runs/20261111-surface-questions/`
(`FINDINGS.md` section 2, `interactions.md` point 1, `coupled_example.py`, `coupled_example.out`).
It answers `theory/conjectures/C-045-the-interiors-store.md` item 3 (`InteriorStore.second_rest_needs_softening`).

## Standing (kept apart)

- **What Will approved:** none of these laws. The patch law is `InteriorStore.plainRate` (C-045
  item 1, unapproved). The place's answer γb/(1+b), the rule e′ = τ(answer − e) for how the place
  moves, and the three set-up choices (the light on the patch is all the place sends; everything
  sent back returns to it; the place gets from outside exactly what the patch takes in) are the
  research session's, not the theory's. No approval carrier was read as covering them, and none was edited.
- **Research consequence:** each theorem below, as a statement about these candidate laws.
- **Carriers:** nothing written to `CLAIMS.jsonl`, `APPROVALS.jsonl`, `CURRENT-POSITION.md` or the
  conjecture records. C-045's text still says item 3 is about one patch under a fixed light. That
  is accurate, but it does not mention the coupled case. Whether to add it is the lead's call.
- **Lean:** everything below builds with no `sorry`. The only axioms are the three standard ones.
- **Application leakage:** none. No definition comes from Canonicle or any other application.
  Activation (L2) is not used.

## Before and after, in plain words

Before (C-045 item 3): one patch under a light that ignores it. If it sends back no less as it
fills, it has one resting state and every start ends there. The surviving shape is one point per
light level, and history is forgotten.

After: the light is now what one place sends, and the place sends more when more comes back.
The same patch, which still only hardens, has three resting states:
- silent: nothing sent, nothing stored;
- a divide: ρ = 2/5, e = 1/2;
- lit: ρ = 2/3, e = 3/2.

Silent and lit each capture every run that starts close enough. The divide does not. Arbitrarily
close to it there are starts that fall to silence and starts that climb to lit, and this holds for
every relaxation rate τ. The surviving shape is two basins split at the divide, not one point.

The mechanism: what the patch takes in, (1 − ρ)e, rises with the store, because the light rises
with it. That is what a softening share would do under a fixed light.

## Results

| # | Result | Verdict | Lean theorems | Hypotheses, in plain words |
|---|---|---|---|---|
| 1 | Exactly three resting states: (0,0), (2/5,1/2), (2/3,3/2) | **Proved as stated** (and over the whole plane, not just the physical square) | `example_rest_iff`, `example_rest_iff'` | Patch dρ/dt = (1−ρ)e − (3/4)ρ. Place de/dt = τ(3b/(1+b) − e), with b = ρe, extended by 0 for b < 0 (via `hypHard`). Any τ ≠ 0. |
| 1′ | General family: for κ, λ > 0 and γ ≥ 1, the non-silent rests are exactly the points with e > 0 on κe² − κ(γ−1)e + λ = 0 and ρ = κe/(κe+λ). There are two of them, both positive, when γ > 1 and (γ−1)² > 4λ/κ | **Proved as stated** (the research note's "in general" sentence) | `general_rest_iff`, `general_two_roots` | κ > 0, λ > 0, γ ≥ 1 (γ > 1 for the two roots). Roots ((γ−1) ± √((γ−1)² − 4λ/κ))/2. |
| 2a | Linearisation, for every τ > 0. Silent: eigenvalues −3/4 and −τ. Lit: trace < 0 and det = 3τ/4 > 0, so both eigenvalues have negative real part. Divide: det = −5τ/12 < 0, so one positive and one negative real eigenvalue (a saddle) | **Proved** | `patchE_hasDerivAt_ρ`, `patchE_hasDerivAt_e`, `placeRate_hasDerivAt_ρ`, `placeRate_hasDerivAt_e`, `silent_partials`, `lit_trace_det`, `divide_det`, `divide_saddle` | Partial derivatives at points with ρe > 0, plus both axis partials at (0,0). The Fréchet derivative as a single map is not stated. The neighbourhoods in 2b are the stronger fact. |
| 2b | Silence attracts: a run starting with ρ² + e²/τ < min(1/400, 1/(400τ)) tends to (0,0), and that quantity is at most its start value times e^{−ct}, with c = min(1,τ)/4 | **Proved** (an explicit attracting neighbourhood) | `silent_attracting`, `silent_pointwise`, `lyap_decay` | τ > 0. Any given run (`IsRun`) of the two laws for t ≥ 0. |
| 2b | The lit state attracts: a run starting with (ρ−2/3)² + (e−3/2)²/τ < min(1/10⁴, 1/(10⁴τ)) tends to (2/3, 3/2), with an exponential bound, c = 3·min(1,τ)/20 | **Proved** (an explicit attracting neighbourhood) | `lit_attracting`, `lit_pointwise` | τ > 0, any given run. |
| 2c | Separation at the divide. If the patch and the place start both falling, with e < 1/2 (the "lower lens"), neither ever rises again and the run tends to silence. If they start both rising, with e > 1/2 (the "upper lens"), neither ever falls and the run tends to lit. Both lenses reach the divide: for every 0 < s < 1/2 there is a start of each kind within s of it in each coordinate | **Proved, for every τ > 0** | `lowerLens_to_silent`, `upperLens_to_lit`, `lenses_touch_divide`, `divide_separates`; tools `rates_sign_persist`, `metzler_nonneg`, `run_e_pos`, `run_ρ_pos`, `run_ρ_le_one`, `lens_limit_rest`, `deriv_limit_zero` | τ > 0, any given run. The proof uses that the pair is cooperative: more sending hardens the patch, and a harder patch draws more sending. So the signs of both rates persist (positivity for a linear system with non-negative cross terms, Grönwall form). |
| 3a | Necessary condition, general. Under a store-dependent light L(s), two resting stores with a non-resting store between them need, somewhere, k((1−r)L′ − r′L) > λ: the intake must rise faster than the loss | **Proved** | `second_rest_needs_rising_intake`, `loopRate` | r and L differentiable everywhere. Neither is assumed monotone. |
| 3a | Under hardening, the light must rise with the store: some s has L′(s) > 0 and k(1−r)L′ > λ | **Proved** | `hardening_needs_rising_light` | r′ ≥ 0 (hardening), L ≥ 0, k ≥ 0, r ≤ 1, λ ≥ 0. |
| 3a | Contrast with C-045 item 3. With fixed light the condition is exactly k·I·(−r′) > λ, the softening condition. The example's patch under any fixed light I ≥ 0 has one resting hardness and no second separated one, while coupled it has three | **Proved** | `fixed_light_is_softening_case`, `loopRate_const`, `contrast_fixed_vs_coupled` (imports `InteriorStore.plain_rest_iff` and `InteriorStore.second_rest_needs_softening`) | As stated. |
| 3b | The exact condition on the two slopes. Let the light be the place's resting answer E(s) = G(r(s)E(s)), q = G′ the place's slope, r′ the patch's hardening slope, and take a branch where qr < 1 (the place alone is not self-reinforcing). Then E′(1 − qr) = q·r′·E, and the intake outruns the loss exactly when **k·r′·E·(q − 1) > λ(1 − qr)**. This is also exactly when the coupled pair's Jacobian determinant, τ(k r′ e(1 − q) + λ(1 − qr)), is negative (a saddle). It forces q > 1 and r′ > 0 | **Proved** | `resting_answer_slope`, `two_slope_condition`, `jac_det_identity`, `saddle_iff_two_slope`, `memory_needs_gain_and_hardening` | G differentiable at r(s)E(s); r and E differentiable at s; qr < 1; for the last theorem k, r′, E, λ ≥ 0. |
| 3c | Sufficient condition, general. Suppose at a resting store s₀ > 0 on such a branch the two-slope inequality holds, k(1−r(0))E(0) ≥ 0, and the rate is negative at some larger store S. Then there are two more resting stores, one in [0, s₀) and one in (s₀, S), and each is a rest of both the patch and the place | **Proved** | `coupled_three_rests`, `three_rests_of_rising` | r and E continuous. Differentiability only at s₀. |
| 3d | The example read through the two slopes. At the divide q = 25/12, qr = 5/6 < 1, and 1/8 < 13/24: the condition holds. At lit q = 3/4 and it fails | **Proved** | `example_two_slopes` | Here r = ρ itself (C-045 item 1's law), r′ = 1, k = 1, λ = 3/4. |

## Corrections to the hand-worked example

None needed. The three states, their exact values, the kinds (silent and lit attracting, divide a
saddle at every τ, not only at the three ratios the reviewer tried), and the general existence
condition γ > 1, (γ−1)² > 4λ/κ all check out. Lean adds three things:
- The three states are the only rests in the whole plane.
- Which side of the divide a start ends on is τ-independent inside the two lenses. The research
  note saw τ-dependence only for starts outside them, such as (0.5, 0.3).
- **A sharpening of the general sentence.** A place "whose sending rises with what comes back" is
  not enough. On a branch where the place alone does not run away (qr < 1), the place's slope must
  exceed 1, and the patch must harden strictly (r′ > 0) (`memory_needs_gain_and_hardening`).
  Combining that with 3a and 3b gives the next point, though no single theorem states it: with no
  hardening anywhere on such a branch (r′ ≡ 0) the light there does not rise with the store, so
  the branch carries no second separated rest. Hardening is an ingredient of this memory, not a
  neutral bystander.

## What this does not establish

- **That runs exist.** Existence of solutions to the coupled pair is not proved. Every theorem is
  about a given run.
- **The full basins.** Silence and lit are proved attracting on explicit small neighbourhoods and
  on the two lenses. The exact boundary between the basins (the divide's stable curve) is not
  described. Where a start outside these regions goes is not proved, and the research note reports
  that it depends on τ.
- **Instability of the divide in the formal Lyapunov sense,** stated as such. What is proved is
  that every neighbourhood of it contains starts whose runs tend to silence and starts whose runs
  tend to lit. Given existence of runs, that implies instability.
- **The general sufficient condition holds only on one branch.** It is stated for one branch E of
  the place's resting answer, assumed given and differentiable at the store. Existence of such a
  branch for a general G, and the other route to memory the note names (two stores that each cut
  what the other takes in), are not treated.
- **The model.** Nothing shows that the interior obeys these laws. The supply rule (the place gets
  exactly what the patch takes in) and the relaxation rule for e are the example's assumptions.

## How to check it

```bash
cd theory/proofs/lean
lake build Obelisk.CoupledMemory
lake env lean check/CoupledMemoryAxioms.lean
grep -nE "sorry|admit|^axiom" Obelisk/CoupledMemory.lean   # expect no output
```

## Build record

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f). Mathlib is pinned at
  `v4.34.0` by `lakefile.toml`/`lake-manifest.json`. No `lake exe cache get`, nothing downloaded,
  no outside prover or search service used.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD
  `13bbce4b79d07f8d6c68b7dc786b1f45d339f445`. The new files are uncommitted.
- `lake build Obelisk.CoupledMemory`: "Build completed successfully (8925 jobs)". The module
  compiled in 24 s with 0 warnings and 0 errors (1283 lines).
- `lake env lean check/CoupledMemoryAxioms.lean`: exit 0. It covers 112 declarations, which is
  every constant the module adds according to an environment scan, auxiliaries included:
  - 84 depend on `[propext, Classical.choice, Quot.sound]`;
  - 28 depend on `[propext]`;
  - none depend on anything else, and there is no `sorryAx`.
- No `sorry`, `admit` or `axiom` in the module or the check file.
- Log hashes (SHA-256). The logs are kept in the session scratchpad, not in the run folder:
  - build log `3d2f1029b6c50521846536b09e75b6ece5098e1193ada78f2d0263333b4786f3`;
  - axiom log `01e6245ce787b15855dabfaa9fba686972b9a1359c8fd03f35d1c7566da6ab75`.
- Not done (per brief): no step in `theory/proofs/reproduce.sh`, no registration in `Obelisk.lean`,
  no commit. Suggested `reproduce.sh` step for the lead: `lake build Obelisk.CoupledMemory`, then
  `lake env lean check/CoupledMemoryAxioms.lean`.

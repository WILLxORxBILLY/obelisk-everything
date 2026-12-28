# Results: the memory example's divide (tracker #179)

Agent-written 2026-11-12 by alpha-trion (subagent of the Claude Code session `e13cf057`). Owner alpha-trion, reviewer starscream. Nothing here is adopted; no law is chosen. The relaxation law, the store law and the answer law are encoding choices, not laws of the theory. Nothing is read as, or measures, activation. No definition is motivated by Canonicle or any other application.

## The picture first

Draw the store (share) along one axis and the sending along the other. Silence is the corner, the lit state is up and to the right, the middle state sits between them.

Before: C-049, C-056, C-060 and C-063 said the upper-right quarter around the middle state ends lit and the lower-left quarter ends silent, and the two mixed quarters were "undecided".

After (proved here): there is no third kind of ending and no wandering. Every start in the box settles, at silence, at the middle state or at the lit state. The lit starts form one region that is closed upward (raise either coordinate of a lit start and it stays lit) and has no edge points inside the box (open); the silent starts likewise, closed downward. So a line runs between them, and any continuous walk through the box from a silent start to a lit start must step on it: some start on the walk ends exactly at the middle state. For C-049's worked example, at every positive rate, that line has no two points one at or above the other: if two different starts are ordered, they cannot both end at the middle state. So the line falls from left to right, and a walk that only goes up and to the right (never standing still) crosses it exactly once: silent before, lit after. The shape of the surviving picture changes: the mixed quarters are no longer undecided; each is cut by one falling line. Where that line sits as the rate changes is checked by numerics only (statement 6).

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.MemoryDivide
lake env lean check/MemoryDivideAxioms.lean
python3 -I ../../../records/runs/20261112-memory-divide/numerics/rate_dependence.py
```

Module `theory/proofs/lean/Obelisk/MemoryDivide.lean` (outside the core build, header "ADDED candidate encoding, adopts nothing", imports `Obelisk.WholeSystemExistence` only, edits nothing). Axiom report `theory/proofs/lean/check/MemoryDivideAxioms.lean`.

## Standing hypotheses, in plain words

Every family theorem below assumes, unless it says otherwise:

- **The memory family** `famSystem κ λ γ`: one place answering `γ b/(1+b)` to what returns, one patch with uptake `κ > 0`, loss `λ > 0`, share equal to the store clamped to `[0, 1]`, no drive (C-056's encoding).
- **Above the fold**: gain `γ ≥ 1` and `4λ/κ < (γ − 1)²` (three resting states: silence, middle `zMid`, lit `zUp`).
- **Positive rate** `c () > 0` of the place against the patch.
- **Starts in the box**: sending in `[0, γ]`, store in `[0, κγ/λ]`.

The general one-place one-patch theorem (`flow_converges`) assumes instead: C-052's `Hyp` (non-negative tables, a hardening patch, a non-decreasing answer between `0` and its bound), C-060's `FlowLip` (answer and share rise at most at fixed slopes on the box), rate `c > 0`, a continuous answer, start in the box.

"A start ends at `p`" (`EndsAt W c z0 p`) means: some solution from it converges to `p`. By C-063 there is exactly one solution from each start in the box, and `EndsAt.tendsto` shows every solution from the start then converges to `p`; `EndsAt.unique` shows a start has one fate. `EndsAt` is a tool, not a claim.

## Statement by statement

**1. Every run converges. TRUE (proved, general one-place one-patch form, and for the family and C-049's runs).**
- `flow_converges`: under `Hyp`, `FlowLip`, `c > 0`, continuous answer, every solution starting in the box converges and its limit is a resting state. Proof as the brief's route: if at some time both rates are `≥ 0` (or both `≤ 0`) the solution from then on never decreases (never increases) and C-060 applies (`flow_up_limit`, `flow_down_limit` on the time-shifted solution); otherwise at every time both rates are non-zero, so by intermediate values (`const_sign`) each keeps one sign for ever, so each coordinate is monotone and bounded and converges; the limit is at rest by `flow_limit_field_zero`. (This also shows the numerics' observation: in the second case the sign pattern never changes; in the first it changes at most once more, into a region that is then kept.)
- `fam_converges`: for the family, the limit is silence, the middle state or the lit state. `fam_fate`: every start in the box has one of the three fates.
- Tools: `monotoneOn_of_deriv_nonneg'`, `antitoneOn_of_deriv_nonpos'`, `tendsto_of_deriv_sign`, `tendsto_of_shift`, `field_flow_continuousOn`.

**2. Upper and lower sets. TRUE (proved).**
- `lit_upper`: if a start `a` in the box ends lit and `b` in the box is at or above `a` in both coordinates, `b` ends lit. (Squeezed between the run from `a` and the run from the top of the box, both going to the lit state.)
- `silent_lower`: if `a` ends silent and `b ≤ a` in both coordinates, `b` ends silent (squeezed between the run from silence and the run from `a`).

**3. Open. TRUE (proved), by the brief's route; no local-attraction theorem used.**
- `lit_open`: if a start `a` in the box ends lit, there is `ε > 0` such that every start `b` in the box with `dist b a < ε` (largest coordinate gap) ends lit. The run from `a` is, at some time `T`, within half the margin `δ = min(gaps between lit and middle state)` of the lit state, so strictly above the middle state in both coordinates; with `ε = (δ/2) e^{-KT}` (`K = lipK`, C-063's `flow_dist_le`) the run from `b` is too, and C-063 item 5 (`fam_flow_upper_quarter'`) applies to the shifted run.
- `silent_open`: the same for silence (`fam_flow_lower_quarter'`).
- Helpers: `mid_strict` (the middle state is strictly between silence and the lit state in both coordinates), `plainRest_strictMono`, `rests_ne`.

**4. The divide is met on every increasing path. TRUE (proved), and the existence part holds without monotonicity.**
- `path_meets_mid`: hypotheses: `p` continuous on `[0, 1]`, `p s` in the box for `s ∈ [0, 1]`, `p 0` ends silent, `p 1` ends lit. Conclusion: some `s ∈ (0, 1)` has `p s` ending at the middle state. Monotonicity of the path is **not** needed (both fates are open; the witness is the least upper bound of the silent parameters).
- `path_pieces`: if moreover `p` is non-decreasing in both coordinates on `[0, 1]`, then for `s ≤ t` in `[0, 1]`: `p t` silent implies `p s` silent, and `p s` lit implies `p t` lit (silent parameters form an initial piece, lit a final piece).

**7. C-049's runs (`IsRun`, share in `[0, 1]`, sending in `[0, 3]`, any rate `τ > 0`). TRUE (proved).**
- `c049_run_converges`: every such run tends to `(0, 0)`, `(2/5, 1/2)` or `(2/3, 3/2)` (share, sending).
- `c049_run_lit_upper`, `c049_run_silent_lower`: two runs with starts in range, one at or above the other in share and sending: lit passes upward, silent downward.
- `c049_run_lit_open`, `c049_run_silent_open`: if a run tends lit (silent), there is `ε > 0` such that every run starting in range with share and sending each within `ε` of its start tends lit (silent).
- `c049_run_mid_not_twice`: two runs with ordered, not equal starts in range do not both tend to `(2/5, 1/2)`.
- Bridge: `c049_run_tendsto_iff` (a run's limit is its start's fate in `c049W`), `ofRun_tendsto_iff`, `c049_zero_eq`, `c049_zMid_eq`, `c049_zUp_eq`, `c049_mid_coords`. The path statements (4 and 5) are stated for solutions of `c049W` (`path_meets_mid` with the C-049 constants, `c049_path_exactly_once`); by C-063's `c049_run_existsUnique`, `isRun_of_flow` and `c049_run_tendsto_iff`, for starts with store at most `1` those solutions are exactly C-049's runs. A run-language copy of the path theorems was not written.

**5. Exactly one on a strictly increasing path. TRUE for C-049's worked example, any rate `τ > 0` (proved), in a stronger form than the brief asked. Not proved for the general family.**
- `flow_ne_of_ne` (general, `Hyp` and `FlowLip`): two solutions from different starts in the box never meet (the sum of squared gaps is at least its start value times `e^{-2nKt}`). This is backward uniqueness; it is what turns "ordered and distinct" into "distinct at every later time".
- `c049_weighted_gap_rate`: for two ordered states with sendings in `[49/100, 51/100]` and stores in `[39/100, 41/100]`, the rate of `gap(sending) + (τ/2)·gap(store)` is `≥ 0`. Exactly what is used: the weights `(1, τ/2)` are a positive row vector `w` with `w J = (2τ/15, 5τ/12)`, both entries positive, at the middle state (`J` the linearised law: entries `−τ/6, 25τ/24` in the sending row and `3/5, −5/4` in the store row, matching C-049's `j11`..`j22`). It is not the left characteristic vector; any positive `w` with `w J` positive works, and the proof checks the inequality directly on the small box by exact algebra, so no derivative of the law is taken.
- `c049_mid_not_twice` / `c049_mid_not_twice'`: if two starts in the box are ordered (`a ≤ b` in both coordinates) and **not equal**, they do not both end at the middle state. Proof: their runs stay ordered (C-060), never meet (`flow_ne_of_ne`), and both come within the small box; from then on the weighted gap is positive and never shrinks, yet it must tend to `0`.
- `c049_path_exactly_once`: hypotheses: `τ > 0`; `p` continuous on `[0, 1]`, non-decreasing in both coordinates and one-to-one there (a strictly increasing path qualifies), in the box, `p 0` ends silent, `p 1` ends lit. Conclusion: there is exactly one `s ∈ (0, 1)` with `p s` ending at the middle state; every `t < s` ends silent and every `t > s` ends lit.

**6. How the divide moves with the rate. NOT PROVED; numerics only** (`numerics/rate_dependence.py`, output `numerics/rate_dependence.log`, sha256 `77916bacab959c458e2f1ad6fcdc02c22ae93b3af15a54a39792992f5dc31bcf`). Float checks of the encoding, fourth-order steps:
- Quarter with store above and sending below the middle state: 20 starts, rates 0.05 to 20: each fate string is silent-then-lit as the rate grows (at most one switch, never back). Consistent with "lit at one rate implies lit at every faster rate".
- Other mixed quarter: 25 starts: lit-then-silent as the rate grows, never back.
- Rate 0.01 (slow place): on a 4×4 grid the fate matches "lit exactly when the sending starts above 1/2" (store irrelevant): the line is nearly flat.
- Rate 100 (fast place): the fate matches "lit exactly when the share starts above 2/5" except one start with a large sending (share 0.37, sending 2.5), which is lit at rate 100 and silent at 300, 1000, 3000: a finite-rate effect, consistent with the limit. The line stands nearly upright.
- Why these limits are the expected ones (not proved): for a very slow place the store sits at rest for the current sending and the sending drifts by the one-place map, whose only crossing is the middle sending `1/2`; for a very fast place the sending sits at its quick rest `3 − 1/share` (for share above `1/3`) and the store drifts, crossing at share `2/5`. A proof needs a slow-fast (singular perturbation) argument; the monotonicity in the rate needs a comparison between systems whose place rate multiplies a term of either sign, which C-060's comparison does not give.

**8. Anything false. Nothing in the brief is false.** Corrections and sharpenings:
- Statement 4's existence of a start ending at the middle state does not need the path to be increasing; continuity alone suffices. Monotonicity is only needed for "initial piece / final piece".
- Statement 5 holds for ordered distinct starts (`a ≤ b`, `a ≠ b`), not only for starts strictly ordered in both coordinates. Strictness in both coordinates is not needed because of backward uniqueness (`flow_ne_of_ne`).
- Statement 5's suggested route (left characteristic vector with a positive characteristic value) is more than needed: any positive weights with positive `w J` suffice, and only the sign of the weighted gap's rate is used, not exponential growth.
- The brief's statement 1 route says "a solution that never enters either region keeps one rate positive and the other negative for ever". True, and slightly more than needed: the proof only uses that each rate is never zero.

## What this does not establish

- Statement 5 for the general family above the fold (only C-049's constants, every positive rate). The general case needs a positive `w` with positive `w J` at the middle state for general `κ, λ, γ, c` and a matching neighbourhood estimate; at a saddle of a planar cooperative law such a `w` exists, but it was not formalized.
- Statement 6 (any dependence on the rate) is not proved; numerics only.
- The shape of the line beyond "falls from left to right and is met once by each increasing path" (worked example): no formula, no smoothness, not where it meets the box's edges.
- Starts outside the box; patches that soften; several places or patches.
- A run-language (`IsRun`) copy of the path theorems; they are stated for solutions of `c049W`.
- `theory/proofs/reproduce.sh` has no step for this module: the brief forbids editing existing files. Proposed step (candidate, for the lead): after the `WholeSystemExistence` lines, `echo "project-build: compiling out-of-root module MemoryDivide (tracker #179)"`, `lake build Obelisk.MemoryDivide`, `echo "axiom-report: check/MemoryDivideAxioms.lean"`, `lake env lean check/MemoryDivideAxioms.lean`.
- No carrier (conjecture record, CLAIMS, STATUS) was written or edited.

## Build receipt

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f), Mathlib pinned `v4.34.0` (lakefile). No cache download; nothing fetched.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `0d03631cd59d4e57bd8a2c88327896b5345d1f7d`, with this run's new files uncommitted (the module, its axiom report, this folder's results and numerics). Nothing committed.
- Commands: `cd theory/proofs/lean && lake build Obelisk.MemoryDivide` (after touching the module source so it recompiles) and `lake env lean check/MemoryDivideAxioms.lean`.
- Build: `Build completed successfully (8936 jobs)`, exit 0. Warnings: 11, all from the replayed upstream module `Obelisk/BalancedOrDriven.lean`; none from `MemoryDivide.lean` (lake prints no line for a module that compiles without messages). Log `build.log`, sha256 `1f8d14d25e376880a98c45e226c07f5110e3a7c12613c9c3b2356d432cc4541a`.
- Axioms: 40 declarations (environment scan of the module: 38 in `Obelisk.MemoryDivide` plus the auxiliaries `Obelisk.WholeSystemRuns.zMid.congr_simp` and `zUp.congr_simp` generated here); all 40 report exactly `[propext, Classical.choice, Quot.sound]`; no `sorryAx`. Log `axioms.log`, sha256 `289c6fe5ae7bd3191934a4ea74edb926b85036948d30790b61de749ecbab3a72`.
- No `sorry`, `admit` or `axiom` in the module; no comment or docstring line begins with the word `import`.
- Numerics: `numerics/rate_dependence.py` (pure Python, `python3 -I`), log hash above. The pre-brief check `numerics/before_brief.log` is unchanged (sha256 `04b71cc6f7eaf1e4e945bbc83d1aa80150f286102e453bd51c2e7bc60b00cfa2`).

STATUS: done, not run: statement 6 proof (numerics only); statement 5 for the general family (proved for C-049's example); reproduce.sh step not added (brief forbids editing existing files)

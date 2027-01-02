# The surface split, the loop and the price of a return in Lean: S5, S6, F3, F4, H1

tracker #160. Agent-written (Claude Code, alpha-trion, session e13cf057), 2026-11-11. Nothing
here is adopted. The statements come from another session's scratch candidate
(`records/runs/20261111-surface-rule-change/input/handover/swarm/assemble/THEORY-CANDIDATE.md`,
sections 2.1, 2.2 and 2.3 E, F, G). Proving them in Lean does not adopt them. The only words of
Will's they touch are his surface sentence ("whatever energy the cone doesn't reflect, it absorbs.
and absorbed energy is work that then changes the interior structure"), which is on record as a
statement, not a ruling. The share `ρ` sent back, the inside's field `Ψ` and its transmission `τ`,
the loop `e = g(T e + f)` and the overlap operator `M = Ks W R Ksᵀ` are other agents' forms (p01,
p06, p07, p13, j3, j4). No definition here is motivated by Canonicle or any other application.

Files (uncommitted, in the shared checkout; nothing else edited):
- `theory/proofs/lean/Obelisk/SurfaceLoop.lean` (964 lines). New module outside the build root:
  not imported by `Obelisk.lean`, not registered in any checker, no step in `reproduce.sh` (the
  brief said not to register it). It imports Mathlib and `Obelisk.SurfaceBook` (tracker #158).
- `theory/proofs/lean/check/SurfaceLoopAxioms.lean` (axiom report, 123 declarations).
- This folder: `SurfaceLoop-build.log`, `SurfaceLoop-axioms.log`, `SurfaceLoop-env_scan.lean`.

## The picture first

Ten units arrive at a patch that sends back two and takes in eight; from beneath, the inside's
own field pushes six units up toward the patch. Is the outside winning? On the plain surface
(`τ = 1`, the inside's field passes whole) the store beneath changes by 8 − 6 = +2: the outside
wins. Now let the patch harden so it sends back six: it takes in four and the store changes by
4 − 6 = −2, though the same ten units still arrive against the same six. So "arrival against the
inside's push" decides the direction of change only when nothing is sent back; for a patch that
sends back the share `ρ` the true break-even arrival is `6/(1 − ρ)`, here 15
(`pressure_tau_one_shifted`). On a reciprocal surface (`τ = 1 − ρ`, a patch that absorbs well
also lets out well) the push from beneath is cut by the same factor as what is taken in, and the
comparison of 10 against 6 decides it at every hardness (`pressure_reciprocal`). Neither form
changes the cone's shape: both are statements about a patch's book, under candidate encodings.

For the loop: places light strips, the strips' return comes back, and each place answers with a
saturating response. Before: no place emits. After raising the response's gain at zero past one
over the overlap's top value, a lasting pattern exists, and there is only one (`switch_on_iff_symm`,
`state_unique`). Taking in more at a patch can only lower the overlap's top value, so the gain
needed rises (`top_mono`, `onset_rises`). But it need not rise strictly: if the patch whose share
changed is in a direction where the top pattern does not live, nothing moves
(`strict_fails_across`). Again, nothing here alters the surviving shape; it is about the outside's
loop on a fixed cone.

## Results

| Item | Verdict | Theorem names | Hypotheses in plain words |
|---|---|---|---|
| S5, `τ = 1` | Proved as stated | `pressure_tau_one_iff` | The inside's field reaching the patch is positive. Then "the sign of the net flow in equals the sign of arrival minus that field, for every non-negative arrival" holds exactly when the patch sends back nothing. |
| S5, `τ = 1`, the true comparison (p01's own correction, extra) | Proved | `pressure_tau_one_shifted`, `pressure_tau_one_full` | For a share sent back below one, the net flow in is `(1 − ρ)(I − Ψ/(1 − ρ))`, so its sign is the sign of `I − Ψ/(1 − ρ)`; with everything sent back and a positive field, the flow in is negative at every arrival. |
| S5, `τ = 1 − ρ` | Proved as stated | `netIn_reciprocal`, `pressure_reciprocal` | Share sent back below one. Then the net flow in is `(1 − ρ)(I − Ψ)` and its sign is the sign of `I − Ψ`. |
| S6 | Proved after correction | `share_parts_le`, `parts_le_of_arriving_le`; counterexample `parts_need_nonneg` | Correction: both parts (sent back, taken in) must be non-negative. In the share form this is automatic (share between 0 and 1, arrival non-negative). On the general surface line of `SurfaceBook` it is not: a "return" of −5 with 15 taken in matches an arrival of 10, and 15 exceeds the bound 10. |
| H1 | Proved as stated | `return_price`, `no_return_at_zero_share` | Share sent back positive. The arrivals that give return `R` are exactly `R/ρ`; the surplus `R/ρ − R` equals `R(1 − ρ)/ρ` and equals what is taken in. At share zero no arrival gives a non-zero return. |
| F3, no switching-on | Proved (stronger form) | `no_switch`, `no_switch_quad` | Overlap non-negative; response as below; undriven loop. If some positive vector `w` has `w T ≤ λ w` (left form), or if `λ` bounds the quadratic form of `T` on the unit sphere (quadratic-form form), and gain × `λ` ≤ 1, then zero is the only non-negative state. No symmetry, no Perron–Frobenius. |
| F3, switching on | Proved (stronger form) | `switch_on`, `exists_fixed_between` | Overlap non-negative, drive non-negative, a non-negative vector `v` with `T v ≥ λ v`, gain × `λ` > 1. Then a state exists at or above a positive multiple of `v`. Continuity of the response is **not** needed (a fixed point of a monotone map on a box, by hand). |
| F3, the iff | Proved, with the Perron vector as a hypothesis | `switch_on_iff`, `switch_on_iff_symm`, `rayleighBound_of_pos_eigen`, `eigenvalue_le_of_bound` | Symmetric non-negative overlap with a **given** positive characteristic vector `v`, `T v = λ v`, at least one place. Then a non-zero non-negative state exists iff gain × `λ` > 1, and `λ` is at or above every characteristic value of `T` (so it is the top value `λ₁`). Non-symmetric form: a positive left vector and a non-negative non-zero right vector for the same `λ`. |
| F3, positivity | Proved | `fixed_pos`, `Irreducible` | Overlap irreducible (every non-empty proper set of places is reached from a place outside it). Then every non-zero non-negative state is positive at every place. |
| F3, uniqueness | Proved | `fixed_le`, `fixed_unique`, `state_unique` | Every place has a positive overlap entry or a positive drive ("rows lit"); with irreducibility, any two non-zero non-negative states are equal. |
| F3, global attraction | Proved | `attracting` | Response continuous, rows lit, a positive state exists: the iterates from every positive start converge to it. |
| F3, driven loop | Proved | `forced_exists`, `forced_unique_pos` | Drive non-negative and positive somewhere: a non-zero state exists at every gain; with irreducibility and rows lit it is positive and unique. |
| F4, form order | Proved as stated for the form | `loopM_quad`, `loopM_quad_gap`, `loopM_quad_mono`, `rayleighBound_mono` | Weights non-negative and share sent back lower (or equal) at every patch: `uᵀ M_ρ u ≤ uᵀ M_ρ' u` for every `u`; every bound of the second form bounds the first. |
| F4, characteristic values | Proved for the top value only (weaker) | `eigen_le_of_absorb`, `top_mono`, `onset_rises` | Every characteristic value of `M_ρ` is at most every form bound of `M_ρ'`, in particular at most the top value of `M_ρ'` (given as the value of a positive characteristic vector). The onset gain `1/λ` rises when `λ` falls. |
| F4, strict | Not true as stated; proved after correction | counterexample `strict_fails_across`; corrected `top_strict`, `top_strict_of_pos` | The stated "strictly for `λ₁` if `ρ' > 0` everywhere and `ρ ≠ ρ'`" fails. Correct: strict when a characteristic vector of `M_ρ` sees, with positive weight, a patch where `ρ < ρ'`; for instance when that vector is positive and the patch is seen by some place. |

The response assumptions (`Response g γ`) used throughout F3: non-decreasing, zero at zero, bounded
above, `g(y)/y` strictly decreasing for `y > 0`, and `g(y)/y → γ` as `y → 0⁺` (the slope at zero
from the right, the candidate's `g'(0)`). Continuity is added only for `attracting`. From these the
module derives `γ ≥ 0`, `0 < g y < γ y` for `y > 0`, and `t g(y) < g(t y)` for `0 < t < 1`.

## What is weaker than the candidate, exactly

- **Perron–Frobenius is a hypothesis, not proved.** Every statement that names "the top value
  `λ₁`" takes a positive characteristic vector as given. What is proved without it: that such a
  vector's value is the top value of a symmetric non-negative matrix (an elementary weighted
  AM–GM bound, `rayleighBound_of_pos_eigen`), and both halves of the switching-on condition in
  left-vector, quadratic-form and right-sub-vector forms, which need no spectral theory.
- **F4 is proved for the top value, not for every characteristic value in order.** The
  candidate's "every characteristic value of `M_ρ` is ≤ that of `M_ρ'`" (the k-th against the
  k-th, Courant–Fischer) is not proved. What is proved: the form order, and every characteristic
  value of `M_ρ` against the top value (or any form bound) of `M_ρ'`.
- **F3, "the state rises smoothly when the inside drives the surface (no sharp switching-on)"** is
  not encoded. Proved for the driven loop: a non-zero state exists at every gain, positive and
  unique under irreducibility. Continuity or smoothness in the gain is not proved.
- F3's states are **non-negative** states; the response is unconstrained for negative arguments,
  and nothing is said about states with negative entries.
- The "rows lit" hypothesis of uniqueness follows from irreducibility whenever there are at least
  two places; that implication is not proved in Lean (it is a one-line argument: take the set of
  all other places). With one place, zero overlap and zero drive, the only state is zero.
- S5's computed figure (agreement 3/2 − ln 2 = 80.685% for random draws under `τ = 1`) and its
  identification of "pressure balance" with the sign of the net flow (marked [INFERENCE] in the
  candidate) are not encoded.

## A finding for the candidate (not a correction of anything adopted)

The F4 counterexample is the candidate's own setting. F1 says the overlap operator is
block-diagonal by direction; places in different directions share no surface. Then a change of
share in a direction that does not carry the top pattern leaves `λ₁` unchanged, though `ρ' > 0`
everywhere and `ρ ≠ ρ'`. The strict statement holds within one direction when the top pattern of
`M_ρ` is positive there (`top_strict_of_pos`), which for an irreducible block is what
Perron–Frobenius would give. Part 1's sentence "Taking more in at any patch can only push the
switch-on point up" (section 1.6) is consistent with this: "can only push up" is the non-strict
statement, which is what is proved.

## Assumptions and what this does not establish

- Every definition is an agent's candidate encoding; the module adopts nothing, and nothing in it
  is theory text. It does not establish that Will's surface sentence takes the share form, that
  the inside's field passes whole or reciprocally, that the outside's loop is `e = g(T e + f)`, or
  that the overlap is `Ks W R Ksᵀ`.
- No geometry is used: the cone, the cast and the strips enter only through the given non-negative
  matrices. Nothing here changes the cone's shape, and nothing here bears on activation.
- These results say nothing about the open question of casts that land on "nothing" (the
  candidate's loop figures exclude such places by one of four conventions; this module takes the
  matrices as given).

## Build and axioms

- Toolchain: `leanprover/lean4:v4.34.0` (Lean 4.34.0, commit 293d5d0c; Lake 5.0.0-src+293d5d0),
  pinned Mathlib per `lake-manifest.json`; no cache download, no network.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD
  `2ebf0a848f00c68395918949b3229418498e520d`, with this module and its axiom file uncommitted. The
  shared checkout also carries other sessions' uncommitted edits (for example
  `theory/APPROVALS.jsonl`, `theory/CURRENT-POSITION.md`, `theory/proofs/reproduce.sh`); this
  work did not touch them and does not depend on them.
- Commands, from `theory/proofs/lean`:
  - `lake build Obelisk.SurfaceLoop`: `Build completed successfully (8925 jobs)`, exit 0; the
    module's own compile reported 0 warnings (`✔ Built Obelisk.SurfaceLoop (10s)`).
  - `lake env lean Obelisk/SurfaceLoop.lean` (a fresh elaboration, no cache): no output, exit 0,
    0 warnings, 0 errors.
  - `lake env lean check/SurfaceLoopAxioms.lean`: exit 0, 123 reports. 80 declarations depend on
    `[propext, Classical.choice, Quot.sound]`, 42 (generated `_simp` auxiliaries) on `[propext]`,
    1 (`exists_fixed_between`) on none. No `sorryAx`, no other axiom.
- `grep -n -w "sorry\|admit\|axiom" Obelisk/SurfaceLoop.lean`: no matches (no `sorry`, no
  `admit`, no `axiom` declaration); `sorryAx` does not occur in the axiom log.
- The axiom file lists every declaration the module adds to the environment, from the
  environment scan `SurfaceLoop-env_scan.lean` (same method as
  `records/runs/20261111-lattice-and-law/tests/env_scan.lean`): 123 names, none private.
- SHA-256: `Obelisk/SurfaceLoop.lean` 6b26f0702488a39f122c0262b5360d1cf63bf02ff7bfbc4d7b322b1f37c62853;
  `check/SurfaceLoopAxioms.lean` d840e8b822e7c78d54eb3bd02bdb234d3fbb4f8cee33267f66d203d39c02a033;
  `SurfaceLoop-build.log` 92d3d259fbd18c64b6f37e84a6d6faffeec4799d4a772a39b99c016c589eceb5;
  `SurfaceLoop-axioms.log` ef9533fbc59dee2495591293a7c329dcea562665ed6f6bbf1aea8d999039a3d2.

## How to check

```bash
cd /Users/will/Developer/obelisk/theory/proofs/lean
export PATH=$HOME/.elan/bin:$PATH
lake build Obelisk.SurfaceLoop
lake env lean check/SurfaceLoopAxioms.lean | grep -o "depends on axioms: \[[^]]*\]\|does not depend on any axioms" | sort | uniq -c
lake env lean ../../../records/runs/20261111-formal-edition/SurfaceLoop-env_scan.lean | grep -c '^NAME'   # 123
```

Not done here, by the brief: no registration in `Obelisk.lean`, no step in
`theory/proofs/reproduce.sh`, no commit. Not done: an independent review (starscream).

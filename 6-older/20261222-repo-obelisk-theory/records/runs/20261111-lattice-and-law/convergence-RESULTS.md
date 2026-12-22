> **Note, 2026-11-11 (agent-written, session e13cf057, after the independent review, tracker #146).** The name `energy` was changed to `weightedSq` throughout both modules (review finding 10: it could be read as Will's "gradients of energy"); so `energy_contract` is now `weightedSq_contract`, `energy_sub_flowStep` is `weightedSq_sub_flowStep`, `ratio_link_of_energy_eq` is `ratio_link_of_weightedSq_eq`, and so on. The header's sentence that the strict bound "is needed" was softened (finding 14). No statement or proof changed otherwise. The source hash below is of the file before these edits. The axiom report `check/DriftDiffusionConvergenceAxioms.lean` and the `reproduce.sh` step now exist.

# Convergence of the balanced flow law: results (tracker #146)

Agent-written (alpha-trion specialist, for Claude Code session `e13cf057`, 2026-11-11), tracker #146.
An ADDED candidate encoding that adopts nothing. Nothing here is Will's.

## Finding

**Proved, no `sorry`, standard axioms only, warning-free.** File:
`theory/proofs/lean/Obelisk/DriftDiffusionConvergence.lean` (new, untracked, not committed;
imports only `Obelisk.DriftDiffusion`, hence Mathlib only; outside the build root).

Exact statement proved, unchanged from the brief:

```lean
theorem flowRun_tendsto {τ : ℝ} {k : ι → ι → ℝ} {π : ι → ℝ} (hτ : 0 < τ)
    (hk : ∀ i j, 0 ≤ k i j) (hπ : ∀ i, 0 < π i) (hb : Balanced k π) (hc : Connected k)
    (hsmall : ∀ i, τ * ∑ j, k i j < 1) (u0 : ι → ℝ) (i : ι) :
    Filter.Tendsto (fun n => flowRun τ k u0 n i) Filter.atTop
      (nhds (total u0 / total π * π i))
```
with `variable {ι : Type*} [Fintype ι]`. No hypothesis was strengthened or weakened.

Plain words: under a pairwise-balanced law on a connected finite set of places, with a step small
enough that every place keeps a positive share of what it holds, every run converges, place by
place, to the settled state fixed by its total.

Before/after picture: start with all expression piled at one end of a chain of places; each step
moves some of it to neighbours; however lopsided the start, the shape the run approaches is always
the same one, the profile `π` scaled to the starting total. The start only sets the total; it
leaves no other trace on the limit.

## Route actually used (stronger than the brief asked)

Not the subsequence route: a geometric rate. The proof shows there is a fixed `ρ < 1` with
`energy π (flowStep e) ≤ ρ * energy π e` for every state `e` of total zero, so the distance to the
settled state falls at least like `√ρ ^ n`. (`ρ` is obtained by compactness and is not computed.)

## Lemmas (all in namespace `Obelisk.DriftDiffusion`)

- `netFlow_sub`, `netFlow_smul`: the gain at a place is linear in the state.
- `flowStep_sub_settled`: one step commutes with taking away a settled state.
- `flowStep_smul`: one step scales with the state.
- `flowRun_sub_settled`: a run commutes with taking away a settled state.
- `energy_smul`: the energy scales with the square of the state.
- `energy_nonneg`: the energy is non-negative for a positive profile.
- `continuous_energy`, `continuous_flowStep`: both depend continuously on the state.
- `stepWeight` (def, a tool only): the one-step weights `τ * k i j + if i = j then 1 - τ * ∑ l, k i l else 0`, the same weights as inside the proof of `energy_flowStep_le`.
- `stepWeight_nonneg`, `stepWeight_sum`, `stepWeight_stat`: weights non-negative, rows sum to one, they keep the profile.
- `flowStep_ratio`: in ratio coordinates the step is the weighted average of the ratios.
- `energy_sub_flowStep`: the exact one-step fall of energy is the profile-weighted spread of the ratios around each place's average (an identity, not just an inequality).
- `ratio_link_of_energy_eq`: if a step keeps the energy, the ratio is equal across every link (uses `0 < τ` and the strict `hsmall` so the place itself and every linked place get positive weight).
- `ratio_const_of_energy_eq`: on a connected set, then the ratio is the same everywhere.
- `eq_zero_of_energy_eq`: a state of total zero whose step keeps the energy is zero.
- `energy_contract`: there is `ρ` with `0 ≤ ρ < 1` and `energy (step e) ≤ ρ * energy e` for all `e` of total zero (compactness of the unit sup-norm sphere intersected with total zero; degree-two scaling).
- `flowRun_tendsto`: the deliverable.

## Axiom report (verbatim, `lake env lean` on a scratch check file)

```
'Obelisk.DriftDiffusion.flowRun_tendsto' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.energy_contract' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.energy_sub_flowStep' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.eq_zero_of_energy_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.DriftDiffusion.ratio_link_of_energy_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
```
`grep -nE "sorry|admit|sorryAx|^axiom"` on the file: no matches.

## Build record

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f), Mathlib v4.34.0 as pinned, already built locally; nothing downloaded, no cache fetch.
- Repository HEAD: `ada0daefc69cf1a288bfde34545cba0a290f1663` on `claude/session-e13cf057-20261111`; both `DriftDiffusion.lean` and the new file are untracked at that commit.
- Command: `cd theory/proofs/lean && lake build Obelisk.DriftDiffusionConvergence` → `Build completed successfully (8925 jobs).`
- Warnings from the new file: none (zero log lines mention `DriftDiffusionConvergence.lean`).
- Build log sha256 (the scratch log of that run): `157dac7d9e4e284dc3d86b5819fd6d66fc3f2b913a8f44cf6edd10bdd98f4458`.
- Source sha256 of `DriftDiffusionConvergence.lean`: `37a256207ce435f4efd54940ca9da47a9b1d1659bda31a9475e17b1540002b06`.

## Assumptions, and what is true by construction

- All hypotheses are the brief's. `Balanced`, `Connected`, `Linked`, `flowStep`, `energy` are the
  candidate encodings of `Obelisk.DriftDiffusion`; this result inherits their status (ADDED,
  adopts nothing).
- True by construction: linearity of the step and that a balanced profile is settled; the limit
  shape being `π` is fixed by the choice of `Balanced k π`, not discovered.
- The strict step bound is used exactly once, to make each place's own weight positive; `0 < τ`
  is used to make linked weights positive.

## What it does not establish

- No explicit rate: `ρ` comes from a minimum on a compact set; no spectral-gap or diameter bound.
- Nothing about unbalanced laws, time-varying rates, infinite place sets, or continuous time.
- Nothing about Will's theory: no claim, approval or carrier is touched; this is not theory text.

## Not done

- No `check/DriftDiffusionConvergenceAxioms.lean` and no `reproduce.sh` step: the brief forbade
  editing existing files and asked for the axiom check in scratch space; the lead may add both.
- Not committed (brief: do not commit). Not independently reviewed (starscream).

## How to check

```
cd theory/proofs/lean && lake build Obelisk.DriftDiffusionConvergence
# then a file containing:
#   import Obelisk.DriftDiffusionConvergence
#   #print axioms Obelisk.DriftDiffusion.flowRun_tendsto
lake env lean <that file>
```

STATUS #146 convergence: proved

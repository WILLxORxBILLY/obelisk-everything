# InteriorStore: results H3 (first part), H8, B8, B12 in Lean

tracker #160. Agent-written (alpha-trion, Claude Code session e13cf057), 2026-11-11.
Module: `theory/proofs/lean/Obelisk/InteriorStore.lean` (outside the build root, not imported by
`Obelisk.lean`, not registered). Axiom report: `theory/proofs/lean/check/InteriorStoreAxioms.lean`.
Nothing committed. Header of the module: "ADDED candidate encoding, adopts nothing".

Source of the statements: `records/runs/20261111-surface-rule-change/input/handover/swarm/assemble/
THEORY-CANDIDATE.md`, §2.3 G (H3, H8) and H (B8, B12), with definitions D5, L1, L6 of §2.1–2.2.

## Standing (four columns kept apart)

- **Will approved:** none of these laws. Every store law, rate and barrier here is an agent
  construction from the swarm handover (closure families K-build and K-rel). No approval carrier
  was read as covering them, and none was edited.
- **Research consequence:** each theorem below, as a statement about the named candidate law.
- **Carriers:** nothing is written into `CLAIMS.jsonl`, `APPROVALS.jsonl` or `CURRENT-POSITION.md`.
- **Lean:** the theorems below build with no `sorry` and only the three standard axioms.
- **Application leakage:** none. No definition is motivated by Canonicle or any other application.
  Activation (L2) is not used. No angle test from A (W-091) is used.

`InteriorDynamics.lean` and `TwoPartState.lean` were read first. They hold discrete-step coupled
systems (iterated maps, Banach fixed points, toy witnesses) and nothing on continuous-time store
laws, so nothing was reused or imported and none of their statements was found false; the new
module imports Mathlib only.

## Before and after, in plain words

- **H3.** Two patches under the same steady light, one fully soft and one fully hard. Under plain
  saturation with loss both end at the same hardness κI/(κI+λ), and each one's gap to it shrinks
  by exactly e^{-(κI+λ)t}. The surviving shape is one resting hardness per light level, whatever
  the start.
- **H8.** The same for the store beneath a patch under any hardening rule (share sent back never
  falls as the store grows): one resting store, every run's gap to it shrinks at least like
  e^{-λt}, and under brighter light the resting store is larger. Two separated resting stores need
  softening steep enough that kI(−r′) > λ somewhere.
- **B8.** With no stirring a push must lift the mobile part from 0 to the latch u*. Steady stirring
  holds it at s/λ, so the push needed falls to u* − s/λ; stirring alone never reaches the latch
  when s < λu*. It changes the step that is left, not the latch.
- **B12.** If the interior always moves downhill on some landscape, a run that comes back to
  where it was after a time P cannot have moved at all. So charge and discharge (B10) needs a law
  that is not downhill on any landscape.

## Results table

| Result | Verdict | Lean theorems | Hypotheses, in plain words |
|---|---|---|---|
| H3, first part: plain saturation with loss has one globally stable rest κI/(κI+λ) | **Proved as stated** (and sharpened: exact exponential relaxation) | `plain_rest_iff`, `plain_closed_form`, `plain_globally_stable`, `plainRest_mem` | The rate is κ(1−ρ)I − λρ; κI + λ > 0. For the rest to lie in [0,1]: κI ≥ 0 and λ ≥ 0. A run is any function with that derivative at every time t ≥ 0. |
| H8, instance: ρ = σ/(σ+σ_h), output φσ, constant I gives a unique, globally attracting σ*, increasing in I | **Proved after correction** (encoding detail, not a change of content) | `hyp_more_lit_harder`, with `hyp_rate_eq`, `hypHard_*` | σ_h > 0, φ > 0, I ≥ 0. Correction: the law σ_hI/(σ+σ_h) − φσ has a pole at σ = −σ_h, so it is extended to σ < 0 by the hardness at σ = 0 (`hypHard`); on σ ≥ 0 it is the stated law (`hyp_rate_eq`). Attraction is proved for runs of the extended law; that a run of the original law from σ ≥ 0 stays at σ ≥ 0 is not proved here. The rest is strictly increasing in I (strict because this hardness is always below 1). |
| H8, general: ds/dt = k(1 − r(s))I − λs, r continuous, non-decreasing, values in [0,1], has one rest state, globally attracting | **Proved as stated** (with p13 verify's continuity) | `storeRest_exists`, `storeRest_unique`, `storeRest_nonneg`, `store_contract`, `store_globally_attracting`, `storeRest_mono_light`, `storeRest_strictMono_light` | kI ≥ 0, λ > 0. Continuity of r is used only for existence of the rest; attraction (any two runs approach each other at rate λ) needs only r non-decreasing. Increase in I: k ≥ 0 and 0 ≤ I ≤ I′ give a rest at least as large; strictly larger when k > 0, I < I′ and r < 1 at the rest. |
| H8, general: a second stable state needs kI sup(−r′) > λ | **Proved after correction** | `second_rest_needs_softening`, `rest_unique_of_mild_softening` | r differentiable (not assumed monotone). Correction: "a second stable state" is read as a second rest state separated from the first by a store that is not at rest; then kI(−r′) > λ somewhere. If kI(−r′) ≤ λ everywhere, rest states form an interval (not two stable ones); if kI(−r′) < λ everywhere there is at most one rest state. Stability itself is not defined or proved. |
| B8 (a): steady stirring s below λu* is exactly a lowering of the gap to u* − s/λ | **Proved as stated** | `stir_closed_form`, `stir_rest_below_iff`, `push_crosses_iff` | Mobile part u′ = s − λu, λ > 0. A run starting at s/λ plus a push Δ ≥ 0 reaches u* at some time t ≥ 0 iff Δ ≥ u* − s/λ. The latch is read as "release once u reaches u*". |
| B8 (b): stirring alone never crosses | **Proved as stated** | `stir_never_crosses`, `stir_le_max` | λ > 0, s < λu*, start below u*: the run stays below u* at every later time. |
| B8 (c): the critical push scales by (u* − u₀), Λ′ = Λ/(1 − u₀/u*) | **Proved as stated** (an identity) | `preheat_scaling` | u* > 0, u₀ < u*, Λ = Qσ₀/u* (`releaseOverPush`). |
| B8 (d): a quenching medium becomes burnable from u₀/u* ≥ 1 − Λ/(1 + √(2ℓ))² | **Proved after correction** (conditional) | `preheat_front_iff` | Λ ≥ 0, 0 ≤ u₀ < u*. Correction: this is proved **given** B1's front criterion (a front runs iff √Λ ≥ 1 + √(2ℓ)) applied to the preheated ratio Λ′; B1 itself (existence of a travelling front for the latch PDE) is not proved here. What is proved is the equivalence √Λ′ ≥ 1 + √(2ℓ) ⟺ u₀/u* ≥ 1 − Λ/(1+√(2ℓ))². |
| B12: a C¹ gradient flow has no non-constant periodic orbit | **Proved as stated** (hypothesis weakened) | `gradient_no_pulse`, `gradient_energy_deriv`, `gradient_energy_antitone` | Any real inner-product space, complete. F has a gradient g(x) at every point (continuity of g not needed); the run satisfies u′ = −g(u) at every time; u(t+P) = u(t) for all t, P > 0. Conclusion: u is constant. No uniqueness of solutions is used. |
| B12: bounded runs approach rest | **Proved after correction** (weaker form) | `gradient_small_often`, `gradient_small_often_of_bounded` | Proved: if F is bounded below along the run on [0,∞) (automatic for a bounded run in finite dimension, `..._of_bounded`), then at arbitrarily late times the gradient under the run is arbitrarily small. Not proved: that the gradient tends to 0, or that the run converges; convergence to a single rest point can fail for smooth landscapes (a known counterexample of Palis and de Melo type, [MEMORY], not checked here). |
| B12: unbounded runs diverge | **Not proved** | none | As worded it has no definite content: "unbounded" does not imply that the run goes off to infinity. Left open; a precise version would need to be stated first. |

## What this does not establish

- That any of these laws is the interior's law. None is approved; each is a candidate member of
  K-build or K-rel.
- Existence of solutions of any law (every theorem is about a given run).
- H3's other two parts (self-reinforcing and cooperative yields, the fold window): outside this
  brief.
- B1 (front existence), on which B8 (d) is conditional.
- Stability in the dynamical-systems sense for H8's softening case; only rest-state counting.

## How to check it

```bash
cd theory/proofs/lean
lake build Obelisk.InteriorStore
lake env lean check/InteriorStoreAxioms.lean
grep -nE "sorry|admit|^axiom" Obelisk/InteriorStore.lean   # expect no output
```

## Build record

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f), Mathlib pinned at
  `v4.34.0` by `lakefile.toml`/`lake-manifest.json`. No `lake exe cache get`, nothing downloaded.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD
  `2ebf0a848f00c68395918949b3229418498e520d`; the new files are uncommitted.
- `lake build Obelisk.InteriorStore`: "Build completed successfully (8924 jobs)"; the module itself
  compiled (18 s); 0 warnings, 0 errors.
- `lake env lean check/InteriorStoreAxioms.lean`: exit 0. 72 declarations (every constant the
  module adds, from an environment scan, auxiliaries and equation lemmas included): 54 depend on
  `[propext, Classical.choice, Quot.sound]`, 18 on `[propext]`, none on anything else; no
  `sorryAx`.
- No `sorry`, `admit` or `axiom` in the module.
- Log hashes (SHA-256; logs kept in the session scratchpad, not in the run folder): build log
  `f878d41aefee9f6345ebada29f1f77b006e37110192494c62f5dd00c4977126c`; axiom log
  `e49f31b48d3038dffd91777031c17f5270d820d71289167cfbba08e97b791817`.
- Not done (per brief): no step added to `theory/proofs/reproduce.sh`, no registration in
  `Obelisk.lean`, no commit. Suggested `reproduce.sh` step for the lead:
  `lake build Obelisk.InteriorStore` then `lake env lean check/InteriorStoreAxioms.lean`.

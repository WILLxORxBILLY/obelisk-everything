# C-037 Cells as loops, factions as locked clusters, charge as a coupling catalyst

```text
id: C-037
status: open
aliases: [phase-is-state, factions-as-frequency-plateaus, charge-catalyst]
claim-map: []
lean: []
assumptions: [C-036 quiescence is maintained configuration; TC-016 state; TC-018 trace and latent factors enter the transition law only; S48 agents may contain smaller agents; S51 content fixes the ray]
```

Filed by Hermes, #obelisk-theory, session 20261016_075811_556571f8, 2026-10-19, on Will 1561943455054172181: "is there anything that would support something like the steady state for each cell being some sort of quantum superposition of looping or oscillating? moreover we really are yet to figure out a baseline for the model to represent systematic clustering of cells that then begin to activate in a mini collective. and if there's a charge in the latent space maybe that's a catalyst. these thingss all need to actually be modeled"

Vocabulary scope: "faction" and "charge" follow Will's vocabulary agreement as carried in TC-018 (separate, open). Since 2026-10-22 "cell" is the theory's fundamental unit ([TC-020](../changes/TC-020-cells-are-the-fundamental-units.md), W-018), with height and direction free between moments (W-017, W-024, W-025) and identity by label (W-026). **Superseded:** the sentence "one cell = one content ray is an application choice" rested on the withdrawn fixed-ray encoding (A10, S51); the loop of item 1 below, written on a fixed ray, is an application form under the old encoding and would need restating with the cell's height and direction free. The catalyst's stated object ("content") has no referent. Conjecture status unchanged.

## Statement

1. (Definition, application form.) A cell's steady state is a loop: its expression's departure on its fixed ray runs d(t) = d̄ + a·cos φ(t) with phase φ. This candidate chooses d̄ > a ≥ 0 so the loop never touches the surface; C-036 does not impose that bound universally, and the theory permits surface expressions away from A.
2. (Conditional result.) The phase is part of the state and not of the configuration: the same departure occurs going out and coming in, with different next configurations. For a declared deterministic phase update with the needed parameters in the state, this supplies a witness that configuration alone need not determine its successor. A probabilistic claim about Markov loss additionally requires a specified process law, as in the bounded StateProbability example; no universal configuration-plus-phase sufficiency is established here.
3. (Conjecture.) A candidate faction is a set of cells whose loops lock: a connected frequency plateau under local coupling (Kuramoto-type). Candidates are detected from the dynamics, not declared. Locking is frequency similarity under a chosen rule; it is not by itself shared purpose, coordinated action or agency. An agent in S48's sense is the further, graded claim that a locked cluster returns to its pattern when disturbed, which this run does not test.
4. (Conjecture.) Charge is a latent factor that raises local coupling. It is not an expression, has no position, and enters only the transition law. It catalyses: with no coupling it does nothing; with sub-threshold coupling it nucleates a faction where it sits.
5. (Conjecture, geometric signature.) Locking shows in the geometry as coherent breathing of the envelope (higher variance of the gap), not as a change in mean gap or in the mean raw gap increment.

predicts: in a fully observed system, (a) windows with equal configuration and different loop phase have different next configurations; (b) the variance of the gap across a quiet period rises with the coherence of a cluster while its mean and its cycle-averaged L3 stay flat; (c) where a latent catalyst is present, a faction forms there first under coupling too weak to lock elsewhere, and removing the coupling removes the effect.

## First synthetic run (exploratory, not a lab result)

Script: `~/.hermes/profiles/obelisk-theory/workspace/loops-clusters-charge/sim.py`; output `results.json` there. Declared choices: 64 cells (16 angles × heights .2/.4/.6/.8), d̄ = 0.25, a = 0.15, natural frequencies 1 ± 0.12 (Gaussian), nearest-neighbour coupling K, charge q = 1 on one quarter (angles 0–67.5°) multiplying coupling by 1 + 3q; radial bilinear drawing rule (presentation's), base ring copies h = .2, apex 0. Same seed, so the same starting configuration in every run.

- No coupling (K = 0): charge changes nothing (identical outputs).
- K = 0.1: charged-quarter coherence 0.38 → 0.59; charged cells in one plateau 4/16 → 9/16; rest 0.22 → 0.20.
- K = 0.2: charged-quarter coherence 0.44 → 0.78; plateau 5/16 → 12/16; rest 0.21 → 0.25.
- K = 0.4: the whole system locks (61/64 in one plateau) with or without charge.
- Gap: mean late gap 0.961 → 0.977 across all runs (nearly flat); its standard deviation 0.065 (K = 0) → 0.114 → 0.144 → 0.263 (K = 0.4), 0.355 with charge. Mean late raw gap increment per step stays within ±0.002 (a raw difference, not a normalized State Law L3).

Coherence values near 0.23 at K = 0 are finite-size noise (16 random phases). Charge raising coupling is an assumption, so part 4's "catalysis" holds by construction; what the run shows is where the faction forms, that it is detected rather than declared, and how it looks in the geometry.

## Limits

Literal quantum superposition is not proposed: for the brain, decoherence times (~10⁻¹³–10⁻²⁰ s) are far shorter than neural dynamics (Tegmark, arXiv quant-ph/9907009). Two classical forms carry the intended idea: an unknown phase gives a probability mixture over the loop; and the Koopman decomposition writes nonlinear dynamics as a time average plus a superposition of oscillatory modes plus an aperiodic part, where phase can retain memory of the initial condition (Mezić 2005, doi 10.1007/s11071-005-2824-x). Quantum-probability models of judgment (Pothos and Busemeyer 2013, doi 10.1017/S0140525X12001525) concern the observation layer, not cell dynamics. Coupling form, frequencies, cell identity, the drawing rule and the charge law are open application choices. A is fixed by Will. The lab registers any hypothesis.

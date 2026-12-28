# C-045 The interior's store: hardening, rest, and the barrier

```text
id: C-045
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/InteriorStore.lean]
assumptions: [beneath each patch of the surface the inside holds a store that grows with work taken in and decays or is paid out; the share a patch sends back depends on its store; each law below is one named member of a family, not a law of the theory]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160). `proved` means the statements below are Lean theorems under the stated assumptions. Every law here is an agent construction that gives the second half of the surface conjecture a definite form: "absorbed energy is work that then changes the interior structure" (his sentence, ledger `dec-20261111-d4e1903d-l1133`; in the approved text by W-095). None is adopted, and no measure of the interior's structure is selected.

## Statement

**Hardening with loss.**

1. **One rest, reached from everywhere.** If a patch's hardness ρ rises with what it takes in and decays at rate λ (dρ/dt = κI(1 − ρ) − λρ), there is exactly one rest state, ρ* = κI/(κI + λ), and every run converges to it. Two patches under the same light end equally hard, whatever their start. (`plain_rest_iff`, `plain_closed_form`, `plain_globally_stable`)
2. **In general: more light, a larger store.** If the share sent back never falls as the store grows, there is one resting store, every run is drawn to it, and it is larger under brighter light, strictly so when the patch does not already send everything back. (`storeRest_unique`, `store_globally_attracting`, `storeRest_strictMono_light`)
3. **For one patch under a fixed light, history can matter only if taking in softens.** A second rest state, and so a dependence on history, needs the share sent back to *fall* steeply enough with the store somewhere: k·I·sup(−r′) > λ. Without that, the same light always gives the same store. (`second_rest_needs_softening`, `rest_unique_of_mild_softening`) This is the one-variable case of a known rule (more than one resting state needs a self-reinforcing loop), and it is proved here with the light held as a fixed number. It does not extend to a patch together with places that answer what comes back: there the light itself rises with the store, and a patch that only hardens can have three resting states (silent, a divide, lit). That case, first worked by hand in a research session, is now proved in Lean, with the exact condition for it: C-049 (`Obelisk/CoupledMemory.lean`). *Updated 2026-11-12.*

**The barrier.**

4. **Stirring lowers the barrier but never crosses it.** Steady input s below the threshold lowers the push still needed for release from u* to u* − s/λ, and by itself never triggers release when s < λu*. For this linear relaxation the crossing statement is close to true by construction. (`push_crosses_iff`, `stir_never_crosses`, `stir_closed_form`)
5. **A pure downhill flow cannot pulse.** If the inside's state only ever moves downhill on some landscape, then any run that repeats with a period never moved at all: no cycles, no charge and discharge. And along any run on which the landscape is bounded below, the slope becomes arbitrarily small at arbitrarily late times. (`gradient_no_pulse`, `gradient_small_often`)

In plain words: under the simplest reading of his sentence, a patch under a light that does not respond to it forgets its history and settles to a level set by how much reaches it. Once the places outside answer what the patch sends back, that no longer follows. Memory of history (item 3) and pulsing (item 5) each need something more: for history, a patch that softens as it fills (proved necessary); for pulsing, an inside that is not a pure downhill relaxation (what it must be instead is not proved).

## Why it matters for tests

- Items 1 and 2 predict that patches receiving more become harder, and that two patches under the same arrivals converge to the same hardness. Item 3 is the rival: if hardness depends on history beyond current arrivals, the softening condition must hold somewhere.
- *Added 2026-11-13 (agent-written; session `e13cf057`, tracker #198, on Will's pasted direction; added before the independent review and corrected on two phrases after it, `records/runs/20261112-measurement-handover-intake/review.md`):* one real record now bears on the bullet above. A worker session's test on a public record of rain applied to plots at set rates (its notes are held, not adopted; this session's check of it: `records/runs/20261112-measurement-handover-intake/RESULTS.md`) found, as a quantity it described and gave no planned verdict on, that the same arrival rate applied again after a pause was answered differently: at the starting rate, on the plateau of its first step, the second run sent back a share 0.11 higher than the first run's plateau (range 0.08 to 0.14; 73 experiments at 16 sites). Under items 1 and 2, with the light held fixed, the same rate has one rest. So either those plots were not at rest when the readings were taken, or something other than one store answering one light is at work; the record cannot say which. The same session's planned test went against item 1's rest curve, with limits set out in that file. Neither result counts against the wider sentence that taking in changes how a place answers. The mapping from plot, rain and soaked-in water to place, arrival and store is that session's; no record of the theory names such an application.
- *Added 2026-11-13 (agent-written; tracker #200):* how little the rest curve of item 2's family can rise as arrivals come faster, and what on a record of rests would count against the whole family and not only against item 1, is C-076: the rise can be as small as one likes and is never nothing while anything is taken in, and the same arrival rate has at most one rest. That is for rests; a reading taken before rest is not covered.
- *Added 2026-11-13 (agent-written; tracker #202):* every law here makes the share sent back depend on the store alone. What changes if it hears the arrival's rate or kind as well is C-077: the share can jump at a step in the rate, a fixed capacity becomes possible, and with kinds of arrival the law here holds for the pooled share, which depends on the mix.
- Item 1 has a test that needs neither the uptake constant nor the light: (1 − rest level) × (rate of return to rest) = loss rate (C-051 item 6, *added 2026-11-12*). Where the loss rate is known independently, a record with steady light that departs from it rejects item 1's law; where it is not, the identity only measures the loss rate.
- Item 5 gives a sharp negative test for the approved text's open item on "endogenous cycles": if a record shows the inside charging and discharging on its own, then the inside is not a pure downhill relaxation.
- Item 4 says what a sub-threshold disturbance does: it changes how large a later push must be, without itself releasing anything. That is checkable wherever small steady inputs and later large ones are both recorded.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/InteriorStore.lean`, outside the core build, 72 declarations, no gaps, only the three standard axioms; `check/InteriorStoreAxioms.lean`. Results and corrections: `records/runs/20261111-formal-edition/InteriorStore-RESULTS.md`.
- Corrected in the proving: one instance law is undefined for a negative store and is extended by its value at zero; "a second stable state" is proved as a second rest separated from the first, not as stability; convergence of bounded downhill runs is not proved and can fail (only "the slope is small arbitrarily late" is proved).
- Not proved: the travelling-front results (ignition of a slice, self-sustained burn toward A, stall with surface loss); the condition under which preheating makes a slice burnable is proved only assuming the front criterion.
- Open and his: the form of the barrier (the two forms tried in the scratch work give opposite answers on whether a burn lit at the base reaches A), and how taken-in work splits between lasting structure and loss.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `InteriorStore` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

Item 1 is Langmuir's adsorption law (1918, read in the original), where an occupied site is said to act "in effect equivalent to a reflection": the hardening law in the setting where it began. Item 3 is the one-variable case of the rule that more than one resting state needs a self-reinforcing loop (Thomas; read through a later proof, the original not opened). Sources, and how much of each was read: `records/runs/20261111-defense-prior-art/PRIOR-ART.md`.

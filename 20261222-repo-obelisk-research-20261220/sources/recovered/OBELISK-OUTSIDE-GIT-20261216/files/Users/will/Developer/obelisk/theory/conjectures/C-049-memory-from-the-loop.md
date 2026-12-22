# C-049 Memory from the loop: a hardening patch with a place that answers it

```text
id: C-049
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/CoupledMemory.lean, Obelisk/InteriorStore.lean]
assumptions: [one patch whose share sent back rises with its store, with loss; the light on that patch is what one place sends; the place relaxes toward an answer that rises with what comes back to it; the particular answer law, the place's relaxation rule and the supply rule are a research session's choices]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #160). `proved` means the statements below are Lean theorems under the stated assumptions, about runs that are given. Every law here is an agent construction. Nothing is adopted, and whether a patch hardens at all is open and Will's.

## What it settles

C-045 item 3 proves that one patch under a light that does not respond to it has a single resting state unless the patch softens as it fills. A research session then worked by hand a case with no softening and three resting states (`records/runs/20261111-surface-questions/` on branch `claude/activation-l2-answer-0de6a4`). This record proves that case and the general statement behind it. The hand-worked example needed no correction.

## Statement

**The example, exactly.** With ρ the patch's hardness and e what the place sends:

1. **Three resting states and no others**, over the whole plane: silent (0, 0); a divide (2/5, 1/2); lit (2/3, 3/2). (`example_rest_iff`)
2. **Silent and lit hold what is near them; the divide does not.** Silent and lit each have a neighbourhood, with explicit radius, in which every run converges to them at an exponential rate. The divide is a saddle. (`silent_attracting`, `lit_attracting`, `divide_saddle`)
3. **The divide separates.** Starts where patch and place are both falling, with e below 1/2, keep falling together and go to silent. Starts where both are rising, with e above 1/2, keep rising and go to lit. Both kinds of start exist arbitrarily close to the divide. (`lowerLens_to_silent`, `upperLens_to_lit`, `divide_separates`)
4. **The contrast.** The same patch under any non-negative fixed light has exactly one resting state; coupled to the place it has three. (`contrast_fixed_vs_coupled`)

**The general statement.**

5. **What a second resting state needs.** If the light on a patch depends on its store, two separated resting states need the intake to outrun the loss somewhere: k((1 − r)L′ − r′L) > λ. For a patch that only hardens, that forces the light to rise with the store somewhere. With the light fixed this is exactly C-045's softening condition. (`second_rest_needs_rising_intake`, `hardening_needs_rising_light`, `fixed_light_is_softening_case`)
6. **The exact condition on the two slopes.** Let q be the slope of the place's resting answer and r′ the slope of the patch's share with its store. On a branch where q·r < 1, and taking as given the identity that ties the slope of the light to q along that branch (assumed in the theorem, not derived), the intake outruns the loss exactly when k·r′·E·(q − 1) > λ(1 − q·r). That inequality is exactly the saddle condition on the pair's two-by-two rate matrix; the entries of that matrix are derived in Lean for the worked example only, and are taken in the general form elsewhere. (`two_slope_condition`, `saddle_iff_two_slope`)
7. **Among patches that do not soften, this memory needs gain and strict hardening together.** On such a branch (q·r < 1), for a patch assumed not to soften (r′ ≥ 0), the condition of item 6 forces the place's slope to exceed one and the patch to harden strictly (r′ > 0). A place that merely sends more when more comes back is not enough; and a patch that neither hardens nor softens gives no memory by this route. A patch that softens is outside this item: C-045 item 3 shows it can have a second resting state under a fixed light. (`memory_needs_gain_and_hardening`)
8. **When the condition holds at a resting state, two more resting states exist**, one on each side. This needs: a resting state at a positive store s₀, lying on a continuous branch of the place's answer with q·r < 1 there; the rate non-negative at zero and negative far out. The lower of the two may be the silent state. (`coupled_three_rests`)

In plain words: a single hardening patch forgets. A patch together with a place that answers it can remember, and what can make the memory is the loop: more comes back, so the place sends more, so the patch takes in more and hardens, so more comes back. For a patch that does not soften, hardening is an ingredient of that memory, not an obstacle to it: the same hardening that makes a lone patch forget can make a patch in a loop remember. One patch and one place are proved; nothing is proved for many.

## Why it matters for tests

- Item 3 is what history-dependence looks like here: the same supply, two different lasting outcomes, decided by which side of a divide the system started on. A test needs two systems under the same conditions with different pasts.
- Item 7 says where to look and where not to: memory of this kind needs a place whose answer rises faster than what comes back (slope above one) on a patch that hardens. Where places answer weakly, or where the surface does not harden, this route predicts none.
- Slow response is not memory: a heavy store lags under a push and catches up. Memory in the sense of item 3 is two lasting outcomes under one fixed supply. Whether it survives a slowly changing push is not proved here; no theorem in this record is about a supply that changes.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/CoupledMemory.lean`, outside the core build, 112 declarations, no gaps, only the three standard axioms; `check/CoupledMemoryAxioms.lean`. Results: `records/runs/20261111-formal-edition/CoupledMemory-RESULTS.md`.
- Not proved in this record: that runs exist (every theorem is about a given run; existence and uniqueness are now in C-063, see the line added below); the full basins of silent and lit, and so where starts outside the proved regions go; a second route to memory that the research names, two stores that each cut what the other takes in.
- Added 2026-11-12 (C-060 item 8, C-063 item 6): runs of the worked example exist and are unique from every start with share between zero and one and sending between zero and three, at every non-negative rate; and at every positive rate a run starting above the divide in both share and sending tends to the lit state, one starting below in both to silence. The two mixed quarters: every start there ends at silence, the middle state or the lit state, and the starts ending at the middle state form a divide that an increasing path crosses exactly once (C-065, *added 2026-11-12*); which side a given mixed start falls on is not proved.
- One patch and one place. For many, C-052 proves the ordering of resting states and nothing about runs.
- For the general family (C-055 items 12, 13, *added 2026-11-12, C-055*): with non-negative gain, exactly when resting states other than silence exist, and their closed forms; and, at every ratio of the two speeds, the signs of the rate matrix that go with a stable upper state, a saddle at the lower one and a stable silence. That those signs give stability to small disturbances is the standard linearisation theorem, cited and not proved.
- Added 2026-11-12 (C-051 items 5, 7): in the general family, with κ and λ positive and the place's gain at least 1, two further resting states appear together, at finite size, when the gain passes 1 + 2√(λ/κ), and silence is a resting state at every gain. Which of the two holds what is near it is proved only for the worked example above. With the patch at rest the place's effective answer is in the loop record's class (C-044) for no slope; this session reads that as the share sent back depending on the state, which is a reading and not a theorem.
- Independently reviewed at `8ee78de7` (pass with changes; findings 30 to 38 in `records/runs/20261111-formal-edition/review.md`); the corrections are in this version and were rechecked and found closed at `bf5a0593`.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `CoupledMemory` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

This is an instance, in two variables, of the rule that more than one resting state needs a self-reinforcing loop (Thomas; read through a later proof, the original not opened): here the loop is patch and place together. The inequality in item 6 is specific to this construction and no search was made for it elsewhere; that a negative determinant marks a saddle is the standard fact about two variables, not specific to it. Sources: `records/runs/20261111-defense-prior-art/PRIOR-ART.md`.

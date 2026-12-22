# Brief: joining the wave that carries a field to the first-order law (tracker #168)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. Under Will's typed directions to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`, `dec-20261112-keep-advancing-substantively`). Nothing here is adopted; no law is chosen.

## Question

Two records answer his question "Wouldn’t the field basically just determine the diffusion gradient?" with different laws. C-046 has first-order flows along links, which under a collecting bias settle to the field's gradient. C-048 has a walk with two headings whose turning a field biases, which travels as a wave and whose headings each settle to the field's pattern. No theorem joins them; the dependency-order page lists that as open. Is the first-order law a special case, or a limit, of the wave walk?

## Picture

In the wave walk an amount at a place is on one of two headings. At each step a right-heading amount turns with chance aR(x) and a left-heading amount with chance aL(x), then everything moves one place. If which way an amount leaves does not depend on which way it came, that is if 1 − aR(x) = aL(x) at every place, the headings carry no memory. This session checked numerically on seven places with random chances that the totals then obey a first-order law exactly: what leaves place x goes right with chance aL(x) and left with chance aR(x).

## Statements to settle (prove, or disprove and correct). Exact small cases first.

Use `FieldWave`'s own definitions (places 0 to N, reflecting ends) unchanged.

1. **The no-memory point is a first-order law.** If aR(x) + aL(x) = 1 at every place, the total at each place after a step is a fixed linear function of the totals before it, for every state: state the exact rule including the two ends, and prove it. Conversely, if the totals obey a first-order law for every state (a closed one-step law), is aR + aL = 1 forced? Prove or give the counterexample (compare `FieldWave.no_closed_law`).
2. **It is a law of C-046's kind, at its boundary step.** Identify it with `DriftDiffusion.flowStep` for explicit rates and step: every place sends out everything it holds each step (τ times the rates out equal to one), which is the boundary case of C-050 item 6. Prove the identification, or state exactly where the two encodings differ (the reflecting ends).
3. **It is balanced, and its settled pattern is the one C-048 gives.** A first-order law on a line is balanced against the pattern fixed by pairwise balance across each link. Prove that this law is balanced against a positive pattern (when no chance is 0 or 1), and that the pattern agrees with C-048's settled total (`settled_closed_form` and the headings' sum) at the no-memory point.
4. **With a field.** If the turning odds are set by a field as in C-048 item 4, odds(x) = exp(β(Φ(x+1) − Φ(x))), together with the no-memory condition, what is the settled total, and how does it compare with C-046 item 4's exp(βΦ)? State exactly (C-048 item 5 says the total follows the field exactly only where the field is straight; say what the no-memory point gives).
5. **At the boundary it alternates.** Because every place sends out everything, a run from one place alternates between even and odd places for ever (C-050 item 6's period two). Prove it for this law, and show that a lazy version (each amount stays put with a fixed chance, then the walk) is strictly inside the step condition and so converges (`flowRun_tendsto` or `flowRun_tendsto_any`).
6. **Away from the no-memory point.** With aR + aL different from one the totals obey no first-order law in general (cite C-048 item 8) and where the chances are uniform the second-order law of C-043 item 4 holds, a wave damped at rate 2a. State the exact sense in which the first-order law is the a = 1/2 member of that family with a field added, and prove what is new.
7. Anything false as stated above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/WaveToFlow.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `FieldWave`, `DriftDiffusionConvergence`, `BalancedOrDriven` as needed and changing none. Axiom report `theory/proofs/lean/check/WaveToFlowAxioms.lean` in the form of `check/RecordSharpeningsAxioms.lean`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.WaveToFlow`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Two other agents are building other modules in the same folder at the same time: build only your own target; if a build fails on a file lock or a half-written file that is not yours, wait and retry.
- Do not edit any existing file. Commit nothing.
- No law is chosen: this is a statement about how two candidate laws are related. Nothing is read as, or measures, activation. No meaning is proposed for any held item.
- Priority if time is short: 1, 3, 2, 4, 5, then 6.

## Deliverable

`records/runs/20261112-wave-to-flow/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt; what was not done. Cite tracker #168. End with one status line.

# Brief: what tells a balanced law from a driven one at fixed places (tracker #164)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion (Lean and results). Reviewer: starscream. Under Will's typed direction to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`). Nothing here is adopted.

## Question

The nested research session's findings on placement methods (tracker #162) state, in section 2, consequences for the record on expression at fixed places (`theory/conjectures/C-046-expression-on-fixed-places.md`) by reasoning and small exact examples. They are not in Lean and its own note asks for a theorist's check. Which of them are true as stated, which need correcting, and what exactly would a record have to show to reject a balanced law, or the whole first-order kind?

## Inputs (pinned copies, not reviewed after correction)

- `input/placement-FINDINGS.md`, section 2, "The sweep's judgments on C-046", items 1 to 4, and "How it meets C-046".
- `input/placement-review.md`, the reviewer's exact examples.
- `theory/proofs/lean/Obelisk/DriftDiffusion.lean` (`netFlow`, `flowStep`, `flowRun`, `Settled`, `Balanced`, `Connected`, `easeRate`, `settled_unique`), `DriftDiffusionConvergence.lean` (`flowRun_tendsto` and its step condition), `PlaceLattice.lean`, at commit `bf5a0593`.

## Statements to settle (prove, or disprove and correct)

1. The settled pattern does not show balance: an explicit law on three places in a triangle, non-negative rates, total kept, whose settled pattern is even and which is not balanced with respect to it (nor to any positive pattern, if that is true).
2. For a settled positive pattern, balance is the same as zero net current on every link. If a law is settled and not balanced there is a closed loop of places round which the net current is not zero (state and prove the strongest true form on a finite set; if the general loop statement is too heavy, prove it for the triangle and state exactly what is proved).
3. Easing leaves the settled pattern even but changes fading: on three places in a line, eases (1, 1) against (1, 2), same even settled pattern, different slowest rate of fading (make "rate of fading" a precise statement about `flowRun` or about the linear map, and say which).
4. Step size: under the step condition of `flowRun_tendsto` every run converges; give the reviewer's ring example (four places, every rate 1, step 0.49) where a pattern alternates in sign while it fades; and at the boundary step a balanced law that cycles for ever with period two. Whether a driven law of this kind also converges under the step condition is to be proved if within reach, else stated as not proved.
5. Anything the checking turns up that is false as stated in the input: say so, with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/BalancedOrDriven.lean`, outside the core build, with the header "ADDED candidate encoding, adopts nothing", importing the existing modules, changing none of them. An axiom report `theory/proofs/lean/check/BalancedOrDrivenAxioms.lean` in the same form as `check/CoupledMemoryAxioms.lean`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.BalancedOrDriven`. Never run `lake exe cache get` or anything else that downloads; never set `OBELISK_FETCH_CACHE`.
- Do not edit `check_proofs.py`, `claim-map.json`, `reproduce.sh`, any conjecture record, the approved text or the tracker; the session does that. Commit nothing.
- Nothing is to be read as, or to measure, activation. No meaning is proposed for any held item. No law is chosen: these are statements about what a family of laws implies and how it could be told from another.
- Cheapest test first: check each statement on the small example by exact arithmetic before proving the general form.

## Deliverable

`records/runs/20261112-balanced-or-driven/RESULTS.md`: for each statement, true / corrected / not proved, the Lean theorem names, every hypothesis, what was not done; and one plain paragraph on what a record would have to show to reject (a) a balanced law, (b) the whole first-order kind. End with one status line.

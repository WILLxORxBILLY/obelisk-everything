# Deep pass: where things stand (start here)

Agent-written, 2026-12-25 (UTC). Keep this page current: update it whenever a decision is adopted, a result is added or withdrawn, or an open item closes. `WRITE-UP.md` is the full record (over 40 versions, quotes Q1 to Q330). This page is the short map.

## Billy's decisions (all 2026-12-24, in chat)

1. **F2 read as witnessed.** "Adopt that reading": at least one comparison with outcome 1 was actually performed. Source: `open-questions/WHY-A-STEP.md`, section 7.
2. **Reading I.** "Adopt reading I": a performed trace is a new item, a derivation with an old meaning, compared through its profile. Source: branch `claude/charming-lamport-jwhw0a`, `beal-pickup-20261223/NEW-RESULTS.md`, section 11.
3. **No priority in the bare frame**, adopted on his condition: "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". **The condition is not met by the argument given.** The second audit (`audit-20261225/E.jsonl`) showed that limiting a law to the pair's own anchors is the premise itself, not a theorem of the grammar. Billy then said (2026-12-25): "Idk, just follow the math and logic and all the theorems and proofs that have existed before you". Following them: inside one action the premise is a theorem (A1 rigidity, Lean); which item acts is anonymous in every earlier policy theorem; what the policy reads differs: the Echo and Seventh Participant theorems read the present state, while the fork study and Lean `memorylessReturn` read history. Under history-reading selection the stopped world stands. So decision 3 holds with that scope: no last step only for present-state anonymous selection. Source: `open-questions/SYMMETRY-PREMISE.md`, last section.

His standing guidance on this work (memory notes): follow logic, maths and elegance, not authorship; there is no clock in Obelisk (order is the order of what each step needs); the collection files are not changed.

## The current chain

Each line says whether it is derived, decided, or my reading, and where it is checked. Scripts are in `tools/`; each has a `.log` beside it.

| Step | Status | Where | Check |
|---|---|---|---|
| Nothing static forces a step (frozen and full worlds have one table) | settled in the sources | `open-questions/WHY-A-STEP.md` | `step_check.py` |
| A step has happened | decision 1 | same | `step_check.py` |
| A witness: a positive comparison turns its target, which becomes other to its former self by exactly that bit (a case of Q331, already in the collection). The turn undoes itself, so "fired" and "frozen" with one final state are an F15 witness that the state cannot answer "did it fire"; one kept bit (with the actor known) removes it, and the trace (F20) is that record | derived from F2, F8, F15, F18, F20 | `open-questions/HOW-A-WITNESS-HAPPENS.md`, `open-questions/ROOTS.md` | `witness_check.py`, `roots_check.py` |
| The comparison space is non-degenerate because of F7 and F8, not by assumption | derived | `open-questions/ROOTS.md` | `roots_check.py` |
| Traces are items | decision 2 | other branch, section 11 | `continuation.py` (other branch) |
| Given P1 and P2, the only law meeting decision 1 performs every positive comparison | derived given P1 and P2 (the grammar classifies laws with no third anchor; it does not exclude a third anchor) | `open-questions/SYMMETRY-PREMISE.md` | `bare_law_check.py` |
| No last step: every step forces a later one | derived only for selection that is anonymous and reads the present state (P1, P2). Earlier work also selects with history, and then a stop is consistent; the newest synthesis says derived profiles do not admit themselves | same | `symmetry_premise_check.py` |
| Weights: the process reaches one of the five classified families (full space, edges on d+1 or d+2 marks, two quadratic sets); from one item per member it stays uniform on that family, and a single reading is a property of the family (rank 6: 32/63, 5/9, 3/7, 10/21). From fewer items the start is remembered for ever | derived given P1, P2 and that start, plus my reading of Q316 for weights | `open-questions/MEASURE-FROM-THE-PROCESS.md` | `measure_check.py`, `start_memory_check.py`, `families_check.py` |
| Inside one action: the targets an acting item changes are none or every positive partner, for any selector, if the action preserves every comparison | theorem (A1 rigidity, Lean; checked over all selectors) | `open-questions/SYMMETRY-PREMISE.md` | `rigidity_check.py` |
| A priority or a stop needs a third anchor or a derivation-reading law; F12 places anchors and the execution law in a formulation | derived (third anchor) plus F12; the .obl `model`/`case` link is my reading | `open-questions/SYMMETRY-PREMISE.md` | `bare_law_check.py` |

Earlier results that stand: the 29-class counts (`twentynine_check.py`); in Beal's model with a two-reading record, the quarter turn is the one rule with both readings recurring in runs of at least two (`one_premise_check.py`); the fair law reproduces itself under the supplied pair reader (`weights_check.py`); the quarter turn read several ways, with what each reading supplies (`quarter_turn_check.py`).

## Withdrawn

- The one-premise chain of versions 31 to 34. The premise was my relabel, and the record size did the work (`audit-20261224/`).
- Version 39's "continuation must come from A1". It held only under reading E, which Billy did not adopt.
- Version 42's "the symmetry premise is a theorem of the grammar". It is two premises, P1 and P2.
- Version 43's "with the constant 1, nothing takes over". It needed silent comparisons to leave zero-meaning items, which conflicts with the turned-target definition of a trace.

## Open

- Whether selection reads the present state or history. Earlier work does both (Echo and Seventh Participant: present state; the fork study and `memorylessReturn`: history). Only the first gives no last step. Otherwise a next step needs an added duty (`q6-008`).
- The start: does the bare frame begin with one item for every nonzero meaning, or with fewer (the minimal two items)? The weights depend on it, for ever: the process never forgets its start (`open-questions/MEASURE-FROM-THE-PROCESS.md`, last section; `start_memory_check.py`). From the minimal start the shares flip between two values each round; only the meanings in the start's positive closure are ever reached.

- Joint readings: worked out for pairs (`MEASURE-FROM-THE-PROCESS.md`, last section; `joint_check.py`). In the full family the correlation of two probes' readings does not depend on how the probes compare (the readings are orthogonal characters, up to the missing zero); in every other family it does. Open: three or more readings, and what this means for the Born-rule routes.
- How a formulation (a `model` or `case` scope, F12's 𝒜) adds priorities and stops, and what that does to continuation and weights.
- Whether the process weights meet the finite-law fair law (2^−length) as the rank grows, and what the missing zero meaning means there.
- The Beal route and the operator route to a quarter turn (Q258). Tested in `open-questions/BRIDGE.md`: under Beal's own stationary law the operator route's condition PTP = 0 holds, and both give a right angle, but they are different operators on different planes (no change of basis identifies them). No record choice joins them: of the 15 possible records, 3 meet the condition, and for none is the operator route's turn Beal's step (it moves the constant, Beal's step fixes it).
- The Born-rule routes rest on their own premises; the tie requirement is equivalent to the rule (q3-008).

## How to check everything

`tools/rebuild_and_check.sh SCRATCH [DRIVE_DIR]` does all of this from a fresh checkout:
- rejoins the split files;
- unzips and indexes every top folder (about 7 GB, about 3 minutes once unzipped);
- re-verifies every quote word for word;
- reruns every check script and compares its output with its log.

Last run, 2026-12-25, after the second audit's fixes: all 12 checks reproduce their logs (logs regenerated where checks were corrected). Quotes: 438 exact, plus 2 "loose", which match once the JavaScript escapes in their source files are undone.

Quotes from Billy's Drive files need copies of them. `DRIVE-SOURCES-FOR-QUOTES.tsv` lists every one with its Drive file id and checksum, and the local folder name for archives. Copies are now in the collection on branch `claude/charming-lamport-jwhw0a`, folder `5-conversations/20261223-drive-recovery-syntheses/` with a checksum file (added by the other session, 2026-12-25), not yet on this branch. `tools/build_labels.py` expects the archives unzipped under the local names in the manifest.

## Working rules this pass learned

- Audit every new section with independent checkers who read the sources, not my conclusions. The first audit found 77 problems; the second found more, including that I had called a premise a theorem.
- Before concluding, check the memory notes and the other working branches. A decision taken in another session changed a result here.
- Mark every join that is mine as "my reading". Say "supplied" for anything a source supplies.
- A check script must compute what its PASS line says, never set a flag by hand.

## Notes on the other branch

- Its Lean theorem `witnessed_performs_every_positive` (`beal-pickup-20261223/lean/PairLaw.lean`) is proved for laws that "use only the four anchored leaves". That restriction is the no-priority premise (audit E-01), so it proves the classification, not that there is no priority.

## Branches

- `claude/modest-ramanujan-xt1cwm`: this folder.
- `claude/charming-lamport-jwhw0a`: `beal-pickup-20261223/` (Beal pick-up, reading I, the Dec 23 Drive corrections).
- `claude/obl-language-walkthrough`: the .obl walkthrough.

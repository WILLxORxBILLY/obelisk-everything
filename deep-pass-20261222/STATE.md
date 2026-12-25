# Deep pass: where things stand (start here)

Agent-written, 2026-12-25 (UTC). Keep this page current: update it whenever a decision is adopted, a result is added or withdrawn, or an open item closes. `WRITE-UP.md` is the full record (over 40 versions, quotes Q1 to Q330). This page is the short map.

## Billy's decisions (all 2026-12-24, in chat)

1. **F2 read as witnessed.** "Adopt that reading": at least one comparison with outcome 1 was actually performed. Source: `open-questions/WHY-A-STEP.md`, section 7.
2. **Reading I.** "Adopt reading I": a performed trace is a new item, a derivation with an old meaning, compared through its profile. Source: branch `claude/charming-lamport-jwhw0a`, `beal-pickup-20261223/NEW-RESULTS.md`, section 11.
3. **No priority in the bare frame**, adopted on his condition: "As long as it's grounded in obelisk framework and .obl. Like follow the math and logic". Source: `open-questions/SYMMETRY-PREMISE.md`, last two sections.

His standing guidance on this work (memory notes): follow logic, maths and elegance, not authorship; there is no clock in Obelisk (order is the order of what each step needs); the collection files are not changed.

## The current chain

Each line says whether it is derived, decided, or my reading, and where it is checked. Scripts are in `tools/`; each has a `.log` beside it.

| Step | Status | Where | Check |
|---|---|---|---|
| Nothing static forces a step (frozen and full worlds have one table) | settled in the sources | `open-questions/WHY-A-STEP.md` | `step_check.py` |
| A step has happened | decision 1 | same | `step_check.py` |
| A witness: a positive comparison turns its target, which becomes other to its former self by exactly that bit; the turn undoes itself, so the trace (F20) is the record | derived from F2, F8, F18, F20 | `open-questions/HOW-A-WITNESS-HAPPENS.md`, `open-questions/ROOTS.md` | `witness_check.py`, `roots_check.py` |
| The comparison space is non-degenerate because of F7 and F8, not by assumption | derived | `open-questions/ROOTS.md` | `roots_check.py` |
| Traces are items | decision 2 | other branch, section 11 | `continuation.py` (other branch) |
| The only bare law meeting decision 1 performs every positive comparison | derived from the grammar (D1, D3, F3, F6, D5) | `open-questions/SYMMETRY-PREMISE.md` | `bare_law_check.py` |
| No last step: every step forces a later one | derived from decisions 1 to 3 | same | `symmetry_premise_check.py` |
| Weights: equal weight per item is the only symmetric weight; a single reading is 1 on (N/2)/(N−1) of items, because nothing is never produced | derived, plus my reading of Q316 for weights | `open-questions/MEASURE-FROM-THE-PROCESS.md` | `measure_check.py` |
| A priority or a stop needs a formulation (a .obl `model` or `case` scope) | derived (needs a third anchor) plus F12 | `open-questions/SYMMETRY-PREMISE.md` | `bare_law_check.py` |

Earlier results that stand: the 29-class counts (`twentynine_check.py`); in Beal's model with a two-reading record, the quarter turn is the one rule with both readings recurring in runs of at least two (`one_premise_check.py`); the fair law reproduces itself under the supplied pair reader (`weights_check.py`); the quarter turn read several ways, with what each reading supplies (`quarter_turn_check.py`).

## Withdrawn

- The one-premise chain of versions 31 to 34. The premise was my relabel, and the record size did the work (`audit-20261224/`).
- Version 39's "continuation must come from A1". It held only under reading E, which Billy did not adopt.

## Open

- Joint readings under the process's own weights: two probes are not independent; not worked out.
- How a formulation (a `model` or `case` scope, F12's 𝒜) adds priorities and stops, and what that does to continuation and weights.
- Whether the process weights meet the finite-law fair law (2^−length) as the rank grows, and what the missing zero meaning means there.
- The Beal route and the operator route to a quarter turn: "the bridge identifying their measures and carriers is not yet proven" (Q258).
- The Born-rule routes rest on their own premises; the tie requirement is equivalent to the rule (q3-008).

## How to check everything

`tools/rebuild_and_check.sh SCRATCH [DRIVE_DIR]` does all of this from a fresh checkout:
- rejoins the split files;
- unzips and indexes every top folder (about 7 GB, about 3 minutes once unzipped);
- re-verifies every quote word for word;
- reruns every check script and compares its output with its log.

Last run, 2026-12-25: all 12 checks reproduce their logs. Quotes: 438 exact, plus 2 "loose", which match once the JavaScript escapes in their source files are undone.

Quotes from Billy's Drive files need copies of them. `DRIVE-SOURCES-FOR-QUOTES.tsv` lists every one with its Drive file id and checksum, and the local folder name for archives. These copies are not in the repo yet: where they go is Billy's call.

## Working rules this pass learned

- Audit every new section with independent checkers who read the sources, not my conclusions. Two audits found 77 problems, and more since.
- Before concluding, check the memory notes and the other working branches. A decision taken in another session changed a result here.
- Mark every join that is mine as "my reading". Say "supplied" for anything a source supplies.
- A check script must compute what its PASS line says, never set a flag by hand.

## Branches

- `claude/modest-ramanujan-xt1cwm`: this folder.
- `claude/charming-lamport-jwhw0a`: `beal-pickup-20261223/` (Beal pick-up, reading I, the Dec 23 Drive corrections).
- `claude/obl-language-walkthrough`: the .obl walkthrough.

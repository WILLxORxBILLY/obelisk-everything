# Start here

Agent-written, 2026-12-25. For Billy, and for any session that picks this up. Keep this page short and true. Change it when something here changes.

## Check it first

    python3 -I obl-20261223/obl/check.py

It builds the .obl compiler from this repo, runs every program, turns every claim round to see that it is refused, and has Lean check the certificates. About two minutes. It needs `cargo`, and `lean` 4.36.0 (or add `--no-lean`). If it says ALL GOOD, everything below that is marked **.obl** holds.

## What is here

| | What | How strong |
|---|---|---|
| `obl/` | 22 programs in .obl itself, 246 claims. `obl/README.md` explains them | Strongest. The language decides |
| `DERIVATION.md` | A long chain of mathematics, 33 steps. Its step 0 says which steps have a root in .obl | Proved in Lean, but in my own definitions. Steps 19 to 28 are mostly outside .obl |
| `OBL.md`, `WORDS.md` | What the record says, with 317 exact quotes, and where it disagrees with itself | The record. Its own claims are not all checked |
| `find_theorem.py` | Finds any of about 50,000 theorems by name, words or comment. **Use it before you prove anything** | |
| `checks/` | Lean file and plain-code checks for `DERIVATION.md` | |

## What stands, in .obl

1. `other` is forced: F2 leaves no other rule for comparing two answers.
2. A question is a step exactly when it is not already forced.
3. Two lines can interact exactly when they are other. What happens then is forced: the turn. Its reason is "erase nothing" and "neither stays neither".
4. What is private is what no possible act connects to the outside. Nobody has to declare it. What must be kept depends on which acts are possible.
5. If one side forces a question and the other is free, only the free one changes. The order of telling does not matter.
6. If both are free, keep both. The open bit is settled for whoever meets it, and only for them.
7. A side can tell an answer and keep its inside, exactly when the answer gives the message back. What was told and what is left are together what was there.

Many of these were proved in the collection before. `obl/README.md` says which, and where.

## Decided by Billy

| When | What |
|---|---|
| Dec 20 | An expression is a running session. One launch, sovereign, its own private context. It is the one that acts |
| Dec 24 | F2 is read as witnessed: a distinction *has been* witnessed |
| Dec 24 | A performed trace is a new item, with the profile of what it equals in meaning |
| Dec 24 | In the bare frame there is no priority, as long as that is grounded in .obl. It was grounded |

There is no clock. Permission is not a word of the language. Obligation was withdrawn.

## Mistakes already made. Do not make them again

- **Calling a set of marks "an expression".** Made three times here. The programs are about lines, records and acts. Say so.
- **Building before reading.** The record had a study on A1 and A2, and two gaps here had been closed in other branches. Look there first. Then "what can a side tell" was listed as open here for a day, and `Release.lean` had answered it on Dec 20.
- **Known mathematics under new names.** If a step has no .obl word, say it is outside. Then look for a reason in .obl, or leave it out.
- **A claim that tests nothing.** The compiler numbers a joint record by first appearance, not as bits. A `force` claim on a value that never occurs passes as "infeasible". `check.py` counts these.
- **The constant 1 is not free.** `bit(1)` can not be mixed with a reading. Declare a reading of ones.
- **Two folders are named `fundamental-9d56c052`.** The one with `rust/` is the compiler.
- **"Port".** In the record it is a point on the boundary. In step 29 of `DERIVATION.md` it is the end of a line. They are not the same.

## Open, in order

1. **Which port does an expression go to next?** The last part of A2. Search first: `Selection.lean`, `Flow` in `obl-direction-29580/Probe.lean`, and `Decision.obl` are the places to start.
2. From lines to a real expression: nothing here is yet about a running session.
3. A reason in .obl for amounts. Without it, links, the sphere and frames stay outside.
4. The real `obelisk-core`. `obl/obelisk-core-stand-in` takes its place. The original is probably on the Mac mini, which was to be offline for about 10 days from Dec 22. When it is back, put it in and run `check.py`.

## The other branches

Several sessions worked on this at once. None of it is on `main` yet, as of 2026-12-25 05:00 UTC.

| Branch | Folder | What it adds to this |
|---|---|---|
| `claude/obelisk-framework-walkthrough` | `framework-20261223` | 13,086 judgments in .obl. All hold with the compiler here. Many steps proved for every size, with Mathlib |
| `claude/charming-lamport-jwhw0a` | `beal-pickup-20261223` | Why comparisons are kept; the turn from the grammar; the decisions of Dec 24 |
| `claude/modest-ramanujan-xt1cwm` | `deep-pass-20261222` | The write-up of the whole collection; the no-priority law from the grammar |
| `claude/obelisk-algorithm-walkthrough` | `algorithm-20261223` | An evaluator that ran 38,066 judgments from the record's own .obl files (their count; not rerun here) |

- This branch merges with the first, third and fourth of these with no conflict (tested). The second starts from the unsorted `main`. It adds one new folder.
- In `beal-pickup-20261223/rooted`, 14 of 17 programs run in the real compiler, and all their 56 judgments hold. Three do not run: `Crossing.obl` and `StepSeen.obl` use a bare constant where a reading is needed, and `Orders.obl` defines a name twice. They were only run in that session's own reader, because it did not know the compiler can be built.

## To add a program

1. Write `obl/NN-Name.obl`. Say in its first lines which register items it uses.
2. Run `check.py --write`. It saves the receipt and the certificate.
3. Add one row to `obl/README.md`, and change this page if what stands or what is open has changed.
4. `OBL.md` is edited by hand from now on. `checks/verify_quotes.py` checks its quotes.

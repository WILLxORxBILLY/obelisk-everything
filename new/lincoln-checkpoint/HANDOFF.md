# HANDOFF: Lincoln session checkpoint (Jan 2, 2027, UTC)

Agent-written checkpoint. Nothing was rerun, merged or researched for it. Billy's last word to all sessions (relayed by the framework session): "Stop all for today".

## Where things are
- **Branch:** `claude/lincoln-primitive-closure-20270101` (WILLxORxBILLY/obelisk-everything). It was last synced with `claude/obelisk-framework-walkthrough` at `f2e93d08d`, by a merge that kept both sides of SHARED.md.
- **Published and merged into the framework branch:** all rounds up to 60, in `new/` on this branch:
  - `who-acts` (57), `start-fork` (58), `agreeing-pasts` (59), `what-lasts` (60, audited, replay ALL PASS, rechecked by the framework session);
  - `lincoln-notes` (small checks behind messages, not audited).
  - Pull requests 7 to 17: 7 to 16 merged; 17 closed, since its content had landed.
- **This checkpoint adds `new/lincoln-checkpoint/`:**
  - `inline-checks/`: 12 programs run inline after round 60 and never saved. The code is copied from the transcript and the output is as printed. Not rerun.
  - `scratch/`: 2,124 small text files (scripts, logs, notes, audits) from the scratch folder. Excluded are toolchains, search extracts of repo files, and folders already published.
  - `HANDOFF.md`: this file.
- **Running processes:** none of mine. Only plugin services were running, and they were left untouched. There are no scheduled check-ins, no watched pull requests and no background agents.

## Source pins
- The handoff read at the start of this line: `new/joint-acquisition-frontier/NEXT-JOINT-PRIMITIVE-CLOSURE-20261231.md` at `20f037ea12ac5a8a34aeb5f2e763295319472c98`.
- My commits, in order: `dfe2e9d14` (notes), `19c55d65d` (rounds.py), `a38454044` (near_window), `8dbb308e4` (round 60), `43236618a` and `f2e93d08d` (merges of the base).
- The framework session rechecked round 60 from `8dbb308e4` and merged it.
- Tools: Lean 4.15.0 and Mathlib v4.15.0 (`source $S/ml/env.sh`, LEAN_PATH in `$S/agr/mlpath.txt`), and the obelisk-lang runner at `$S/obl/rust/target/release/obelisk-lang`. Here `$S` = `/tmp/claude-0/s/717049487620/scratchpad`. It is a local scratch folder that will not survive the container.

## Exact commands
- Replay round 60: `LEAN=.../lean MATHLIB_LEAN_PATH=... OBL=.../obelisk-lang bash new/what-lasts/replay.sh`. The other rounds have their own `replay.sh`.
- Inline checks: `python3 -I new/lincoln-checkpoint/inline-checks/NN_*.py`.
  - 10 needs `lasts.py` from `new/what-lasts/` on the path.
  - `new/lincoln-notes/near_window*.py` need the framework session's `framework-20261223/closure/recount/readings_big.py` and `readings_check.py` (framework branch).

## Remaining jobs
None running or queued.

## State of the joint work at the stop
These are points sent by message. They are in the framework session's audit, and most are not audited by a separate agent.
- **Merged list of what is put in for the net: twelve, or eleven if growth is one new thing per round.** It was agreed with Pusey after step 670.
  - Bits:
    - each way counts once, and each is compared with each;
    - steps can be repeated;
    - something goes on, with no step's way singled out (the world does not pick);
    - a charge can be alone (three at least);
    - two charges can be held by weak light (three at most);
    - "nothing there" costs least.
  - Numbers:
    - the light of names, about 5 (the count premise gives 0.58 or less, step 666);
    - gravity's strength (counts change and pass on, a mass as source);
    - masses of things that feel free light only;
    - the rate of disclosure.
  - Start: which kinds of acts exist; A1.
- **Round 60's answer:** what every act leaves alone is the kernel of the start's table over GF(2), n − rank of them, and no act makes one.
- **Withdrawn this stretch:**
  - "walls" from lasting diagonals (Ellis: lasting things never lie between places);
  - the Peierls "rule between" (one direction only);
  - symmetry at a knot as the pick of three (it argued in a circle);
  - "records written far" (pairs write too, and farther in a flat world).
- **Proved by others from my grounds:** `Join.every_pair_or_none` (run 109, which picks 2 + 1); `NothingLost.no_cost` (light has no mass).

## Next steps (open)
1. Why must a charge be able to be alone? This is Finster's attack. Neutral pairs write (power 4.3 against 2.4).
2. Why do the two hands of a mover not pair? This is the open half of "something is light" (Ellis).
3. Is there a disclosure rule that keeps what lasts? (round 60, "Next")
4. Could "told for good" give both charge demands (a writer and a keeper)? This is a lead, not shown.
5. Recheck and audit the inline checks before any claim rests on them.

## Could not be preserved
- Toolchains and builds: Lean (1.3 GB), the Mathlib build (4.8 GB), the obelisk-lang build (39 MB) and `lean.tar.zst`. They are reinstallable.
- Search extracts of repo files at the scratch top level (`pa_*`, `pl_*`, `pp_*`, `q_*`, `ctx*`, `hits.txt`, `lex.txt`). They copy the collection, so they were left out on purpose.
- Non-text scratch outputs (images, arrays) and files of 1 MB or more.
- Session transcripts and subagent logs outside the scratch folder.

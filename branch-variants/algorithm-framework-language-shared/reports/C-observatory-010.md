# C-observatory-010

## What this pack is

About 3,100 lines of source files from `Five-01a289a3/Foundations/sources/` in the observatory folder. These are AI-written study notes, audits and ledgers. The folder is marked not authoritative, so treat all of it as background. None of it is quoted as Billy's words. Every claim is labelled `ai`.

The archive gives no file dates. Dates inside the text run from about December 11 to 18, 2026 (claims 020, 024).

Topics: memory cost of prediction, "otherness" toy models, small finite puzzles (the eleven-site K11 problem, a rank-ten "panel" problem), quaternion composition and a class called C76, and session reviews. Lean and Python results are reported by the files. I did not run anything.

## What it says about the algorithm

**There is no statement of the Obelisk algorithm here.** No loop, no list of steps, no start condition, no stopping rule. What appears is how it was used.

- The recurring tool is one theorem, `Obelisk.recovery_iff_constant_on_fibres`. A decoder exists exactly when the target is the same everywhere the record is the same. Studies use it to find a collision and then the smallest extra information that repairs it (claims 017, 018, 026).
- An engine version called "frozen" is mentioned. One study compared its continuation partitions with exact targets on 84 problems over 20 charts (019).
- A ledger says the "full native engine and 84 local tools" are the starting points listed in `CANON.md`. A "frozen nine-source engine" is kept only for old receipts (024, 025).
- The engine is fed only small projections of a model, not the whole construction (050).
- One model borrows "binary crossing and choice operations" from Obelisk for a three-site rule (049).
- An audit reports the standard gate passed at v7 main 45977517 (020). It also says a passing gate does not show that theorem premises have instances (021). It did not claim the algorithm is the same across earlier engine versions (022). One `sat --check` did not finish (023).

One study builds a controller that picks the next write from present order tests (does a-then-b differ from b-then-a), with no program counter (014, 015). It says plainly that the algebra, anchors, cost priorities and decision table are still supplied (016). This is a study's construction, not a definition of Obelisk.

## Otherness and memory

Several notes agree that bare otherness (a symmetric, irreflexive comparison with a positive pair) does not by itself give an update, a successor, a forced addition or a carried copy (002, 003, 006, 007, 009, 048). Memory results are conditional on added rules (005, 011, 012, 043).

## Corrections and failures

- A proposed converse about internal operations was refuted (033).
- A proposed universal pair-product obstruction for eleven sites is false (034).
- An earlier common-subspace proof for the quadratic step cannot be universal (037).
- A shifted seven-mode proof loses a factor of two. The unrestricted proof does not use it (027).
- A wrong eight-mark table and its conclusions were discarded (008).
- A suggested argument that a bit must survive was circular (013).
- In a thread review, J001 defeats a tail lemma. J012 made an error that J013 rejected (030, 031). That review replayed nothing (029).

## Results claimed, with status

- K11: 2^30 ≤ N(11) ≤ 3·2^29, improving an earlier 7·2^28. The decision is open (035, 036).
- Square panel: cost 27, 28 or 29. E stays between 229 and 231 (040).
- Memory cost below one bit at every finite horizon, with irreversible maps (039). Under full joint accounting it converges to one exponentially, rate open (038).
- Two two-bit records and the quaternion law (042). A zero-twist gluing circuit (041).
- Even Clifford constant: proved through n=6, interval-certified at 7 and 8, open from 9 (028).

## Contradictions

- K11 upper bounds differ (7·2^28 and 3·2^29). This reads as sequence, not conflict.
- The square-panel notes differ slightly on how far the 28 case is cut down (at least nine versus at least ten per smaller pair). Again the second looks later.
- The reviews date nothing per file, so "latest" is my inference from cross-references.

## Pointers to things not here

`obelisk-v7/core/Obelisk/Recovery.lean`, `CANON.md`, `scripts/check_canon.py`, `WALL.md`, `OPEN.md`, the `research/v7/` study folders, `Forced.zip`, `Governor.zip`, and local Codex audit folders under `/Users/will/.codex/visualizations/`.

## What I did not read or could not settle

I read all lines of the pack. I did not open any linked file. The pack itself has some garbled strings (for example "i≠uality" for "inequality"), probably from a bad text replacement upstream. I did not check any proof or number.

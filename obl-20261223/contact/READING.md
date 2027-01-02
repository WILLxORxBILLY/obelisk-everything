# A root reads the sign on the actual square

Agent-written, 2027-01-01, revised on 2027-01-02 after each of seven rounds of independent reviews. DERIVATION step 38. Follows steps 35 (`CONTACT.md` §7), 36 (`SQUARE.md`) and 37 (`REALTURNS.md`).

## What is shown

On the actual rank-eight chart J8 of Origin Report 57, the held pair R after its one own turn, (35, 32), and the receipt (103, 39) have table 1111 (step 36). So the two orders of their lifts differ by −1. Step 35 §7 showed that a root reads such a sign in admitted words: only the parents need a branch, and a root that meets one contact is enough.

`obl/57-Reading.obl` (469 claims) does this on the actual chart:

- **The chart.** J8 is carried to words on four wires, with the root on a fifth. The axis words carry no phase, so each squares to +1 (claimed). Every comparison between the eight axis words is claimed, so the words have the chart's comparisons. That the chart is Report 57's J8 rests on the generator's literal, which the generator checks against Blueprint 16's cube chart.
- **The two contacts.** The start 7 turned by the resident 32 is 39, and 39 turned by the resident 64 is 103; R = (3, 35) is the hit of 3 by 32; R's own turn, 3 by 35, gives the resident 32 up to a phase (all claimed). The grade words 7, 39, 103, 3, 35 and 32 and the question words x, u, z, y and w are each pinned to their grade by their comparisons with all eight axis words, which fix the grade exactly on this nondegenerate chart. The probes' comparison table and the root wire's separation are claimed too.
- **All four parents are questions.** 35 and 103 square to +1 as written. 39 and the turned word 32 take the phase i, so they square to +1 too. Each square is claimed, and each root parent is pinned to its grade. The two contacts are pairs with table 1111 (claimed). From the four squares, both lifts are involutions.
- **The root meets R only.** 35 is branch-conditioned, then 103 acts in both branches, then 35 again, then 103.
  - A branch-conditioned word is three signed quarter turns (`three_turns`). Every branch is a claim, and each block's output is pinned to the rule (X goes to X v; g goes to g Z when g is other to v). Each acting quarter turn's output is claimed to be a question, which pins its phase to i or −i.
  - Each conjugation by 103 is pinned to its sign: the root's charge goes to minus itself exactly when it is other to 103.
  - After the first meeting, the root's charge is other to 103, so the port passes on to the second contact (claimed).
- **The root's X ends as −X** (claimed exactly: sign, square, and silence to X and Z on all five wires). This reads 35 against 103: they are other. `rooted_factor` needs only that 35 and 103 are questions and that the table is 1111; then this is the −1 between the two orders of the lifts of R after a supplied own turn and the receipt (103, 39).
- **A control run of the same protocol.** With 3 in place of 35 (R as given), the root reads +1, since 3 and 103 are silent (claimed). So the reading depends on the parent compared with 103.
- **Controls.** A root that never meets is silent to all four parents; this holds by the wire layout. With R as given, (3, 35), the table with (103, 39) is 0011, not constant, so `rooted_factor` does not apply there (claimed).
- **What the claims do not fix.** The claims pin the root's words. Which word does the conjugating is fixed by the program text: the first conjugation by u or y in place of 103 gives the same words (both are other to the root's charge), so it passes. The words alone do not say which contact the root met. In the generator, the receipt's word is one constant used by both runs, and the conjugating word must have the row of 103 or 39 against the axis words. Set to u, R's own other parent, or to any other word not of grade 103 or 39, the generator stops (all 75 names swept). Set to y, the receipt's other parent, it is not caught and needs no catching: the root still meets the receipt, and 35 against 39 is also −1 on the 1111 table.
- **Real turns.** Here the axis words square to +1, which is the residents-even structure, one of the ledger's K5 cases. There step 37's real turns by 32, 64 and 35 are dead. So this reading works with .obl's phase i. It does not show step 37's difference between the routes: the same reading would work for (36, 68) with (103, 71).
- **Teeth** (`checks/reading_mutation_checks.py`, with its log):
  - Each acting turn with its sign flipped, skipped, or without its phase is refused; both turns of one block without phase, or with −1, are refused. Both turns of one block flipped are the inverse quarter turns; they give the same block output, and pass, as meant.
  - Dropping the first conjugation by 103 is refused. Dropping the second alone gives the same word, because the root's charge is then silent to 103; its pin claims the factor +1.
  - A wrong parent is refused: x as 16 or 3, z as 39, the turned word as 3 (R as given), or y as 7.
  - The conjugating word swapped for u or y in the program text passes (the same words, stated above). In the generator, the receipt's word set to u stops it; set to y, it runs (harmless, stated above).
  - In the generator, a wrong grade (103 built as 6, 39 as 48) or a wrong probe stops it.
  - "Refused" counts only runs where the compiler reports a claim that does not match; a parse error does not count.

## Status

| Claim | Status |
|---|---|
| On the actual chart, after R's own turn, a root meeting one contact reads 35 against 103 as −1, and 3 against 103 as +1; with table 1111 and 35, 103 questions, the first is the −1 between the two orders of the lifts | derived (native, 469 claims; the ring identities `rooted_factor` and `three_turns`) |
| The root pair, its forced start, its two meetings, and the final reading | supplied |
| R's own turn, and that it acts on R's parent only | supplied (step 36) |
| The parents as questions | here by .obl's phase i on 39 and 32 (the generator checks which parents need it); with real turns and R's own turn live (supplied, step 37), 35 is odd, so the root's branch on 35 needs i either way, or the shared i-wire (step 39) |
| Which word the root is conjugated by | the program text; in the generator a swap to u is caught, a swap to y is harmless |
| That the reading uses R's own turn | it does not: 35 and 103 are other with R as given too; the turn enters only through the claimed 1111 table, which makes the comparison the order sign |
| That the encounter happens, keeps its source, gives a measure | open (other lanes) |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used. The root is a pair of the same charges.

## Replay

```
python3 -I contact/emit_reading.py > obl/57-Reading.obl   # byte for byte, also with python3 -O
python3 -I checks/reading_mutation_checks.py <compiler>    # 6 lines, all True (log: checks/reading_mutation_checks.log)
python3 -I obl/check.py                                    # runs it, each claim turned round
```

## What the checks do not cover

192 of the 469 claims hold whatever the words are, given the program's text, with the phase words i1, mi1 and the inline i as written (148 if i1 and mi1 are free too, as SQUARE.md counts): the silence claims of q39, q35, xg, zg, ug, yg, wg and d32; the silence and square claims of the ten protocol quotients, sd's among them; and t32 and u against e5. The reading's content is its sign, which the text ties to x's square and the x–z comparison, both claimed earlier. No claim fixes the sign of a chart word (axis, probe, grade or question word); the signs of i1, mi1 and the protocol's words are fixed, through the ten quotients' sign claims. The conjugating word is tied to the receipt by its row, not by the words' values alone.

## Review

**Jan 2, eighth round** (two reviews of b9af7141): the section "What the checks do not cover" was added, and the sweep is marked as a reviewer's, not saved here. (Ninth round: its count basis and the sign statement were made exact.)

**Jan 2, seventh round** (two reviews of bc00ef2a): a reviewer's sweep of 307,125 single edits of 57 (its script is not saved here) accepted only sign, phase and equivalent-basis changes. The question-word pins turned out to add nothing; root()'s row check is what catches a wrong conjugating word, and the docs now say so. Some claims (the quotients q39, q35, xg, zg) check the program's own text and cannot fail.

**Jan 2, sixth round** (two reviews of 2c6dd564): the conjugating word was checked by name; it is now checked by its row against the axis words, and the question words x, u, z, y and w are pinned to their grades. The probe-table and axis-comparison claim groups are counted.

**Jan 2, fifth round** (two reviews of 1b2cbcbe): the receipt's word could be set to a non-receipt word, and the receipt's parent could act on the root wire; the generator now accepts only receipt parents, and xr and zr are claimed silent to every contact. The whole probe table is checked.

**Jan 2, fourth round** (two reviews of c0cf1a07): the receipt and R were pinned only by the program text; every named word is now pinned to its grade by its comparisons with all eight axis words, and the square's first two steps and R's hit by 32 are claimed. The probes' table and the root wire's separation are claimed. The generator checks which parents need the phase. The statement about a swap to y was wrong and is corrected. It is now said plainly that the reading does not use R's own turn.

**Jan 2, third round** (two reviews of e751ea6e): each quarter turn's phase was pinned only per block; each acting turn's output is now claimed to be a question. A control run (3 for 35) reads +1. The generator checks J8 against the cube and claims the axis words' squares. What the claims do not fix (which word conjugates) is stated.

**Jan 2, second round** (two reviews of 0c8d741f): the lifts as first written were nilpotent; all four parents are now questions. s1 and s3 are pinned. A mutation script replays the teeth.


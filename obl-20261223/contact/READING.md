# A root reads the sign on the actual square

Agent-written, 2027-01-01, revised 2027-01-02 after two independent reviews. DERIVATION step 38. Follows steps 35 (`CONTACT.md` §7), 36 (`SQUARE.md`) and 37 (`REALTURNS.md`).

## What is shown

On the actual rank-eight chart J8 of Origin Report 57, the held pair R after its one own turn, (35, 32), and the receipt (103, 39) have table 1111 (step 36). So the two orders of their lifts differ by −1. Step 35 §7 showed that a root reads such a sign in admitted words: only the parents need a branch, and a root that meets one contact is enough.

`obl/57-Reading.obl` (169 claims) does this on the actual chart:

- **The chart.** J8 is carried to words on four wires, with the root on a fifth. The axis words carry no phase, so each squares to +1. Every comparison between the eight axis words is claimed, so the words have the chart's comparisons. That the chart is Report 57's J8 rests on the generator's literal.
- **The two contacts.** The receipt 103 is 39 turned by the resident 64. R's own turn, 3 by 35, gives the resident 32 up to a phase (claimed).
- **All four parents are questions.** 35 and 103 square to +1 as written. 39 and the turned word 32 take the phase i, so they square to +1 too. Each square is claimed, and each root parent is pinned to its grade. The two contacts are pairs with table 1111 (claimed). So both lifts are involutions (`lift_factor`).
- **The root meets R only.** 35 is branch-conditioned, then 103 acts in both branches, then 35 again, then 103.
  - A branch-conditioned word is three signed quarter turns (`three_turns`). Every branch is a claim, and each block's output is pinned to the rule (X goes to X v; g goes to g Z when g is other to v).
  - Each conjugation by 103 is pinned to its sign: the root's charge goes to minus itself exactly when it is other to 103.
  - After the first meeting, the root's charge is other to 103, so the port passes on to the second contact (claimed).
- **The root's X ends as −X** (claimed exactly: sign, square, and silence to X and Z on all five wires). This reads 35 against 103: they are other. With table 1111 and all four parents questions, `rooted_factor` makes this the −1 between the two orders of the lifts of the two actual contacts.
- **Controls.** A root that never meets is silent to all four parents; this holds by the wire layout. With R as given, (3, 35), the table with (103, 39) is 0011, not constant. Then `rooted_factor` does not apply: the root would still read 35 against 103, but that is not a sign between the orders. So the control is the table, which is claimed.
- **Teeth** (`checks/reading_mutation_checks.py`, with its log):
  - Each acting turn with its sign flipped, or skipped, is refused. Both turns of one block flipped give the same output, and pass, as meant.
  - Dropping the first conjugation by 103 is refused. Dropping the second alone gives the same word, because the root's charge is then silent to 103; its pin claims the factor +1.
  - A wrong parent is refused: x as 16 or 3, z as 39, the turned word as 3 (R as given), or y as 7.

## Status

| Claim | Status |
|---|---|
| On the actual chart, after R's own turn, a root meeting one contact reads 35 against 103 as −1; with table 1111 and the parents questions, that is the −1 between the two orders of the lifts | derived (native, 169 claims; the ring identities `rooted_factor`, `lift_factor` and `three_turns`) |
| The root pair, its forced start, its two meetings, and the final reading | supplied |
| R's own turn, and that it acts on R's parent only | supplied (step 36) |
| The parents as questions | here by .obl's phase i on 39 and 32; with real turns, step 37 makes 35 odd, so the root's branch on 35 needs i either way |
| That the encounter happens, keeps its source, gives a measure | open (other lanes) |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used. The root is a pair of the same charges.

## Replay

```
python3 -I contact/emit_reading.py > obl/57-Reading.obl   # byte for byte, also with python3 -O
python3 -I checks/reading_mutation_checks.py <compiler>    # 4 lines, all True (log: checks/reading_mutation_checks.log)
python3 -I obl/check.py                                    # runs it, each claim turned round
```

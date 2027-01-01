# A root reads the sign on the actual square

Agent-written, 2027-01-01. DERIVATION step 38. Follows steps 35 (`CONTACT.md` §7), 36 (`SQUARE.md`) and 37 (`REALTURNS.md`).

## What is shown

On the actual rank-eight chart J8 of Origin Report 57, the held pair R after its one own turn, (35, 32), and the receipt (103, 39) have table 1111 (step 36). So the two orders of their lifts differ by −1. Step 35 §7 showed that a root reads such a sign in admitted words: only the parents need a branch, and a root that meets one contact is enough.

`obl/57-Reading.obl` (97 claims) does this on the actual chart:

- **The chart.** J8 is carried to words on four wires, with the root on a fifth. Every comparison between the eight axis words is claimed, so the fixture is the actual chart.
- **The two contacts.** The receipt 103 is 39 turned by the resident 64. R's own turn, 3 by 35, gives the resident 32 up to a phase (claimed). Both contacts are pairs, and their table is 1111 (claimed). The parents used in branches, 35 and 103, are taken as questions (their squares claimed +1). Step 37 shows that the parities are forced when the turns are real; here .obl's phase i is used.
- **The root meets R only.** 35 is branch-conditioned, then 103 acts in both branches, then 35 again, then 103.
  - A branch-conditioned word is three signed quarter turns (`three_turns`). Every branch is a claim, and each block's output is pinned to the rule (X goes to X v; g goes to g Z when g is other to v).
  - After the first meeting, the root's charge is other to 103, so the port passes on to the second contact (claimed).
- **The root's X ends as −X** (claimed exactly: sign, square, and silence to X and Z on all five wires). **The two orders of the lifts of the two actual contacts differ by −1, and the root reads it.**
- **Controls.** A root that never meets is silent to all four parents (claimed). With R as given, (3, 35), the table with (103, 39) is 0011, not constant: there is no sign of the orders to read, only x against z.
- **Teeth.** The compiler refuses the program if any acting turn's sign is flipped, if the conjugation by 103 is dropped, or if 39 is put in place of 103.

## Status

| Claim | Status |
|---|---|
| On the actual chart, after R's own turn, a root meeting one contact reads the −1 between the two orders of the lifts | derived (native, 97 claims; the ring identities `rooted_factor` and `three_turns`) |
| The root pair, its forced start, its two meetings, and the final reading | supplied |
| R's own turn, and that it acts on R's parent only | supplied (step 36) |
| The parents as questions | here by .obl's phase i; with real turns, forced by step 37 |
| That the encounter happens, keeps its source, gives a measure | open (other lanes) |

No physical reference, scheduler, probability, Euclidean or Hilbert structure is used. The root is a pair of the same charges.

## Replay

```
python3 -I contact/emit_reading.py > obl/57-Reading.obl   # byte for byte, also with python3 -O
python3 -I obl/check.py                                    # runs it, each claim turned round
```

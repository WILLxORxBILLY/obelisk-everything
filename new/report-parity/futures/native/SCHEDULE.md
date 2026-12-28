# Six fixed turns or five adaptive turns in case 00

Use the [Volume](../../makers/native/VOLUME.md) words. Read the sign initially and after every turn. Let $d_i$ be the XOR of two successive observations. Negating the starting word complements every sign and leaves the flip sequence unchanged. Thus the initial bit chooses between the two signs, and the flips need to distinguish 15 edges.

## Optimal witnesses for the dictionary sign

All actors here have positive raw sign in X-before-Z order. This fixes the representative even when the ascending edge word has a negative coefficient.

* **Fixed** — apply JXI, JXI, JZI, JXI, XXJ, ZJI.
* **Adaptive** — apply JXI, JXI, XIJ. For the fourth turn use JJJ when $d_1d_2d_3=000$, XIJ when it is 010, and JXI otherwise. Always finish with XZJ.

Only the fourth choice needs feedback. In the [run log](schedule.log) the flip strings are in lexicographic edge order 01, 02, 03, 04, 05, 12, 13, 14, 15, 23, 24, 25, 34, 35, 45. Actor indices 0 through 14 use positive representatives in this order, indices 15 through 29 use negative ones.

## Why shorter schedules fail for every sign naming

Choose any observation that distinguishes the two signs on each edge. On labels each actor exchanges four pairs and fixes the other seven labels with their signs. On each exchanged pair the second turn returns to the same label with the opposite sign. Exactly one starting label of the pair must therefore flip its observed bit on the first turn. Every actor gives four flips across the 15 labels, regardless of naming. A fixed prefix just permutes the labels.

Five fixed turns supply 20 ones. Fifteen distinct five-bit strings need at least $0+5+9\cdot2=23$ ones. With feedback, the first turn leaves 11 possibilities on one branch, more than three further observations can separate. Even reserving feedback for the fifth turn alone fails. The 15 four-bit prefixes could each occur at most twice, hence need at least $0+8+5\cdot2=18$ ones. Only 16 are available.

## Checking all sign namings

Record the observation on each ascending edge $e_{ij}$ as one bit. Renaming by a cut adds $u_i+u_j$ to that bit. This is a symmetry because changing each word by $(-1)^{u_i+u_j}$ respects $e_{ij}e_{jk}=e_{ik}$ and the silent cases. Apply the same symmetry to the actors. Setting all five star bits to zero gives exactly $2^{10}$ representatives. Permuting vertices carries the directed edges along, adding one when their order reverses. Complementing every observation preserves all flips. The [search](schedule.py) normalizes again after each permutation. It checks that the resulting six orbits partition all 1024 representatives.

For each orbit representative the search builds a fixed and an adaptive witness and verifies their complete sets of 15 flip strings. The fixed search keeps groups of current labels that have produced identical strings. The adaptive tree branches on the next flip and recurses on the possible new labels. These are existence tests. A successful schedule may depend on the naming.

## Replay

[Schedule.obl](Schedule.obl) receives columns for the fixed schedule and the candidate fourth and fifth turns. It selects the adaptive continuation from the first three flips and tests separation, including truncated controls. The [Lean bridge](ScheduleRows.lean) recomputes both complete schedules from the actual dictionary products and checks distinct transcripts on 30 signed words. It also checks the selected columns and the weight of every actor. The Python replay verifies every supplied column against Volume, then checks the six orbits. The counting lower bounds above are mathematical arguments.

Use the same kernel and binary as [Futures](FUTURES.md), with Lean 4.36 on PATH.

~~~sh
python3 -IB schedule.py "$KERNEL" "$BINARY"
~~~

Omitting both arguments runs only the Python checks against stored receipts. The [native receipt](Schedule.json) has four successful judgments. All four single reversals fail. Raw export exits 2 on the unavailable StandardComplexity module. The [checked certificate](Schedule.cert.lean) omits only that unused import. See the [14 certificate reports](Schedule.lean.log) and [three bridge reports](ScheduleRows.lean.log).

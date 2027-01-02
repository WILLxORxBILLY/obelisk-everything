# Independent receiver check

The frozen policies recover the original edge (0,3) on **57 of 96** eight-world tasks with at most five adjacent requests. A fixed word recovers **54** tasks. The three adaptive-only tasks are indices 63, 65 and 66, using zero-based array indices throughout. Every issued successful tree and every issued fixed-word decoder passed. [Tasks](tasks.json) · [Frozen policies](policies.json) · [Independent receiver](receiver.py)

## Blind receiving and matched passive control

The receiving interpreter starts from the issued tree and has only a port-reply callback. It picks the next port from the current node, branches on the returned bit, and returns the leaf. The original world, target and case index belong to the simulation and offline scoring, outside the receiving interpreter. The simulator begins every run on the five original basis vectors, computes the pairing on these vectors using the original matrix, and updates the adjacent pair to (x XOR y, x) on a one. A zero leaves the basis unchanged. The passive control applies exactly the same issued tree to the same world, disabling the basis update. These are separate fresh runs.

| Scored worlds per issued successful tree | Active correct | Matched passive correct |
|---|---:|---:|
| The eight supplied worlds | 456/456 | 228/456 |
| The other 56 worlds with the same initial adjacent readings | 2,424/3,192 (75.94%) | 1,596/3,192 (50.00%) |

The test applies every issued successful tree without refitting to all 56 other worlds in its adjacent-bit block. Those worlds have 28 zeros and 28 ones at the target in each task. The **task-level** distribution of correct held-out predictions out of 56 is 24 for 9 tasks, 32 for 5, 40 for 22, 48 for 1, and 56 for 20. The nine scores of 24 fall below the matched passive control. All failed tasks abstain because they have no issued tree. Each of the 3,192 held-out predictions is new to its own tree, and they cover 877 distinct world encodings. Of those encodings, 352 occur in other scored tasks' training sets. Read these as finite within-task extension counts.

For passive execution every world in a task replies identically on each possible port. Induction on requests gives a single trace for the whole task under any deterministic adaptive tree. The balanced labels prove impossibility of passive exact recovery at any request count. The matched control tests the same tree under the same cap. The two executions may take different branches after an active crossing.

## Exact recovery and the failed universal pair control

An exhaustive adaptive search uses the surviving world set and the five current basis vectors. If the surviving set is pure, emit its leaf. Otherwise recovery at remaining depth d requires a port for which every attainable reply admits recovery at depth d−1. A positive unanimous reply can still matter because it moves the basis. An empty branch is vacuous. A unanimous zero may be omitted since it changes neither state nor information. This recurrence is exhaustive by the tree grammar. The optimal depths among the 57 successful tasks are 2 for 3 tasks, 3 for 6, 4 for 34, and 5 for 14. The issued trees attain those depths on their training sets.

The independent fixed-word check exhausts all 1,024 length-five words. A word succeeds exactly when each reply-vector fibre is pure at the original target. A shorter successful word remains successful with any suffix, so the search covers the whole cap. For each issued decoder, the first reply is the high bit of its decimal transcript code. Its key set equals the occupied transcripts, and every lookup returns the original target.

Of the **39** tasks without any common adaptive policy within five requests, **27** contain at least one opposite-label pair that survives every depth-five decision. The remaining **12** have no such pair. Each of their 16 opposite-label pairs is separable by some policy within the cap. The indices are 12, 18, 20, 21, 22, 48, 54, 55, 56, 60, 72 and 74. A survivor-pair requirement for every impossible task is therefore false. Different pairs may require incompatible policies.

For a concrete certificate of the distinction, task 12 contains worlds 18, 22, 26, 92, 274, 316, 372 and 376. The first-port replies are fixed at 0, 1, 0 and 0 on the four ports, respectively. Whichever port the receiver chooses, all eight worlds remain on its one attainable branch. At the four resulting bases, the depth-four recurrence fails on that full branch. Separately, 11 opposite-label pairs have optimum depth two, one has optimum three, and four have optimum five. The verifier emits the remaining branch depth and every globally obstructing pair for all failed tasks.

## Reproduction and per-task distribution

Run `python3 -B receiver.py --self-test` for hand-built controls. Run `python3 -B receiver.py` for the complete JSON report. The frozen task and policy SHA-256 digests are `c42a9df61b9a0c0dbba3510260d8cf93b5426a23e4fc36ae528225e1e2b5e4c8` and `84d232f64bd7f2912f36bf2fecaee96d7da040e321d3919e83cb012bc22fe8ea`, respectively.

The full JSON report reproduced byte-for-byte under local CPython 3.9.6 and 3.12.16. Its SHA-256 digest is `79c5ff674c99cd651cd8625a7ec6dcc178079d02d1ac2195be290c213104179b`.

The table counts length-five recovering words, correct predictions out of the 56 held-out worlds for issued trees, and obstructing opposite-label pairs for failed adaptive tasks. All passive held-out counts for issued trees are 28.

| Task index | Optimal tree depth | Recovering fixed words | Held-out correct / 56 | Obstructing pairs |
|---:|---:|---:|---:|---:|
| 0 | — | 0 | — | 16 |
| 1 | — | 0 | — | 16 |
| 2 | — | 0 | — | 16 |
| 3 | — | 0 | — | 16 |
| 4 | — | 0 | — | 16 |
| 5 | — | 0 | — | 16 |
| 6 | — | 0 | — | 6 |
| 7 | — | 0 | — | 2 |
| 8 | — | 0 | — | 6 |
| 9 | — | 0 | — | 3 |
| 10 | 3 | 90 | 40 | — |
| 11 | — | 0 | — | 4 |
| 12 | — | 0 | — | 0 |
| 13 | — | 0 | — | 2 |
| 14 | 5 | 1 | 40 | — |
| 15 | 5 | 1 | 40 | — |
| 16 | — | 0 | — | 2 |
| 17 | 5 | 1 | 40 | — |
| 18 | — | 0 | — | 0 |
| 19 | 3 | 77 | 40 | — |
| 20 | — | 0 | — | 0 |
| 21 | — | 0 | — | 0 |
| 22 | — | 0 | — | 0 |
| 23 | 4 | 12 | 40 | — |
| 24 | — | 0 | — | 1 |
| 25 | — | 0 | — | 4 |
| 26 | — | 0 | — | 1 |
| 27 | — | 0 | — | 2 |
| 28 | — | 0 | — | 1 |
| 29 | — | 0 | — | 1 |
| 30 | 4 | 38 | 56 | — |
| 31 | 2 | 240 | 24 | — |
| 32 | 4 | 37 | 56 | — |
| 33 | 4 | 37 | 56 | — |
| 34 | 4 | 55 | 40 | — |
| 35 | 4 | 39 | 56 | — |
| 36 | 5 | 1 | 48 | — |
| 37 | 5 | 1 | 40 | — |
| 38 | 5 | 6 | 40 | — |
| 39 | 4 | 4 | 40 | — |
| 40 | 4 | 28 | 24 | — |
| 41 | 4 | 42 | 32 | — |
| 42 | 4 | 34 | 56 | — |
| 43 | 4 | 37 | 56 | — |
| 44 | 4 | 50 | 56 | — |
| 45 | 3 | 128 | 24 | — |
| 46 | 4 | 38 | 56 | — |
| 47 | 4 | 53 | 56 | — |
| 48 | — | 0 | — | 0 |
| 49 | 2 | 363 | 24 | — |
| 50 | — | 0 | — | 3 |
| 51 | — | 0 | — | 9 |
| 52 | — | 0 | — | 3 |
| 53 | — | 0 | — | 4 |
| 54 | — | 0 | — | 0 |
| 55 | — | 0 | — | 0 |
| 56 | — | 0 | — | 0 |
| 57 | — | 0 | — | 2 |
| 58 | 4 | 4 | 40 | — |
| 59 | 4 | 12 | 40 | — |
| 60 | — | 0 | — | 0 |
| 61 | 4 | 4 | 24 | — |
| 62 | — | 0 | — | 1 |
| 63 | 5 | 0 | 40 | — |
| 64 | 4 | 5 | 32 | — |
| 65 | 5 | 0 | 40 | — |
| 66 | 5 | 0 | 32 | — |
| 67 | 4 | 1 | 24 | — |
| 68 | 3 | 41 | 40 | — |
| 69 | 4 | 12 | 40 | — |
| 70 | 4 | 66 | 40 | — |
| 71 | 4 | 2 | 40 | — |
| 72 | — | 0 | — | 0 |
| 73 | 4 | 12 | 40 | — |
| 74 | — | 0 | — | 0 |
| 75 | — | 0 | — | 1 |
| 76 | 5 | 1 | 24 | — |
| 77 | — | 0 | — | 1 |
| 78 | 4 | 34 | 56 | — |
| 79 | 4 | 40 | 56 | — |
| 80 | 4 | 31 | 56 | — |
| 81 | 4 | 30 | 56 | — |
| 82 | 3 | 80 | 40 | — |
| 83 | 3 | 118 | 24 | — |
| 84 | 5 | 1 | 32 | — |
| 85 | 2 | 355 | 24 | — |
| 86 | 5 | 1 | 56 | — |
| 87 | 5 | 1 | 40 | — |
| 88 | 4 | 4 | 32 | — |
| 89 | 5 | 4 | 40 | — |
| 90 | 4 | 32 | 56 | — |
| 91 | 4 | 63 | 56 | — |
| 92 | 4 | 31 | 56 | — |
| 93 | 4 | 38 | 56 | — |
| 94 | 4 | 68 | 56 | — |
| 95 | 4 | 50 | 56 | — |

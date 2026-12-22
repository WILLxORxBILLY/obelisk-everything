# Four square tests are necessary and sufficient

This supplement studies the five-symbol comparison in forcing/transfer/Rigidity.lean. Letters 0,1,2,3 stand for a,b,s,t. Letters 4 to 7 are their negatives. The common decoder sees one symbol per ordered letter pair and tests whether their vector sum vanishes. A=(1,0) and B=(0,1). Symbols 0,±A,±B are encoded by 0,±1,±5. On four cells the first coordinate has absolute value at most four, so the integer sum detects zero exactly. On arbitrary words the decoder sums both coordinates separately.

Normalize the first row to the target and require every row and column to match its two-letter cancellation decisions. Exactly sixteen tables remain. All pass every one-row or one-column test at every length. No two are related by renaming. The 4,096 signed 2×2 tests yield twelve distinct sets of tables agreeing with the target. Any three tests leave another table possible, including adaptive choices on the target path. The following four tests uniquely identify it.

| Rows | Columns | Silent |
|---|---|---|
| ab | ab | yes |
| as | as | yes |
| st | st | yes |
| as | bt | no |

The independent signs y,q,z,w below give choices 0 through 15. The target has signs −,+,+,− and index 6.

    0      A      B     −B
    yA     0     −B     −B
    −qB    qB     0      zA
    qB     qB     wA     0

## Scope

Lean starts at Normal in Exhaust.lean. Two links are written. First, a common decoder seeing only a flat list can be calibrated on row a. Two different target symbols cannot merge because a letter cancelling just one gives inconsistent decisions. The five symbols are exhausted and a renaming fixes this row. Every flat word occurs on that row so the decoder is calibrated at the tested lengths. Lengths through four suffice. Second, the target is transcribed from forcing/transfer/Rigidity.lean lines 138–145 with 1,2,3,4 mapped to B,−B,A,−A. The supplement compiles independently. It leaves larger alphabets, hidden shape information, count weights and physical interpretation open.

## Replay

Run ./replay.sh with Lean 4.36.0 installed through elan. It uses core Lean and a fresh temporary directory. Atlas checks every square. Sharp proves the adaptive obstruction and the four-test bound. Lines proves exact square decoding, the induction on unbounded lines and separation under renaming. Exhaust derives the four signs. Threshold combines the bounds. Completeness checks exact membership in the normalized family and all twelve sets of survivors. See replay.log for axiom dependencies.

# Two direct products can be distinguished independently

[Direct.obl](Direct.obl) starts with just the two leaves X,Y. In product notation the left operand is the target, so X*Y uses `turn(Y,X)`. All four trees below end at the third profile Z. With the signed representatives $q_X=iX$, $q_Y=iZ$, $q_Z=q_X q_Y$, their word readings agree in pairs.

| Direct tree | Longer tree | Word of both | Flag that separates them |
|---|---|---|---|
| A = X*Y | U = X*(X*(Y*X)) | $q_Z$ | first |
| B = Y*X | V = Y*(Y*(X*Y)) | $-q_Z$ | second |

The reading keeps the profile and a bit. Mark the two original leaves. Mark a product only when both children are marked and their meanings are X,Y with the first flag set or Y,X with the second flag set. Every marked product has meaning Z, so the two required children must be actual leaves. An optional refinement keeps the word sign as well. No comparison or firing depends on this bit or the flags.

The native program uses profile turns, word multiplication and the leaf columns of ten explicit trees. Its two failed coverage checks give collisions on rows 2,3 and 4,5 counting from zero. The final check separates all ten with both flags and the sign. [DirectRows.lean](DirectRows.lean) verifies the supplied leaf columns from the actual trees, verifies their activity and word values, and checks the flags against the recursive reading. It proves closure of these generated lists under every active product, matching the dictionary turn and, in the signed modes, the full word product.

| Flags | States | Ordered active pairs | Pairs changed by reversal | States with sign | Ordered active pairs with sign |
|---|---:|---:|---:|---:|---:|
| 00 | 5 | 16 | 0 | 8 | 42 |
| 10 | 6 | 24 | 2 | 9 | 54 |
| 01 | 6 | 24 | 2 | 9 | 54 |
| 11 | 6 | 24 | 0 | 10 | 66 |

Every signed active pair changes on reversal. For all eight readings, Lean checks that both original seed actors preserve every active product on the left and on the right. A silent turn holds its target. The [replay](direct.py) also enumerates every actor. On either side, failure occurs exactly when the actor has meaning Z and the active pair makes a marked product.

## Replay

Use Lean 4.36.0 on PATH with the directory containing `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u direct.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](direct.log) records 17 satisfied judgments and all 17 individual reversals rejected at their changed indices. Raw `certify` exits 2 on the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only the unused import. It checks the [certificate](Direct.cert.lean) and bridge, verifies the recorded bytes and checks all 50 and 6 axiom reports respectively for standard dependencies or none.

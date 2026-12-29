# Three sites, two doubles and a common X

[Net.obl](Net.obl) uses the three nonzero profiles X, Z and J = X + Z. Each actor fixes its own site and swaps the other two. A fixed site Z belongs to the support of the letters of a word if at least one letter moves Z. Its bit is the OR of the comparisons B(Z,actor), always testing the original site Z.

| Chronological word | Images of X,Z,J | Length | Support at Z |
|---|---|---:|---:|
| Empty | X,Z,J | 0 | 0 |
| XX | X,Z,J | 2 | 1 |
| ZZ | X,Z,J | 2 | 0 |
| XXX | X,J,Z | 3 | 1 |
| ZZX | X,J,Z | 3 | 1 |

Both doubles have the identity permutation. Length distinguishes them from the empty word. The two doubles agree in length, yet differ on the support bit. Appending X changes both permutations identically and erases the distinction. The bit stays one for every further continuation because X is already present. This is why support lies outside the injective actions of [Net.lean](../Net.lean). The example compares specified words and supplies no scheduling law.

The native file computes the permutations with nested `turn` calls. In the five-row reading, the columns describe a repeated actor and an optional suffix. The zero profile I pads absent slots. Presence is the OR of the X and Z answers. On these rows only, length is twice the presence of the double plus the presence of the suffix. OR uses XOR and AND via `other` and `change`. The two `refute covers` witnesses are rows 1,2 and 3,4 with zero-based indexing.

[NetRows.lean](NetRows.lean) ties all nine single-letter actions and movement tests to `Net.swap`, then checks the exported endpoints and both readings against the explicit words and `Net.count`. The native result is a finite witness. The general theorem is separate.

## Replay

Use Lean 4.36.0 on PATH, the directory with `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u net.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](net.log) records 14 satisfied judgments and 14 individual reversals, each rejected at the changed index. Raw `certify` exits 2 on the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only that unused import and checks the [certificate](Net.cert.lean), Future, Net and NetRows. Their 17, 12, 10 and 3 axiom reports respectively contain only standard dependencies or none.

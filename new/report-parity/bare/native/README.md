# Two seeds suffice to distinguish the ordered trees

[Seed.obl](Seed.obl) begins with the two ports X and Z from [the original one-plane example][plane]. The third profile J is their turn. Read X, Z, J here as X, Y, Z respectively in the [three-meaning notation](../Seed.lean).

Give each seed label zero. Read a positive node by adding its two child labels modulo three, with one added for X→Z, Z→J, J→X and one subtracted for the reverse orders. A silent encounter keeps the target. This is a query of an ordered construction. The original profiles alone determine every comparison and turn. No label influences a firing.

Write $u*v$ for a positive node in that order and $R_c$ for a turn with the actor on the right. In the first row below, $u=c=X_0$ and $v=Z_0$. The left tree is $(X_0*Z_0)*X_0=J_1*X_0=Z_2$. On the right the first X stays unchanged and $Z_0*X_0=J_2$, giving $X_0*J_2=Z_1$. Both positive steps in each tree use only the two seeds and products made from them.

| u | v | c | $R_c(u*v)$ | $R_c(u)*R_c(v)$ |
|---|---|---|---|---|
| X₀ | Z₀ | X₀ | Z₂ | Z₁ |
| Z₀ | X₀ | Z₀ | X₁ | X₂ |
| X₀ | Z₀ | Z₀ | X₀ | X₀ |
| Z₀ | X₀ | X₀ | Z₀ | Z₀ |

In every row both profiles agree. Retaining only the meanings still gives the [closed triangle](../../crossed/state/Bare.lean) on each side. The distinction requires an observation that can inspect the ordered derivation. The experiment makes no claim that this observation is retained by the least state view.

## Where the labels are computed

The four left trees precede the four right trees. The native file evaluates the actual `turn(actor,target)` expressions. It also lists the ordered children of their two positive nodes in columns p,q and r,s. It checks both comparisons and calculates the orientations in those columns.

The cycle X→Z→J→X acts on coordinates $(a,b)$ by $(b,a\oplus b)$. It equals `turn(X,turn(Z,_))`. For an active pair, comparing the rotated first child with the second returns 1 precisely for reverse order. The program computes this bit with the original comparison probes, `change` for AND and `other` for XOR. Two reverse nodes give residue 1, two forward nodes give 2, and mixed orientations give 0. The last native judgment exhibits a collision at rows 0 and 4. Even the ordered input choices and both final profile bits fail to recover whether the residue is 1.

[SeedRows.lean](SeedRows.lean) imports the exported terms. It checks the cycle, derives all eight lists of positive nodes from the seed triples using the dictionary, verifies every listed child pair and compares the three indicator columns with an independent recursive sum modulo three. Its final theorem exhibits all nine readings from the two seed leaves alone. The nine witnesses are a reachability result for this reading.

## Replay

Use Lean 4.36.0 on PATH, a directory containing `ForceDictionary.olean` and the archived Rust binary.

```sh
python3 -IB -u seed.py /path/to/kernel-directory /path/to/obelisk-lang
```

[Recorded output](seed.log) includes source and receipt hashes. All ten judgments passed. Each individual reversal failed exactly at the changed index. Raw `certify` exits 2 because `StandardComplexity` is unavailable. The [shared runner](../../six/native/replay.py) removes only that unused import, checks the [certificate](Seed.cert.lean) and bridge, and compares receipts byte for byte. The two checks printed 14 and 4 axiom reports, all standard or empty.

[plane]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/01_otherness_and_charges.obl

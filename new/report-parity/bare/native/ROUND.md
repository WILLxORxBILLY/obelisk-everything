# A cyclic return can coexist with failure to carry a product

[Round.obl](Round.obl) uses X and Y as the original ports and Z as their third meaning. These are X, Z, J in [Seed.obl](Seed.obl). Start with X₀ and Y₀. Read an active ordered node with child labels $r,s$ by either formula below. An encounter of the same meaning keeps the target. The subscript is an observation of the existing tree. Only the original profiles enter a firing decision.

| Label | Forward XY, YZ, ZX | Reverse YX, ZY, XZ |
|---|---|---|
| Modulo 3 | $1-r-s$ | $-1-r-s$ |
| Modulo 4 | $-r-s$ | $1-r-s$ |

If the first product is $a*b$, the next ordered pair $b,(a*b)$ has the same orientation. Its label is $h-s-(h-r-s)=r$ with the same offset $h$. Thus $b*(a*b)=a$. Reversing an active pair changes the offset and always changes the answer.

## The same derived actor in both tests

Take $a=X_0$, $b=Y_0$ and $c=b*a$. The left target $a*b$ has the meaning of $c$, so its turn is silent. The other route acts on both makers and multiplies them in their original order.

| Reading | c | $R_c a$ | $R_c b$ | $R_c(a*b)$ | $(R_c a)*(R_c b)$ |
|---|---|---|---|---|---|
| Modulo 3 | Z₂ | Y₀ | X₂ | **Z₁** | **Z₀** |
| Modulo 4 | Z₁ | Y₀ | X₃ | **Z₀** | **Z₂** |

Both routes end at the same underlying profile. In the second row the labels even have the same parity. The parity gives an actual signed word relative to the representatives $q_X=iX$, $q_Y=iZ$, $q_Z=q_X q_Y=-XZ$. Send $(p,r)$ to $(-1)^r q_p$. The six words have two preimages each. Reversing an active product negates the signed word, and the native ordered multiplication agrees with this projection for every active pair.

## Why the fourth power matters

For fixed actor on the right, two steps restore the original meaning. The two offsets are opposite in direction, so the net label change is $+1$ or $-1$ modulo the chosen modulus. All active periods are exactly six or eight. For instance, acting four times by Y₀ takes X₀ to X₂ in both readings. The [fourth-power tests](../Return.lean) would detect this.

[round.py](round.py) also checks all triples with an active first pair. Let $d$ be the one of $a,b,a*b$ having the actor's meaning. Subtracting the left label from the right gives $2(r_c-r_d)$ modulo the chosen modulus. There are 324 failures out of 486 triples modulo 3, and 576 out of 1,152 modulo 4. These counts and the difference formula are finite Python checks.

## Verification boundary and replay

The native program uses profile turns to compute all meanings. It checks the orientations and uses existing operations to encode the labels separately. For modulus 3, X,Y,Z encode 0,1,2. When one child has label zero, the two arithmetic operations are transpositions of these codes. For modulus 4, $i^r I$ encodes the label, so word inversion negates a label and multiplying by $iI$ adds one. The raw sign of this scalar code is its high bit. It is distinct from the parity projection onto the chosen representatives.

[RoundRows.lean](RoundRows.lean) imports the exported native terms and ties both calculations to the recursive formulas. It verifies the two seed orbits reach every reading, checks all 54 and 96 ordered active pairs for cyclic return, reversal and exact periods, and verifies the signed projection with the original dictionary's word multiplication. This is a finite result about two supplied observations.

With Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable, run

```sh
python3 -IB -u round.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [receipt](round.log) records 22 successful judgments and 22 single reversals rejected at the changed index. Raw `certify` exits 2 for the unavailable `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only that unused import and checks the [certificate](Round.cert.lean) and bridge. Their 85 and 7 axiom reports have only standard dependencies or none.

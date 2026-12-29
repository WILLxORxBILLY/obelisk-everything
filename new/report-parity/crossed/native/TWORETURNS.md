# Two pairs of six-site returns

[TwoReturns.obl](TwoReturns.obl) applies the actual profile turns to all fifteen nonzero labels. Each letter ij swaps sites i and j. The base is the unordered pair 01. Words are chronological, and the site image column lists the images of 0 through 5 in that order.

| Test | Word | Site images | Order |
|---|---|---|---:|
| w | 02 02 01 23 | 103245 | 2 |
| v | 23 34 45 | 015234 | 4 |
| w′ (u) | 02 02 01 23 34 | 104235 | 6 |
| v′ (t) | 45 | 012354 | 2 |

All four return 01. The first letter 02 in w and w′ takes 01 to 12, then the second returns it. Both v and v′ leave 01 fixed at every step. The native program checks each return directly and compares all four boundary answers on every edge against the listed permutation. It then applies the remaining copies of the word to the actual outputs, checking that $w^2$, $v^4$, $(w')^6$ and $(v')^2$ fix all fifteen profiles.

## Checks and scope

The six site vectors are L, R, L+R, B, C and B+C, in the coordinates of [Six.transposition](../../six/Incidence.lean). Each edge is the sum of its endpoints. The four boundary answers separate all fifteen inputs. No phase or additional observation is used.

[tworeturns.py](tworeturns.py) independently acts on the six site names by transpositions. It checks every edge label and image, the nested turn expressions including powers, and the exact orders. In each pair the letters together form the path 1–0–2–3–4–5 and the lengths are coprime. Closing the two site permutations under composition gives exactly the 48 permutations stabilizing the unordered pair 01, checked against all 720 permutations.

The pairs have lengths 4+3 and 5+1. See the separate [return search](../returns.py) for length comparisons and factorizations. The experiment checks unsigned permutations. Equality of a supplied observation's future row with the empty word is a distinct test in the [contextual crossing argument](../NET.md).

## Replay

Use Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u tworeturns.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](tworeturns.log) records 37 satisfied judgments and 37 single reversals rejected at the changed index. Raw `certify` exits 2 on the missing `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only its unused import and checks the [export](TwoReturns.cert.lean). Lean printed 118 axiom reports, all standard or empty.

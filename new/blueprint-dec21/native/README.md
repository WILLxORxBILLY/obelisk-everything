# Native tests of retained choices and independent stops

The fifth program, [Bridge.obl](Bridge.obl), is a [Rust checkpoint consumer](../BRIDGE.md) with 19 additional judgments. The four standalone controls follow.

These four new programs run in the [pinned evaluator](../README.md#native-baseline-reproduced-here). The recovered T02 passages G00076, G00085 and G00116–G00120 and the S13 passages G01113–G01117 motivate their questions. The cases, circuits and counts here belong to this reconstruction.

| Program | Inputs per case | Cases | Satisfied judgments |
|---|---|---:|---:|
| [Persistent](Persistent.obl) | Two prefix lengths | 9 | 13 |
| [Sectors](Sectors.obl) | Three sector lengths | 27 | 9 |
| [Selection](Selection.obl) | Prefix length and supplied bit | 6 | 12 |
| [StopPairs](StopPairs.obl) | Two stop intervals and a target | 144 | 10 |

All 44 judgments passed, including four expected refutations. To replay from this directory after the parent build, run

```sh
binary=/tmp/dec21-native/target/debug/obelisk-lang
for program in *.obl
do
    "$binary" run "$program"
done
python3 decoder.py --check "$binary"
```

Each JSON receipt has `payload.result.values` for the computed reads and `payload.result.judgments` for verdicts, witnesses and collisions. Check `all_satisfied` under `payload.result`. Indices start at zero. The Python check regenerates [StopPairs](StopPairs.obl) in memory, requires byte equality and checks the computed vectors against integer enumeration. To inspect just the emitted source, run `python3 decoder.py`.

## Reading the circuits

A case fixes all microscopic inputs together. Every `read` is a column over those same cases. Reusing a column retains the same choice. A separate column ranging independently over a product domain supplies a fresh choice. Lengths 0, 1 and 2 toggle `00`, `10` and `11` respectively, written left to right.

| Native expression | Meaning in these programs |
|---|---|
| `other(p,q)` | XOR |
| `change(p,q)` | AND |
| `other(unit,p)` | Negation |
| `force(c,1,q,answer)` | Check the range of q among cases with c = 1 |
| `prove covers(r,q)` | Equal records always give equal answers |
| `refute covers(r,q)` | Exhibit equal records with different answers |

The four Force expectations are `1` for only true, `0` for only false, `"free"` for both and `"infeasible"` for neither. A witness index identifies evidence. It does not select the next action.

## Three ways a record can lose a distinction

**Reuse.** Start at `00`, apply A and observe the left bit is 1. Applying A again guarantees `00`. Using a fresh B leaves return unresolved. Even after the guaranteed return, cases `p10` and `p20` (indices 3 and 6) agree on the returned word and the observation. Applying A a third time reveals opposite right bits. Keeping the original right bit resolves this collision. In the fresh branch, requiring both output bits to be 1 in addition to the observation singles out A = 2 and B = 0.

**Correlation.** The mask `linked` computes equality of both bits across A, B and C. It retains just `p000`, `p111` and `p222`. Every individual sector still admits all three prefixes. Once A's right bit is 1, both other right bits must be 1 under copying. With independent choices, `p200` and `p222` witness opposite answers.

**Weight and selection.** The supplied weights `low + 2·high` are 1, 2 and 0. Prefix `11` remains structurally possible but has zero mass. The native circuit tests positivity only. A separate supplied policy matches the command to the left bit among positive candidates. Commands 0 and 1 select `00` and `10` respectively. Cases `p00` and `p01` agree on the candidate and weights but disagree on whether that candidate is selected. The program checks this policy as a relation and makes no autonomous choice.

## Two independent stops

A label such as `p01_12_00` means A can stop at 0 or 1, B at 1 or 2, and their target XOR is `00`. Each permitted stop occurs once per interval. The six nonempty intervals in three gaps give 36 ordered pairs. Each pair is tested against four targets. Projecting several different microscopic stops into one gap would require tracking their multiplicities separately.

For target bits L and R, the required parity in the three gaps is `d = (L, L XOR R, R)`. There are two stops. With no odd gaps, A and B must meet. With two odd gaps, append one fixed singleton stop at each of them. Each singleton must pair with a different interval containing it. The native `possible` read tries both orientations.

### Why the determinant needs a condition

Let V have the two interval membership rows. The raw expression `det(I + VᵀV + diag(d))` over the binary field assumes odd row sizes in the pairing argument. Both rows equal to `[1,1,0]` and target `00` give identity inside the determinant, yet two assignments work. Over this entire fixture the raw result fails exactly four times, when both rows have size two and the target is `00`. This tests an extension beyond odd-size alternatives.

The circuit reserves one private column per row, with a 1 only for an even-size row. Each private column demands even parity and is available to at most one stop, so no solution can use it. This makes every row odd while preserving the count. The resulting matrix for `odd` is 5 × 5.

To see why this works, append the demanded singleton rows to the padded membership matrix, calling the result W. Then `I + WWᵀ` has zero diagonal. Each off-diagonal bit counts common stops modulo two. In the determinant expansion inverse permutations cancel in pairs. Only perfect matchings survive, with each transposition contributing the square of a bit, equal to itself. Each valid stop assignment admits an odd number of internal matchings at every occupied gap, since a group of 2m stops can be paired in (2m−1)(2m−3)⋯1 ways. Finally `det(I + WWᵀ) = det(I + WᵀW)` by the rectangular determinant identity. The singleton rows contribute exactly the demand diagonal.

The independent native reference computes nine hit predicates and combines them by OR for support and XOR for parity. The Python check counts actual ordered pairs. Of the 144 events, 61 have no witness, 67 have one, 15 have two and one has three. The refutation of `covers(odd,possible)` gives indices 1 and 28, with zero and two witnesses. The determinant expansion is specialized to this fixed dimension. It makes no scalability claim.

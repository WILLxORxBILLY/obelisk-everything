# One formula can pass every two-probe test and fail on three

[Star.obl](Star.obl) starts with A,B,C around centre O. The XOR queries $p=A+B$ and $q=A+C$ both vanish on these four probes. Read $f$ by the existing Boolean operation `change(p,q)`. The three mutually silent extra probes below are an explicit enlargement of the table.

| New probe | Old column A,B,C,O | p | q | f |
|---|---|---:|---:|---:|
| U | 0100 | 1 | 0 | 0 |
| V | 0010 | 0 | 1 | 0 |
| W | 0110 | 1 | 1 | 1 |

Omitting U, V or W gives a fit by p, q or zero respectively on all six remaining probes. In fact **for every pair** of extra columns there is a fit by one of these three queries. The choice may depend on the pair. [StarRows.lean](StarRows.lean) checks all 256 ordered choices. Mutual comparison of the new probes has no effect on these old queries.

On the displayed triple, every seed row has even parity, including each new seed. XOR preserves this parity. The product has odd parity, so no XOR expression fits. Lean checks all 128 masks. The native `covers` judgment still confirms determination by the two bits together. This distinguishes Boolean determination from linear expressibility. It introduces no firing or obligation to extend the frame.

## Replay

With Lean 4.36.0 on PATH, use the directory containing `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u star.py /path/to/kernel-directory /path/to/obelisk-lang | diff -u star.log -
```

The [log](star.log) records 13 judgments and all 13 single reversals rejected at the changed index. Raw `certify` exits 2 because `StandardComplexity` is missing. The [shared runner](../../six/native/replay.py) removes just that unused import and checks [the certificate](Star.cert.lean) and the bridge. Their 17 and 3 axiom reports respectively have only standard dependencies or none.

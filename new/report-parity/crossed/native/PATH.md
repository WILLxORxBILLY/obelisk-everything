# A charged path with equal signed endpoints

[Path.obl](Path.obl) realizes the larger start in [Worlds](WORLDS.md) using X = iXI, Y = iZZ, A = iIX and D = iZI. Each input squares to −I. The program reads the comparison by reversing the two signed words and taking the XOR of the product signs. This is [GroupCross.sign_reversal](../GroupCross.lean). The four inputs form the path D–X–Y–A.

Start at Y and multiply on the right on each active comparison. Preparing X by A is silent, so the crossed actor stays X.

| Actors | Intermediate M | Endpoint E | D against M | Active pairs |
|---|---|---|---:|---:|
| X then A | JZ | −iJJ | 1 | 11 |
| A then X | ZJ | −iJJ | 0 | 10 |

Here J = XZ on one wire. Both intermediates and both endpoints also square to −I. The full endpoint words agree, including their phase. Retaining X,Y,A,D,M,E in either construction gives six distinct masks. Of the fifteen unordered pairs only D,M changes. The edge count distinguishes the retained sets even if their names are forgotten.

This example concerns the supplied four-item start. The [framework discussion](../live/README.md) distinguishes charge conservation at Step 61 from the present meanings at Step 97 and gives the separate result for the least start. The two constructions specify no selection rule.

## Replay

With Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable, run

```sh
python3 -IB -u path.py /path/to/kernel-directory /path/to/obelisk-lang
```

The [log](path.log) records ten passing judgments and ten individual reversals rejected at the changed index. Raw `certify` exits 2 on the unavailable `StandardComplexity` module. The [shared runner](../../six/native/replay.py) removes only its unused import. Some inline bit lists in the [export](Path.cert.lean) are literal. [PathRows.lean](PathRows.lean) checks the actual exported word products against GroupCross, verifies the complete squares and endpoint words, recomputes every reversal bit and counts the positive pairs. The certificate, GroupCross and PathRows have 20, 12 and 3 axiom reports, all standard or empty.

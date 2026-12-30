# Native checks of prediction, commands and undo

Run from the parent directory with Python 3 and the archived `obelisk-lang` evaluator.

```sh
python3 -B native/check.py /path/to/obelisk-lang
/path/to/obelisk-lang run native/Phase.obl
```

The second command prints one JSON receipt. The first runs all six programs and checks **63 judgments, including 12 expected refutations**. The Python checker computes independent truth tables for every named reading and profile. It checks the receipt and source digests, case sizes, occurrence counts, each decoder or first conflicting pair, and the least witnesses for each force result. It also compares the forward image against the separate reverse-input enumeration. It uses the standard library and writes no files.

The replay uses the archived evaluator with a replacement for its missing `obelisk-core` dependency. These are finite checks of supplied circuits. The menu, timing, retained wires and external control inputs are explicit choices. Row multiplicity here carries no probability law. The native evaluator checks `covers(W,q)` by equality of answers on equal records. A `force` query can find both values ("free") or no rows ("infeasible"). The latter does not establish a forced value.

## The two gaps

[Phase.obl](Phase.obl) has one supplied action. Only a live state can take it. The two permitted edges preserve the hidden bit and toggle the phase. The table uses the same state names as [the Lean example](../lean/Reversible.lean). Here the exposed phase encodes the distinction already made by the enabled menu.

| Row | State | Phase, hidden bit | Public record | Enabled | Successor |
|---:|:---:|:---:|:---:|:---:|:---:|
| 0 | a | 00 | 00 | 1 | b |
| 1 | c | 01 | 01 | 1 | d |
| 2 | b | 10 | 10 | 0 | — |
| 3 | d | 11 | 10 | 0 | — |

The public record is `(p, (1 XOR p) AND h)`. Its three values predict every permitted continuation. The same action takes two different public records to 10. Rows 0 and 1 witness the missing inverse. Keeping `(p,h)` distinguishes all four, and toggling the terminal phase back recovers both sources. Disabled rows carry a zero validity flag and padded registers to fit rectangular columns. They contribute no edges. The inverse equations are tested only on enabled rows.

[Selector.obl](Selector.obl) makes a different demand. Both rows have the same silent display and retain it indefinitely. A supplied constraint permits only idle in row 0 and only act in row 1. A private bit selects a permitted command and survives the step. A selector given just the display fails because the two permitted sets are disjoint. The observer receives neither the command nor the private bit. One row could never witness such a conflict.

## Read and return

[Reuse.obl](Reuse.obl) uses two mutually comparing, self-silent ports. Starting at `b`, apply the retained actor (zero or `a`) three times. The comparison with `b` reads `K, 0, K`, and the comparison with `a` is 1 on return in both cases. Even the full returned profile cannot choose the replay. The two-port experiment here is separate from the signed expectation fixture in `../fixtures/Return.obl`.

[Cycle.obl](Cycle.obl) enumerates `(U,V,K)` in binary order. Memory is `Ua + Vb` and the held bit has a separate register `b + Ka`. A turn by `b` followed by a turn by `a` acts as `R(U,V) = (V, U XOR V)`. Three repetitions restore both coordinates. For bit readings, `other` computes XOR and `change` computes AND.

* With no service or pulse, the product reader sees four distinct periodic streams. The pair reader recovers all eight states from `V,K,V1`.
* The same-row readings `UK` and `VK` together determine the next product by XOR. Keeping separate histograms loses that joint information. The checker compares the two parity classes of `U XOR V XOR K`. Their individual pair counts for `(U,K)` and `(V,K)` agree, while the counts for `(V1,K)` differ.
* In a separate run with two successive pulses and no service, the three signs are `K`, `K XOR U` and `K XOR U XOR V`. The first two do not recover the full input.

## One dispatch

[Dispatch.obl](Dispatch.obl) enumerates the eight point states with all eight choices of `(pulse,M,B)`. Both visitor bits are inert on a miss. The program reads `VK` on zero, clears that display, pulses the held sign if requested, rotates the memory and enacts the matched comparison.

```text
star  = K XOR (pulse AND U)
D     = M AND (star XOR B)
Knext = star XOR D
```

Given the next state, the pulse setting and the recorded move `D`, first undo the move, then the two memory turns in reverse order, then the pulse using the recovered `U`. Without `D`, rows 2 and 10 collide. Both start at memory 00 with no pulse, match visitor 0, show 0 and end at sign 0. Their starting signs differ. Rerunning the comparison on the result always chooses idle. Forgetting the pulse setting also loses information even with the move recorded.

[Receipts.obl](Receipts.obl) starts from all 16 proposed `(M,B,Knext,D)` tuples. A miss requires `D=0`. A match requires `Knext=B`. Exactly eight tuples satisfy those conditions and are reached by the forward program. Replaying from `Knext XOR D` reproduces both supplied fields exactly on those eight. On a match, either move bit is consistent with some predecessor. Validity alone cannot authenticate which move actually occurred.

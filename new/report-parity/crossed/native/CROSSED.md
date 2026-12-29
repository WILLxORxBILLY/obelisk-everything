# Two target comparisons on one plane

[Crossed.obl](Crossed.obl) uses the comparison matrix and profile operations of [example 01][one]. Write I for zero and J for X + Z. In the source, `turn(actor,target)` implements [F18][turn]. In the table, actors appear in chronological order. The [F19][cross] rewrite replaces X then Z by Z then J, where J is computed as `turn(Z,X)`. Both histories end at the same profile, even though their two target comparisons can differ.

| Start | Common end | X then Z | Z then J | XOR on left | XOR on right |
|---|---|---|---|---|---|
| I | I | 00 | 00 | 0 | 0 |
| X | J | 01 | 10 | 1 | 1 |
| Z | X | 11 | 01 | 0 | 1 |
| J | Z | 10 | 11 | 1 | 0 |

Each bit is the comparison of the current target with its next actor, before the turn. At Z, the left target runs through J to X. The right target stays at Z and then reaches X. The same end readings fail to recover the parity (`refute covers`). This is the rank-two version of the [port-holonomy witness][port] with X = 257, Z = 258 and J = 3. Forming J separately uses a positive comparison between actors. Counting it as a third event on the right would give parity zero at Z. The table counts only the two target steps, and makes no claim about total preparation cost.

[CrossedRows.lean](CrossedRows.lean) takes the exported terms and enumerates all 64 ordered triples of target x and actors y,a. It uses the original dictionary's `pairD` and `turnProfile`. The endpoints and the bit “was any comparison positive?” agree in all 64. Exactly 12 parities differ, precisely when B(y,x) and B(a,y) are both positive. One active pair is the smallest plane for this test, since an alternating form in dimension one is identically zero.

## A distinction first seen after a common continuation

On these same two histories starting at Z, display the parity of the target comparisons **AND** the current X answer. This is a supplied query of the [trace][trace], built with `other`, `change` and `compare`. It never affects a turn.

| Prefixes | Common end | Current X answer | Parities | Displayed bits |
|---|---|---|---|---|
| X,Z and Z,J | X | 0 | 0,1 | 0,0 |
| X,Z,Z and Z,J,Z | J | 1 | 1,0 | 1,0 |

The same Z causes a positive comparison in both histories. The XOR difference already existed. The common suffix exposes it to this display. One turn is shortest because the empty continuation ties. The `shownPlus` test refutes recovery even given **both** initial endpoint coordinates and the initial display. This is a [future query][future] for the indicated observation and suffix, with no assumption that a machine stores this parity or admits every schedule.

## Independent controls

* For X,J versus J,Z the target endpoints agree on all four starts, also after appending X. Summing the scheduled actors gives Z versus X, then J versus I. Applying [example 04][four]'s conjunction of the two boundary answers gives 0,0 then 1,0. This view retains the scheduled actors, including quiet steps.
* In composition order, the native `braid` acts on retained slots (Z,X) → (J,Z) → (X,J). The X reading of the head is 1,1 for the first two lists and 1,0 after one common braid. This is a continuation on slots.
* With the real [one-wire words][two] and chronological product, XZ = +J and ZJ = −X. XJ = +Z and JZ = +X both have sign bit zero. Appending X gives −J versus +I. Appending J instead gives −X versus +Z. This separate view multiplies the scheduled words. It assigns no sign to an F18 target.
* Native `compile` on ±I, ±X, ±Z, ±J with right suffixes X,Z,J finds four reversible classes. In X-before-Z order the product sign of a word (s,x,z) and suffix (t,u,v) is s XOR t XOR zu, so (s,z) suffices. Empty and X distinguish all four possibilities. The current sign alone fails `reuse`.

## Replay

Use the [existing runner](../../six/native/replay.py), Lean 4.36.0 on PATH, the directory containing `ForceDictionary.olean` and the archived Rust executable.

```sh
python3 -IB -u crossed.py /path/to/kernel-directory /path/to/obelisk-lang
```

[Recorded output](crossed.log) includes source and receipt digests. All 37 judgments passed, and each individual reversal failed at just that index. Raw `certify` exits 2 for the unavailable `StandardComplexity` module. Replay removes only the unused import, checks the [export](Crossed.cert.lean) and finite census, and compares the saved evidence byte for byte. The two Lean runs printed 85 and 3 axiom reports, all standard or empty.

[one]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/01_otherness_and_charges.obl
[two]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/02_three_slot_quaternion_sign.obl
[four]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl
[turn]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md
[cross]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md
[trace]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md
[future]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md
[port]: ../../../../3-studies/exchange-and-witnesses/port-holonomy-3e80/Proof.md#permission-boundary-theorem

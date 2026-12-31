# Blueprint 09 · Ten calls and undo in seven bytes

[Live register](visual/index.html) · [Proof](PROOF.md) · [Joint.obl](native/Joint.obl) · [Rust](src/joint.rs) · [Lean](lean/README.md) · [Replay](REPLAY.md)

**All seven bits are recovered.** One native circuit accepts an effective rank-six history, appends a proposed actor or undoes the last call, and writes a new 56-bit address. The same address also carries the length. The inverse needs no clock, effect key, prior actor or saved branch choice. The circuit checks the input, and the caller still supplies the command and any new actor.

![Exactly one stored field crosses the boundary](visual/pipeline.svg)

## 1. The change that makes 56 bits attainable

[Report 08](../blueprint-scan/REPORT-08.md) allocated 19 bits to the effect and 44 to the word within the effect. Reserving the largest fibre for every effect pays for many impossible combinations. Instead, give each effective prefix one address, including the empty word. Group descendants by whether the next actor stays in the existing span or increases its dimension.

The key observation is that **all prefixes of the same span rank have the same number of continuations at a given remaining horizon**. They can have different legal actors. The circuit reconstructs the basis to tell which ones they are.

At rank $r>0$ the current comparison on the span is nonzero because the last actor still hits after the turn. Exactly $2^{r-1}$ inside actors hit. All $64-2^r$ outside actors can hit some surviving current profile. At the root there are 63 outside actors and no inside actors. Thus the construction needs only the [11 by 7 count array](evidence/counts.csv), including the base cases. It generates no incoming intervals, word list or directory of effects.

![Preorder count and operation](visual/tree.svg)

| Quantity | Exact integer |
|---|---:|
| Effective words at length ten | 68,815,588,791,879,909 |
| Effective words of lengths zero through nine | 2,149,385,309,137,900 |
| All usable addresses | **70,964,974,101,017,809** |
| Capacity of 55 bits | 36,028,797,018,963,968 |
| Capacity of 56 bits | 72,057,594,037,927,936 |
| Rejected padding patterns | 1,092,619,936,910,127 |

The upper bound includes every length. The lower bound already follows at length ten. Two distinct words differ at some pop or when the shorter one runs out. Exact undo forces distinct states. This gives a **sharp 56-bit bound**, including duration, for this fixed-width history contract.

![Exact cumulative address growth](visual/growth.svg)

## 2. What the circuit actually did

In the [native replay](evidence/push.jsonl), nine parallel lanes received ten proposed actors each. Only the [seven-byte packets](evidence/cut.bin) reached the reverse process, 63 bytes in total. The reverse directory received the fixed program and the wiring script with no stimulus file. [All ten undo stages](evidence/pop.jsonl) returned the exact actors in reverse order and restored zero in every lane.

| Input fixture | Address after ten | Address after one undo | Actor recovered |
|---|---:|---:|---:|
| Last 08 ordinal | 41,677,842,049,396,990 | 41,677,842,049,396,949 | 63 |
| Middle 08 ordinal | 52,907,448,103,792,917 | 52,907,448,103,792,889 | 45 |
| First 08 ordinal | 1,731,318,963,281,835 | 1,731,318,963,281,809 | 8 |
| Plane turn | 52,269,714,046,293 | 52,269,714,046,292 | 1 |
| Silent span | 73,731,505,383,093 | 73,731,505,383,092 | 1 |
| Repeated actor | 10 | 9 | 1 |
| Highest address | 70,964,974,101,017,808 | 70,964,974,101,017,776 | 32 |
| Commuting A | 69,369,218,456,172 | 69,369,218,456,170 | 4 |
| Commuting B | 3,449,171,667,769,928 | 3,449,171,667,769,927 | 4 |

The first three words all map start 1 to 4 and fail everywhere else. Their addresses encode distinct orders. For the first lane the final edge contributes 41. Subtracting it returns the nine-call address. The circuit recovered that 41 by decoding the address, with no receipt of the amount added during push.

![One native undo, including residuals](visual/route.svg)

The last two lanes illustrate the need to recover **more than the most recent actor**. Already at two calls, $[1,4]$ and $[4,1]$ have equal effects, since the two independent actors pair to zero. Their addresses are 69,353,063,684,157 and 3,448,637,544,685,005. Appending the same eight letters preserves the collision. Undoing those eight ultimately exposes different actors. A proposed 5 after $[1,4]$ is refused because it is the sum of two rows that both hit. The sum pairs to zero on every surviving target.

## 3. Cost and verification

| Native operation | Stored bits | External phase | Products | XORs |
|---|---:|---:|---:|---:|
| 08 packed push | 63 | 4 | 44,629 | 143,902 |
| 08 packed pop | 63 | 4 | 43,516 | 142,761 |
| 09 push or pop | **56** | **0** | **13,501** | **32,022** |

The single 1,586,033-byte program has 63 variable input pins. These comprise 56 stored bits, six actor bits and one command bit. Pop ties the actor pins to zero. Its 808 output taps include extensive diagnostics. Only the 56 new address bits are retained for the next operation. Ten pushes and ten pops execute 270,020 products per lane versus 881,450 for the [08 packed path](../blueprint-scan/evidence/build.log). These are exact gate counts. Wall time also depends on the parser, storage and launch overhead.

![Port widths](visual/formats.svg)
![Native circuit costs](visual/gates.svg)

* **Rust** checks [all eleven counts](tests/exact.rs) against the full 07 sweep, 123,904 frame cases, 258,112 proposed pushes through depth three and all 250,173 accepted inverses. Of 8,388 additional cold pop probes, 8,239 re-encoded exactly and 7,868 further pushes at the horizon were refused. A scalar checker uses literal current targets and a separate coordinate search only in tests. [Test log](evidence/rust.log).
* **Lean** proves the preorder bijection, sharp capacity, reversible update laws, restoring division, chart bijection and the coordinate transport lemmas. [68 axiom reports](lean/Joint.axioms.txt) use only `propext` and `Quot.sound`. Separately, [GateReplay.lean](GateReplay.lean) reads the emitted circuit and compares all defined outputs in all 260 native cases. It detects a one-bit mutation. This last step is executable testing. The geometric invariant and family complexity are detailed in [09A](PROOF.md). No end-to-end kernel proof of the Rust emitter or historical evaluator is claimed.
* **Native execution** matches every stored receipt after regeneration. The historical dictionary matches byte for byte. Only `change`, `other` and literal wire declarations are used. No compiler, dictionary or foundational file was edited. [Verification log](evidence/verification.log).
* **Offline explorer** embeds the compiled gates and labels browser replays separately from historical evaluator receipts. Its [checks](evidence/visual.log) include all 4,033 prefixes through two calls, 260,127 literal starts and seven viewport widths. The six SVG plates are in [visual](visual/).

The saving concerns the live history port. It does not make the whole machine seven bytes. Temporary wires, a separately maintained physical target, external population weights, retained output actors, or a nondestructive copy of a record have their own costs. The result assumes the full nonzero alphabet, the stated hit semantics and a fixed maximum horizon. A different alphabet or a required legacy ordinal needs its own accounting.

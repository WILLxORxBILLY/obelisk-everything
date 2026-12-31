# Blueprint 10 · Restore both operands

[Live register](visual/index.html) · [Proof and construction](PROOF.md) · [Access and conversion](ACCESS.md) · [Lean](lean/README.md) · [Replay](REPLAY.md)

**A rank-six binary composition can remember both original operands in 69 bits through ten calls.** A later split needs only the parent packet under the declared interface. The child lengths, order, internal joins, actor choices and, when required, actual starts all come back. This is a 13-bit increase over [Report 09](../blueprint-joint/REPORT-09.md).

![The two operands and their parent](visual/pipeline.svg)

## 1. First break the chronological solution

Use actor $A=1$ with initial profile 2. The successful trajectory $2,3,2,3$ has the same length, actors, initial and final values and complete partial action for both parses. A chronological pop always gives the last $A$. The demanded binary inverse must give two different answers.

| Native pointed input to Split | Parent address | Left address | Right address |
|---|---:|---:|---:|
| $(AA)A$ | 288230376151711746 | 144115188075855874 | 72057594037927938 |
| $A(AA)$ | 216172782113783810 | 72057594037927938 | 144115188075855875 |

The last digit changes in the bottom right for a reason. That right operand starts at 3. Restoring just its sequence or assigning it the same starting profile as the parent fails the contract. Three leaves are minimal for shape ambiguity. In spelling mode the same two parses also differ, with the right pair in the second case restored to its own canonical representation.

![Three-call collision](visual/collision.svg)

**A second obstruction occurs before the first shape ambiguity.** For four distinct named ports the joins $E_{pq}E_{qr}$ and $E_{ps}E_{sr}$ both return $E_{pr}$. Even the future legality of the first constituent against $E_{qr}$ differs. The returned line cannot tell which junction was used. The missing distinction is exactly one bit in this example. The [native control](native/Junction.obl) explicitly supplies the junction alternatives and reverse lines. A separate [negative program](native/ProfileIsNotPort.obl) confirms the compiler refuses to use a generated profile as a boundary port. [Access proof](ACCESS.md)

![Four actual ports with a lost junction](visual/junction.svg)

## 2. The exact joint minimum

The two contracts are the unpointed spelling and pointed actual-path experiments in [Observer 24](peers/B24) and [Origin 21](peers/O21). Both keep the ordered tree. Every positive subtree is a contiguous segment of a successful path, so every binary bracketing is attainable. The 4,862 shapes at length ten are all necessary. Empty loads are counted separately and do not participate in joins.

| Rank six | Word and tree | Word, tree and actual start |
|---|---:|---:|
| Exactly ten calls | 334,581,392,706,120,117,558 | 344,869,896,865,336,786,944 |
| Zero through ten | **337,591,329,071,490,261,685** | **348,069,662,054,218,204,191** |
| Minimum bits through ten | **69** | **69** |

Even the final layers exceed $2^{68}$. Either complete population fits below $2^{69}$. Carrying the actual start changes the count and sometimes changes the width. Through seven calls the two contracts cost 48 and 49 bits. [All integer counts](evidence/counts.csv)

The joint register consists of a 13-bit rank for shape and size together, ten five-bit hit digits and six profile bits. The profile is an actual input in pointed mode. In spelling mode it is a deterministic solution of the hit equations computed inside the circuit. It cannot certify the actual initial condition. The same code may occur in both contracts. The shared circuits charge one public mode pin. A mixed store required to remember each record's type needs **70 bits**, including the type.

This is a register for ordered guarded expressions. Bare native line composition can reject regroupings that collapse the outer ends. [10B](ACCESS.md) counts that different population separately. No Catalan factor is silently assigned to unsupported parses.

![State counts and required bits](visual/growth.svg)

## 3. What the native programs do

[Load](native/Load.obl) installs a leaf or empty load. [Join](native/Join.obl) validates both codes and the horizon, recovers both words, checks feasibility or the actual junction, splices them and computes a new shape tag and payload. [Split](native/Split.obl) recovers the root decomposition by subtraction and binary division. The child payloads are rebuilt in their own coordinates. [Open](native/Open.obl) provides a diagnostic decoder. Its actual-start and endpoint outputs stay zero in spelling mode.

Only 45 size pairs enter the shape arithmetic. No list of individual trees, incoming histories or operand pairs is materialized by the compiler. The family construction takes $O(H^3+Hd^2+H^2d)$ gates for horizon $H$ and dimension $d$. The emitted instance attains the exact bit width with a sparse encoding. [Proof](PROOF.md)

| Program | Variable input pins | Output taps | `change` | `other` | Peak temporary bits | Source bytes |
|---|---:|---:|---:|---:|---:|---:|
| Load | 13 | 70 | 87 | 107 | 22 | 7,308 |
| Join | 139 | 70 | 5,399 | 6,953 | 231 | 409,240 |
| Split | 70 | 139 | 5,582 | 7,782 | 244 | 443,717 |
| Open | 70 | 77 | 1,743 | 2,089 | 150 | 124,586 |

[Cost data](evidence/costs.csv) · [Liveness meter](src/net.rs). Each tap count includes validity. Inputs include mode and exclude two fixed constants. Load charges six actor and six initial-profile positions. In word mode the start positions are tied low. Join has two 69-bit sockets. Split has one. The persistent charge after join is one packet. During restoration both outputs occupy two sockets. Holding a parent copy, retaining more siblings or storing a whole forest is extra.

The peak column counts distinct live gate values in the actual declaration order, allocating the destination before releasing operands at last use and retaining tap drivers to the end. This is a measured reusable-storage schedule, excluding pins, constants and separately latched outputs. It is neither a minimum workspace proof nor the process memory of the historical evaluator. That evaluator can retain all 12,352 named join gates or 13,364 split gates.

![Separate gate and scratch costs](visual/gates.svg)

## 4. The conversion boundary

**Origin's directed relation at three.** The exact successful column with labelled rows suffices on its own. Peeling reaches the base zero and recovers even the missing start label. A stronger result holds for a complete table with no designated column. On every proper join the least row sum names the final target. The parity columns are a permutation of the comparison bank. Matching the target gives the unique actual starting column. Empty and single-leaf tables still conflate starts. At one, the join decoration disappears and both parses agree. [Proof and limits](ACCESS.md) · [Rust conversion](tests/origin.rs)

**Observer's rank-four executor.** With routable live control profiles, initialized rails, fixed names and a schedule, the gate computation admits a clean reversible turn implementation. [Rust](tests/rails.rs) executed 1,333,184 turns per direction on each of the 16 actual roots. It restored the input slots and cleared all scratch. This conservative construction has 13,364 reusable scratch profiles, plus 208 data and mode slots and two constant rails. The direct rank-four representation therefore reserves 54,296 binary coordinates, plus the named actors and wiring. Peak recipient image size is three for the unary control and four for the double control. Those are distinct costs. The local words ran [natively](native/Rails.obl). The full turn expansion was simulated in Rust. Physical input acquisition or line-port creation is outside this conversion.

![Live-actor traces](visual/turns.svg)

## 5. Verification and exclusions

* **Native.** Six ten-call roots and the two three-call parses in each mode crossed into a fresh process. Each batch is eight 69-bit records in exactly 69 bytes. The process used fixed templates with their literal headers replaced. It received no fixture file, supplied cut or copy of the original operands. All 116 internal nodes restored both operands, including duplicate occurrences, and all 116 rejoins matched. Across 43 compiled invocations there were 733 successes and 152 refusals, including 132 leaf refusals. [Word roots](evidence/roots0.bin) · [Pointed roots](evidence/roots1.bin) · [Receipts](evidence/native.jsonl)
* **Rust.** Tested all 8,192 tags, all 6,917 proper shape pairs, both parses of all $63^3$ triple proposals, and all 4,064,256 pairs of pointed leaves. All 492,282 accepted spelling triples and 64,512 compatible pointed pairs restored both inputs. In 3,936 of the 6,917 longer shape tests on the selected history family, at least one child needed its own seed recomputed. [Logs](evidence/rust.log)
* **Lean.** The [92 theorem checks](lean/README.md) cover shape ranking and inversion, joint counts and width bounds, actor digits, the legal paired update, affine survivor sets and the two obstructions. Reported dependencies are confined to `propext` and `Quot.sound`. [Independent source replay](GateReplay.lean) evaluated the emitted gates over all 885 cases and caught a flipped output bit. The parser, Rust lowering and peer conversion implementations are not kernel-certified.
* **Browser.** The [offline atlas](visual/index.html) runs the gate networks, accepts typed operands, explores both directions and distinguishes saved receipts from custom calculations. [Browser checks](evidence/visual.log) exercised all pointed loads, root boundaries, slot traces, export and seven viewport widths.

[Full verification log](evidence/verification.log) · [Native controls](evidence/controls.log) · [Reproduce](REPLAY.md). All four new data programs use only the existing Boolean reading operations. No original compiler, dictionary or foundation changed. Execution, commands, routing and access remain explicit obligations.

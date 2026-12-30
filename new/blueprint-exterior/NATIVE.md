# 07C · The executable boundary

[Replay](REPLAY.md) · [32 dictionary entries from this exact binary](evidence/dictionary.json) · [Code emitter](src/gates.rs) · [Pin adapter](src/bin/wire.rs)

## 1. What crossed the boundary

The historical language evaluates named readings on a finite set of cases. The following is the live data flow. Vertical copies of the same pins in a test run are independent lanes.

![Read, act, carry and undo](visual/pipeline.svg)

For a supplied lower phase $t$, install either the $t\to t+1$ circuit or its inverse. The record comprises the bits of the **current** effect key and ordinal. A push has fresh actor bits. A pop has none. The compiler fixes the key order and all wiring in advance, including the decoder from the output key to the domain bitset and shift. A key is usable because the actual circuit consumes its bits. The ordinal inside a fibre is equally real. For a singleton socket even the key can have zero bits.

Inputs are case columns ordered low bit first by numeric suffix, with constant zero and one. No row address is routed. The output fields in a receipt are, in order, key `y`, ordinal `r`, returned actor `a`, domain mask `d`, displacement `s` and validity `v`. An absent field is shown as zero. **Only `v` is meaningful on refusal.** A caller may retain the old code on rejection, or make rejection terminal as declared. Undo here concerns successful calls.

* For push the emitter constructs one mask per edge for equality of the current key, validity of its ordinal, and equality to the actor pins. For pop the masks use the destination key and the two comparisons defining each half-open interval. XOR of the two nested less-than predicates is membership.
* At most one mask holds. XOR of masks with a given data bit set selects that bit. XOR of all masks signals success. The circuit adds the selected base on push, or its two's complement on pop, using a carry network. Truncation to the output width is exact since a valid result lies in the destination range. An inverse also returns the actor bits. This proves the generated logic by the interval theorem.
* `read` names shared wires, `other` computes XOR, `change` computes AND. Complement uses the supplied one. The decoder of the complete effect is another equality and selection network. Intermediate values are native readings. No external arithmetic or lookup on the ordinal takes place between the data pins and the result pins.

[replay.py](circuits/replay.py) installs all sixteen templates before testing. It supplies fresh calls, passes back the actual resulting pins, checks the body hash and compares the recovered word only **after** unwinding. [wire.rs](src/bin/wire.rs) rebinds the finite case list and literal input columns, invokes the pinned `obelisk-lang run`, and packs output bits. It has no transition routine. For a self-contained native computation of multiple consecutive calls and undo with no between-step adapter, see [Plane.obl](native/Plane.obl) and [RankFour.obl](native/RankFour.obl). Their independent audit readings never feed the deployed sections.

**Interface limit.** These are finite straight-line computations. Multiple file evaluations require a caller to transport the exposed pins. The 32-word interface provides no instruction here for an implicit persistent register between invocations, autonomous scheduling, arbitrary storage writes or recovery of erased distinctions. The host's role is explicit. An installation with only turn operations and a common start has a different preparation problem. There is no assertion of physical realization from a Boolean calculation.

## 2. Evidence and cost

| Module family | Scope actually generated | `change` | `other` |
|---|---|---:|---:|
| Rank four push | All legal blocks in each of eight stages | 113,907 | 540,757 |
| Rank four pop | Inverse stages, including actors | 128,520 | 602,542 |
| Rank six push | All blocks entering the specified terminal effect | 2,918 | 6,096 |
| Rank six pop | All blocks leaving that same socket on undo | 16,199 | 15,777 |

These count shared named gates in the actual programs, including validity checks and effect readout. The number of products is the dictionary charge in this fragment. They are construction costs, with no claim of minimal gate count, evaluator RAM or physical turn count. In addition to the live record, the circuit uses definition storage and transient wiring. Rebinding, parsing and evaluation have costs even for words priced at zero. The clock comes from module placement. A separate clock for 0–8 or 0–10 costs four bits if needed, and an unknown operation direction needs a command. The reversible spelling register uses **zero saved digits and zero old actor inputs** when the live record and stage reach undo. Reports on independent control calls in [07D](PORTS.md) charge their receipts separately.

**Rank four.** The register at eight is an 11-bit effect key and a 21-bit ordinal. The [stimulus words](circuits/starts.json) include three distinct paths reaching key 1077, the singleton $15\to3$, with ordinals 0, 1,075,199 and 1,048,576. The third needs bit 21. The fourth is a repeated actor. Actor zero, key 2047 and ordinal 1,075,200 on the large fibre are rejected. [All stage receipts](evidence/wire.jsonl) include inputs, outputs, gate counts and source hashes. [Push](circuits/Push.obl) and [Pop](circuits/Pop.obl) show the stage between two and three calls. The release archive includes the full regenerated set under `generated/`.

**Rank six.** The fixed terminal socket is $1\to4$, with domain mask 2 and shift 5. The geometric solver selects the first ordinal of each incoming block and skips that block by its calculated size. This gives 528 blocks and 528 different predecessor effects. Local predecessor keys cost 10 bits, their ordinals up to 39, and the actual input actor six. Here the key namespace is local to this installed socket. Interoperation with a full preceding stage needs a key translation from its actual effect. The terminal ordinal has 44 bits and no separate key in this module. [SixPop](circuits/SixPop.obl) and [SixPush](circuits/SixPush.obl) undo and restore 0, 8,431,430,270,976, $2^{43}$ and 16,862,860,541,951. The first padding value, all ones and a zero actor fail. [Receipts](evidence/six.jsonl) show the exact bits as integers. The complete ten-step geometric codec runs in Rust. Only this final rank-six boundary is lowered here.

## 3. Dictionary audit

The table groups every token by its role or exclusion. [The engine response](evidence/dictionary.json) gives the actual signatures. A dictionary description alone is insufficient evidence that a proposed program parses or executes.

| Words | Role or limit for this implementation |
|---|---|
| `model port line case word bit` | Declare scope, boundary, active object and finite inputs. Names supply no past values. |
| `read compare` | Expose actual readings and comparisons. A prescribed finite input column is an input contract. |
| `other change branch` | Boolean computation. AND and branching have unit charge. Named XOR is free in that accounting. The small networks also use branching. |
| `turn braid produce` | Profile operations. Literal ordered `produce` chains check hits and absorbing failure. These operations give no spelling inverse on the collapsed effect. |
| `witness compose` | Witnessing and joining specified boundaries. Composition carries unit charge. The shared occurrence has to be supplied. |
| `compile enact` | Predictive compilation on the supported total presentation and specified action. Neither establishes historical access or supplies a caller. The interval emitter is a separate source generator. |
| `covers force switch` | Tests of determination, constancy on a fibre and alternatives. Determination does not install a loader. |
| `perp cancel derive` | Invisibility, dependencies and derivability on an available bank. A missing oriented bit cannot be derived from identical inputs. |
| `reuse reversible` | Check declared future use and reversibility. A successful forward projection alone gives no inverse. |
| `build encode` | Search within specified resources. These names provide no transport to a different invocation. |
| `decide perp_inf` | Decision and unbounded indistinguishability obligations require their respective hypotheses. Finite tests here do not settle general eventual behavior. |
| `prove refute` | Positive and negative native judgments. Lean certification has its own checks below. |

## 4. Independent checks

* [Small native controls](native/README.md) give 53 judgments including eight refutations. Clearing the input register defeats 21 plane and four rank-four postconditions. [Join](circuits/Join.obl) adds 13 judgments, with four refutations. [Pair](circuits/Pair.obl) runs both plane encoders and inverses with 28 further judgments including three refutations. The incoming relation and its restrictions are tested explicitly.
* Rust simulates the generated gates on all input patterns through five plane steps and three rank-four steps, plus both ends of all 528 rank-six blocks in both directions. [Complete-word tests](tests) cover the plane through ten and rank four through four with literal actions. Large native runs sample values. The all-block logic is justified by the construction, without a claim of exhaustive enumeration of their integer contents.
* Strict Lean [proves the interval theorem and concrete controls](lean/README.md) independently, with 35 theorem receipts. The recovered compiler's raw `certify` output for the five controls fails to import `StandardComplexity`. [Small-program evidence](native) and [join evidence](circuits/cert) preserve the raw sources and diagnostics. Removing only that unused import produces 105 checked axiom reports across the five files. These are **adjusted** certificates. Large generated networks are evaluated natively and audited by independent checks. No Lean certification of their emitted code or of the geometry reduction is claimed.

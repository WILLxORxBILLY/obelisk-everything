# Blueprint 08 · Ten calls in reverse

[Offline gate explorer](visual/index.html) · [Proof](PROOF.md) · [Lean](lean/README.md) · [Replay](REPLAY.md) · [Report 07](../blueprint-exterior/REPORT-07.md)

**The same native circuit now handles all ten rank-six forward calls. A second circuit undoes all ten.** Both use the actual input bits. Neither stores incoming intervals. Three words in the largest fibre end at exactly the same effect, displacement and phase. From the live code alone the inverse recovers three different last actors and then all the earlier calls.

![Four-module pipeline](visual/pipeline.svg)

## 1. What crosses the cut

For the largest tested index the sealed port between forward execution and the separate undo process contains just

```json
{"j":16862860541951,"key":331155}
```

Here `key` is a **19-bit representation of the effect**. The native loader calculates the equations from those bits. The 44-bit `j` identifies the chronological word within that effect. Both numbers are actual signals. The caller supplies the operation and the deeper phase, 10 for this first undo. No actor, word, trajectory, basis choice, row number, orientation bit, previous index, block offset or count enters Pop.

The first undo gives actor **63**, effect key **326649** and ordinal **2,019,717,503**. The previous fibre has 2,019,717,504 spellings. Nine more pops return to the empty code. Reversing the emitted actor order recovers the following input.

```text
38  38  38  38  38  47  44  52  43  63
```

The gate network computes the ordered word's partial action, including failed starts, via its hit equations. These inputs describe an effective word from at least one start. The ordered actors are supplied by the caller. A live target, a separate starting-witness identity, an autonomous scheduler or an unknown direction history would require its own contract.

## 2. The six native histories

All entries are from the unmodified historical `obelisk-lang run` evaluator. Each row traversed ten forward and ten reverse stages. The three top rows all have complete partial effect $1\mapsto4$ and fail at every other start. Their difference survives solely in the ordinal at this cut.

| Chronological stimulus | Span rank / paired rank | Effect key | Ordinal at ten | Fibre size | First actor recovered on pop |
|---|---|---:|---:|---:|---:|
| Largest ordinal | 6 / 6 | 331155 | 16,862,860,541,951 | 16,862,860,541,952 | 63 |
| Midpoint | 6 / 6 | 331155 | 8,431,430,270,976 | 16,862,860,541,952 | 45 |
| First ordinal | 6 / 6 | 331155 | 0 | 16,862,860,541,952 | 8 |
| Plane turn | 2 / 2 | 60788 | 143 | 341 | 1 |
| Mutually silent actors | 3 / 0 | 32518 | 136,573 | 261,120 | 1 |
| Repeated actor | 1 / 0 | 21486 | 0 | 1 | 1 |

[Fresh actor inputs](native/stimuli.json) · [Forward receipts](evidence/push.jsonl) · [Reverse receipts](evidence/pop.jsonl) · [Sealed record](evidence/cut.json) · [Forward storage](evidence/push.port) · [Reverse storage](evidence/pop.port)

The first run passed six equations, a displacement and an ordinal through the boundary. The second run used native Store and Load on **every** step and handed a separate process just the six pairs of integers. The expanded and packed runs agree on every core source digest, native receipt digest, accepted output and rejected challenge. Each invocation includes three refusal lanes in addition to the six legal histories. Actor zero, out-of-contract phases, oversized ordinals and a contradictory row have direct controls. On refusal only the validity pin is defined by the contract.

## 3. The change in the compiler

The earlier direct compiler stored individual incoming edges and cumulative offsets. Its rank-six native example covered the 528 incoming blocks of one final effect. The replacement works on all occupied effects and phases in the specified geometry. It never asks for that list.

* Compute the actual reduced basis on the live wires. Each possible inverse is described by an actor and a functional defining the earlier span. Both are recovered bit by bit.
* Build a finite recognizer on interleaved geometry and label bits. Pass an integer suffix count backwards through it. A **decision** adds the two child counts. A **geometry bit** keeps a switch on the actual input. Sharing equal suffix functions avoids making a new model for every effect or phase.
* At each decision compute the count $L$ on the zero side. Push knows the decision and adds $L$ for a one. Pop compares its residual with $L$, recovers that bit and subtracts $L$ when it took the right side. After twelve decisions the residual is the previous ordinal. No earlier letter is consulted.

![The 24-position recognition scan](visual/structure.svg)

[08A](PROOF.md) proves correspondence to the Report 07 geometric order and gives a polynomial size argument. The essential extra observation is that restricting earlier **whole blocks of geometry** leaves only constantly many different suffix functions per fixed scan context and cut. This uses invariance of the summed decisions under changes of basis on those already restricted blocks. General decision diagrams do not have such a guarantee. Rank and horizon are fixed in the supplied generator. Its concrete numeric sizes are therefore finite evidence for the implementation, separate from the family proof.

![Twelve actual decisions on the last undo](visual/route.svg)

## 4. What “compact” costs

| Reusable module | `change` products | `other` XORs | Input bits | Source bytes |
|---|---:|---:|---:|---:|
| [Push](native/Push.obl) | 41,793 | 139,521 | 102 | 6,550,689 |
| [Pop](native/Pop.obl) | 40,680 | 138,380 | 96 | 6,482,724 |
| [Store](native/Store.obl) | 1,449 | 2,284 | 48 | 118,538 |
| [Load](native/Load.obl) | 1,387 | 2,097 | 19 | 110,822 |

These are four fixed programs, **85,309 distinct named products across the four files**. Inputs exclude zero and one. A packed push uses 44,629 products and a packed pop 43,516 including the two conversions. Ten calls each way therefore evaluate 881,450 products per lane with a fresh load and store every time. This counts executions rather than resident definitions. The dictionary prices `change` at one, `other` at zero. Actual XOR work, source parsing, script launches and memory have costs. Diagnostic outputs are taken from computed gates and never used as future inputs. The old terminal slice alone used fewer gates while implementing much less.

![Program costs and historical scope](visual/costs.svg)

At known phase ten, 44 bits are necessary even with the effect supplied. The 19-bit independent effect field is also sharp, since 283,752 effects occur. A fixed pair of separate fields therefore costs exactly **63 bits**. Within the circuit the raw geometry occupies 48 bits, so the expanded boundary has 92 bits. A fixed external phase field costs four bits, direction is an external command, and push takes six actual actor bits. The machine releases the latest actor on pop without a saved digit or input log. Copying the code for nondestructive decoding, retaining all recovered letters or implementing the caller's schedule also consumes space.

Report 07's fully joint counting bound at ten is **56 bits**. This release achieves the separate-field optimum. A compact native joint encoder at 56 remains open. No result here establishes a minimal Boolean gate count or a reversible implementation of every internal wire.

![Exact live bit costs](visual/register.svg)

## 5. What was verified

* **Rust.** The [geometry checks](src/space.rs) run over 2,825 subspaces and all 289,486 shape-valid records including the root, each with 64 actor patterns. Of 18,527,104 tests, 15,955,065 are successful geometry updates with inverses. These are tests at the geometry interface, before duration constraints. All 524,288 possible storage keys are checked. [Suffix tests](src/dag.rs) check 761,247 state and unread-data pairs at all ten phases.
* **Full gates.** [Coordinate tests](tests/exact.rs) cover all 5,513 valid $(r,m,l,d)$ coordinate tuples at each phase using one specified ambient embedding per tuple. There are 143,322 pop queries, 88,192 accepted full-gate round trips, 22,908 direct predecessor comparisons with 07B and 8,321 extra push refusals. [Receipt checks](tests/replay.rs) independently compare every actual forward and inverse against 07B and all 64 starting profiles. These tests do not enumerate trillions of individual histories.
* **Lean.** [62 axiom reports](lean/Scan.axioms.txt) cover weighted tabulation, the pointwise symbolic reduction, routing, inverse, padding, bit arithmetic, activation transport and concrete rank-six checks. Only `Init` is imported. Reported dependencies are confined to `propext` and `Quot.sound`. No historical certificate patch is involved. The proof uses the observed final left counts as numerical inputs to its arithmetic check. The full geometry classification and polynomial bound are written proofs. There is no whole-emitter or parser certification in Lean.
* **Native execution.** The historical evaluator computes every operation. [transport.py](native/transport.py) and [port.py](native/port.py) bind literal columns, launch the evaluator and wire its outputs. They contain no effect reduction, ordinal arithmetic, search or inferred trace. The installed programs are acyclic Boolean circuits. File-to-file transport, retention and the phase still need a caller. Refusal output and tests do not choose the next operation. No primitive, compiler file or foundational definition was changed.
* **Offline explorer.** The [atlas](visual/index.html) embeds the four compiled gate networks. An independent browser evaluator runs the gates on new inputs. It matches the 120 saved native operations and permits edited indices, rejection tests, stepwise reversal, storage round trips and inspection of the twelve branch counts. Browser calculations are labeled separately from the recorded native executions.

[Build sizes](evidence/build.log) · [Rust checks](evidence/rust.log) · [Browser checks](evidence/visual.log) · [Verification](evidence/verification.log) · [Rebuild instructions](REPLAY.md)

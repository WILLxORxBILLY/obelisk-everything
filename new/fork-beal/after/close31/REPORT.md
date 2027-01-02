# Report 31 · Two fives cost exactly 4,454 products

[Replay](README.md) · [Atlas](atlas/index.html) · [All 125 routes](routes.csv) · [Handoff](HANDOFF.md) · [Base bad108a0c](https://github.com/WILLxORxBILLY/obelisk-everything/tree/bad108a0cc6a2c80f58c7a04f49b96d47bc5e89a/new/fork-beal/after/rigid30)

**Theorem.** In the four-turn complete squarefree joint bank of [Report 25 §1](../price25/EXACT.md), on the [calibrated two-call route](../fives26/native/five.py) with two independent types 11 and 14, five sites of each including the terminal, the minimum is **4,454 binary products**. Unit, XOR, fan-out and affine readout are free. Each `change` is one product. Any earlier paid output may be used in either or both operands. All sites vary independently, and factors of a joint question use the same future choice. The lower bound allows arbitrary shared straight-line computation in this tariff.

The key distinction is visible on a real six-product prefix. Ten of its twelve readings determine the five-site answer. A circuit using all twelve, including two independent masks at one gate, really does compute it. But the **same installed prefix** cannot support the required opposite answer with one further product. In the hardest case, counting only odd presentations would throw away precisely the records needed for the proof.

## 1. Acquire, collide, repair, continue

Use [December 21 §§2.1–2.4 and 4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e5cac119df8b72cd8a64168e90d304a7f189ae82/algorithm-20261223/ALGORITHM.md) and [the historical source ledger](../../PROVENANCE.md). The inherited [Swift and native acquisition](../bank24/core/README.md) starts with 44 successful histories. The empty record collides at 0,3. Of seven installed comparisons the unique least repair takes 1,3,5,6, with 16 cells. The continuation closure uses four actors and 60 questions, giving the 13 local contrasts. [Cell](../bank24/core/Cell.obl) and [Build](../bank24/core/Build.obl) exercise force, derivation, reuse and compilation. The [exact six-cell retraction](../price25/EXACT.md) preserves the excess bill. On 0,5,13,12,14,10 the free readings are all even patterns and the cell sign is one only at 13. Every odd representative changes it by a free correction.

For each of the 110 open descriptions [core.py](core.py) now constructs **all 7,776** actual five-site tuples, checking the affine lift to these cells. The signed question is the XOR of singleton pair products and F(Z)=[Z in Γ except 0] on each coupled word. Γ has labels 0,1,2,4,8,15. F(x+y)=[x=0]+[y=0] on paired labels. We remove the low bit of the ten-bit base while keeping both residual bits. Across profiles, 69,296 coarse keys give both answers. Offer the retained low residual bit again or the removed bit. [Original Core](core.log) finds the latter as the unique minimum and executes each repaired graph twice, covering 279,851 distinct profile words. We deduplicate identical twelve-bit words within a profile only after verifying their common answer. Each of the 607 requests respects the 512-record limit and keeps whole coarse fibres. This tests extensional recovery. The minimum product proof below must also realize all answers together.

[Installed.obl](Installed.obl) computes the actual profile 3 answer on all 7,776 presentations using six paid changes and twelve independent raw directions. Records 9 and 13 collide after deletion. Native Force gives both answers on that key, the demanded unique answer after repair and infeasibility on the empty control. The ten base readings suffice by `derive`. The circuit disagrees with the quadratic continuation at 1,408 missing words, all outside the 1,984 attained words. [Multiplicity.obl](Multiplicity.obl) shows the local support error from replacing existence by odd count. [Native log](native.log)

## 2. Why this finite list suffices

The full bank dimension is 67²=4,489. Subtract forty taps and the unit to get the paid rank floor 4,448. By [the sharing lower bound](../price25/REPORT.md) at least five excess products are needed. Assume 4,453 suffice. On six cells per site put the 21²-dimensional pure bank first at cost 400. The 22²-dimensional extended bank requires 43 more directions. Five extra directions and the 4,005-product lift give the hypothesized total.

[Report 27](../dual27/FULL.md) forces a common five-product prefix and [excludes](../dual27/TAIL.md) a first answer at five. Fix an active line where the corrected sixth product gives one class sign. Through **any chosen anchor** of that line we may use a seventh product giving the separate opposite sign after corrections. It need not be the same seventh at other anchors. All six earlier gates are live. [Report 30](../rigid30/Eleven.md) forces twelve independent raw operand parts and [an independent mask pair](../rigid30/sub/README.md) by gate six. [Coarsening](../rigid30/Pressure.md) puts ten optimal linear readings inside those twelve. These are necessary properties of a saving bank, without a free operation to replace a decoder.

The [125 descriptions](../rigid30/Profiles.md) cover the chosen optimal coarsening and remaining two-bit contribution h. There are 35, 58 and 32 with zero, one and two coupled blocks respectively. The previous proof excludes 10, 3 and 2. The following accounting assigns each remaining profile its **first** applicable proof in this ledger. The proofs can overlap.

| Assigned obstruction | 0 pairs | 1 pair | 2 pairs | Total |
|---|---:|---:|---:|---:|
| [First user of one residual direction](First.md) | 17 | 31 | 15 | 63 |
| [Too few full planes](single/README.md#1-few-nontrivial-sites) | 4 | 0 | 0 | 4 |
| [Local collisions and rigidity](single/README.md) | 3 | 0 | 0 | 3 |
| [Deletion to one coupled pair](Family.md) | 0 | 22 | 0 | 22 |
| [Deletion to two coupled pairs](two/README.md) | 0 | 0 | 15 | 15 |
| [Last crossing](Crossing.md) | 1 | 2 | 0 | 3 |
| **Total excluded here** | **25** | **55** | **30** | **110** |

## 3. What closes the gap

At first use of a residual bit, a gate can change an operand without affecting later gates if the transmitted product change cancels the raw displacement. Two opposite settings give rectangle tests on actual records. The harder local cases require common corrections across many such rectangles. For coupled blocks [singleton deletion](Delete.md) tracks the only two possible kernel losses of a specialized program, even when the next optimal reading may change. The [all-size theorem](Family.md) excludes two or more coupled blocks with at most two additional readings, and one coupled block with singleton variation at full rank. The finite four-gate endpoint tests 1,097,568 extensions after pruning, with zero successes. A positive and a one-word reversal distinguish actual acceptance from a solver that always rejects.

For 3 and its alternate presentation 35, the last product must see an additional full singleton. At that singleton's triple three vertical values occur and one is missing. Its product has no freedom in the three lower coefficients. With two independent earlier masks this forces four optimal pivots on the restricted circuit. The polar of a pivot subsum defines a projection. A pure cross term would exchange two blocks and cannot be a nonzero projection. Restoring the singleton now leaves a dead gate. With fewer masks either a one-test slice fails or three opposite sites would have to attain the full six-cube while avoiding three of its points. [Full proof, including 36](Crossing.md)

![The 31 attained words and the three missed by parity](atlas/support.png)

## 4. Recompose, price and scope

No candidate for the active line remains. Hence no saving program generates the simultaneous bank. The [existing native diagonal program](../fives26/native/README.md) spends 90 local, 4,225 cross-class, eight diagonal and 131 finishing products. Its [squarefree symbolic check](../fives26/native/symbolic.log) covers every assignment of the forty inputs and all 4,488 nonconstant basis outputs. This matches the lower bound. A uniform constructor for this finite instance is [the original transducer](../fives26/native/five.py), with no hidden test on the data.

This is a written proof with finite exhaustive subproofs and Lean checks of stated pieces. The [replay ledger](README.md) identifies each layer. The search costs include explicit exponential tables. The number 4,454 does not pay for prior acquisition, compilation, XOR, storage, fan-out or wall time. No claim of physical execution, optimality for arbitrary multiplicities, or implication for P versus NP follows. The historical definitions are unchanged.

# Four reads to prepare, eight to forget

[Native search](native.py) · [Plan](data/plan.json) · [E](data/CycleE.obl) · [U](data/CycleU.obl) · [Signed checks](controls.py) · [Mixing through contact](MIXING.md)

## 1. What is forced

Take the original eight positive roots in the two supplied E and U tables. Use one fixed question of grade 6, realized as a binary Lüders measurement of the real symmetric involution J₆. Between successive reads issue exactly these positive quarter turns **in physical time order**,

    64, 128, 16, 32, 8, 4, 1.

Call their net unitary W. There are no random choices of command. Stop at the stated read count. The same command list and feedback grades below work for both charts, in their respective signed representations.

* Four consecutive readings project onto a complete rank-one basis, expressed in the frame before the first read. Each outcome record specifies a known final pure ray. One feedback word prepares a fixed pure ray, independently of any initial entanglement.
* From the fifth read on, each new sign is fair conditional on all earlier signs and any initially correlated reference outside the instrument. Every sliding four consecutive signs specify the live pure ray. This gives a source of signs under the instrument law, without supplying an external random sequence.
* Eight nonselective reads implement exactly X ↦ tr(X) I/16 even against a reference. Four prepare an outcome-dependent ray and four more replace that label. Eight are necessary for an exact tracial replacement in the binary single-Kraus-per-branch menu. Seven intervening positive turns per repeated period are necessary even allowing arbitrarily many periods of a shorter fixed word.

This distinguishes three resources. A pure replacement requires feedback or another entropy sink. A tracial replacement may discard outcomes. Random signs are fresh relative to the initial reference, but the last four are also encoded on the live carrier.

## 2. What is supplied and what was derived

Apply [§4.1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/algorithm-20261223/ALGORITHM.md#L1143-L1190) in the [December language and register](../native/README.md). The primitive distinction is otherness between profiles. Products of hits use charge and the original positive productions. The register does not stipulate physical contact. In the finite case bank x is one of 256 offsets in listed order. The target is [x=0]. A read of probe q gives B(q,x). A permitted continuation issues the actual F18 turn tₐ(q)=q+B(a,q)a and repeats the question. At the physical layer x indexes a possible operator component. A measured anticommute sign removes that component in the nonselective channel. The observed detector bit is a quantum measurement outcome, **not** a direct oracle for B(q,x).

[Source E](../continuity/data/SourceE.obl) and [U](../continuity/data/SourceU.obl) regenerate the charged stock and all 4,096 issued turn entries across the two tables. [Compare E](data/CompareE.obl) and [U](data/CompareU.obl) regenerate every comparison from otherness. The search consumes the returned Rust values. The original [peer reset](data/OriginalReset.obl), [occurrence](../continuity/data/occurrence.obl), Join, Return and both signed word banks are reissued. The [log](logs/native.log) includes their controls. The host searches all shortest candidate lists and issues new programs. The compiler first decides proposed covers, then the replay checks its answers and their opposites twice.

In the input frame qⱼ labels W^(−j) J₆ W^j up to a sign. Hence F18 on the question uses the **reverse** command order 1,4,8,32,16,128,64. The native trajectories are

| chart | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| E | 6 | 246 | 159 | 234 | 183 | 30 | 143 | 215 |
| U | 6 | 246 | 159 | 234 | 78 | 23 | 143 | 46 |
| E deletion witness | 183 | 30 | 143 | 96 | 236 | 246 | 159 | 234 |
| U deletion witness | 78 | 23 | 143 | 96 | 236 | 246 | 159 | 234 |

The zero fibre of the first question leaves the target free. Every proper prefix fails. Removing column j leaves 0 and the listed witness indistinguishable. The full bank covers and survives reuse. On the single read, native reuse fails and compilation with all original continuations gives 256 classes. For the fixed period, eight questions also separate every offset by nonsingularity. With r independent questions the surviving space has exactly 2^(8−r) grades. Its nonidentity count is 2^(8−r)−1, the critical binary count here by rank and subtraction of the identity. No identification with entropy or a quantum dimension is required.

**The physical input.** Use the [signed lift](../reference/READER.md) of the profiles, Jₐ²=−I on positive actors, Rₐ=(I+Jₐ)/√2, with the full orthogonal word basis and conjugation signs (−1)^B. J₆²=I. The detector has Kraus operators (I±J₆)/2 on the actual exposed carrier, identity on everything else. It is repeatable, calibrated, has no extra action, and its records can leave the participating apparatus. These assumptions do not follow from charge. In particular a destructive device displaying the same isolated bit can rewrite the next state. We use the Born rule only at this conditional layer. Every read and every turn must actually occur on the designated carrier. A stopped continuation is admitted unless a physical liveness condition excludes it.

**Proof.** Pull the successive physical projectors through the known W powers. Nonselective reading in that frame maps a grade to itself if silent and to zero on a hit, by averaging identity and conjugation. The component survives iff all the reported comparison bits are zero. This argument is linear in the operators, including arbitrary external coefficients. After eight only identity survives, and the final W power leaves it fixed. A deleted-question witness survives when the corresponding measurement is omitted but the timing of the turns is retained. Rephase its nonidentity word as a Hermitian involution H. The states (I±H)/16 have orthogonal outputs in the shortened test.

The first four probes are commuting independent involutions in each chart. The joint projector has trace one by expanding and using the trace-zero property on every nonempty subset. All subsequent four-windows are conjugates. Each new probe commutes with the preceding three and anticommutes with the fourth predecessor. Otherwise it would lie in the maximal four-dimensional isotropic span, contradicting independence of the first five. In the preceding joint eigenstate that new expectation is zero by conjugation with the oldest probe. A rank-one outcome factors the carrier from any reference. Each next result is therefore fair even conditional on the old signs and that reference, and the last four signs label the new ray. This induction applies for any finite run. It does not give randomness relative to a system holding the new readings or the resulting ray.

## 3. Minimum repair, records and cost

The nonselective tracial replacement has Choi rank 256. Each of m binary measurements with one Kraus operator per result and otherwise unitary commands gives at most 2^m paths, even with feedback. Thus m≥8. A pure replacement has rank 16, requiring m≥4. Since every repeated question belongs to the span of 6 and the letters of the period, no period with fewer than seven letters can reach full rank. At length seven in the root menu, omit exactly one of 2 or 4 and permute the rest. Of 10,080 candidates, 3,744 work in E, 4,448 in U, 2,592 in both and 368 also have the sharp four-read prefix. This is optimal for the **fixed repeated word and fixed probe**. It gives no minimum total pulse count for general control architectures.

For pure preparation, in the live output frame the first four signed operators have grades (135,147,255,6) or (142,147,255,6). Choose the target to be the all-plus output ray in that chart. For observed signs labelled by four bits with the first least significant and negative encoded by one, the first simultaneous correcting grades found in the bank are

    0, 9, 10, 3, 19, 26, 25, 16, 43, 34, 33, 40, 56, 49, 50, 59.

The native [correction check](data/Restore.obl) uses the two tables of actual terminal comparisons and the paid stock. Each correction is the product of two produced grades listed in [plan](data/plan.json), implemented by squaring two positive quarters. Correcting all orthogonal rays into the same ray with reversible branches needs sixteen different actions since one unitary cannot merge orthogonal vectors. All four result bits are necessary. Four reads, 21 positive root turns and four further positive pulses suffice once the charged stock is installed. The tracial protocol costs eight reads and 49 positive root turns. Testing one fixed sharp input ray uses the four-read prefix with the pass event all plus. The tested input ray and the prepared output ray are related by W³. They need not be equal. The instrument is dissipative on the retained system. A global inverse must retain the old information in additional systems.

**Exact price of exposing the suffix.** With the old records isolated, the last four classical bits y at read eight are uniform, independent of the old reference, and encoded on orthogonal terminal rays P_y. Give an additional label state σ_y to the future. Relative to an independent tracial carrier with the same average label σ̄, trace distance is exactly Σ_y D(σ_y,σ̄)/16 by block diagonality. With r independent linear bits of y exposed this equals 1−2^(−r). A fresh-bit stream fed back without isolation can therefore invalidate reset. For a coherent retained measurement environment one cannot assume a classical label channel. Global unitarity can preserve the entire initial input in inaccessible outputs. This proves reset only across the declared causal boundary.

## 4. Next reduction

An exposed carrier can be tracial and still have a perfectly persistent hidden companion. [The one-score theorem](MIXING.md) gives a quantitative sufficient condition to erase that influence by actual forward calls. Both results charge the measurement apparatus and isolation. Neither requires an exogenous private random command stream.

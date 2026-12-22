# C76 • Compiling the boundary observation

[Interactive controller](index.html) · [C76.obl](C76.obl) · [Compiler certificate](cert/C76.lean) · [Flattened circuit](code/Composed.bristol) · [Reversible implementation](code/Composed.qasm) · [Kernel composition](Composed.lean) · [Repair theorem](Probe.lean) · [Receipts](verify.log)

The physical experiment and the controller have different inputs. The apparatus uses a common weighted second strip and coherent miss branches. The controller takes settings and reported events. Its job is to decide which observed hits can safely certify a world. Its diagnostic version predicts which reports have positive support. This study compiles the latter logic and links it to the signed detector. It grants neither the weighted strip nor permission to operate.

**Main result.** Six effective switches give four current support states and 64 distinct futures under independent enabling. The exact shared cost of computing the current support flags is five binary changes. To recover all futures with separately resettable diagnostic probes, the exact worst-case cost equals the number of independently grantable groups. Adaptivity cannot improve it. With two groups the same two probes can correspond to six, eight or nine future states.

![Four controller states](controller.png)

## Physical input and arithmetic correction

Use the [fixed three-return C76 model](../incidence/README.md). U is untwisted and V is C76. The fixed A prefix starts at L13, with cuts (0,4,2) and (2,4,0). The third cut is (a,4,2) at a hidden start a in {0,2,4,6}. The verifier addresses a triple of Q₈ draws by 64g+8h+k in order 1,i,j,k,−1,−i,−j,−k. Sum amplitudes within each address and probabilities across addresses. All settings and addresses have full support where used. The detector never selects an address.

At a fixed history write P=M6, E=8M9−P and W=8M13−M9. These are raw amplitude numerators. On the supplied [241 terms](../incidence/opt5.json), P is supported only in V, W only in U. The E hit is shared at the identity triple. Test L6, discard the L9 hit and test L13 on the retained miss. An exact miss is I−Pj with Pj the normalized cap projector. The allowed imperfect strengths are r/2 and b/2 at L6 and L9 respectively, with each numerator in {1,2} and all combinations possible when both are uncertain. Exact means numerator 2 only. The overlaps are 1/8, 1/8 and 1/64.

The final amplitude, multiplied by 256 in common raw units, satisfies

    4(8W+E+P) − 2rP − b(2(E+P)−rP) = 32W + (2−b)(2E+(2−r)P).

The prior [support checker](../incidence/logical.py) used 16W on the right. [arithmetic.py](arithmetic.py) reconstructs the left side and compares both forms. Among 16,384 strength/address combinations, 256 values change and zero support bits change. The earlier ideal W/8 and V leakage formulas in the mathematical report agree with the corrected expression. No predecessor was modified.

[Ground.correction, final_support and composition](compose.part) link the kernel-checked signed witness to the enabled final test. U always has a live final history when the route is available, since the ideal setting is allowed. V has one iff L9 is uncertain. The proof needs only the actual shared identity witness from E, since P and W vanish there. The theorem uses uncertainty over allowed strengths. It does not assume the device reads a hidden setting.

The [all-depth pruning proof](../incidence/Prune.lean) is included in [Composed.lean](Composed.lean). At an uncertain miss, two different strengths force a common dark outcome iff the bypass is dark and either the coupling is zero or the affected cap is dark. A backward sweep through m uncertain misses needs at most m+1 calibrated test bras for support. [Pullback.obl](Pullback.obl) uses the dual live rule x OR (coupled AND y). [Pruned](code/Pruned.bristol) composes two such operations. All 16,384 history/calibration combinations reproduce the direct strength sweep. These are verifier calculations. A raw cap bit at a hidden history is not an on-device input.

## The source and the compiler

The [author register](/Users/will/ArkenOS/qntm-oblsk/obelisk/STATUS.md) classifies D1–D7 and F1–F22 as supplied. The [candidate compiler](../../../fundamental-9d56c052/rust/src/main.rs) implements a finite executable language. Its [32-word dictionary and 20 complexity entries](dictionary.json) are pinned. See [definitions and scope](../concordance/Ontology.md). This is a checked side study, with no claim of product admission.

| Layer | Actual input and operation | Check |
|---|---|---|
| D1–D7, F1–F8 | Three positive comparison pairs. Generate 64 profiles by other. Read the six coordinates by compare. | [C76](C76.obl) |
| F9–F14 | change is AND, other is XOR. The unit used to check zero discrepancy is explicit. | [Joint](Joint.obl), [Pair](Pair.obl), [Merge](Merge.obl) |
| F15–F17 | force checks attained fibres. A shared hit is free, an absent symbol infeasible. covers in both directions compares partitions. XOR forced to zero checks pointwise identity. | [Detector](Detector.obl), [Reports](Reports.obl) |
| F18–F22 | Declared repair operations change the available queries. Compile the exact future and test reuse. | [Grants](Grants.obl), [Reset](Reset.obl), [Probe](Probe.lean) |
| Typed wiring | compose eliminates a shared endpoint. Both parenthesizations give Input→Last, and a return to Input is refused. | [Wiring](Wiring.obl) |

The supplied four chart points in Wiring are an interface type test. The points do not encode quantum amplitudes. The word compose has a typed meaning for lines. The actual Boolean blocks are linked through explicit wires in [stitch.py](stitch.py). The compiler's compile operator requires endogenous transforms. [Reset](Reset.obl) implements a grouped activation on the comparison plane spanned by A,C. There, produce(A) sends each of the four deficit codes to zero. The compiled quotient has four states and a backward collision. Routing it to a selected factor is supplied. [reset.py](reset.py) verifies 129,408 transitions against the product of local machines, including restrictions to the smaller attained alphabets. No arbitrary transition array is passed off as a turn.

### Controller contract

Read switches in the following order, least significant first. O exposes reports. C6 and P6 connect and permit continuation after L6. C9 and P9 do the same after L9. K9 means the L9 miss is known exact. K6 appears only in the seven-input diagnostic check and drops out of support. These switches describe counterfactual completions of the static experiment. They are independently variable here.

    front = O C6 P6
    route = front C9 P9
    safe  = route K9
    leak  = route XOR safe

The output order of [Composed](code/Composed.json) is O,route,safe,leak. A visible first hit forces C76. A last hit with safe=1 forces U. A last hit with leak=1 remains ambiguous. Loss is always possible in both worlds. [Readout](code/Readout.json) additionally takes the actual first and last hit flags. Its outputs are the C76 verdict, visible raw last hit and U verdict. Physically both hits cannot occur on one run. The robust safe bit requires knowledge of the calibration guarantee. Without it, a bare last hit merges both worlds.

The compiler produced three separate build blocks for C76. The [native Bristol export](code/C76.bristol) has block separators. Its [native QASM](code/C76.qasm) has separate input registers. Use [Composed.bristol](code/Composed.bristol) or [Composed.qasm](code/Composed.qasm) for the single linked implementation. The QASM uses the first six qubits as inputs, supplied in computational basis order, and all work/output qubits initially zero. It copies out four outputs and reverses the gate sequence to clear work. The file measures the output register. Without input preparation its default run is the all-zero case.

| Linked implementation | Inputs | Outputs | AND | XOR | INV | Clean CCX | Rows checked |
|---|---:|---:|---:|---:|---:|---:|---:|
| Support controller | 6 | 4 | 5 | 27 | 10 | 10 | 64 |
| Event readout | 9 | 3 | 8 | 37 | 18 | 16 | 512 |
| Pruned support test | 5 | 1 | 4 | 10 | 8 | 32 |

[Replay](stitch.log) evaluates Bristol and the emitted X/CX/CCX basis action with cleanup checks, plus dual-rail assertion logic for the native blocks. This does not test physical timing, asynchronous hazards, general quantum inputs or hardware noise. Counts refer to these implementations. Only the five-AND minimum for the support output is claimed globally in the Boolean model.

**Why five is exact.** The safe coordinate is a degree-six monomial on a full Boolean cube. A shared XOR/AND circuit with k paid binary ANDs has multilinear degree at most k+1. Replace the first AND with a fresh input, apply induction to the remaining k−1 gates, and substitute the product of the two affine inputs back. Multilinearity lets each monomial contain the temporary variable at most once, so the substitution adds at most one degree. The base case is affine. Thus k≥5. The emitted circuit attains five. This is a written degree argument and an independently checked upper bound. It counts Boolean multiplications, not physical misses or time.

## Which futures the machine must remember

Let a group be a set of switches that can be enabled together. Initial assignments range independently over the full cube. A sequence of grants acts by union, without disabling switches. For any set of requirements T and repair group B, record whether every switch in T∩B is already on. This is exactly the answer obtained by granting everything except B. Conjoin the records of all ungranted groups to recover the response to any grant. Conversely every sufficient record must recover each such answer. [Repair.canonical and minimum](Probe.lean) give this universal property via Obelisk.recovery_iff_constant_on_fibres. [Repair.product](Probe.lean) proves attainability by stitching local assignments on disjoint groups.

Use three nested requirement layers for raw support, consisting of O alone, then all five reporting and routing switches, then all six switches. Conclusive support keeps only the first and last layers. Readiness keeps the last layer. For each group B let d(B) count distinct nonempty intersections of these requirements with B. The sequence of local answers is a prefix of ones. Every cutoff is realized by making the first newly needed switch fail. Thus

    exact future classes = product over B of (1+d(B))
    fixed-width memory   = ceiling(log₂(exact future classes)).

With separate repairs all three observers have 64 futures. A four-level present support reading leaves a largest fibre of 32, so five supplementary bits are necessary in the worst case. Readiness alone leaves 63, requiring six. The compact six-switch record recovers every support future. It loses K6, which can still affect rates. [Native core and recovery receipts](native.json) preserve these collisions separately from event-to-world recovery.

![Distribution over all repair partitions](groups.png)

### Exact adaptive cost

A diagnostic probe chooses a union of grants on a fresh copy of the same starting assignment, then obtains the exact nested support answers. For b active groups, b probes suffice by leaving out each group once. On the all-disabled input compare the b neighbors that separately enable a single group. For any fixed grant, at most one neighbor changes the answer. Indeed if two different neighbors changed it at possibly different requirements, take the smaller requirement. Both neighbors pass it. Every unmet switch there would need to belong to both disjoint groups, a contradiction. Each neighbor must diverge somewhere along the all-disabled transcript. Those divergence positions are distinct. Therefore even adaptive procedures need b probes in the worst case.

[Adaptive.lower](Probe.lean) formalizes the injection from active groups to positions in any depth-n adaptive tree. [Adaptive.actualNested](Probe.lean) specializes nestedness. [Raw](Raw.obl), [Conclusive](Conclusive.obl) and [Ready](Ready.obl) check both directions of recovery across every partition. The [interactive replay](index.html) covers all 203 partitions for each observer. An exact support query is stronger than a single sampled hit. A destructive grant on the only physical device would also change the problem.

## Audit and reproduction

The [41-stage chain](../concordance/Chain.md) covers the earlier proper-subgroup, coherence, reference, cut and three-return investigations. [ground.json](ground.json) pins all 206 bank records and 15 concordance programs, six earlier execution models and eight incidence models. Another 35 programs come from [forced execution](../../../forced-29078/Read.md), [observation](../../../audit-observation-29159/README.md) and [native formation](../../../native-formation-3e80/Proof.md). The replay checked 14,864 finite judgments in 270 sources. The individual studies use different case spaces. This replay establishes reproducibility of their finite claims. It does not turn every historical permission, rank computation or arbitrary-depth implication into a consequence of the 32 words.

The new study checks 1,289 judgments in 13 sources. The three exhaustive grouping suites run in the evaluator. The general Lean proof covers the shared inference behind them. Ten other programs have corresponding Lean checks with 85 axiom reports. The default certificate run for Detector and Reports exceeded recursion depth. [kernel.sh](kernel.sh) raises the local limits and uses kernel decision on the same exported propositions. The final [Detector](cert/Detector.kernel.log) and [Reports](cert/Reports.kernel.log) logs pass. [Composed.log](Composed.log) and [Probe.log](Probe.log) cover the signed witness, bridge and adaptive theorems. Counts across files include imported or repeated declarations. All accepted reports use standard axioms only.

Use `source ../incidence/env.sh && python3 -B verify.py` for the short verification in this directory. Run `KERNEL=0 bash replay.sh` to regenerate the finite experiments using saved proof receipts. Run `bash replay.sh` for all single-file Lean checks too. The two larger compiler exports are retained inputs to the kernel check. [Input hashes](INPUTS.sha256) · [Study hashes](SHA256SUMS) · [Lean version](version.log) · [Native judgments](verify.log). No Lake build or frozen-tree change was needed.

## What the record forced

The signed three-return witness induces the exact six-switch support controller. Its reachable future under the declared grants is the product of the local threshold records. A group can be diagnosed with one exact support probe, and every group must be probed in the worst case.

## What it did NOT force

At O=1, C6=P6=C9=P9=1, changing K9 from 0 to 1 leaves first-hit access unchanged and changes the last hit from free to forced. With O=0, even that difference disappears from current reports and reappears after enabling O. The experiment does not supply its own controlled weighted strip, coherent retained branches, access to calibration guarantees, reset copies or permission. The native two-miss problem is still open.

## Exact minimum repair

For independent grants, preserve the six effective switches, or equivalently their six leave-one-group-out answers. Five paid binary changes form the present diagnostic output. One exact retained miss at L9 suffices in the weighted detector. The two disjoint calibrated occurrences previously required for native two-verdict operation are a lower bound.

## Next foundational reduction

Replace the exact support oracle with the actual instrument's sampled trace. Ask which distinct repair profiles admit a finite transcript excluding one profile using only common allowed operations and a shared native strip. The controller supplies a precise target for that test. Neither its finite compilation nor the diagnostic probe bound grants that physical interface.

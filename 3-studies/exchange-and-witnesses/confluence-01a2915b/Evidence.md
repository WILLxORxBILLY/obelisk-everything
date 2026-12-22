# Evidence and reproduction

[Full proof](Proof.md) · [Interactive experiment](index.html) · [Rendered view](preview.png) · [Verification log](check.log)

**Verdict.** Necessary annihilation under the bare comparison rules is refuted. For the shared, calibrated three-symbol device one-output cancellation is equivalent to order independence of the first reading and to the two-seed support test. The derivation uses no path sum, inner product, time or probability law.

## Source and scope

The [frozen primitive file](../../obelisk-v7/core/Obelisk/Primitives.lean) and [recovery theorem](../../obelisk-v7/core/Obelisk/Recovery.lean) distinguish a supplied port measurement from an admissible site. [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md) defines profile fusion, [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md) supplies comparison, and [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md) and [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) supply the turns and crossing. [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md), [F15](../../../ArkenOS/qntm-oblsk/obelisk/spec/F15/text.md), [F21](../../../ArkenOS/qntm-oblsk/obelisk/spec/F21/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) specify which distinctions matter.

The [mixed-star calculation](../reference-01a2915b/Boundary.md) fixes the comparison table. The [prior three-defect reduction](../active-01a2915b/Proof.md) and [original alignment](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/RECOUPLING.md) specify the gate order. A related [two-port sign calculation](../sign-29078/Read.md) assumes inner-product preservation. This study instead composes finite profile operations. The [closed route on fusion and memory](../../obelisk-v7/OPEN.md#L3939) does not permit inferring retained memory from a fusion identity. Here both output slots are retained by declaration.

The mapping of the two survivors onto alternatives, access to comparison 24 and actor 23, use of a three-symbol external carrier, wiring schedule and authority to enact it are explicit choices. The four simultaneous profile registers in the support experiment differ from the earlier one-pair workspace. The comparison model does not itself enact these choices. No claim about an actual quantum apparatus or literature priority follows. This is a self-review.

## Checks and limits

- [Probe.lean](Probe.lean) imports Obelisk and directly invokes the frozen square, central exchange and recovery results. It checks a generic conditional cancellation theorem, a generic three-defect identity, the concrete counterexamples, both full-plane inverse laws, calibration, regrouping, the two-seed experiments, fibre obstruction and repair, plus the auxiliary inverse and commutativity results. [Axiom output](proof/lean.log) covers 19 new theorems and three imports. Only propext, Classical.choice and Quot.sound occur. The general finite monoid argument and the deduction from the 24 possible completions are written proofs. The checker exhausts the latter separately.
- The [profile residue](Residue.obl), [crossing](Fold.obl), [reciprocal](Undo.obl) and [generated rival actor](Rival.obl) have [four](Residue.cert.json) [separate](Fold.cert.json) [Lean](Undo.cert.json) [certificates](Rival.cert.json). Eleven judgments and 264 kernel checks include generated expression and model checks. The certificates establish their stated judgments. [The direct comparison](native/probe.py) verifies the columns against all slot computations. Rival.obl computes the input modification, followed in the checker by the exact Fold table.
- [Python and native checks](native/check.log) enumerate all 24 bijections with the five fixed input rows and all 48 transformations in the two-slot word closure. Only two concrete gate implementations are needed as rival witnesses. The 24-table search intentionally includes abstract completions independent of implementation. Of these, four pass both seeds with nonzero support, two also return the specific exchanged symbol on both populated outputs, and one uses the same merger on both arms with associativity and order independence. These are distinct tests.
- [Core and Local](native/launch.py) use [nine SHA-checked requests](native/check.log), eight of them with a Local cross-check. They give the [one-bit F7 repair](native/f7.receipt.json), [two probes for a whole pair](native/darkport.receipt.json), [one probe for opposite orders](native/paironly.receipt.json), and [two equal-pair tests](native/all.receipt.json) reduced to [one under covariance](native/covariant.receipt.json). The [future test](native/future.receipt.json) applies J and the recoded t turn. An immediate blank versus live reading has two classes, while its reusable future record has three. [SAT](native/patterns.receipt.json) checks the reduced Boolean truth set produced by enumeration. The [predecessor list](proof/replays) records 448 targeted replays selected by [the replay script](replay.py), including the earlier active-return study. [Guide and closed queries](canon.sh) cover the route. No all-session audit was needed for this result.
- [Viewer tests](test.cjs) check all 24 tables, nine inputs and two seeds, rebuilding the inverse and the register paths. The [viewer](index.html) is self-contained. The output diagram shows port incidences. Spatial lengths have no interpretation.

## Regenerate on the shared machine

The ordinary verification repeats the Lean probe, computations, digest checks and viewer tests. Full mode also reruns the canon queries, earlier checks and all four dictionary certificates. The optional last command renders the desktop view with an isolated temporary profile and mock keychain. No Lake builds are used.

~~~sh
bash verify.sh
bash verify.sh full
bash inspect.sh
~~~

[Verification](verify.sh) · [Dictionary generation](build_obl.py) · [Certification](compile.sh) · [Checksums](revision.sha256)

# Verification and lineage

[Proof](Proof.md) · [Interactive display](index.html) · [Rendered preview](preview.png) · [Summary log](check.log)

## Sources and regime

- The [frozen primitives](../../obelisk-v7/core/Obelisk/Primitives.lean), [recovery criterion](../../obelisk-v7/core/Obelisk/Recovery.lean), [square law](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean) and [central sign](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean#L63) ground the record and the exchanged bit. The [guide queries](canon.sh) include [closure](proof/canon-ClosureMemory.log) and [calibration rivals](proof/closed-calibration.log). The site inequalities alone do not specify a coherent gate.
- [Author F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md), [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) and [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) distinguish trace requirements, algebraic comparison and admitted execution. The [otherness study](../otherness-01a290db/Boundary.md) needs a shared incidence to transport the change. The [prior return study](../projector-01a2915b/Proof.md) found a hidden flip without assuming a specific recoupling. Here we impose the stated aligned local experiment on the actual shared workspace and solve its constraints.
- The [boundary multiplicity proof](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/BoundaryMultiplicity.lean) concerns integer labels. Coherent execution is a separate input. The [three- and four-defect derivation](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/RECOUPLING.md) and [source checker](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/triple_check.py) supply the actual gate order and local identification of surviving sites. The original gate choice was checked again [here](proof/kw.log). The new negative sector is a rival lift in this local circuit problem. No claim is made that it obeys all original Hamiltonian intertwiners, represents an alternative physical Ising chain, or satisfies the source's full fixed edge assignments.
- The [source on path interference](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/two-defect-fusion/PHYSICAL_HISTORIES.md) distinguishes coherent and sampled histories. The path difference detector requires matched coherent routes. Cancellation itself uses no path measurement. All claims are about the common local chart, without inserting a translation by winding a hole.

## Computer checks

[Replay selection](replay.py) reran 417 predecessor requests including the reference, projector, otherness and reuse packages. The [manifest](proof/replays) records expected digests. New requests use [the two-pass launcher](native/launch.py) at the frozen Core and Local installations. The [audit](audit.py) checks both receipts and values. Distinct requests may have identical digests. This is a targeted study of the stated route.

| Check | Coverage |
|---|---|
| [Lean](Probe.lean) · [axioms](proof/lean.log) | Ten new lemmas including the actual central word, Boolean sign cancellation, the hidden-record collision, algebraic block cancellation and the involution implication. The general Hilbert space derivation, cost and stability bounds are written proofs. |
| [Wires.obl](Wires.obl) · [certificate](Wires.cert.json) | Reversible helper updates for every input and output bit and helper. The two evaluations are separated in use by the middle gate. |
| [Cancel.obl](Cancel.obl) · [certificate](Cancel.cert.json) | Both sign sectors and every matrix entry. The sector is a verification index only. The program does not claim an amplitude operation in the query grammar. |
| [Family enumeration](native/family.py) · [counts](native/family.log) | All real 4 by 4 orthogonal matrices whose entries are 0 or ±1/√k for a single k in 1,2,3,4. Of 5,376 matrices, 12 pass the complete active criterion and exactly match the predicted form. Four of those exchange hidden basis labels on direct return. Completeness is for this discrete menu. |
| [Two recoupling sectors](native/trees.py) · [checks](native/trees.log) | Every column of the two three-defect and five four-defect tree maps for each sign sector. Both sectors satisfy triple recoupling. Only the positive sector realizes every original edge. |
| [Core and Local](native/returning.py) · [log](native/returning.log) | Native full-register probabilities, interference and minimal probes. For the specified two scalar sector hypotheses the active calibrated edge bit is necessary and sufficient. For four diagonal signs one test on each hidden basis vector is necessary in that coordinate menu for either the signed or ray property. These costs are not universal tomography bounds. |
| [Preparation and restoration](native/compose.py) · [log](native/compose.log) | The evaluated XOR and [prior Sew](../projector-01a2915b/Sew.obl) tables are used in the circuit simulation. All 12 passing gates plus a six-example panel with two additional dense rational reflections are checked. The 192 returns in the panel and the 12-gate test overlap. Tested all 1,024 relative phase ratios over the four prior contacts. |

The [full SAT query](native/selector.receipt.json) rejects the three omitted-toggle choices. The [combined phase-fold attempt](proof/overbudget.json) hit the deterministic work limit. The two off-diagonal entries independently force the two toggles. Each was run with and without its contrary via force_compile, force_graph and phase_fold. [First contrary](native/choice01.receipt.json) · [Second contrary](native/choice11.receipt.json).

The [joint probabilities](native/register.receipt.json) and [active branch differences](native/diamond.receipt.json) populate [the plot](Return.svg). The continuous curve uses the derived expression. Display vector coordinates use normalized eigenspace projections, not a physical spatial embedding. [UI tests](test.cjs) cover all slider positions and branch values. The desktop rendering was inspected at ordinary resolution.

## Reproduction

Run from this folder on the shared machine with the existing caches. The first command regenerates the finite calculations, display and audits. The full mode also repeats the older fixtures, guide queries, Lean verification and dictionary certification. Neither command builds a repository.

```sh
bash verify.sh
bash verify.sh full
```

[Script](verify.sh) · [Lean and dictionary commands](proof.sh) · [Optional preview script](inspect.sh) · [Side study protocol](../SIDE_STUDY_PROTOCOL.md)

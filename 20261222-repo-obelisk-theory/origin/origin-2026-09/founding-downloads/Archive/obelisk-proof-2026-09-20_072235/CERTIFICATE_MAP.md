# Proof and certificate coverage

The source hashes, commands, exit codes, pin checks and compiler diagnostics for the final run are recorded in [verification.json](verification.json) and `verification-final/`. The runner fails on missing required inputs, a nonzero exit, project proof escapes, an unexpected printed axiom, or mismatched dependency revisions. Stylistic Lean warnings are retained, not concealed.

## Accepted kernel-checked components

| Component | Accepted source | Exact scope | Not thereby proved |
|---|---|---|---|
| Signed interactions | `workstreams/10-formal-repair/ObeliskRepair.lean` | State-indexed inward/outward/inactive updates, non-vacuous positive-rational interval instances, positivity for finite action sequences | Real 3D volume or empirical belief effects |
| Continuous analysis and Bayes | `workstreams/12-real-analysis-certificate/Certificate.lean` | Exponential positivity/derivative/limit, inverse-gap identities, specified time-integrability examples, Bayes odds/threshold algebra, localized-measure test for a.e. inclusion | Total productive work from an unweighted density-time integral; all threshold-cost distributions |
| Generic 3D geometry | `workstreams/15-geometry-certificate/Certificate.lean` | Homothetic enclosure, boundary disjointness, residual nesting, cubic volume for compact convex bodies satisfying stated hypotheses | Automatic discharge of hypotheses for every proposed ideal |
| Compatibility and resolution | `workstreams/16-semantics-certificate/Certificate.lean` | Compatibility-world representation, direct-image preservation and losses, non-vacuous incompatible-pair/coarsening examples | A unique placement of human utterances in semantic space |
| Dynamics restriction | `workstreams/17-dynamics-certificate/DynamicsCertificate.lean` | Exponential positivity barrier; no reversal for the stated differentiable/global-Lipschitz autonomous scalar setting | The full heterogeneous nonautonomous allocation theorem, which has a separate written proof |
| Productive-work accounting | `workstreams/18-work-certificate/Certificate.lean` | Local and interval-integral log balance under displayed regularity; explicit expanding-gap/positive-work witness | Thermodynamic conservation or a universal physical-energy interpretation |
| Actual circular cone | `workstreams/21-cone-certificate/ConeCertificate.lean` | For the literal solid right circular unit cone: compactness, convexity, explicit interior point, positive volume, strict homothetic enclosure, disjoint boundary, nesting and cubic residual volume | A kernel proof of the general pi R^2 H/3 formula or the anisotropic body's volume formula |

The unit ball in the cone proof is an interior subset used to prove positive cone volume. It is not a replacement for the cone.

The accepted axiom reports use only Lean's standard `propext`, `Classical.choice`, and `Quot.sound`, or no axioms. This is relative to the pinned Lean/Mathlib foundations, not a claim of metaphysical axiom-freedom. Printed reports are counted per source; copied generic lemmas are not claimed as independent new discoveries.

## Diagnostic-only certification

`workstreams/07-formal/src/ObeliskCore.lean` is retained as the original interface. `diagnostics/VacuityDiagnosis.lean` proves that its state-independent activity predicate can never hold. Its successful compilation was not a nontrivial activity model. The repaired source above replaces that interface. The final run recompiles both to preserve the diagnosed failure and its resolution.

## Written proofs and executed supporting checks

The following are rigorous written conditional arguments, not claims that every statement has been translated into Lean:

- PROOF.md: the displayed parametric framework, compatibility/geometric constructions, weighted measurement theorem, density/arrival classification, conditional selection, heterogeneous allocation reversal and nonidentification.
- PARENT_ALLOCATION_THEOREM.md and CORRECTED_LAG_THEOREM.md: complete stated dynamical hypotheses and proofs, with independent reviews and counterexamples for omitted hypotheses.
- EXTENSIONS.md: distributional state and functional summary sufficiency; axes/pole realizations and countermodels; distinct zero/limit notions.
- workstreams/22-unified-realization/REPORT.md, including the parent B1 correction: exact anisotropic volume polynomial, inverse lifting, and a single coupled realization retaining typed adoption/frontier inputs.

Python/SymPy/Fraction checks verify identities and concrete examples. Floating/Decimal samples are supplementary and labeled synthetic. Sample counts are not theorem counts, statistical evidence, or general proof certificates.

## Remaining interpretation and empirical boundaries

The package does not identify `T3` with `L3`, q or q'. It does not derive a canonical semantic metric, a potency order, truth from proximity, or arbitrary sentence coordinates. It supplies explicit conditional pole-distance realizations and countermodels instead. Domain instruments and causal parameters remain application choices; no universal interaction law is demanded merely to make the abstract framework coherent.

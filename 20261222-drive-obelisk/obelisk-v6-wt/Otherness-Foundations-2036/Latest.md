# The last comparison before 21:00

**A binary answer can stay fixed when everything carrying its sign changes. The decisive question is whether the change can depend on the complete input.**

[Latest session index](sessions/addendum/synopsis.md) · [Eleven-page synthesis](Read.html) · [Verification](Audit.md)

## One bit, three places

A comparison of two signs cannot see their simultaneous reversal. The following three results isolate the same algebraic freedom under different assumptions.

1. **A pair of witnesses.** Each witness has a partner that reverses its comparison row. When two answers are combined by XOR, the full combined table identifies a pair precisely up to changing both partners at once. [Lean, glued_eq_iff](input/Composition/Glue.lean). Two independent eight-witness families therefore give 32 such records from 64 ordered inputs.
2. **An entire connected network.** If each local update may depend only on its own independently variable state, preserving every edge comparison for every pair of local inputs forces one common bit across all vertices and inputs. The operations can merge hidden states. A single signed anchor rules out reversal. [Lean, local_graph and hidden_loss](input/Joint/CommonFlip.lean).
3. **A collective charge report.** Total signed charge changes sign under reversal. A collective rule can still identify a word with its negative precisely at total zero. For an independent local rule, preserving total on even one unbalanced word rules out the common reversal everywhere. The difference is the order of two quantifiers. Allowing a reversal for each input does not supply one reversal that works on every input.

The [release calculation](inputs/outlet/README.md) of 20:56:31 makes the ambiguity visible. On two opposite pairs, +− and −+ leave equal reports. A device exporting only this report can leave their superposition intact in the surviving group. The correct marginal would delete its phase. The trace distance reaches ½. Exporting one more sign removes every ambiguity, however large the bank.

### A new memory consequence

Let n ≥ 1 be the number of removed signs. Assume the environment gets **exactly the report** in orthogonal labels. A later observer must reproduce every measurement of the surviving record on every input. With m classical flags and d coherent levels per flag, storage is possible exactly when

    md ≥ 2ⁿ     and     (n is odd or d ≥ 2).

For odd n every sign assignment gives a distinct report. For even n the balanced words pair up. Only these pairs carry quantum coherence. Flipping the first sign injects the balanced words into the unbalanced ones. Hence at most 2ⁿ⁻² doublets occur. If d ≥ 2, each flag fits at least d/3 doublets. Total capacity suffices. If d = 1 no doublet fits. For example, four signs give three doublets and ten singletons. Eight one-qubit flags suffice. Sixteen classical labels fail.

[Full proof and hypotheses](domains/Outlet.md) · [Lean, counting and packing](input/Joint/Packing.lean) · [All 1,728 small cases](domains/survivors.log) · [Rotate the example](Read.html#outlet)

The geometry needs less than exact marginal preservation. Under the sharp sign release, the regular contact assumptions and the covariant half-turn, dephasing a digit changes the response by a tensor that must lie along two independent directions. That difference vanishes. One can prove phase blindness without inferring that the complete reduced state was correctly produced. [Lean, rotatedRelease](input/Neutral/Directions.lean).

## Four further deductions in the working files

These statements were independently rebuilt from the indicated source files. Their parent sessions were still active. The dates and status of the wider claims are in the [twelve-thread report](sessions/addendum/synopsis.md).

| Problem | What the proof actually licenses |
|---|---|
| Invariants over histories | A binary triangle comparison preserved after appending any common continuation is precisely the difference of two parities of a fixed labeling of the questions. Reading it through a machine also requires that parity be constant on its observational classes. [Classification](input/LateReplay/Cut.lean). |
| How long a fixed calibration needs | Under both stated stability and coherence laws, for n distinct available questions, n ≥ 2, one predetermined word of length n² suffices to compare all future change records. Every shorter word admits indistinguishable models with different futures. Every length n²−1 binary trial record is realized. This gives no guarantee for a machine outside those laws. [Upper bound](input/LateReplay/Blocks.lean) · [Lower bound](input/LateReplay/Lower.lean) · [Nine questions for three names](input/LateReplay/Calibration.lean). |
| Where the loop weight enters | The actual seven eight-endpoint operators act on three bits. If the two local multipliers obey ab=1 and the same loop has d=a=2b, then d²=2. Separately a nonzero relation in the specified nine-matching table forces d²=2 when d≠0 and d²≠1. The common normalization or the dependence is a real hypothesis. [Operators](input/Matching/CoverFusion.lean) · [Dependence calculation](input/Matching/NinthMatching.lean). |
| Which physical coefficient is lost | Positive first derivatives with matching logarithmic derivative on a connected open interval agree up to one factor, so their primitives agree up to scale and offset. In the supplied family the entire front function is 1/(1+4x²) and the energy at unit radius is 8 for both λ=3/5 and λ=1. The pressures are 0 and 4. This is an explicit failing record for a decoder from those data to pressure. [Lean, affine_freedom and no_decoder](input/Geometry/Response.lean). |

A closed comparison table, a quantum record and a geometric tensor therefore have different failure tests. The common procedure is to name what may be varied, exhibit the transformations that preserve the retained answers, and check whether a demanded observable changes under one of those transformations.

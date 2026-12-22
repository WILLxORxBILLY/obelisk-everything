# Maxx prompt — does a fourth mode change the onset?

> [!NOTE]
> Closed: The unrestricted dimension-free onset coefficients are settled in [`theory/acquisition/sharp-unrestricted-onset.md`](../theory/acquisition/sharp-unrestricted-onset.md) and adopted in `canon/measurement.md` §4.3 as $\delta^2/384$ (contrast) and $\delta^2/784$ (full-pair).

Work in the selected `/Users/will/Developer/obelisk-v3` checkout, including its uncommitted research. Read `reports/acquisition-onset-research.md` first. Letta's three-mode determinant target has been overtaken by the dimension-free cubic trace certificate. At zero coupling both worst-case overheads equal `1+η²` through `η=2√2`. The working tree now also proves the general eigenvalue floor through the threshold. The research handoff extends its pure-input budget above the threshold and bounds both worst-case excesses by (9/224)δ²+O(δ³), uniformly in dimension. The remaining question is the coefficient.

**Primary target.** Put `δ=η²−8 ↓ 0` and `s=1+η²`. With the supremum over every finite dimension, Hermitian `G` of diameter at most `η`, and orthonormal complex ports, determine whether

```
lim [sup Rq − s]/δ² = 1/384.
```

The handoff derives this limit in ambient dimension three and gives an explicit family attaining the lower bound in every higher dimension. First check whether (A) forces `K=wJ+o(Δ)` and `9r=3w+o(Δ)` on every positive-excess sequence. Check the quartic independently from the characteristic polynomial. Report any correction with the exact step and its effect on the target.

Then attack the upper bound with dimension allowed to grow as `δ → 0`. In `theory/acquisition/small-gap-ratio.md`, use the slack of the cubic trace certificate at the critical diameter to localize near-extremizers. In the normalization `D=±X/‖X‖`, `U=D+i[G,D]`, keep `U³=κU`, `Tr U=0` and `Tr U²=2κ`, with `κ=‖X‖⁻²`. These are ordinary, unnormalized traces. Find a quantitative bound on the response outside the two extreme eigenvectors. Identify which terms can survive at order `δ²`. Compare that strategy with the pure-input compression in `theory/acquisition/negative-eigenvalue-floor.md`. Its current loss lies between the inverse pure-output gap and the actual overhead. Determine which equality conditions in those two steps can coexist. A finite-dimensional compactness argument needs a uniform estimate before taking the supremum over dimension.

The 1,476-case symmetric midpoint split in the handoff lowered the sampled excess. To challenge the coefficient, allow asymmetric level locations, independent complex port phases and higher-order endpoint rotations. Optimize these together as the diameter approaches the threshold. Use `engine/coherent_bridge/coactivity_overhead.py` for evaluation and the midpoint family as a positive control. An explicit admissible family with certified `liminf (Rq−s)/δ² > 1/384` would also settle the primary conjecture. A single excess at fixed positive `δ` cannot settle an onset coefficient.

If you establish the contrast-only result or find a stronger family, evaluate the full-pair readout on the same construction, keeping `(Tr PX)²` in its denominator. The three-mode benchmark for its separately optimized supremum is `1/784`. If the sharp constant resists proof, improve the uniform upper coefficient 9/224 or exhibit an explicit higher-dimensional lower coefficient above the three-mode value. Return the strongest proved statement, the exact proof or reproducible certificate, and the first unresolved inequality. Keep exploratory numerical evidence identified as such.

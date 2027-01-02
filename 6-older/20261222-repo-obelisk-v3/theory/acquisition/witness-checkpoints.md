---
title: Prescribed witness checkpoints and provenance
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/critical-quartic-joint.md
  - theory/acquisition/fourth-level-pullback.md
  - engine/coherent_bridge/certificates/spacing_triangle/spacing-triangle.md
---

# Prescribed witness checkpoints and provenance

Here $F=(Xc(G)v)^*(X+aI)Xc(G)v$. Normalizing $c(G)v$ preserves its sign. The following spacing and tilt results certify this physical form. The nine-filter quartic has an additional transfer allowance and needs its own sign proof.

* **Tilt and positive-only levels.** “Investigate tilted three-level witness” (thread `01a20c18-6021-7711-bccd-5fcba54cb7e3`) established both signed real tilt branches at the critical diameter with equal endpoint masses and recorded the arbitrary-phase three-level result. The [free-fourth-level theorem](fourth-level-pullback.md) gives $F\le0$ for every $0\le\eta\le2\sqrt2$ when the support of $v$ lies in $\{-h,hs,h\}$, $|s|\le1$. The endpoint masses can differ and the two ports can overlap with any complex phase at the interior level. Exterior-mass convexity permits arbitrary finite multiplicities and any finite number of further levels in $[-h,h]$ occupied only by $u$. The source session reports 7,370,286 coefficient matrices and six independent exact evaluations. [Signed identity](signed-tilt-witness.md) and [free-level checker](../../engine/coherent_bridge/verify_fourth_level_pullback.py).
* **Four negative masses and free spacings.** “Settle the open small-gap ratio” (thread `01a20bbb-28d5-7120-8d33-500553e04c6f`) supplied the [spacing-triangle proof](../../engine/coherent_bridge/certificates/spacing_triangle/spacing-triangle.md). On $\eta_0<\eta\le2\sqrt2$ it covers four levels at all ordered spacings and open neighborhoods in the mass simplex of $(1,1,1,1)/4$ and $(4,9,16,25)/54$ in increasing level order. The neighborhoods are uniform in diameter, spacings, complex orthonormal ports and finite multiplicities. The positive port can use other axes at these four levels. The proof verifies 168,948 nonvertex coefficient matrices at each center and uses the collision sign at the three vertices. Both neighborhoods are existential; no numerical mass cutoff follows. The [boundary checker](../../engine/coherent_bridge/certificates/spacing_triangle/verify_boundary_comparison.py) gives a fixed-port example where the interior exceeds every collision-face value while $F$ stays negative.
* **Critical remainders.** Tag `critical-witness-source-0f477db521ee` preserves the dimension-uniform small-deficit theorem and its attaining family, the $\delta\ge1/6$ theorem, and the quantitative three-level collision estimate. Tag `critical-quartic-progress-227cf2ece0b8` preserves the joint moment domain and $\|C\|_{\rm op}\le1/26$ exclusion. Tag `critical-quartic-joint-6eafcf4fb627` preserves exact elimination of $k$, the $\|Cq\|\le1/1000$ exclusion and the scalar positive-mass completion problem. [Remainder](critical-witness-remainder.md), [moment domain](critical-quartic-certificate.md), [completion problem](critical-quartic-joint.md).

The three original spacing-triangle files were copied byte-for-byte from `~/.codex/visualizations/2026/11/24/01a20bbb-28d5-7120-8d33-500553e04c6f/`. Their [SHA-256 manifest](../../engine/coherent_bridge/certificates/spacing_triangle/SHA256SUMS) identifies the proof and both checkers. Run the [spacing checker](../../engine/coherent_bridge/certificates/spacing_triangle/verify_spacing_triangle.py) with its default arguments and with `--amplitudes 2 3 4 5` for the two profiles.

The [Cursor closeout](../../reports/20261124-cursor-sessions-closeout.md) records the independently recovered critical physical identity $\langle e,Q(Q-4/3)(Q-1)^2e\rangle=-2F$ and the complementary port component in the time residual. Its local [endpoint checker](../../engine/coherent_bridge/test_endpoint_square.py) concerns the physical witness. The [nine-filter common Gram residual](critical-quartic-gram-residual.md) is the subsequent quartic calculation.

The two all-spacing profile checkers were rerun in this checkout. Each passed all 168,948 nonvertex matrices, and the separate boundary comparison passed. The [two-negative-level margin](critical-two-negative-levels.md) is a new critical-diameter result with a controlled tail estimate.

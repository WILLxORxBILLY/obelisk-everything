@@ -5,5 +5,5 @@
 
-The main advance is a realization and a classification. Independent local attenuators and a single pooled counter suffice to recover a hidden pairing matrix from excess counting variance. Adding the mean often calibrates unknown efficiencies as well. When calibration is ambiguous, its exact ambiguity is a convex polytope, and the previous relational invariants remain identifiable.
+The main advance is a realization and a classification. Independent local attenuators and a single pooled detector suffice to recover a hidden pairing matrix. **The detector can report only whether a window was empty.** Patterned no-detection probabilities recover both the mean coefficients and the excess-noise matrix, which often calibrate unknown efficiencies as well. When calibration is ambiguous, its exact ambiguity is a convex polytope, and the previous relational invariants remain identifiable.
 
-The essential extra access is **second-order counting statistics**, not knowledge of which arrivals form a pair. The result does require a paired-emission statistical mechanism. Its applicability must be established separately; it cannot be inferred from the mean boundary profile.
+The essential extra information is the joint response encoded in patterned no-detection probabilities; second-order count statistics are an alternative way to acquire it. Neither route needs knowledge of which arrivals form a pair. A paired-emission mechanism is required to interpret the result as a source-pair distribution and calibrate losses. Its applicability must be established separately.
 
@@ -20,4 +20,4 @@
 - Each half at region i independently survives with probability \(\eta_i g_i\). The fixed efficiency \(0<\eta_i\le1\) is initially unknown. The relative attenuation \(0\le g_i\le1\) is chosen and known.
-- The sole observation is the **total number C of surviving halves in the window**. There are no endpoint-resolved output channels, pair labels, matched arrival times, source IDs, or source-event brackets.
-- Windows are independent repetitions with stationary parameters. Both halves from a contribution are assigned to the same window; crossing delays must be negligible or corrected. Counts resolve multiplicity without saturation or dead time.
+- The minimal observation is a **single bit: zero surviving halves, or at least one**. Count-resolving observations of C provide an alternative derivation. There are no endpoint-resolved output channels, pair labels, matched arrival times, source IDs, or source-event brackets.
+- Windows are independent repetitions with stationary parameters. Both halves from a contribution are assigned to the same window; crossing delays must be negligible or corrected. For the binary route, saturation after the first registered half is harmless if it does not change whether an otherwise nonempty window is detected. Recovery across windows and false triggers still matter.
 
@@ -25,3 +25,3 @@
 
-The experimenter initially has a count histogram at a baseline attenuation, and the addresses of the controllable regions. An intervention consists of selecting an attenuation vector and collecting another count histogram. Hidden correspondence never enters a control instruction.
+The experimenter initially has an empty-window frequency at a baseline attenuation, and the addresses of the controllable regions. An intervention selects an attenuation vector and estimates another empty-window probability. Hidden correspondence never enters a control instruction. Repetition is required: a single binary sample does not determine its probability.
 
@@ -82,2 +82,28 @@
 
+### Minimal detector: empty versus nonempty
+
+Set \(v(g)=\log\Pr(C_g=0)\). Evaluating (2) at z=0 gives
+\[
+v(g)=-2m^Tg+g^TKg.
+\tag{3a}
+\]
+
+**Theorem A2 — binary acquisition and sharp setting count.** Independent endpoint attenuation and pooled empty-window probabilities identify precisely the same (m,K) as full counting distributions. With all pairs including loops admitted, \(d=n(n+3)/2\) mask settings suffice and are necessary in the worst case for exact probability-oracle acquisition. If loops are known absent, \(d=n(n+1)/2\) suffice and are necessary. These statements count distinct probability measurements, not repeated windows needed to estimate them.
+
+For the case allowing loops, measure \(v_i=v(e_i)\), \(w_i=v(e_i/2)\), and \(v_{ij}=v(e_i+e_j)\). Then
+\[
+m_i=(v_i-4w_i)/2,\qquad K_{ii}=2(v_i-2w_i),\qquad
+K_{ij}=(v_{ij}-v_i-v_j)/2.
+\tag{3b}
+\]
+These are 2n single-region settings and \(n(n-1)/2\) two-region settings. If loops are absent, \(K_{ii}=0\), so \(m_i=-v_i/2\) and the half-strength single-region settings can be omitted.
+
+**Proof of minimality.** Every log-void datum is one linear equation in the d unknown entries of m and symmetric K (with zero diagonal when specified). There is a nonempty open set of physically realizable coefficients: take K entrywise positive on the allowed complete support and invertible, and choose m such that \(K^{-1}m>\mathbf1\); theorem B constructs its physical realization. Fewer than d equations have a nonzero joint null direction. Small perturbations along it remain in this open physical set and have identical data. For a deterministic adaptive strategy, follow its settings at an interior true point; the same perturbations preserve every preceding datum, hence preserve every chosen setting by induction. Thus adaptation cannot improve the worst-case bound. ∎
+
+This sharp result is for pure pair emissions, full control, unknown fixed efficiencies and unknown source rate, with n≥2 in the loopless case. A known sparse support or additional calibration information can lower the count. It does not assert optimal sample complexity.
+
+**Why this is not circular.** A mask opens regions i and j, but does not select a known source pair. Every hidden contribution is independently thinned by whichever regions it happens to reach. The detector gives one pooled bit. Cross-mask changes in the logarithm of the empty probability infer the unknown connection.
+
+### Optional count-resolving acquisition
+
 With complete control of the n regions, use masks \(e_i\) and \(e_i+e_j\). All entries are 0 or 1, so no amplification is needed.
@@ -105,2 +131,4 @@
 
+For the binary route, \(\nabla v(g)=-2m+2Kg\) and \(\nabla^2v=2K\). Differences of first responses at spanning biases also recover K. The quadratic information is acquired by interference between *mask effects* in a probability, not by wave interference or pair-matching hardware.
+
 ## 4. Exact classification with unknown efficiencies
@@ -269,2 +297,13 @@
 
+### What is identifiable without any source-pair hypothesis
+
+There is a more general, law-independent acquisition statement. Let Y be any finite random vector of nonnegative integer endpoint counts after fixed detector losses but before controllable attenuation. Its distribution may have arbitrary dependence. Independent thinning with known survival probabilities g gives
+\[
+\Pr(\text{empty}\mid g)=\mathbb E\prod_i(1-g_i)^{Y_i}=G_Y(\mathbf1-g).
+\tag{10}
+\]
+Thus full patterned no-detection access determines the entire joint count law of Y: it gives its multivariate probability generating function on an open box, and analytic uniqueness on the unit polydisc fixes every coefficient. No Poisson assumption or known matching is used in this statement. Unknown fixed efficiencies remain absorbed into Y.
+
+However, the law of Y does not say which underlying events should be paired. The pure paired-Poisson hypothesis makes the logarithm quadratic and supplies the particular interpretation and calibration equations above. Without that hypothesis, one can reconstruct an acquisition distribution but cannot promote it to a unique latent causal pairing. This separates information available in the apparatus from information supplied by the source model.
+
 ### Unrestricted emission correlations: impossibility

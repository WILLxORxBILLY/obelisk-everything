# Sweep 2: kernels and regularisation (items A3, A4, and E6 for these methods)

tracker: pending (no issue number exists; the owner started this work in his own words; the lead is asked to file it).

Agent-written by `skyfire` (sources owner), 2026-11-12 UTC (2026-11-11 local), for `brief.md` and `QUEUE.md` in this folder. Nothing here is adopted, recommended or put to Will as a choice of law or method. No system named below is the project's model, and no result found elsewhere is evidence about the theory. "Attention" in the language-model literature is a weighting step inside a network. It is not Will's activation, and nothing here is read as activation or offered as a way to measure it. Nothing here is about markets or trading. The pasted text's claims about what one fund used are unverified, and I treat them only as leads into the mathematics.

**Records read.** C-040 to C-047 at `claude/session-e13cf057-20261111` = commit `13bbce4b79d07f8d6c68b7dc786b1f45d339f445` (via `git show`; the spectral sweep read `c366e558`). I read the record text, plus three Lean files where a mapping depended on the exact definition: the header and `reading_pos` / `exists_hidden` in `FieldReadings.lean`, and the F4 definitions `loopM`, `loopM_quad` and `loopM_quad_mono` in `SurfaceLoop.lean`. Also read: `records/runs/20261111-placement-methods/FINDINGS.md` and `sweep-spectral.md` in full, plus a keyword search of `sweep-geometry.md` and the surface-questions findings. I did not read the Lean for C-046. For C-046 being linear in the amounts, I rely on the placement FINDINGS (section 2), which says the session checked `netFlow` at `13bbce4b`.

**How to read the evidence.** Each source is listed with its arXiv id and title, how deeply I read it, and the locator. Then come three parts kept separate: SAYS (the source, in my words), MAPS (how it lines up with a record), BREAKS (where that fails). My own reasoning is marked JUDGMENT, and a step I derived myself is marked DERIVED. Depth labels follow the brief: ABSTRACT (API result only), ABSTRACT PAGE, PART (sections named), FULL. Paper bodies were read through a fetch tool that returns a model-written summary of the page, not the raw text. So locators are as that summary gave them and were not checked against the raw text, and quotations are the summary's. Author names come from the API result. Where the API had none, I give none. Anything marked "recalled" comes from memory and was not opened in this run.

---

## 0. Sources opened

**K1. arXiv 1807.02582, M. Kanagawa, P. Hennig, D. Sejdinovic, B. K. Sriperumbudur, "Gaussian Processes and Kernel Methods: A Review on Connections and Equivalences".** Depth: PART (ar5iv HTML, characters 0 to 200 000 of 248 816 in two passes: Secs 1 to 4.2).
- SAYS.
  - **Basic objects.** A positive definite kernel is symmetric, and every one of its Gram matrices is positive semi-definite (Def 2.1, Rem 2.1). Each such kernel has exactly one reproducing kernel Hilbert space (RKHS), with reproducing property f(x) = ⟨f, k(·,x)⟩, and conversely (Def 2.3, Rem 2.8, Moore–Aronszajn). k(·,x) is the canonical feature map, possibly infinite-dimensional (Rem 2.7).
  - **The RKHS norm.** It measures both size and smoothness (Rem 2.9). For Matérn kernels it is a Sobolev norm (Rem 2.10).
  - **Kernel ridge regression and its link to Gaussian processes.** The kernel ridge regression (KRR) estimator is f̂(x) = k_xX (k_XX + nλI)^{-1} Y (Thm 3.4, Eqs 24, 25), proved through the representer theorem (Eq 26). The Gaussian-process posterior mean with zero prior mean is k_xX (k_XX + σ²I)^{-1} Y (Thm 3.1, Eq 16), so the two coincide when σ² = nλ (DERIVED by comparing the equations; the paper states the identity in Sec 1 and the Fig 1 caption).
  - **Interpolation.** Without noise, the posterior mean is the minimum-norm interpolant (Thm 3.3, Thm 3.5, Prop 3.7), "the smoothest" RKHS function through the data (Rem 3.6). Any component orthogonal to the span of the k(·, x_i) leaves the data unchanged and only raises the norm (proof of Thm 3.5). If the Gram matrix is singular, the coefficients are not unique but the function is (Rem 3.5).
  - **Posterior variance as worst-case error.** The posterior standard deviation is the worst-case error over the unit ball of an RKHS: of k itself without noise (Prop 3.10), of k + σ²δ with noise (Prop 3.8). Hence (m̄(x) − f(x))² ≤ ‖f‖²_H k̄(x,x) (Cor 3.11).
  - **Sample paths.** If the RKHS is infinite-dimensional, the Gaussian process's sample paths lie outside it with probability one (Cor 4.10, via a zero-one law, Thm 4.9). The posterior mean lies inside it, but posterior samples do not (Rem 3.8; summary's quotation: "does not belong to ℋk almost surely").
- MAPS. Sections 1 and 2 below. This is the source for what the penalty assumes and what a Gaussian-process or kriging reading of a field gives.

**K2. arXiv 1605.09522, K. Muandet, K. Fukumizu, B. Sriperumbudur, B. Schölkopf, "Kernel Mean Embedding of Distributions: A Review and Beyond".** Depth: PART (characters 0 to 100 000: Secs 1 to 3.1).
- SAYS. A positive definite kernel guarantees a feature map with k(x,y) = ⟨φ(x), φ(y)⟩ (Sec 1, Sec 2.1, Eqs 2.1, 2.2). For a given kernel the RKHS is unique up to isometric isomorphism (Thm 2.2.5). Bochner's theorem: a continuous, bounded, translation-invariant kernel ψ(x − y) is positive definite if and only if ψ is the Fourier transform of a finite non-negative measure (Thm 2.1.3, Eq 2.10). The Gaussian and Laplace kernels have spectral measures of full support, so their mean embeddings determine the distribution (Sec 2.1, Eq 2.7, Table 2.1). Linear and polynomial kernels keep only low moments (Example 3.1.4).
- MAPS. What inner products alone determine (section 1.1). The Bochner test for whether C-047's profile is a kernel in the strict sense (section 1.3).

**K3. arXiv 1411.0296, A. Feragen, F. Lauze, S. Hauberg, "Geodesic Exponential Kernels: When Curvature and Linearity Conflict".** Depth: PART (summary of Secs 2 to 5).
- SAYS. If exp(−λd²) is positive definite for every λ > 0 on a geodesic metric space, the space is flat in Alexandrov's sense (Thm 1). On a complete Riemannian manifold, it must then be Euclidean (Thm 2). The proof goes through Schoenberg's correspondence (Thm 5) and a Hilbert-space map that sends geodesics to straight segments (Lemma 1). By contrast, exp(−λd) is positive definite for every λ if and only if d is conditionally negative definite (Thm 4(i)), which holds on spheres, hyperbolic spaces and metric trees (Table 2). Shortest-path distances on kNN and ε-graphs are not conditionally negative definite, and Gaussian Gram matrices built from them have negative eigenvalues (Sec 5, Fig 5e). Summary's quotation: "A PD kernel has no choice but to linearize the data space" (Sec 2.1).
- MAPS. Which "kernels of separation" are kernels in the strict sense (section 1.3).
- BREAKS. The paper is about kernels positive definite for every bandwidth. A single bandwidth can still be positive definite on a given finite set.

**K4. arXiv 2010.15538, V. Borovitskiy, P. Mostowsky, I. Azangulov, M. P. Deisenroth, A. Terenin, N. Durrande, "Matérn Gaussian Processes on Graphs".** Depth: PART (summary of Secs 1 to 4 and App B).
- SAYS. Setting: a weighted, undirected graph with non-negative weights and Laplacian Δ = D − W (Sec 3, Eq 8). Kernels are functions of Δ through its eigendecomposition (Eq 9): Matérn (2ν/κ² + Δ)^{−ν}, and a diffusion kernel e^{−(κ²/2)Δ} as the limit ν → ∞ (Eqs 12, 16; the scaling in Eqs 10, 11, 21 is inconsistent with Eq 12 in the text). The diffusion kernel is the Green's function of the graph diffusion equation (Eq 15). Matérn fields satisfy a stochastic difference equation (Eq 11) and, for integer ν, have a sparse precision matrix (Eq 22). The spectral weight falls as the eigenvalue rises, so rough modes get less prior variance (Eq 21). On a connected graph the null space of Δ is one-dimensional. Plugging graph distance into a Euclidean stationary kernel "typically" does not give a valid covariance (Sec 1). Summary's quotation: "the variance is determined by the return time of a certain random walk" (Sec 3).
- MAPS. The kernel that a relaxing law on linked places defines (section 1.3).

**K5. arXiv 1508.04906, K. Avrachenkov, P. Chebotarev, A. Mishenin, "Semi-supervised Learning with Regularized Laplacian".** Depth: PART (summary of Secs 2 to 4).
- SAYS.
  - **The kernel.** Hypotheses: symmetric non-negative weights on a connected graph. Minimising fit plus β·FᵀLF gives F = (I + βL)^{−1}Y, the regularized Laplacian kernel (Eqs 1, 2).
  - **Random-walk readings.** In discrete time, it is a walk run for a geometrically distributed number of steps (Eqs 8 to 10). In continuous time, it is the heat kernel e^{−tL} averaged over an exponentially distributed time: (sI + L)^{−1} is the Laplace transform of e^{−tL} (Eqs 11, 12, Sec 4.2).
  - **Forests and distances.** By the matrix-forest theorem, the entries are ratios of weights of spanning rooted forests, so they are non-negative and rows sum to 1 (Sec 4.4). The derived distances run from shortest-path distance (β → 0) to resistance distance (β → ∞) (Sec 4.3).
  - Positive definiteness is not stated. It follows from L being positive semi-definite (the summary's inference and mine).
- MAPS. A relaxing law with uniform removal (section 1.3).

**K6. arXiv 1006.2443, B. Baxter, "The Interpolation Theory of Radial Basis Functions".** Depth: PART (characters 0 to 100 000: Chs 1 to 4).
- SAYS. The Gaussian interpolation matrix is positive definite for distinct centres (Sec 1.5), and so is exp(−|x−y|^α) for 0 < α < 2 (Example 2.3.3). Multiquadric and Euclidean-distance matrices are nonsingular for distinct points (Sec 1.5, Sec 2.2, citing Micchelli). The condition holds through functions with a completely monotone derivative (Thm 2.3.6). The p-norm distance matrix can be singular for every p > 2 (Thms 2.4.5, 2.4.6). On grids, the inverse of the interpolation matrix has a sharp bound in terms of the symbol φ̂ (Thm 3.5.1). The multiquadric's smallest eigenvalue on a finite grid "decreases exponentially to zero" as its parameter c grows (Sec 1.5, Table 4.1). That is the flat-kernel ill-conditioning. In the part read, there is no nonsingularity theorem for inverse multiquadrics; the text defers them to Ch 7, which I did not read.
- MAPS. Section 1.3 (invertibility versus conditioning).

**K7. arXiv 1210.1563, S. Agapiou, A. M. Stuart, Y.-X. Zhang, "Bayesian Posterior Contraction Rates for Linear Severely Ill-posed Inverse Problems".** Depth: PART (summary of Secs 1 to 5).
- SAYS. Data d = Lu + η with L compact and injective, and singular values ≍ exp(−s j^b) (Assumption 2.1). The backward heat equation is cited as the case b = 2 (Introduction); the worked example is a Helmholtz Cauchy problem (Sec 5). With a Gaussian prior, the posterior mean is the Tikhonov–Phillips solution of ½‖d − Lu‖² + (λ/2)‖u‖²_{C₀} (Sec 2.2, Eq 2.8). Contraction is only logarithmic in the noise level, at rate (ln n)^{−γ/b} for a suitable prior scaling, γ being the truth's smoothness (Thm 4.3, Eq 4.30, Rem 4.4). The analysis assumes the forward, prior and noise operators commute (Assumption 2.1).
- MAPS. What can be inverted when a kernel smooths strongly (sections 1.3 and 2.1).

**K8. arXiv 1712.06136, K. Fabian, L. V. de Groot, "A uniqueness theorem in potential theory with implications for tomography-assisted inversion".** Depth: PART (summary of Secs 1 to 4).
- SAYS. Classical non-uniqueness: a charge distribution inside a sphere is not determined by the potential on or outside it, because an equivalent surface charge gives the same exterior field (Sec 1, citing Kellogg). Nested balls with opposite-sign charges can give no exterior signal (Sec 2). Densities orthogonal to all harmonic functions generate no field (Sec 2, citing Zhdanov). The theorem: if the sources lie in known, pairwise disjoint compact regions (with a simple-connectedness condition), the boundary data determine the potential of each region separately (Sec 3). That is uniqueness per region, not of the density within a region. Stability is argued qualitatively; numerical inversion "can still be ill-conditioned" (Sec 3.1). The theorem assumes data over the whole boundary; there is no result for finitely many points (Sec 3.1).
- MAPS. C-047 item 2 (section 1.3).

**K9. arXiv 1603.07584, R. Pena, X. Bresson, P. Vandergheynst, "Source Localization on Graphs via l1 Recovery and Spectral Graph Theory".** Depth: PART (summary of Secs 1 to 3).
- SAYS. One snapshot of heat diffusion e^{−θL}x on an undirected weighted graph, with x sparse (Sec 2, Eq 1). x and θ are recovered jointly by minimising γ‖x‖₁ + (α/2)‖A_θ x − b‖² with alternating steps (Eqs 2, 3). The problem is non-convex and depends on the starting point. There are no theorems, only experiments. Accuracy depends strongly on θ and on how the graph was built (Secs 3.1 to 3.3). Summary's quotation: "the overall optimization problem non-convex and initialization-dependent" (Sec 1).
- MAPS. Recovering sources at fixed places from a diffused field (section 2.1).

**K10. arXiv 2006.13198, A. Canatar, B. Bordelon, C. Pehlevan, "Spectral Bias and Task-Model Alignment Explain Generalization in Kernel Regression and Infinitely Wide Neural Networks".** Depth: PART (summary).
- SAYS. Mercer decomposition with respect to the data distribution (Eq 3). A generalisation-error formula for kernel regression with ridge λ through a self-consistent κ (Eq 4). Per-mode error E_ρ ∝ κ²/(κ + Pη_ρ)² (Eq 15). Modes with larger kernel eigenvalue are learned with fewer samples (Eq 5, "spectral bias"). Target components with zero kernel eigenvalue, or outside the RKHS, act as noise. The method is the replica method with a Gaussian approximation, derived for large samples but matching experiments at finite P.
- MAPS. What a kernel smooths away, and what a penalty cannot recover (section 2.1).

**K11. arXiv 1103.1625, J. M. Phillips, S. Venkatasubramanian, "A Gentle Introduction to the Kernel Distance".** Depth: PART (summary).
- SAYS. D²_K(P,Q) = κ(P,P) + κ(Q,Q) − 2κ(P,Q), the RKHS distance between the summed embeddings (Sec 1, Eq 1; Secs 4.3, 5.2). It is a pseudometric for a positive definite kernel, and a metric only under a further condition (Secs 1, 4.2). For single points with K(p,p) = 1, the distance is √(2 − 2K(p,q)) (Sec 2.1). The distance depends on the chosen K (Sec 2.2).
- MAPS. Whether lengths in the lifted space mean anything (section 1.1).

**K12. arXiv 1908.11775, Y.-H. H. Tsai, S. Bai, M. Yamada, L.-P. Morency, R. Salakhutdinov, "Transformer Dissection: A Unified Understanding of Transformer's Attention via the Lens of Kernel".** Depth: PART (summary of Secs 2, 3).
- SAYS. Attention is written as a kernel smoother: a weighted sum of values, each weight a query–key kernel score divided by the sum of scores over the allowed keys (Def 1, Eq 2). The paper does not use the name Nadaraya–Watson. The original kernel is asymmetric because the query and key maps differ (Eq 3). The paper says a rigorous kernel should be symmetric and positive semi-definite, but allows kernels that are neither (Sec 2.2.2, footnote 2). Experiments compared linear, polynomial, exponential and RBF kernels, each in symmetric and asymmetric form (Sec 3.2, Table 2). The linear kernel did not converge. RBF and exponential were best, and symmetry made little difference. The paper presents this as a formulation ("can be seen as"), not an identity.
- MAPS. Section 2.3.

**K13. arXiv 2006.16236, A. Katharopoulos, A. Vyas, N. Pappas, F. Fleuret, "Transformers are RNNs: Fast Autoregressive Transformers with Linear Attention".** Depth: PART (summary of Secs 3, 4).
- SAYS. Generalised attention is V'_i = Σ_j sim(Q_i,K_j)V_j / Σ_j sim(Q_i,K_j), and the only requirement on sim is non-negativity (Eq 3, Sec 3.2). Softmax corresponds to the exponential kernel, whose feature map is infinite-dimensional. A finite feature map φ (elu + 1) makes the cost linear (Eqs 4 to 7). The causal form is a recurrent state update (Eqs 8 to 20). Performance is "similar", and softmax is better on one speech task.
- MAPS. Section 2.3.

**K14. arXiv 2008.02217, H. Ramsauer, B. Schäfl, J. Lehner, P. Seidl, M. Widrich, T. Adler, L. Gruber (and others), "Hopfield Networks is All You Need".** Depth: PART (characters 0 to 100 000).
- SAYS. The energy is E = −lse(β, Xᵀξ) + ½ξᵀξ + const (Eq 2), with update ξ_new = X softmax(βXᵀξ) (Eq 3). The update is a concave–convex procedure: the energy converges (Thm 1), steps shrink, and limit points are stationary points, possibly saddles (Thm 2). Capacity is exponential in dimension for random patterns on a sphere (Thm 3). There is one-step retrieval and exponentially small error under separation conditions (Thms 4, 5). There are three kinds of fixed point: a global average, metastable averages over subsets, and single patterns, depending on separation and β. Transformer attention is one step of this update with learned projections and β = 1/√d_k (Eq 10).
- MAPS. Section 2.3.

**K15. arXiv 2211.15661, E. Akyürek, D. Schuurmans, J. Andreas, T. Ma, D. Zhou, "What learning algorithm is in-context learning? Investigations with linear models".** Depth: PART (characters 0 to 100 000).
- SAYS.
  - **Constructions.** A transformer with softmax attention and GeLU layers can, by construction, perform one gradient step on the ridge objective (Thm 1, O(d) width) or one Sherman–Morrison update towards closed-form ridge (Thm 2, O(d²) width). n examples need O(n) layers (App A, B).
  - **Experiments.** These are on synthetic linear regression only (Secs 2.3, 4.2). The trained models match ordinary least squares without noise and Bayes-optimal ridge with λ = σ²/τ² with noise (Sec 4.3, Eq 19, Figs 1 to 3). They pass through "algorithmic phases" with depth.
  - **Limits stated.** The constructions show capacity, not learning. Extending to language models is future work. Summary's quotation: "learners may rediscover standard estimation algorithms".
- MAPS. Section 2.3.

**K16. arXiv 2305.12766, C. Han, Z. Wang, H. Zhao, H. Ji, "Understanding Emergent In-Context Learning from a Kernel Regression Perspective".** Depth: PART (summary).
- SAYS. If pretraining data are a mixture of hidden-Markov tasks, tasks are distinguishable, and demonstrations are i.i.d., the Bayesian predictive on a prompt is close to a normalised kernel-weighted average of demonstration labels, with a bound that keeps a non-vanishing term (Thm 1, Eqs 4 to 6). The kernel is an inner product of transition-based representations, not a Gaussian. The paper calls the link to attention a "loose analogy" (Sec 4.1). On one 6-billion-parameter model, the best single head's attention-weighted label average reconstructs predictions up to 89.2% of the time on one task, and about 70 to 80% on most others (Secs 5.1 to 5.5). Summary's quotation: "Our theory provides a partial explanation" (Sec 4.2).
- MAPS. Section 2.3.

**ABSTRACT only (API result).**
- 1205.1928 (Dinuzzo, Schölkopf): a family of regularisation functionals has a linear representer theorem if and only if the regulariser is a non-decreasing function of the norm.
- 1903.00687 (Unser): a representer theorem for Banach-space regularisation, covering inverse problems and learning.
- 0807.0093 "Graph Kernels" (authors not in the API result): connects diffusion kernels and regularisation on graphs. The ar5iv rendering failed (a conversion error, not a refusal), and I did not open it by any other route.
- 2106.01506 (Wright, Gonzalez): dot-product attention as kernel learning on a pair of Banach spaces with an indefinite, asymmetric kernel, with a representer theorem for these "binary" kernel machines. The ar5iv rendering failed, and I did not open it by any other route.
- 2212.07677 (von Oswald et al.): by construction, one linear self-attention layer equals one gradient step on a regression loss, and trained models resemble it.
- 2102.11174 (Schlag, Irie, Schmidhuber): linearised attention is equivalent to fast-weight programmers and has a memory-capacity limit.
- 2202.04557 (Millidge et al.): associative memories as similarity, separation and projection.
- 1103.2692 (Knapik, van der Vaart, van Zanten): posterior contraction for linear inverse problems depends on how smooth the prior is compared with the truth; smoother priors give credible sets with zero coverage.
- 1910.14067 (Barthelmé, Usevich) and 2201.01074 (Barthelmé, Amblard, Tremblay, Usevich): kernel matrices and Gaussian-process regression in the flat limit; the latter notes Gaussian-process regression "is also known as kriging".
- 2202.07365 (Siviero, Chautru, Clémençon): simple kriging analysed as finite-sample learning on a random field whose covariance is unknown.
- 1611.01456 (Thanou et al.) and 1803.02553 (Egilmez, Pavez, Ortega): learning a graph and its heat-diffusion kernel from signals.
- 2202.03348 (Tomasini, Sclocchi, Wyart): when the spectral-bias prediction for KRR fails on low-dimensional data.

---

## 1. Item A3: kernel methods (the lift, the kernel trick, the RBF kernel, "relations replace coordinates")

### 1.1 What the method is

**Objects.** A kernel is a choice of similarity k(x, y) between objects. It is positive definite if every Gram matrix it makes is positive semi-definite (K1 Def 2.1). Such a kernel is exactly an inner product ⟨φ(x), φ(y)⟩ in some Hilbert space (K2 Sec 1). That space is the unique RKHS of k, up to isometry (K1 Rem 2.8; K2 Thm 2.2.5), and φ(x) = k(·, x) is the canonical lift, possibly infinite-dimensional (K1 Rem 2.7). "The kernel trick" is computing k directly instead of φ (K2 Sec 2.1). On ℝ^d, Bochner's theorem says a translation-invariant ψ(x − y) is a kernel if and only if ψ is the Fourier transform of a non-negative measure (K2 Thm 2.1.3). The RBF (Gaussian) kernel qualifies, its spectral measure has full support, and its Gram matrices on distinct points are strictly positive definite (K2 Sec 2.1; K6 Sec 1.5). A linear or polynomial kernel keeps only a few moments of what it embeds (K2 Example 3.1.4).

**Main guarantees.**
- Representer theorem: a fit penalised by an increasing function of the RKHS norm lies in the span of the k(·, x_i) (K1 Thm 3.4; 1205.1928 ABSTRACT).
- The minimum-norm interpolant is unique, and components orthogonal to that span are invisible to the data (K1 Thm 3.5).
- With a full-support kernel, the embedding of a distribution determines it (K2 Sec 2.1).

**What inner products alone determine.**
- DERIVED. A Gram matrix fixes the lifted points up to an isometry of the feature space. That is the finite form of K2 Thm 2.2.5, and it is linear algebra.
- So lengths and angles in the lifted space are well-defined once the kernel is fixed: ‖φ(x) − φ(y)‖² = k(x,x) + k(y,y) − 2k(x,y) (K11 Sec 2.1), and cos∠ = k(x,y)/√(k(x,x)k(y,y)).
- They are the kernel's lengths and angles, not the data's (JUDGMENT). For a Gaussian kernel every lifted point has unit length. Because k > 0, every angle between two lifted points is below 90°, and every lifted distance is below √2 and saturates there: two places far apart look equally far whatever their real separation. Changing the width changes every length and angle (K11 Sec 2.2).

**How this fits the earlier geometry finding (JUDGMENT).** The placement sweeps found that representations learned under inner-product scoring are pinned only up to an invertible linear map, so lengths and angles mean nothing there (`../20261111-placement-methods/FINDINGS.md`, table row 3). Kernel methods differ: there the analyst fixes the inner product, so lengths and angles are defined, but they are defined by the analyst's choice. Either way, no angle read in a lifted space is evidence about any angle in the theory. Separately, nothing may be built on an angle taken from A (W-091).

**Failure modes.**
- **Not every similarity is a kernel.** exp(−λd²) is positive definite for every λ only on flat spaces (K3 Thms 1, 2). With shortest-path distance on a graph it gives Gram matrices with negative eigenvalues (K3 Sec 5), and graph distance in a stationary kernel is "typically" not a valid covariance (K4 Sec 1).
- **p-norms.** Distance matrices in p-norms with p > 2 can be singular (K6 Thms 2.4.5, 2.4.6).
- **Flat kernels.** As the kernel flattens, matrices become badly conditioned (K6 Sec 1.5; 1910.14067 ABSTRACT).
- **No systematic rule** for choosing the kernel or its width (also `sweep-spectral.md` S1 Secs 8.1, 9).

**"Relations replace coordinates" (JUDGMENT, from the above).**
- **Loose as stated.** For an RBF kernel, the relation is computed from the input coordinates (a function of |x − y|). What the trick removes is the lifted coordinates, not the input ones. If the kernel's form is known, the Gram matrix gives back every pairwise distance by inverting the profile, and hence the points up to a rigid motion (classical multidimensional scaling; recalled, not opened). Here the relations encode the coordinates rather than replace them.
- **Where relations really do replace coordinates** is in kernels built from links alone, such as e^{−tL} or (I + βL)^{−1} on a graph (K4, K5).
- **What the coordinates read from such a kernel are.** Kernel principal components of e^{−tL} are the Laplacian eigenvectors scaled by e^{−tλ/2}. Those are the diffusion-map coordinates of the spectral sweep (S2, Eq 11), up to normalisation (DERIVED). So on a graph, A3's coordinates are the spectral sweep's and inherit all its ambiguities: sign, basis within a repeated eigenvalue, scale, and an imposed origin (kernel PCA centres the lifted points). Section 3 of `sweep-spectral.md` applies unchanged.
- **One further exact link (DERIVED).** For a reversible chain, Σ_z p_t(x,z)p_t(y,z)/π(z) = p_{2t}(x,y)/π(y). So the diffusion distance at time t (spectral sweep S2, Eq 7; S8, Eqs 6, 7) is exactly the kernel distance of K11, taken for the positive definite kernel p_{2t}(x,y)/π(y). Diffusion and kinetic maps are kernel methods in the strict sense, with the law's own propagator as the kernel.

### 1.2 What it would need from an application

It needs a set of objects and a kernel on them. For fixed places there are two possibilities.
- **A kernel computed from each place's record** (for instance a Gaussian on its series of amounts). Then the kernel describes similarity of readings, not the theory's links. This is the same caution as the spectral sweep's "which operator" check.
- **A kernel computed from the theory's own objects.** The theory can supply four: the places' positions in their half-plane (C-041 coordinates r, h, d); the links and rates of a law on fixed places (C-046); the profile of separation in C-047; and the inward kernel from places to patches in C-044's encoding. Section 1.3 shows that each of the last three is, or contains, a kernel in a sense that has to be stated precisely.

### 1.3 Where it meets the records

**C-047 (what the outside can learn of the inside).** RELATED, and SPECIAL CASE when the profile is a kernel in the strict sense.

- **What "a positive kernel of separation" means in the record.** The Lean hypothesis is that the profile is positive-valued, k(s) > 0 for s ≥ 0 (`reading_pos`), not positive definite. `exists_hidden` holds "for any kernel" (`FieldReadings.lean` header). None of items 1 to 4 uses positive definiteness, so kernel theory adds nothing to their proofs.
- **What changes if the profile is positive definite.** Only then can kernel theory say more.
  - The instance in the module is 1/(1+s²) on ℝ³. Its Fourier transform on ℝ³ is (recalled, not checked in a source) proportional to e^{−|ω|}/|ω|. That is non-negative with full support, so by Bochner (K2 Thm 2.1.3) the profile gives a positive definite kernel on ℝ³ (DERIVED from a recalled transform).
  - A Gaussian profile qualifies too (K6 Sec 1.5).
  - A box-shaped or otherwise positive-but-oscillating-spectrum profile need not.
  - So whether C-047's field is an RKHS object depends on which profile is meant. The record leaves it free.
- **Item 2 (hidden by counting) in RKHS language: SAME fact, restated (DERIVED).**
  - The field is f = Σ_i w_i k(·, q_i).
  - A reading at place P_a is ⟨f, k(·, P_a)⟩.
  - A hidden change is a change of the field orthogonal in the RKHS to span{k(·, P_a)}. The readings fix only the projection of the field onto the span of the reading places' lifts.
  - This is the picture behind K1 Thm 3.5, with the reading places as the "data" and the inside points as the "centres".
- **What kernel theory can add to the open "recovery" line: a candidate theorem, DERIVED, not proved or sourced.**
  - The record's limits say it is not proved that the weights can be recovered with enough well-placed readings, and small numerical cases suggest they can.
  - Kernel theory gives the start of a proof. For a strictly positive definite kernel, the functions k(·, q_i) at distinct inside points are linearly independent, because their Gram matrix is invertible (K6 Sec 1.5 for the Gaussian).
  - If the profile is also real-analytic (Gaussian; 1/(1+s²)), linear independence on ℝ³ carries over to any open set of outside places, by the identity theorem (recalled).
  - So det[k(P_a, q_i)] with n places is a real-analytic function of the places that is not identically zero, and it vanishes only on a set of measure zero.
  - Conclusion: with the inside positions known, almost every choice of n outside places determines the n weights.
  - This is a sketch for `alpha-trion`, not a result. It needs positive definiteness and analyticity, which item 2 does not assume.
- **Uniqueness is not stability.** The cross matrix [k(P_a, q_i)] is not a Gram matrix, so positive definiteness says nothing about its conditioning. For smooth kernels, related matrices are ill-conditioned when the kernel is flat relative to the spacing (K6 Sec 1.5; 1910.14067 ABSTRACT). Recovering sources through a strongly smoothing operator is severely ill-posed, with only logarithmic rates of recovery as noise falls (K7 Thm 4.3).
- **JUDGMENT.** If the readings carry noise, being able to recover the weights in exact arithmetic says little about recovering them from real records. Expect error to grow quickly as the inside points crowd together compared with their distance from the places. This is a sharpening the record does not have.
- **Structural non-uniqueness.** For a potential-type kernel and a continuous inside (a density rather than finitely many points), the field outside does not determine the inside even with readings everywhere outside: equivalent surface charges, and densities orthogonal to harmonic functions (K8 Secs 1, 2).
- **JUDGMENT.** C-047's assumption of finitely many weighted points is doing real work. If an application modelled the inside as a continuum, item 2's "more points than places" would understate the problem, because the non-uniqueness would no longer be a matter of counting.
- **Known supports.** K8's theorem (known, disjoint source regions give uniqueness per region, with stability not quantified) has the same form as the record's numerical remark that, with positions known, one slice recovered the weights: RELATED.
- **Item 4 (mirror).** A radial kernel is invariant under rigid motions, so every kernel method on readings inherits the mirror blindness: SAME symmetry fact.
- **What breaks if separation is measured another way.** The record uses Euclidean separation. If an application measured separation along the lattice or on the cone's surface, a Gaussian profile would in general not be positive definite (K3 Thm 1, Sec 5; K4 Sec 1). None of the kernel-theoretic additions above would then hold. The record's own items 1 to 4 would still hold, since they need only positivity.

**C-046 (expression on fixed places): its balanced law defines a positive definite kernel on the places. RELATED, with an exact core (DERIVED).**
- **Setting.** Write the linear law as rates Q between places with settled pattern π. In C-046, π ∝ e^{βΦ} (item 4), and π is uniform under item 5.
- **The kernel.** Balance (detailed balance) says π_i Q_ij = π_j Q_ji. Then Π^{1/2} Q Π^{−1/2} is symmetric, and the matrix Π e^{tQ} (entries π_i [e^{tQ}]_ij, the joint flux over a lag t) is symmetric with eigenvalues e^{−tκ_j} > 0 on a connected set. So it is a strictly positive definite kernel on the places for every t > 0.
- **The field that only eases passage (item 5).** Rates are symmetric and π is uniform, so this is exactly the graph diffusion kernel e^{−tL} of K4 (Eqs 12, 15) and K9 (Eq 1), with the law's rate matrix as −L. SAME, relabelled.
- **The converse.** If Π e^{tQ} is symmetric for every t, then differentiating at t = 0 makes ΠQ symmetric, which is detailed balance. So **"the law's propagator is a symmetric kernel" is equivalent to "the law is balanced"**. A driven law's propagator is not a symmetric kernel and has no RKHS. Neither does attention's asymmetric kernel (section 2.3).
- **This is the spectral sweep's balance test in kernel language.** `sweep-spectral.md`, prediction 5, tests for a symmetric lagged covariance. The new part is positivity of the spectrum at every lag (prediction A3-1 below).
- **What the kernel smooths away.** e^{−tL} damps each eigenvector by e^{−tλ}, and (I + βL)^{−1} by 1/(1 + βλ) (K4 Eq 21; K5 Eq 2). Only the eigenvalue-zero mode passes untouched. That mode is C-046 item 6's settled pattern (constant under item 5, π in general). So item 6 is the statement that the kernel's only undamped direction is the settled pattern: SAME content as `sweep-spectral.md` section 2, from the kernel side.
- **What can be inverted.** e^{−tL} on a finite connected set is invertible, but its condition number is e^{tλ_max}: undoing relaxation is exponentially ill-conditioned in elapsed time, and the fastest-dying patterns are lost first. This is the finite-dimensional form of the backward heat problem K7 lists as severely ill-posed (DERIVED; K7 Introduction). JUDGMENT: any use of C-046 to infer an earlier pattern of expression from a later one can recover only the slow patterns.

**C-042 (the medium) with C-046: uniform removal turns the law's kernel into a Green's function. RELATED (DERIVED).**
- **The C-042 side.** C-042 item 3 proves that removal at the same rate on both headings factors out, as e^{−γd} times the smearing law. In continuous time, uniform removal adds −γI to the generator, which commutes with everything.
- **The kernel.** Integrated over time, the response is ∫ e^{−γt} e^{−tL} dt = (γI + L)^{−1}. That is the regularized Laplacian kernel of K5 (Sec 4.2, Laplace transform of the heat kernel; β = 1/γ) and the Matérn kernel with ν = 1 of K4 (Eq 12).
- **Its properties.** It is the steady state of "relax on links, lose a fixed fraction everywhere, be fed at sources": u = (L + γI)^{−1} s. On a connected set it is positive definite, with non-negative entries and rows summing to 1 after scaling (K5 Sec 4.4, forest theorem). Strictly positive entries follow from connectivity (DERIVED from the forest counts).
- **The continuum analogue.** In ℝ³ the same operator (γ − Δ)^{−1} has kernel proportional to e^{−√γ r}/r, the screened potential (recalled).
- **JUDGMENT: the bearing on C-047.** A field generated by inside sources and carried by a balanced relaxing law with uniform removal would be a C-047 field whose profile is this Green's function. That profile is positive-valued, so C-047 items 1 to 3 apply, and it is positive definite, so the kernel additions above apply. This joins three records (law C-046, removal C-042, field C-047) into one object.
- **Where it breaks.**
  - It applies only if the medium runs through the region that holds the inside points. C-047's limits say whether the inside acts through space, through the surface, or both is open and Will's, and the coupling through the surface (C-040) is a different structure.
  - C-042's medium is a walk with two headings, not a relaxing law on links.
  - The 1/(1+s²) instance in the module is not this Green's function.
  - This is offered to the theorist as a candidate, not as a reading of the records.

**C-042's medium as "a kernel from a place to the surface": NOT a kernel in the strict sense.** What it gives is a transition kernel from one set (places) to another (patches). It is rectangular, not symmetric, and positive definiteness does not apply. In (position, heading) space the two-heading walk is not reversible (DERIVED; flipping the heading is needed to reverse a step), so its propagator is not a symmetric kernel.

Restricted to totals, at a = 1/2 it is plain averaging (C-043 item 6). Its n-step matrix on a line is symmetric, but its eigenvalues cos(θ)^n are negative for odd n at some frequencies, so it is positive semi-definite only at even n (DERIVED). C-042 item 5 (smoothing never raises Σφ) is the majorization property of mass-conserving averaging. That is not a kernel-method theorem; note that it needs the step to conserve mass (columns summing to 1), not just rows summing to 1. A Nadaraya–Watson average (section 2.3) normalises rows only.

**C-044 (the loop): the round trip, as encoded, is a Gram matrix of places lifted into the space of patches. SAME (with a relabelling); new consequences DERIVED.**
- **The encoding is a Gram kernel.** The Lean F4 encoding is `loopM K w ρ x y = Σ_s K x s · w s · ρ s · K y s`, with K the inward kernel from place x to patch s. That is ⟨φ(x), φ(y)⟩, where φ(x)_s = K(x,s)√(w_s ρ_s): each place is lifted to its weighted landing profile over the patches, and the round trip is the inner product there. `loopM_quad` is the proof that this Gram matrix is positive semi-definite.
- **Item 8 in kernel terms.** C-041 item 5 (strips in different directions share no surface) makes the lifts of places in different directions orthogonal. So the kernel is block-diagonal by direction, which is C-044 item 8 in kernel terms.
- **Item 7 in kernel terms.** Lowering ρ lowers the kernel in the order of quadratic forms (`loopM_quad_mono`).
- **New 1, eigenvalues in order.** The record says that "every characteristic value, in order (Courant–Fischer)" is not proved. Once the order of quadratic forms is proved, Weyl's monotonicity theorem gives every eigenvalue in order (recalled; no source opened). The step from the proved order to the full ordering is standard matrix theory and could be formalised.
- **New 2, the patch-side computation.** The non-zero eigenvalues of ΦΦᵀ (places × places) equal those of ΦᵀΦ (patches × patches), the duality used in kernel PCA (DERIVED, linear algebra). So the switch-on value λ can be computed on the patch side. The round trip has at most as many non-zero values as there are patches lit.
- **New 3, signed patterns the surface never sees.** Sending patterns u with Σ_x K(x,s)u_x = 0 at every patch give T u = 0: the surface never sees them. This is C-047 item 2's counting fact, appearing in the loop.
  - For non-negative sending this happens only if every place that sends casts nothing, so it bears on signed perturbations, not on states.
- **Where it breaks.** All of this holds only under the reciprocal encoding (the return path is the transpose of the cast path, with weights w ρ). C-044's general results (items 4 to 6) allow any non-negative T. For those, T is not a kernel, and its leading pattern is the Perron vector, not a principal component.
- **Fit with the spectral sweep.** The spectral sweep found that "the loop's leading pattern is the counterpart of the one pattern every embedding discards". That was for a random-walk operator. Here the operator is a Gram matrix, whose leading eigenvector is its first uncentred principal component. The two statements are about different operators and do not conflict (JUDGMENT).

**C-043 (waves on the lattice).** RELATED on two points (DERIVED).
- **Item 1's split is the RKHS of an additive kernel.** The fields satisfying the lattice rule are exactly the sums F(i) + G(j). They form the space of an additive kernel k((i,j),(i',j')) = k₁(i,i') + k₂(j,j') on the two arm coordinates, plus a constant. So kernel regression with an additive kernel is the method that fits item 1's family (prediction A3-3).
- **The wave end is not a smoother.** The telegraph law's per-frequency multipliers solve z² − 2(1 − a)cos θ·z + (1 − 2a) = 0. They are complex when (1 − a)²cos²θ < 1 − 2a, and negative real for some θ with cos θ < 0. So for small a the propagator is not a positive semi-definite kernel. Kernel smoothing describes only the diffusive end of C-043's family.

**C-040, C-041, C-045: NOT** in substance.
- C-041 supplies the supports of the lifts used for C-044 (item 5) and the positions a radial kernel would use.
- C-040's ledger is bookkeeping, with no kernel in it.
- C-045 concerns one store per patch.
- A formal parallel with section 2.3 is noted there; it is not a mapping.

### 1.4 What it cannot give, and what it leaves free

- **Which kernel.** Kernel methods do not choose the kernel. Its form and width, and with them every length and angle in the lifted space, are the analyst's (K11 Sec 2.2; K3).
- **Coordinates.** A kernel gives coordinates only through kernel PCA. On a graph those are the spectral coordinates, with sign, basis, scale and origin left free (section 1.1).
- **A top point, an up direction or a 45° angle.** A positive kernel cannot place a top point or fix which way is up. It cannot produce a 45° angle that means anything, because lifted angles are set by the kernel and, for positive kernels, are all acute.
- **The inside.** A kernel cannot recover any part of the inside that lies in the null space of the readings (section 1.3). Being able to recover something in exact arithmetic does not mean it can be recovered stably.
- **Driven laws.** Kernel methods say nothing about driven laws, since a driven law's propagator is not a symmetric kernel.
- **Nothing here is activation.**

### 1.5 Predictions that could fail (stated so an application could run them; nothing was run)

- **A3-1. A balanced first-order law gives a positive definite kernel at every lag.**
  - Records: a series of amounts at fixed places, sampled at a step Δ, with a declared noise model for the amounts (as `sweep-spectral.md` prediction 5 also requires).
  - Prediction under C-046's balanced family: the estimated one-step joint-flux matrix Π e^{ΔQ} is symmetric, all its eigenvalues are positive, and its logarithm is a valid generator.
  - FAILS (for that family) if a clearly negative or complex eigenvalue appears at any lag, beyond sampling error. A negative or complex eigenvalue fits a law that carries waves, such as C-043's walk at small a, or an alternating law. A symmetric matrix with negative eigenvalues fits neither a balanced relaxing law nor a driven one.
  - What it adds to the spectral sweep's symmetry test is the sign of the eigenvalues.
  - Caveat: if C-046 is used with a step too large, it can alternate (the record allows overshoot), so the test applies to the continuous-time form or to steps small enough.
- **A3-2. Field identified, inside not.**
  - Records: readings at m outside places, with the inside modelled as n > m weighted points at stated positions under a declared profile.
  - Prediction under C-047 item 2: field readings at held-out places are predicted well from the others, while the inferred inside weights change materially across subsets of places and across penalty sizes (A4).
  - FAILS if the inferred weights are stable across subsets and penalties. Then the readings pin the inside more than counting allows, so the stated positions or profile are wrong, or the inside has fewer effective points than modelled.
- **A3-3. Additive kernel (C-043 item 1).**
  - Records: amounts at places located by the two arm coordinates.
  - Prediction where the lattice rule holds: kernel regression with an additive kernel predicts held-out places as well as a product kernel of the same family, with both kernels and their widths fixed before the outcome is seen.
  - FAILS if the product kernel is clearly better on held-out places: there is a mixed term, and the region does not follow the lattice rule.
- **A3-4. Reciprocal round trip (C-044's encoding).**
  - Records: small pushes at single places and the extra return measured at other places.
  - Prediction under the reciprocal Gram form: the estimated response matrix is symmetric (a push at x returns to y what a push at y returns to x) and has no negative eigenvalues.
  - It is block-diagonal by direction where C-041 item 5 applies.
  - FAILS if it is asymmetric or has a clearly negative eigenvalue (the return path is not the transpose of the cast path), or if it couples directions. By C-044 item 8, coupling across directions is evidence of joining through the inside.
- **A3-5. Lifted distances carry no length of the theory.**
  - Prediction: any distance or angle read from a fitted RBF kernel changes systematically with the width over a range fixed in advance.
  - FAILS (that is, the distance carries something beyond the kernel choice) only if it is invariant to the width over that range, which a Gaussian kernel can satisfy only for pairs that are very near or very far (JUDGMENT). This is a guard rather than a test of the theory.

### 1.6 Where the mapping breaks

- **Kernels of readings versus kernels of the theory.** The exact links above (C-046's law, C-042's removal, C-044's encoding) are kernels built from the theory's own links, rates and landing profiles. A kernel computed on records of readings has none of these meanings. This is the spectral sweep's "which operator" check, which applies unchanged.
- **Positive is not positive definite.** C-047's records assume a positive profile. Kernel theory needs a positive definite one, and whether that holds depends on the profile and on how separation is measured (K3).
- **A cell is a fixed place (W-090).** Kernel methods on point clouds assume sampled points. The kernels above live on fixed places and need no motion. Estimating them from records needs series of amounts at fixed places.
- **The pasted text's description.**
  - The lift may be infinite-dimensional (K1 Rem 2.7; K13). "Higher-dimensional" is loose.
  - "Relations replace coordinates" is loose for RBF kernels, which are computed from coordinates. It is accurate only for kernels built from links alone, and there the coordinates obtained are the spectral ones with all their ambiguities.
  - That the RBF kernel captures "relations" is true only relative to a chosen width.
  - Nothing in the sources read supports any claim about where these methods were used.

---

## 2. Item A4: kernel ridge regression (the lift plus a penalty; the closed form; the claimed link to attention)

### 2.1 What the method is, and regularisation as the answer to "more unknowns than readings"

**The closed form and its readings.**
- f̂(x) = k_xX (K + nλI)^{−1} Y (K1 Thm 3.4, Eq 24): the minimiser of squared error plus nλ‖f‖²_H, which lies in the span of the data's lifts by the representer theorem.
- The same formula is the posterior mean of a Gaussian process with covariance k and noise variance σ² = nλ (K1 Sec 1, Eqs 16, 24; DERIVED identification).
- Simple kriging, when the covariance is known, is this same predictor (2201.01074 and 2202.07365, ABSTRACT).
- Without noise (λ → 0), it becomes the minimum-norm interpolant (K1 Thm 3.5).
- The posterior standard deviation is the worst-case error over an RKHS ball (K1 Props 3.8, 3.10, Cor 3.11).
- In inverse problems, the same structure is Tikhonov–Phillips regularisation, and the Gaussian-prior posterior mean is its minimiser (K7 Sec 2.2, Eq 2.8).

**What the penalty assumes.**
- **The truth is small in the chosen norm.** For an RKHS norm that means smooth in the kernel's sense (K1 Rem 2.9). The assumption is stricter than the Gaussian-process reading suggests: if the RKHS is infinite-dimensional, the prior's own sample paths lie outside it with probability one (K1 Cor 4.10, Rem 3.8).
- **Fit by eigenmode.** Fitting proceeds mode by mode in the kernel's eigenbasis, high-variance modes first. Target components with zero kernel eigenvalue, or outside the RKHS, behave as noise (K10 Eqs 5, 15).
- **How fast and how honestly it recovers** depends on the prior's smoothness relative to the truth. Credible sets can have zero coverage under priors that are too smooth (1103.2692 ABSTRACT). Under exponentially smoothing operators the rates are only logarithmic (K7 Thm 4.3).

**What it cannot recover (JUDGMENT from K1 Thm 3.5 and K7; DERIVED in weight form).**
- **Setting.** C-047 item 2's situation: readings y = A w with A the m × n cross matrix, m < n.
- **Ridge picks a hidden part; it does not find one.** The ridge estimate ŵ = Aᵀ(AAᵀ + λI)^{−1}y always lies in the row space of A, so it is orthogonal to every hidden change of item 2. As λ → 0 it becomes the minimum-norm solution. So regularisation does not recover the hidden part of the inside. It sets it, to zero in the penalty's norm.
- **In Bayesian terms**, along hidden directions the posterior equals the prior: the readings say nothing there.
- **The answer to "more unknowns than readings"** is therefore a principled choice among the insides that fit the readings equally well, not information about which one holds. The penalty's norm (or the prior's covariance) is an assumption about the inside that has to be stated and defended separately.
- **Sign.** The ridge estimate can have negative weights even if every true weight is non-negative, because the penalty ignores sign. C-047 items 1 and 3 rely on non-negativity. A non-negativity constraint, or a sparsity penalty (K9, with no theorems there), can shrink the set of insides that fit. When that pins the inside down was not searched (section 6).

**Known failure modes.**
- Choice of λ and of the kernel. The paper (K10) lists a costly full eigendecomposition among its theory's limits.
- Spectral-bias predictions fail on some low-dimensional data (2202.03348, ABSTRACT).
- Kernel matrices are badly conditioned in the flat limit (K6; 1910.14067).
- Kriging needs the covariance known or estimated, and estimating it is a separate problem (2202.07365, ABSTRACT).

### 2.2 What it would need, and where it meets the records

**Records needed.** Readings at fixed places, with stated positions or links, and a kernel or covariance fixed before the outcome is seen. The theory's objects can supply the kernel in the cases of section 1.3: the law's propagator or Green's function on places, and C-047's profile if it is positive definite.

**The Gaussian-process or kriging reading of a field over fixed places.**
- If expression at places is modelled as a Gaussian field with covariance (γI + L)^{−1} or e^{−tL} (section 1.3), then kriging at an unread place is KRR with that kernel. Its error bars are the posterior variance (K1 Prop 3.10).
- RELATED to C-046 (and C-042 for the removal case). The covariance would then be the law's own Green's function, not a fitted similarity (DERIVED). Under item 5 the covariance is e^{−tL}; under a biasing field it is the π-weighted form of section 1.3.
- K4's remark that variance is set by "the return time of a certain random walk" means the prior variance at a place depends on its links (DERIVED reading). Isolated places in a star-like arrangement get different error bars from well-linked ones.
- Where it breaks: C-046 is a law for amounts, not a model of noise. A Gaussian reading needs a model of fluctuations, which is not derived (the same caveat as the spectral sweep's prediction 5).

**C-047 item 2: SAME counting fact, with regularisation as the stated rule for choosing among insides that read the same.** Section 2.1 is the mapping. What the records do not yet have is that statement plus the posterior-equals-prior reading along hidden directions. Neither contradicts the record.

**C-047's limits (recovery not proved).** RELATED. KRR or kriging does not settle recovery. It also shows that, for noisy readings, recovery fails gracefully only in the directions the readings resolve well (K7, K10).

**C-040, C-041, C-043 to C-046.** Nothing beyond section 1.3. Regularisation has no counterpart in C-040's ledger or C-045's store laws.

### 2.3 The claimed link from kernel ridge regression to attention

**What is established (from sources read).**
- **Attention's form is a normalised kernel smoother.** Each output is Σ_j k(q, k_j) v_j / Σ_j k(q, k_j) (K12 Def 1, Eq 2; K13 Eq 3). The only requirement on the similarity is non-negativity (K13 Sec 3.2). That is the form of the Nadaraya–Watson estimator. K12 does not use the name, and I opened no Nadaraya–Watson source; the identification is by form (DERIVED).
- **The kernel is asymmetric and need not be positive definite.** The query and key maps differ (K12 Sec 2.2.2; 2106.01506 ABSTRACT: "non-Mercer (indefinite, asymmetric)"). Softmax is the exponential kernel, whose lift is infinite-dimensional, and finite lifts give linear attention (K13).
- **Associative memory.** One attention step equals one update of a modern Hopfield network, which descends an energy and converges to stationary points, possibly saddles (K14 Eq 10, Thms 1, 2).
- **In-context regression.** By construction, transformers can compute gradient steps on ridge and closed-form ridge, using several layers (K15 Thms 1, 2; 2212.07677 ABSTRACT for one linear-attention layer as one gradient step). Small models trained on synthetic linear regression behave like ridge or least squares (K15 Sec 4.3). Under hidden-Markov assumptions, the Bayesian in-context predictor is asymptotically a normalised kernel average, and its link to attention is called a "loose analogy" (K16 Thm 1, Sec 4.1).

**How solid it is (JUDGMENT).**
- **Solid:** attention as a normalised, positively weighted kernel smoother. That is an identity of form, and it is the Nadaraya–Watson form.
- **Solid as a construction:** attention as one Hopfield step.
- **Not established:** that attention is kernel ridge regression.
  - KRR's weights are k_xX(K + nλI)^{−1}. They involve inverting the Gram matrix, can be negative, and depend on every pair of data points.
  - One softmax attention layer's weights are non-negative, sum to one, and involve no inversion.
  - Ridge appears only in multi-layer constructions (K15) and in synthetic linear tasks. The kernel is asymmetric, so RKHS theory (the representer theorem in K1's form, the Gaussian-process equivalence) does not apply as stated. 2106.01506 needs Banach spaces and a new representer theorem for that reason (ABSTRACT).
- **The pasted text's link, as summarised in `QUEUE.md`, is loose.** The established link is to kernel smoothing and associative memory. The link to ridge regression is a capacity result and a synthetic-task observation.

**Where it meets the records.**
- **NOT as a mapping.** Attention operates on a network's representations of tokens. Nothing in C-040 to C-047 is a token, a query or a key, and ML "attention" is not activation.
- **Two formal parallels are recorded, and neither is a shared ontology.**
  - A normalised positive-kernel average is a row-stochastic averaging step, like C-043 at a = 1/2. But it normalises rows rather than conserving mass, so C-042 item 5's "never raises Σφ" does not transfer to it (section 1.3).
  - The Hopfield update is energy descent, which cannot cycle. That is the form of C-045 item 5 ("a pure downhill flow cannot pulse").

**Prediction for the link itself (not on the theory's records).** A3-1 to A3-4 above, and A4-1 to A4-3 below, are the record-level predictions. For the attention claim, the one checkable statement found is K12's: replacing the asymmetric kernel with a symmetric one changes results little (Table 2). That claim is about language models and is no evidence about the theory.

### 2.4 What it cannot give, and what it leaves free

- **The hidden part of the inside** (section 2.1). The penalty's norm or the prior covariance is a free choice, and so is λ. If a covariance or kernel were derived from the theory's law (section 1.3), the choice would be narrowed, not removed: the law's time t or removal rate γ would still have to be given.
- **Uncertainty that holds when the prior is wrong.** Credible bands are honest only under a correctly specified prior (1103.2692, ABSTRACT).
- **For attention:** no Obelisk content, and no measure of activation.

### 2.5 Predictions that could fail (nothing was run)

- **A4-1. Calibrated error bars at fixed places.**
  - Under a Gaussian-field reading with a covariance fixed in advance (for instance the law's Green's function of section 1.3), the 90% intervals at held-out places cover about 90% of held-out readings.
  - FAILS if coverage is clearly low: the covariance or its scale is wrong. Too-smooth priors undercover (1103.2692, ABSTRACT).
- **A4-2. The penalty moves only the hidden directions.**
  - Fit the inside weights at several λ over a range fixed in advance. Decompose each change in the estimate along the singular vectors of the cross matrix A.
  - Prediction: the change is concentrated in the directions with small singular values, and the field at the reading places hardly moves.
  - FAILS if large-singular-value directions move materially. Then the fit is driven by something other than the penalty, such as model error in positions or profile.
- **A4-3. The law's own kernel against a fitted one.**
  - If C-046 (with or without uniform removal) describes the records, kriging with the law's Green's function, computed from the declared links with t or γ the only free number, predicts held-out places at least as well as a Gaussian kernel on the places' positions with its width fitted.
  - FAILS if the fitted Gaussian kernel is clearly better: the declared links or the law do not carry the field.

### 2.6 Where the mapping breaks

- The Gaussian-process reading needs a noise model for amounts, which the records do not have.
- KRR on readings is a fit, not a law. Agreement with held-out readings is not evidence that a theory law holds unless the kernel was the law's own and was fixed in advance.
- The attention link concerns language models and is not a mapping to anything on file.
- **The pasted text.** "A penalty against fitting noise" understates what the penalty does. Even without noise, it decides the part of the answer the readings do not determine (K1 Thm 3.5), and it imposes smoothness in the kernel's sense. Its "link to attention" is, on the sources read, a link to kernel smoothing (Nadaraya–Watson form) and to associative memory, not to ridge regression.

---

## 3. E6 for these methods (disregard content; measure only the geometry of the network)

**What kernels offer.** The graph kernels of K4 and K5 are content-free by construction: they are computed from links alone. They are the precise form of "measure only the geometry of the network" for this sweep's methods. Of the paste's four diagnostic questions, kernels bear on the first.

- **Hollow star or cross-linked fabric.** The diagonal of e^{−tL} or (I + βL)^{−1} measures how much a place's own signal stays with it, and K4 ties the variance to a random walk's return time. K4 Fig 1 reports lower prior variance at the centre of a star than elsewhere. The forest and resistance distances of K5 (Sec 4.3) measure how many independent routes join two places. JUDGMENT: "hollow" is a statement about few alternative routes, and resistance distance is the kernel quantity for it.
- **Frustration rising.** Not covered here; it belongs to sweep 7. A signed similarity is not a positive kernel. That a signed Laplacian measures frustration is recalled, not opened.
- **Communities phase-locked.** Kernels say nothing about phase.
- **Outside input needed to hold a shape.** Kernels say nothing directly. C-040 and the removal kernel (γI + L)^{−1} of section 1.3 give the steady pattern under constant feeding. JUDGMENT: a shape that exists only as the steady response to feeding vanishes, at the law's slowest rate, when feeding stops. That is C-046's relaxation with removal, not a kernel result.

**Where E6 breaks for kernels.** "Measure only the geometry" is not free of choice: every graph kernel has a scale (t, β, ν, κ) that decides what counts as near (K4, K5), and results depend on how the graph was built (K9 Secs 3.2, 3.3). Nothing in the theory requires a human or political domain (W-083). Any system with links between fixed places is an instance.

**Prediction (E6-1).**
- Setup: for any system with recorded links between fixed places and a later outcome per group of places, fix in advance a family of graph kernels and a range of scales.
- Prediction, if the outcome is geometric: a summary from the kernels (for instance mean resistance distance within a group, or the mean diagonal of e^{−tL}) predicts held-out outcomes better than a summary of link counts alone, and gives the same answer across the pre-set range of scales.
- FAILS if it does no better than link counts, or if the sign of its effect flips within the range.
- No claim is made about any particular kind of system.

---

## 4. Links to the spectral sweep (`../20261111-placement-methods/sweep-spectral.md`)

- Diffusion maps and kinetic maps are kernel methods in the strict sense. Their distance is the kernel distance of the law's propagator at twice the time (section 1.1, DERIVED).
- On a graph, kernel PCA of e^{−tL} gives the spectral coordinates scaled by e^{−tλ/2}. A3's "relations replace coordinates" therefore inherits section 3 of the spectral sweep (sign, basis, scale, origin, density, choice of similarity).
- The balance test there (prediction 5, a symmetric lagged covariance) appears here as "the propagator is a symmetric kernel". The new part is positivity of the spectrum at every lag (A3-1).
- The spectral sweep's finding that "C-044's leading pattern is the discarded trivial eigenvector" concerned a random-walk operator. Under C-044's reciprocal encoding, the round trip is a Gram matrix whose leading eigenvector is its first uncentred principal component. These are different operators, and the two statements do not conflict.

---

## 5. Queries run (24 of the 25-query cap), allowance

Run through `records/runs/20261111-placement-methods/em_search.py`, 12 results per query, raw JSON in `/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-activation-l2-answer-0de6a4/d37b11a3-31a7-46dc-a3c4-cd0d14939ba2/scratchpad/em-raw-s2/` (outside the repository).

1. kernel methods in machine learning review reproducing kernel Hilbert space
2. representer theorem reproducing kernel Hilbert space regularization
3. Gaussian processes and kernel methods connections and equivalences
4. diffusion kernels on graphs heat kernel graph Laplacian
5. transformer attention via the lens of kernel smoothing
6. attention as Nadaraya-Watson kernel regression
7. modern Hopfield networks attention associative memory
8. Tikhonov regularization ill-posed inverse problems source condition convergence rates
9. linear attention kernel feature map transformers are RNNs
10. transformers as non-Mercer asymmetric kernel machines
11. in-context learning transformers kernel regression estimator
12. random Fourier features shift-invariant kernels Bochner theorem
13. positive definite radial basis functions scattered data interpolation
14. ill-conditioning of Gaussian kernel matrices eigenvalue decay flat limit
15. inverse source problem non-uniqueness potential field from boundary measurements
16. kriging best linear unbiased predictor spatial Gaussian process
17. kernels on graphs regularized Laplacian Green's function regularization operator
18. distances in feature space kernel trick conditionally negative definite metric embedding
19. spectral bias kernel ridge regression learning curves eigenspectrum
20. softmax attention nonparametric kernel smoother bandwidth statistical analysis
21. gravity inversion non-uniqueness minimum norm solution depth weighting
22. Bayesian linear inverse problems Gaussian prior posterior contraction
23. softmax attention in-context regression Nadaraya-Watson kernel smoother
24. discrete Green's function graph Laplacian resolvent potential theory on networks

Allowance printed after the last call: **7909 of 10000**. The first call printed 8031. Other sweeps share the account, so the drop is not all mine.

## 6. Not covered, refusals, PDFs, conduct

**Not covered.**
- **Classic sources not opened.** None of these classic sources was opened: Aronszajn, Schoenberg, Bochner, Micchelli, Wahba, Kondor–Lafferty and Smola–Kondor on graph kernels, Nadaraya and Watson, and Kellogg. Each is cited only as restated in an opened source, or marked recalled.
- **Arguments resting on recalled facts.** Weyl's monotonicity theorem, the Fourier transform of 1/(1+s²) on ℝ³, the identity theorem for analytic functions, classical multidimensional scaling and the screened potential are all recalled, and the arguments that use them are marked DERIVED.
- **Pages that failed to render.** 0807.0093 and 2106.01506 failed to render on ar5iv and are at ABSTRACT depth.
- **Topics not searched or not read.**
  - Not searched: when a non-negativity or sparsity constraint makes an under-determined non-negative inside unique (non-negative least squares, compressed sensing).
  - Not searched: signed Laplacians and frustration.
  - Not searched: equivalent kernels and smoothing splines.
  - Searched but not read beyond abstracts: random Fourier features, kernel mean embeddings beyond K2's first third, and the in-context gradient-descent papers.
  - "Not found" is not "does not exist".

**Requests to arXiv hosts.** 21 requests, each preceded by the shared gate and made only after its grant, never in parallel:
- Robots files at arxiv.org (01:53:46Z; `Crawl-delay: 15`, with `/abs` and `/html` allowed) and at ar5iv.labs.arxiv.org (01:56:10Z; only `/log/` disallowed). Both were read with curl under the user agent "Claude-Code-agent (literature research; robots check)".
- 19 ar5iv page fetches, from 01:56:58Z to 02:19:13Z: 1807.02582 (two passes at different offsets), 0807.0093, 2010.15538, 1411.0296, 1908.11775, 2106.01506, 2008.02217, 2006.16236, 2211.15661, 1210.1563, 1712.06136, 1006.2443, 2006.13198, 1103.1625, 1603.07584, 1508.04906, 1605.09522, 2305.12766.

**Refusals.** None. Two conversion failures (not refusals) were not retried by any other route.

**PDFs.** None fetched or cached.

**Conduct, recorded as noticed.**
1. Page fetches went through the fetch tool, whose user-agent string I neither set nor see. I presented no other.
2. The gate spaces grants by 16 s. The time between a grant and the actual request varies with tool latency, so the spacing between requests reaching arXiv from all eight sweeps is close to, not guaranteed above, 15 s. This is a possible lapse shared by the design, not by any single request I can identify.
3. The key file was read only by the script. I never printed or copied it.
4. No sign-in, corpus download, acceptance of terms, spending or install.
5. I wrote only this file and committed nothing.

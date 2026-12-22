# L2: the compass encoder, against the literature

Agent-written 2026-11-09, strand L2.

**Scope.** The order's part 2: a 2-anchor encoder that places multi-feature event records on the 24-cell compass, so that N2's exact likelihood can be used. This file checks the working design (points 1 to 6) against prior work. No data were opened. Nothing was fitted. No file other than this one was written.

**How the search was done.**
- About 104 Emergent Mind queries, strand L2, all logged in `lit/em-calls.jsonl`.
- Full-text reading through alphaXiv of the relevant sections of eight papers: Recanati et al. 2018, Armstrong et al. 2021, Yu–Wang–Samworth 2014, Fanuel et al. 2016, Cucuringu et al. 2019, Bandeira–Singer–Spielman 2012, Jensen et al. 2020 (mGPLVM), and Athreya et al. 2017 (RDPG survey).
- 25 journal citations checked exactly against OpenAlex. The OpenAlex daily budget then ran out, so a few venues further down are marked "[memory, venue not verified]".

**How sources are tagged.**
- [full]: I read the section with the theorem.
- [section]: I read part of the paper.
- [abstract]: I read only the abstract.
- [memory]: I did not open the paper in this session.

---

## 1. The answer in plain words

1. **Point 1 is standard, but it changes the model.** Treating each channel as a unit and fitting full and lagged couplings by an exact, concave Bernoulli GLM likelihood is the normal method (Paninski 2004; Pillow et al. 2008; Aurell & Ekeberg 2012; Roudi & Hertz 2011; Zeng et al. 2013). The catch: the concave objective is the likelihood of the *channel* network, not of the law. It equals the law's N2 only if the channels are the cells.
2. **Point 2's theorem exists, with a condition the design did not state.**
   - Recanati, Kerdreux & d'Aspremont (2018, Thm 3.2) prove it: for a permuted symmetric circulant whose generating sequence b₀ ≥ b₁ ≥ … ≥ b_⌊n/2⌋ is non-increasing, the 2-D Laplacian embedding puts the items on a circle, equally spaced and in the latent cyclic order.
   - The monotone condition is what makes the k = 1 pair the leading nontrivial pair (their Prop C.5). With a negative (antiferromagnetic) symmetric weight, the leading pair would be another mode, not k = 1.
3. **"The phase of a Hermitian eigenvector" is subtler than the design says, and one version is wrong for the compass.**
   - With the pure Hermitian form i(J − Jᵀ) (Guo & Mohar; Cucuringu et al.), a directed 24-ring has eigenvalues −2·w_K·sin(2πk/24). The largest in size is at k = 6, a mode that winds six times. It is not k = 1.
   - With the magnetic Laplacian (Fanuel et al.), the charge must be about 1/24 to put k = 1 lowest. Their suggested charges (1/4, 1/3, 2/5) are wrong for this ring.
   - With H = S + iK, which mode leads depends on the ratio w_K/w_S.
4. **The safer split.** Take the order from the symmetric part, which is k = 1 for any cooperative S. Then read the loop's direction as the net circulation of K along that order. On a cycle graph, that circulation is the harmonic part of the Hodge decomposition (Jiang, Lim, Yao & Ye 2011).
5. **Point 3 is right, and it is elementary.**
   - A symmetric similarity fixes the cyclic order only up to the dihedral group: rotation and reflection (Armstrong et al. 2021, Prop 3.8 and §5.5). This matches N5.
   - Two anchors at angles a ≠ b fix both, unless b − a = 180°. The reflection through the axis of a sends b to 2a − b, which equals b exactly when b − a is 0° or 180°.
   - So antipodal anchors (0° and 180°) do not break the reflection. Your design already says this.
6. **The gauge you are fixing is the same one other fields fix after fitting.**
   - mGPLVM on rings (Jensen et al. 2020, App. F) states that its fit is invariant to a global translation and a reflection, and aligns to ground truth afterwards.
   - The RDPG survey (Remark 1) calls this "inherent nonidentifiability" up to an orthogonal matrix.
   - Using anchors to fix it *inside* the fit is a natural step. I did not find it done for a chiral ring.
7. **Point 4 (the delay ruler) works, but it does not see direction and it needs moment time.**
   - The matrix of ring distances is strictly circular Robinson in Armstrong et al.'s sense. Their exact O(n²) algorithm recovers the order from it up to rotation and reflection.
   - The retarded read is symmetric in distance, so the ruler cannot see the loop's direction.
   - It needs lags resolved in moments. Calendar bucketing (part 1 of the order) aliases those lags.
8. **Point 5, the half-cell criterion, is in the literature exactly.**
   - Recanati et al. Lemma D.2: a point within sin(π/n) of its circle point is within π/n in angle, which is half a cell.
   - Their Prop D.3 gives exact recovery when a Davis–Kahan bound falls below that.
   - The gap that matters is min(λ₁, λ₂ − λ₁) of the Laplacian. That is the gap to *both* neighbours of the k = 1 pair, not only to k = 2.
   - For a nearest-neighbour 24-ring the gap is only 0.068·w_S. So the condition is demanding.
9. **The real obstacle is that channels are not cells.**
   - Many categorical channels share a cell, sit between cells, or mix cells. The population-optimal channel J is then a projection of a hidden-cell law (Dunn & Roudi 2013), not a permuted circulant.
   - Recanati's theorem then no longer applies. Armstrong et al.'s large-n result (positions drawn at random on a circle) is the closer model.
10. **Point 6 (the "compass exists" test) is a sound idea, but the plain chi-square reading of the likelihood ratio is not valid.**
    - The circulant null carries a permutation learned from the data. The unconstrained alternative has C² × (number of lags) couplings.
    - Wilks' theorem fails in both ways: the permutation is a non-regular nuisance, and with many parameters the ratio is a rescaled chi-square (Sur, Chen & Candès 2017).
    - Learn the order on one stretch of the record and test on another, or calibrate by simulating from the fitted law.
11. **Novelty, in my honest read.** Each part is known on its own. The combination is not something I found: an exact kinetic-Ising GLM, then seriating the fitted couplings onto a chiral ring, a delay ruler from lagged couplings, and two-anchor gauge fixing that identifies the sign of the chiral weight. The closest prior work is Recanati et al. 2018 plus Fanuel et al. 2016 on similarity matrices, and Chaudhuri et al. 2019 and mGPLVM on neural rings, which both fix the gauge only after the fit.

---

## 2. Topic by topic

### 2.1 Kinetic Ising and GLM network inference

**Established results.**
- **Exact likelihood and concavity.**
  - For a Bernoulli or Poisson GLM with a canonical link, η linear in the parameters, the log-likelihood is concave. Paninski (2004) proves this for cascade point-process encoding models, under a convex and log-concave nonlinearity [memory; citation exact in OpenAlex].
  - Pillow et al. (2008) fit full coupling filters to a complete retinal population by maximum likelihood [memory; citation exact].
  - For logistic σ this is N2 itself.
- **Kinetic Ising inference.**
  - Roudi & Hertz (2011, PRL 106:048702; arXiv 1009.5946): an exact iterative inversion for the synchronously updated, asymmetric SK model, plus nMF and TAP approximations that use equal-time and one-step-delayed correlations [abstract].
  - Mézard & Sakellariou (2011, J. Stat. Mech. L07001; arXiv 1103.3433): mean field that is exact for the fully asymmetric SK model [abstract].
  - Zeng, Alava, Aurell, Hertz & Roudi (2013, PRL 110:210601; arXiv 1209.2401): maximum likelihood for asynchronous updates [abstract]. The law updates synchronously (Little), so the Roudi–Hertz and Mézard–Sakellariou setting is the one that matches.
  - Aurell & Ekeberg (2012; arXiv 1107.3536): logistic regression "using all the data" beats mean field, most of all at strong coupling [abstract].
- **Hidden units.** Dunn & Roudi (2013, PRE 87:022127; arXiv 1301.7275): with hidden spins, the likelihood is a path integral over hidden configurations. Naive mean-field learning is unstable; Gaussian corrections make the hidden couplings learnable [abstract].
- **Sample complexity and identifiability.**
  - Bresler, Gamarnik & Shah (arXiv 1410.7659) learn graphical structure from Glauber dynamics [abstract].
  - Hall, Raskutti & Willett (arXiv 1605.02693) give error bounds for high-dimensional autoregressive GLMs (Bernoulli and Poisson) with lagged couplings [abstract].
  - Katselis, Beck & Srikant (arXiv 1612.06061) treat Bernoulli autoregressive processes, with mixing times and structure recovery [abstract].
  - I found no theorem specific to a ring-structured J.
- **High dimension.** Sur, Chen & Candès (arXiv 1706.01191): when p/n is not negligible, the logistic likelihood-ratio statistic is a *rescaled* chi-square, not χ² [abstract]. Sur & Candès (arXiv 1803.06964): the MLE is biased outward [abstract]. Candès & Sur (arXiv 1804.09753): the MLE stops existing past a phase transition in p/n [abstract].

**Against the design.**
- **Point 1 is supported**, with two refinements.
  - (a) The concave objective is for the channel network. It is the law's N2 only if channels are cells.
  - (b) With C channels and L lags there are C²·L couplings per moment. The Sur–Candès regime (p/n not small) starts sooner than intuition suggests, so regularisation or a structured parameterisation is needed. Note that regularising is itself fitting, under the ml-pipeline gates.
- **Point 2 is refined.**
  - If channels are noisy functions of hidden cells, the channel-level J is a marginal or effective coupling: a KL projection, in Dunn & Roudi's setting.
  - Its pattern can still be roughly circular Robinson. But it is not a permuted circulant.

### 2.2 Recovering a ring from a matrix

**Established results.**
- **Definition (Recanati et al. 2018, Def 1.2 and 3.1) [full].** A symmetric matrix is circular-R if each row is unimodal when wrapped round. C*_R is the subset of symmetric circulants A_ij = b_|i−j| (with b_k = b_{n−k}) whose sequence (b_k), k = 0 … ⌊n/2⌋, is non-increasing.
- **Theorem 3.2 (Recanati et al.) [full].** Given ΠAΠᵀ with A in C*_R, the 2-D Laplacian embedding maps the items onto a circle, equally spaced by angle 2π/n, in the circular order of Π. So sorting the angles (their Algorithm 2, after Coifman et al. 2008) solves circular seriation.
  - The proof rests on Prop C.5: the Robinson property gives ν₁ ≥ ν_m for every m ≥ 2. So k = 1 is the leading nontrivial pair.
  - The authors stress that the ν_m are "in general not sorted" without that property.
  - For even n, the k = n/2 eigenvalue is simple and the others come in pairs (Prop C.4).
- **Perturbation (Recanati et al., Prop 3.3, D.1 and D.3) [full].**
  - Let λ₁ < λ₂ be the first nonzero Laplacian eigenvalues of the unperturbed A, and H a symmetric perturbation.
  - Exact recovery up to a cyclic shift holds if min(√2·‖L_H‖₂, ‖L_H‖_F) ≤ 2^{−3/2}·sin(π/n)·min(λ₁, λ₂ − λ₁).
  - This is applied with Yu–Wang–Samworth's Theorem 2 (§2.5 below) and Lemma D.2 (the half-cell lemma).
  - *My reading:* D.1 compares rows of an orthonormal eigenvector matrix (rows of norm √(2/n)) with unit-circle points. A factor of order √(n/2) seems to be missing. Treat the constant as unverified, and use the honest form: the 2→∞ row error must be below √(2/n)·sin(π/n).
- **Strict circular seriation (Armstrong, Guzmán & Sing Long 2021, arXiv 2106.05944) [full].**
  - Definition 3.6 and Prop 3.7: a dissimilarity D is circular Robinson if and only if every row j ↦ D(i, i+j mod n) is unimodal. It is strict if every row is strictly unimodal, with at most two consecutive equal modes.
  - Prop 3.8: circular Robinson matrices are invariant under the dihedral group.
  - §5: an O(n²) algorithm, which is optimal, for strict circular Robinson matrices.
  - Lemma 5.19: besides the dihedral images, at most one arc reversal can give another Robinson ordering.
  - Theorem 6.2 (continuum): if d is continuous and strictly circular Robinson, the only bijections preserving the property are the dihedral ones.
  - Theorem 6.6: for n points drawn uniformly on the circle, under a bi-Lipschitz condition ℓ·Arc ≤ d ≤ L·Arc, the expected Kendall-tau diameter of the solution set is O(((L+ℓ)/ℓ)·log n/n).
- **Background.**
  - Atkins, Boman & Hendrickson (1998, SIAM J. Comput.): spectral linear seriation via the Fiedler vector [memory; citation exact].
  - Coifman, Shkolnisky, Sigworth & Singer (2008, IEEE TIP): the angle of the 2-D Laplacian embedding orders tomographic projections [memory; citation exact].
  - Circulant eigenvectors are Fourier modes, a standard fact (Gray; restated in Recanati et al., Prop C.4).

**Against the design.**
- **Point 2 is supported, and sharpened.**
  1. The symmetric part S = w_S(P + Pᵀ) is in C*_R only if w_S ≥ 0. The diagonal does not matter, because Laplacians ignore it.
  2. The theorem gives the cyclic order up to the dihedral group, never the direction.
  3. Lagged couplings from the retarded read give a longer-range kernel: b_d is nonzero at every distance d. If it decreases with d, it stays in C*_R and widens the gaps. So the summed lag-profile matrix may be a better input than the nearest-neighbour J.
  4. When channels are not equally spaced cells, Recanati's exactness is lost. Armstrong et al.'s random-positions model and Theorem 6.6 is the relevant guarantee, and it is combinatorial, not spectral.

### 2.3 Direction from the antisymmetric part

**Established results.**
- **Guo & Mohar** (J. Graph Theory 2017, arXiv 1505.01321): the Hermitian adjacency matrix has entry i for an arc x→y and −i for its reverse. Its eigenvalues are real, and interlacing holds [abstract; citation exact].
- **Cucuringu, Li, Sun & Zanetti** (arXiv 1908.02096) [full].
  - They use A = (M − Mᵀ)·i.
  - In the cyclic block model with k clusters, the eigenvalues of the expected cluster matrix are ρ_j = −2·sin(2πj/k)·(1 − 2η), with Fourier eigenvectors.
  - Their algorithm clusters on the projection P = Σ g·g*. That projection is real, because the spectrum is symmetric about 0, so the phase ordering is not kept.
  - The guarantee is through Davis–Kahan for Hermitian matrices (their Thm 4).
- **Fanuel, Alaíz, Fernández & Suykens** (ACHA 2018, arXiv 1606.08266) [full].
  - The magnetic Laplacian is L^(g) = D − T^(g) ∘ W^(s), with entries e^{i2πg·a_ji}·w^(s)_ij. Its lowest eigenvector is a spectral relaxation of angular synchronization.
  - Prop 1: λ₀ = 0 if and only if the edge flow is a gradient.
  - The eigenvector is defined only up to a global phase e^{iα}.
  - There is "not an established method" for choosing g. They suggest g = 1/3, 1/4 or 2/5 depending on the cycles present.
- **MagNet** (Zhang et al. 2021, arXiv 2102.11391) uses the same operator inside a graph network [abstract].
- **Hodge decomposition.** Jiang, Lim, Yao & Ye (Math. Program. 2011, arXiv 0811.1067): an edge flow splits into gradient + curl + harmonic parts [abstract; citation exact]. On a single cycle there is no curl, and the harmonic part is the net circulation.

**Against the design.** This is my own calculation with the standard circulant formulas.
- Let P be the cyclic shift, with eigenvalues ωᵏ and ω = e^{2πi/N}. Then:
  - i(P − Pᵀ) has eigenvalues −2·sin(2πk/N);
  - P + Pᵀ has eigenvalues 2·cos(2πk/N);
  - H = w_S(P + Pᵀ) + i·w_K(P − Pᵀ) has eigenvalues λ_k = 2w_S·cos(2πk/N) − 2w_K·sin(2πk/N).
- **Point 2's Hermitian variant is contradicted as stated.** The pure i(J − Jᵀ) leads with k = N/4 (6 for 24 cells), whose phases wind six times round the circle. That is the same pattern as Cucuringu's ρ_j, which is largest near j = k/4.
- **Refinement for H = S + iK.**
  - After the constant mode, the leading pair is k = ±1, split by λ₁ − λ₋₁ = 4|w_K|·sin(2π/N), which is about 1.035·|w_K| at N = 24.
  - A single complex eigenvector therefore needs that split to be large against the noise. When w_K is small, the complex eigenvector is unstable even though the real two-dimensional k = ±1 plane is stable.
- **Refinement for the magnetic Laplacian.** It works when the charge is about 1/N. Fanuel's suggested values give the wrong winding.
- **Recommended form** [reading]:
  1. Get the order from S.
  2. Read the direction as the sign of Σ_i K_{σ(i),σ(i+1)} along the recovered order: the harmonic flow.
  3. That sign is defined only relative to the recovered orientation, so it flips with the reflection. That is N5 again, and the anchors settle it.

### 2.4 Gauge fixing with anchors

**Established results.**
- **Singer** (ACHA 2011): angles are recovered from noisy pairwise offsets by the top eigenvector or by SDP, up to one global rotation [memory; citation exact].
- **Bandeira, Singer & Spielman** (SIMAX 2013, arXiv 1204.3873) [full].
  - O(d) synchronization recovers O_i from noisy O_iO_j⁻¹, and the answer is defined only up to a global group element.
  - Theorem 2.6: (1/d)·Σλ_i(L₁) ≤ ν_G ≤ 1026·d³·λ₂(L₀)⁻¹·Σλ_i(L₁).
  - O(2) contains the reflections. O(1) = ℤ/2 is the orientation (handedness) problem.
- **Fanuel et al.**: the magnetic eigenvector is defined up to e^{iα} [full].
- **RDPG** (Athreya et al., arXiv 1709.05454, Remark 1) [full]: latent positions are identifiable only up to an orthogonal W. Procrustes alignment is built into every test (Thm 12).
- **Ling** (arXiv 2008.05341): near-optimal spectral bounds for orthogonal and permutation synchronization [abstract].
- **How many anchors, in elementary terms.** On a circle with a fixed centre, the gauge is O(2) (dihedral D₂₄ on the lattice).
  - One anchor fixes the rotation.
  - A second anchor fixes the reflection if and only if it is not equal and not antipodal to the first.
  - In the plane with translation (sensor localization), three non-collinear anchors are needed [memory]. The centre here counts as a free third point, which is why two suffice.

**Against the design.** Point 3 is supported exactly, including the antipodal exception.
- The literature adds one caution: anchors are hard constraints. A wrongly placed anchor biases every angle.
- The sync literature uses many noisy anchors, or soft priors, for this reason [reading].

### 2.5 Ring structure in neural population data

**Established results.**
- **Rings and tori found in recordings.**
  - Chaudhuri, Gerçek, Pandey, Peyrache & Fiete (Nat. Neurosci. 2019): the head-direction population lies on a 1-D ring manifold in waking and sleep, parameterised by a spline [memory; citation exact].
  - Rubin et al. (Nat. Commun. 2019): the behavioural variable is recovered from neural activity alone [memory; citation exact].
  - Kim, Rouault, Druckmann & Jayaraman (Science 2017): ring attractor dynamics in the fly ellipsoid body, where anatomy gives the order [memory; citation exact].
  - Gardner et al. (Nature 2022): toroidal topology in grid-cell modules [memory; citation exact].
- **mGPLVM** (Jensen, Kao, Tripodi & Hennequin 2020, arXiv 2006.07429) [full].
  - Latents live on T¹ and other groups. Cross-validated likelihood selects T¹ over R¹.
  - App. F: the ELBO is invariant to transformations that preserve pairwise distances. On the torus that means g_k → α_k·g_k + β_k with α_k ∈ {±1}.
  - So the authors align to ground truth *after* fitting, "for ease of visualization".
- **Models.** Zhang (1996) and Ben-Yishai, Bar-Or & Sompolinsky (1995): ring-attractor models with an asymmetric (shift) component that turns the bump [memory]. arXiv 1811.07433 covers non-Hermitian ring attractors [abstract].

**Against the design.**
- Points 2 and 3 are supported. The field treats rotation and reflection as unidentifiable without behaviour or anatomy. Behaviour or anatomy plays the part of the anchors.
- None of the papers I read recovers the ring from fitted *couplings*. They work from activity (manifold methods) or from anatomy. Point 2's route through couplings is the less common one.

### 2.6 Continuous encoders onto a circle

**Established results.**
- **Spherical latents.** Davidson et al. (arXiv 1804.00891, UAI 2018): hyperspherical (von Mises–Fisher) VAEs, including S¹ [abstract; citation exact]. Xu & Durrett (arXiv 1808.10805): spherical latents in VAEs [abstract].
- **Complex rotation embeddings.** RoFormer / RoPE (arXiv 2104.09864) and RotatE (arXiv 1902.10197): features or relations rotated in the complex plane [abstract].
- **Identifiability.**
  - Khemakhem, Kingma, Monti & Hyvärinen (arXiv 1907.04809): a latent is identifiable up to a simple class (permutation and pointwise transforms) only with an auxiliary observed variable [abstract].
  - The RDPG survey and mGPLVM: any symmetry of the decoder's likelihood remains as gauge [full].
- **Physics-fixed latents.** Champion et al. (arXiv 1904.02107) learn coordinates and governing equations jointly. Physics-informed autoencoders (arXiv 1905.10866) and others [abstract].

**Against the design.**
- The design's encoder is the decoder-fixed case: the law fixes the latent dynamics. Its gauge is exactly the symmetry group of the law: rotation, plus reflection together with χ → −χ. That is N5, and the literature agrees.
- Anchors act like Khemakhem's auxiliary variable, at the level of labels [reading].
- For categorical channels, one angle per channel (λ_c·e^{iφ_c}) is the simplest von Mises-type encoder.
- **Refinement.** The N2 likelihood needs discrete cell states. Rounding angles to 24 cells makes the likelihood piecewise constant in φ. Either fix φ from the spectral step and fit only θ (concave), or marginalise, which brings back N4's hidden-state problem [reading].

### 2.7 Testing for circulant structure, and double dipping

**Established results.**
- **Circulant structure.**
  - Olkin & Press (1969, Ann. Math. Stat.): likelihood-ratio tests for a circular stationary (circulant) covariance [memory; venue not verified in this session].
  - Two-sample covariance tests (arXiv 1206.0917) [abstract].
  - RDPG semiparametric and nonparametric tests up to orthogonal transformation (Athreya et al. §5) [full].
  - Testing latent geometry in random graphs: Bubeck et al., arXiv 1411.5713 [abstract].
- **Double dipping.**
  - Gao, Bien & Witten (JASA 2022): naive tests after clustering are invalid, and they give selective p-values [citation exact; abstract].
  - Data fission (Leiner et al., JASA 2023) [citation exact; abstract].
  - Data thinning for convolution-closed families (Neufeld et al., arXiv 2301.07276) [abstract].
  - Sample splitting (arXiv 1611.05401) [abstract].
- **Non-regular likelihood ratios.** Sur, Chen & Candès (above). The look-elsewhere and nuisance-under-null literature (arXiv 1201.4604) [abstract].

**Against the design.** Point 6 is supported as an idea, with three refinements.
1. **The likelihood ratio is not χ².** The null estimates a permutation, which is discrete and present only under the null, and the alternative is high-dimensional.
2. **Split the record.** Learn σ and the anchors on one stretch and test on another.
   - In a Markov record the second stretch's conditional likelihood, given its first state, is still exact. Only the boundary state is shared [reading].
   - Data thinning does not apply to 0/1 cells: a Bernoulli cannot be split into two independent Bernoullis of the same family [reading; Neufeld et al. need a convolution-closed family].
3. **Calibrate by parametric bootstrap.** The law is a simulator, so records can be simulated from the fitted circulant law, and the whole pipeline (seriation included) rerun on each.

---

## 3. What I got wrong or missed

1. **The Hermitian eigenvector is not k = 1 in general.**
   - Pure i(J − Jᵀ) leads with k = N/4.
   - The magnetic Laplacian needs a charge of about 1/N.
   - For S + iK, the single complex k = 1 eigenvector is stable only if 4|w_K|·sin(2π/N) is large against the noise.
   - Use S for the order and K's circulation for the direction.
2. **The gap is two-sided, and small.**
   - The k = 1 plane needs min(λ₁, λ₂ − λ₁) of the Laplacian. That is the gap to the constant mode and the gap to k = 2. For a nearest-neighbour 24-ring these are 0.068·w_S and 0.200·w_S.
   - With the noise bound measured in operator norm, exact half-cell recovery needs about ‖L_H‖ ≲ 2^{−3/2}·sin(π/24)·0.068·w_S ≈ 0.003·w_S (my arithmetic, with Recanati's constants as printed).
   - That is very demanding. Lag-summed, longer-range kernels and entrywise (2→∞) bounds help. Abbe, Fan, Wang & Zhong (arXiv 1709.09565) [abstract] and Athreya et al. Thm 8 [full] give such bounds.
3. **The circulant is Robinson only if cooperative.** Point 2 needs w_S ≥ 0 and a non-increasing lag kernel. A negative weight puts another mode first.
4. **Degenerate pairs.** For even N, the modes k and N − k come in degenerate pairs. Only k = 0 and k = N/2 are simple.
   - So "the k = 1 eigenvector" of a real symmetric matrix is any vector in a two-dimensional plane, and its phase is arbitrary. That is the rotation gauge, and it is harmless.
   - A small perturbation can rotate the basis within the pair freely. Davis–Kahan is stated for the plane, not for single vectors.
5. **Non-normal J.**
   - The population circulant is normal. The estimated J is not, and its eigenvectors can be ill-conditioned.
   - Work with the symmetric part, or with iK (Hermitian, so Davis–Kahan applies), or with singular vectors (Wedin; Yu–Wang–Samworth Thm 4). Do not use the eigenvectors of J itself.
6. **Channels are not cells.** This is the largest gap.
   - With many channels per cell, channels between cells, or mixtures, the population-optimal channel J is a misspecified projection of a hidden-cell law (Dunn & Roudi), not a permuted circulant.
   - Recanati's equally spaced theorem then does not hold. Armstrong's random-position model is closer.
   - The Laplacian embedding is also distorted by uneven density of channels on the circle (the density normalisation of Coifman–Lafon diffusion maps, [memory]).
7. **The delay ruler cannot see direction, and it needs moment time.**
   - The retarded read is symmetric, so the ruler gives order up to reflection. It cannot replace the anchors.
   - Lags must be resolved in moments. In calendar-bucketed records they alias, which ties point 4 to part 1 of the order.
8. **Point 6's test needs splitting or a bootstrap,** as set out in §2.7.
9. **Recanati et al.'s perturbation scaling.** The constant in their D.1 looks inconsistent to me (§2.2). Do not cite it as written without re-deriving it.

---

## 4. Is it new?

| Design point | My read | Closest prior work |
|---|---|---|
| 1. Channel-level exact GLM with full and lagged J | Known (standard) | Pillow et al. 2008; Roudi & Hertz 2011; Aurell & Ekeberg 2012; Hall, Raskutti & Willett 2016 |
| 2. Seriate the fitted coupling matrix onto a ring (k = 1 Fourier phases) | Known as a method (circular spectral seriation). Applying it to fitted kinetic-Ising couplings appears uncommon. | Coifman et al. 2008; Recanati et al. 2018, Thm 3.2; Armstrong et al. 2021 |
| 2'. Complex or magnetic eigenvector for chirality | Known for directed graphs, with the k-mode caveat above | Fanuel et al. 2016/18; Cucuringu et al. 2019; Guo & Mohar 2017 |
| 3. Two anchors fix rotation and reflection, and then the sign of w_K | The gauge fact is elementary and known (O(2) / dihedral; Procrustes). Tying it to the sign of the Sompolinsky–Kanter weight appears new in framing, not in mathematics. | Bandeira, Singer & Spielman 2013; Athreya et al. 2017 (Remark 1); mGPLVM App. F |
| 4. Delay of the lagged coupling as ring distance | Delay estimation and localization from times of arrival are known. Pairing it with strict circular seriation of a distance matrix I did not find. | Armstrong et al. 2021 (applies exactly to a ring-distance matrix); delay-network inference (arXiv 2010.15289) |
| 5. Half-cell accuracy by Davis–Kahan against the gap | Known, nearly verbatim | Recanati et al. 2018, Lemma D.2 and Prop D.3; Yu–Wang–Samworth Thm 2 |
| 6. "The compass exists" as circulant law against unconstrained J | The framework is known (structured-covariance and latent-geometry tests). The specific test appears new. Naive Wilks is invalid. | Olkin & Press 1969 [memory]; Bubeck et al. 2016; Sur, Chen & Candès 2017; Gao, Bien & Witten 2022 |

---

## 5. Sources

**Read in full (relevant sections) [full].**
- Recanati, A., Kerdreux, T. & d'Aspremont, A. (2018). Reconstructing latent orderings by spectral clustering. arXiv 1807.07122 (preprint v1).
- Armstrong, S., Guzmán, C. & Sing Long, C. A. (2021). An optimal algorithm for strict circular seriation. arXiv 2106.05944. Venue SIMODS [memory, venue not verified].
- Yu, Y., Wang, T. & Samworth, R. J. (2014). A useful variant of the Davis–Kahan theorem for statisticians. arXiv 1405.0680. Biometrika 2015 [memory, venue not verified].
- Fanuel, M., Alaíz, C. M., Fernández, Á. & Suykens, J. A. K. Magnetic eigenmaps for the visualization of directed networks. ACHA, doi 10.1016/j.acha.2017.01.004; arXiv 1606.08266.
- Cucuringu, M., Li, H., Sun, H. & Zanetti, L. (2019). Hermitian matrices for clustering directed graphs: insights and applications. arXiv 1908.02096. AISTATS 2020 [memory, venue not verified].
- Bandeira, A. S., Singer, A. & Spielman, D. A. (2013). A Cheeger inequality for the graph connection Laplacian. SIMAX, doi 10.1137/120875338; arXiv 1204.3873.
- Jensen, K. T., Kao, T.-C., Tripodi, M. & Hennequin, G. (2020). Manifold GPLVMs for discovering non-Euclidean latent structure in neural data. arXiv 2006.07429 (NeurIPS 2020).
- Athreya, A. et al. (2017). Statistical inference on random dot product graphs: a survey. arXiv 1709.05454.

**Citation checked exactly in OpenAlex; content [memory] or [abstract].**
- Paninski 2004, Network 15, doi 10.1088/0954-898x_15_4_002.
- Pillow et al. 2008, Nature, doi 10.1038/nature07140.
- Roudi & Hertz 2011, PRL, doi 10.1103/physrevlett.106.048702.
- Mézard & Sakellariou 2011, J. Stat. Mech., doi 10.1088/1742-5468/2011/07/l07001.
- Zeng, Alava, Aurell, Hertz & Roudi 2013, PRL, doi 10.1103/physrevlett.110.210601.
- Dunn & Roudi 2013, PRE, doi 10.1103/physreve.87.022127.
- Chaudhuri et al. 2019, Nat. Neurosci., doi 10.1038/s41593-019-0460-x.
- Rubin et al. 2019, Nat. Commun., doi 10.1038/s41467-019-12724-2.
- Kim et al. 2017, Science, doi 10.1126/science.aal4835.
- Gardner et al. 2022, Nature, doi 10.1038/s41586-021-04268-7.
- Singer 2011, ACHA, doi 10.1016/j.acha.2010.02.001.
- Atkins, Boman & Hendrickson 1998, SIAM J. Comput., doi 10.1137/s0097539795285771.
- Davis & Kahan 1970, SIAM J. Numer. Anal., doi 10.1137/0707001.
- Guo & Mohar, J. Graph Theory, doi 10.1002/jgt.22057.
- Jiang, Lim, Yao & Ye, Math. Program., doi 10.1007/s10107-010-0419-x.
- Coifman et al. 2008, IEEE TIP, doi 10.1109/tip.2008.2002305.
- Gao, Bien & Witten 2022, JASA, doi 10.1080/01621459.2022.2116331.
- Sompolinsky & Kanter 1986, PRL, doi 10.1103/physrevlett.57.2861.
- Zhang 1996, J. Neurosci., doi 10.1523/jneurosci.16-06-02112.1996.
- Leiner et al. 2023, JASA, doi 10.1080/01621459.2023.2270748.
- Davidson et al. 2018, arXiv 1804.00891.
- Zhang et al. MagNet, arXiv 2102.11391 (match "likely").

**arXiv records seen through Emergent Mind [abstract].**
- 1107.3536 (Aurell & Ekeberg)
- 1410.7659 (Bresler, Gamarnik & Shah)
- 1605.02693 (Hall, Raskutti & Willett)
- 1612.06061 (Katselis, Beck & Srikant)
- 1706.01191 (Sur, Chen & Candès)
- 1803.06964 (Sur & Candès)
- 1804.09753 (Candès & Sur)
- 1709.09565 (Abbe, Fan, Wang & Zhong)
- 2008.05341 (Ling)
- 1907.04809 (Khemakhem et al.)
- 1904.02107 (Champion et al.)
- 2104.09864 (RoFormer)
- 1902.10197 (RotatE)
- 1808.10805 (Xu & Durrett)
- 1411.5713 (Bubeck et al.)
- 2112.11079 (data fission)
- 2301.07276 (Neufeld et al.)
- 1611.05401 (sample splitting)
- 1811.07433 (non-Hermitian ring attractors)
- 2010.15289 (delay-coupled link inference)
- 1201.4604 (look-elsewhere)
- 1206.0917 (two-sample covariance tests)

**Not verified in this session.**
- Olkin & Press 1969 (circulant covariance test).
- Ben-Yishai, Bar-Or & Sompolinsky 1995.
- Wedin 1972.
- The Coifman–Lafon density normalisation.
- The venues marked above.

No numbers, quotes or theorems in this file come from those unverified items, except where they are marked [memory].

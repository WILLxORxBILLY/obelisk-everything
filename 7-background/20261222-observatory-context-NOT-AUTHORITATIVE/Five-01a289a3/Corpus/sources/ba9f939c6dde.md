# One bit of hidden information with a uniform discrimination error floor

**Yes, for every pair of attainable predictive states.** The construction below gives a stationary controlled qubit with

    Cμ = ∞,     Dq = Cq = Lmin = log₂ Ind_cp = 1,
    equal-prior error ≥ 1/32 for every pair and every continuation.

All finite branches are invertible. The passive signs are iid. The drive is countable with finite Shannon entropy, 2 + log₂ 3 bits per command. There is no external memory.

The lower bound is collective. Three histories have a common average response of 1/2 to a test which accepts a specified one with probability approaching one. On the other two it approaches 1/4, never zero. This forces a full bit of mean hidden cost without any pair of attainable memories becoming perfectly distinguishable.

[Lean lemmas](Floor.lean) · [Axiom report](lean.log) · [Engine checks](engines.log) · [Scope and reproduction](VERIFY.md)

## Operational conventions

A history consists of the commands and observed outcomes. Its target is the law of every future output word under any supplied future controls. A rival gets only its current conditional quantum memory and future controls, with no transcript or retained environmental bypass. The fixed display is flat individually on every conditional preparation. For a finite D-dimensional rival the mean hidden cost is the stationary mean of log₂ D − S(σ). The comparison allows arbitrary finite D. In the exhibited qubit the display is a complementary basis, and its complete index is two by the earlier guarded diagonal inclusion formula.

The error criterion is the unconditional probability of a wrong binary decision with equal priors, given one carried system. Adaptive choice, randomization and arbitrarily long observation are permitted. Supplying fresh copies, conditioning away failures or giving the decision maker the old transcript changes the problem. The comparison includes all histories in the stationary support, and even their mixtures. It excludes qubit states that cannot occur in this process. No claim of a floor over arbitrary laboratory preparations is made.

## The geometry of the floor

Use real unit vectors in a two-dimensional Hilbert space, identifying opposite vectors. Denote a ray by x and its projector by Pₓ. All such states have display probabilities (1/2,1/2) in the basis (1,±i)/√2. Write

    d(x,y) = |det(x,y)| = √(1−|⟨x,y⟩|²).

This is trace distance for the projectors, as one sees by diagonalizing their traceless difference. Let B rotate real vectors by 120 degrees. The three centers cⱼ=Bʲ(1,0) have pairwise squared overlap 1/4 and average projector I/2. Restrict the reachable rays to the union U of three closed d-balls of radius 1/32 around the centers. These balls are disjoint.

By the triangle inequality the diameter is at most √3/2 + 1/16 < 15/16. Convex mixing cannot increase this diameter. Any strategy on a single memory gives an effect 0≤E≤I for the decision event. The difference of its acceptance probabilities is bounded by trace distance. This follows immediately by keeping only the positive spectral part of the difference of the states. Infinite transcript events obey the same bound by approximation with finite cylinders under the sum of the two laws. Therefore even the optimal decision has error at least (1−15/16)/2 = 1/32. This is a convenient certified floor, not an optimization of the constant.

## An instrument that stays in the three arcs

An input is (n,b). Choose n≥1 with probability 2⁻ⁿ, and independently choose b uniformly from 0,1,2. Inputs are iid. For setting n let v be the analyzer ray and w its perpendicular. Use a positive t<1. For real coordinates α=⟨v,x⟩ and β=⟨w,x⟩ the two unnormalized output vectors are

    K₀ x = Bᵇ(α, tβ)/√(1+t²),
    K₁ x = Bᵇ(−β, tα)/√(1+t²).

The reported bit is the branch index. Squared norms give probabilities, summing to one for every unit vector. Each matrix has nonzero determinant. Both branch probabilities are strictly positive. The value of b influences the new state but never the current outcome probability.

Where |α| and |β| are both at least m>0, each normalized branch lands within t/m of center c_b. Its Lipschitz constant in d is at most t/m². Indeed for its unnormalized matrix without the common scalar the determinant has magnitude t, and each output norm is at least m. This gives the exact distance ratio t divided by the product of the two norms. No branch merges two distinct rays.

The issue is how to make probes arbitrarily well aligned with each reachable ray without letting the rare opposite branch escape U. The following nested construction supplies the settings. It is the step that uses countably many commands.

### Selecting the menu

1. Start with D₂=U. For explicit first settings identify the real plane isometrically with the sum-zero plane in three dimensions using basis (1,−1,0)/√2 and (1,1,−2)/√6. Take v₁ proportional to (1,2,−3) and v₂=Bv₁, each with t=1/4096. The three squared center overlaps are 1/28,25/28,16/28 in some order. Both component magnitudes on U exceed 1/8, since unit representatives can be chosen within √2/32 of their centers. The twelve maps therefore preserve U and each has Lipschitz constant at most 1/64.
2. Suppose settings through n have a common compact invariant domain Dₙ containing the centers, with the sum of all branch Lipschitz constants less than one. Let Aₙ be the closure of all finite images of the centers under those maps, including the centers. It is compact and invariant under each map. It has empty interior. Indeed Aₙ equals the union of the centers and the finitely many images of Aₙ, by grouping words by their final map. Its one-dimensional Hausdorff measure is finite on the ray circle and bounded by itself times the sum of the constants. It must vanish.
3. Visit a countable basis of open intervals in the ray circle, each infinitely often. Inside the next interval pick v outside Aₙ and its perpendicular translate. This is possible because both are closed sets of zero length. On Aₙ both component magnitudes are bounded away from zero. Choose Dₙ₊₁ as a sufficiently small closed neighborhood of Aₙ *inside Dₙ*, retaining a common lower bound m>0. Each old contraction preserves this neighborhood because its image of Aₙ is contained in Aₙ.
4. Choose t small enough that t/m is below the neighborhood radius and 2⁻⁽ⁿ⁺¹⁾. Require also 6t/m² < 2⁻⁽ⁿ⁺¹⁾. The six new maps land inside Dₙ₊₁ because the centers belong to Aₙ. The total contraction budget remains below 12/64 + Σ_{k≥3}2⁻ᵏ < 1. Every map contracts by at most 1/4. This completes the induction.

The intersection K of these nested domains contains the centers and is invariant under every branch. For each fixed map invariance holds on every sufficiently late domain, hence on their intersection. The settings are dense, t tends to zero, and every actual branch remains invertible. The construction chooses the *entire* menu in advance. The controller need not know the old state to choose the settings.

## Stationary histories and unbounded classical memory

Averaging Bᵇ P B⁻ᵇ over b gives I/2 for every real pure state and hence for every real density matrix. The averaged instrument fixes I/2. Finite blocks started at I/2 thus give consistent stationary cylinder laws in both time directions. Averaging over the unobserved b at the end of each step gives I/2 even conditional on the passive signs so far. This works because b is independent of the outcome. Consequently the untagged signs are iid fair and their positive-lag tables are flat and divisible.

For a specified input/output suffix of length k, the composition sends K into a set of diameter at most 4⁻ᵏ times its original diameter. The images for successively longer pasts are nested and compact. They determine a unique limiting ray. To check that this ray predicts the actual future, decompose I/2 as the mixture of the three center projectors at the start of a finite suffix. The posterior is a probability-weighted mixture of their images. All three approach the same limit, so the conditional probabilities converge to the quantum law from that ray. This agrees almost surely with conditioning on the infinite past. No pure initial record was supplied.

The two explicit analyzer directions separate all real ray projectors by their one-step probabilities. After subtracting an offset and dividing by the positive contrast (1−t²)/(1+t²), they give two nonparallel linear functionals of the real Bloch vector. Thus histories have equal controlled futures exactly when the limiting rays agree.

If the stationary ray law had an atom, let M>0 be the greatest atomic mass. Such a maximum exists since only finitely many atoms can exceed half a positive supremum. A destination lies in just one of the three arcs, forcing the current b. For each n and outcome there is at most one preimage by injectivity. Each of the two outcomes contributes at most M times the input probability, so

    M ≤ Σₙ 2⁻ⁿ · (1/3) · 2M = 2M/3.

This contradiction proves nonatomicity. In particular the supremum of the entropies of finite partitions of the predictive record is infinite. Equal-mass partitions into 2ᵏ classes cost k bits for every k. This is the exact predictive-state convention for Cμ, not differential entropy or an infinite output entropy rate. The closure of the stationary support contains all three centers because arbitrarily late settings force their images arbitrarily close to the requested center with positive input probability.

## Why a cheaper mixed memory cannot reproduce it

Fix the past before the last command, its analyzer index and outcome. The last b remains equiprobable because it was drawn independently and the outcome does not depend on it. The three possible carried rays are x, Bx, B²x. Their average is I/2. In any finite-dimensional exact rival denote the corresponding conditional memories by σ₀,σ₁,σ₂ and their average by τ.

For each i take a sequence of analyzer directions tending to the ith ray with t tending to zero. The first-outcome probabilities converge to 1 on that ray and 1/4 on each of the other two. Every finite test has average response 1/2 on the triple. These are common experiments on the three histories. The choice of test for the proof may depend on the triple but is identical for all members. Countably many test laws can be imposed simultaneously outside a null set of histories.

In the rival, take a convergent subsequence of the corresponding effects. The limit Eᵢ satisfies 0≤Eᵢ≤I, Tr(Eᵢ σᵢ)=1 and Tr(Eᵢ τ)=1/2. Hence the support projector Πᵢ of σᵢ obeys Πᵢ≤Eᵢ and

    Tr(Πᵢ τ) ≤ 1/2.

This does not require orthogonality of any two rival states. For completeness, diagonalize σᵢ with positive eigenvalues λⱼ and eigenvectors uⱼ on its support, and τ with eigenvalues μₖ and eigenvectors vₖ on its support. Set pⱼₖ=λⱼ|⟨uⱼ,vₖ⟩|² and qⱼₖ=μₖ|⟨uⱼ,vₖ⟩|², omitting zero overlaps. The first array sums to one. The second sums to Tr(Πᵢ τ) ≤ 1/2. Therefore, using bits,

    D(σᵢ || τ) = Σ pⱼₖ log₂(pⱼₖ/qⱼₖ) ≥ 1.

The scalar inequality is proved in Lean in natural logs by supportBit. Averaging the three divergences gives S(τ) − mean S(σᵢ) ≥ 1. Since S(τ) ≤ log₂ D, a flat-display rival pays at least one bit on this triple. Integrating over triples gives the same stationary bound. Concavity also forces at least one bit of average memory entropy, and distinct futures require dimension at least two. The exhibited pure qubit realizes all bounds, with average I/2 and diagonal-inclusion complete index two.

The near-certain response appears only against one specified ray. The formally opposite ray that would make the response vanish is excluded by the invariant arcs. Even the limiting test cannot discriminate any pair of allowed histories perfectly.

## 1. What the record forced

A joint constraint on three conditional states forces one bit of mean entropy difference. The invariant support gives a uniform single-history error floor. The stationary predictive record is nonatomic even though the independent drive entropy is finite.

## 2. What it did NOT force

There is no perfectly distinguishable pair of attainable states, even in the limit of adaptive future experiments. There is no synchronizing branch and no visible indivisibility. The supplied choices include the countable menu with increasing precision, the complementary individual display, one carried system, and the restricted stationary domain. The previous weak switch and this process agree on the one-bit optimum and infinite predictive entropy. The previous switch permits arbitrarily accurate discrimination on its support. This one does not. The result would not establish a floor for externally supplied arbitrary qubit states.

## 3. Exact minimum repair

For the three center preparations the limiting first-center response is (1,1/4,1/4). The other two collide. Obelisk.recovery_iff_constant_on_fibres forces any repair to separate them. A binary flag for the second center suffices and is minimal. This is a claim about a limiting response statistic, not a claim that one finite detector click identifies the state. The actual first off-axis setting already has three distinct response probabilities on the centers. From the flat display alone all three collide, so three auxiliary labels are necessary and sufficient on that menu. For the whole process the two actual probability coordinates attain exact recovery. No finite discrete repair to the constant display can label a nonatomic causal state.

## 4. Next foundational reduction

The remaining precision resource is the countably infinite family of increasingly selective instruments. Can a fixed finite alphabet with every branch uniformly well-conditioned force the same one-bit lower bound, while retaining both the discrimination floor and infinite predictive entropy? The argument above uses increasingly sharp single-step effects and does not settle that case.

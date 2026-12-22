# Finite acquisition of hidden association

Continuation, 16 November 2026. This starts from the established binary acquisition law, not from a new ontology. Results below are proved under stated access and source assumptions. They distinguish exact identifiability, stable estimation, and physical interpretation. No global priority claim or independent proof review is made.

## 1. Instrument and target

There are n independently addressable boundary bins. An actuator address is known; hidden pairs, source identities, event brackets, and output endpoint labels are not. A trial is a window of duration τ, with one prescribed attenuation vector g∈[0,1]^n and one pooled empty/nonempty bit. Independent thinning acts on each registration opportunity. Fixed unknown efficiencies η_i>0 precede the programmable attenuation.

Conditionally on deterministic rates, different windows are independent. Within a window, independent Poisson marked sources produce two opportunities, both assigned to that window. Independent Poisson singleton backgrounds are allowed. These are additional acquisition assumptions; neither the cone nor the State Law supplies them. Windows that split delayed opportunities require an additional timing/error model.

Use the previous normalized symmetric pair matrix J, with off-diagonal entries half the unordered pair probabilities. Write

    K = λ Dη J Dη,
    a = 2λ Dη J1 + Dη β,
    v(g) = log P(empty | g) = −aᵀg + gᵀKg.                 (1)

Here λ and β are expected source and singleton counts per window. K is symmetric and entrywise nonnegative; it need not be positive semidefinite. For rates per unit time, a=τ A and K=τ C. An all-closed mask is certainly empty under this model. Unattenuated dark triggers would add an intercept: measure the closed mask and include it in every contrast rather than treating it as known.

The primary recoverable object is K: **association after unknown fixed losses**. A physical pair matrix J is a further inverse problem. The exact coefficient law is inherited from ACQUISITION.md; the new task is a finite probability and error guarantee.

Even unique recovery of J identifies a source-pair distribution under the declared model, not the realized matching of individual detections. No event-by-event pairing record is reconstructed or assumed.

## 2. A finite-window theorem

Choose 0<h≤1 independently of hidden weights. For each bin measure g=h e_i. For each geometrically allowed off-diagonal pair measure g=h(e_i+e_j). If same-bin pairs are allowed, also measure g=(h/2)e_i for each allowed loop. No occupied pair list is needed: use the allowed list.

Let v_i, w_i, v_ij denote their log-empty probabilities. Then

    K_ij = (v_ij − v_i − v_j)/(2h²),                   i≠j;
    K_ii = 2(v_i − 2w_i)/h²;
    a_i  = (v_i − 4w_i)/h.                             (2)

If a loop is known absent, a_i=−v_i/h and the half mask is unnecessary. Let M=n+|E_off|+|E_loop| be the number of nontrivial masks. Entries known forbidden are set to zero.

**Theorem 1 (simultaneous finite acquisition).** Suppose each mask receives N independent windows, with empty probability at least p_min>0. Set L=log(2M/α). Choose 0<e≤1 and

    N ≥ 12 L / (p_min e²).                              (3)

Compute each log from its observed empty frequency. With probability at least 1−α, all logs are finite, all log errors are at most e, and simultaneously

    |K̂_ij−K_ij| ≤ 3e/(2h²),        i≠j;
    |K̂_ii−K_ii| ≤ 6e/h²;
    |â_i−a_i|   ≤ 5e/h,             loop allowed;
    |â_i−a_i|   ≤ e/h,              loop absent.         (4)

Thus, for off-diagonal accuracy ε, take e=min(1,2εh²/3). To include loops at accuracy ε, take e=min(1,εh²/6). These are explicit sufficient bounds, not asymptotic error bars. Total windows are MN. For C=K/τ, replace ε by τ ε_C.

**Proof.** For each sample frequency p̂, multiplicative Bernoulli concentration gives P(|p̂/p−1|>s)≤2exp(−Np s²/3), 0<s≤1. Take s=e/2≤1/2. On that event, |log p̂−log p|≤2s=e. Union-bound over M masks and apply the absolute coefficient sums in (2). ∎

Independent but nonidentically distributed Bernoulli trials obey the same concentration bound around their average success probability. This fact will be used carefully in section 5; it does not imply that a mixture of empty probabilities still has the quadratic log law.

### Rare empties and finite numerical precision

If no empty window is observed, the raw log estimate does not exist. Its probability is exactly (1−p)^N in the stationary case. A pseudocount makes a number finite, but does not remove missing information. Condition (3) controls this failure as well as estimation error. A reported recovery guarantee must specify p_min or a valid way of obtaining it.

Suppose a measured frequency is rounded with absolute error at most ζ, and the statistical event above holds. If ζ<p_min/2, its additional log error is at most

    −log(1−2ζ/p_min).                                   (5)

This follows because p̂≥p_min/2. Bit counts retained as integers avoid this avoidable loss. If instead logs themselves are rounded within ε_num, simply add ε_num to e.

A tighter stationary certificate can use the observations directly. For each mask take the Bernoulli interval

    I_r={p∈[0,1]: N_r kl(p̂_r || p)≤log(2M/α)},

where kl is binary relative entropy. The two Chernoff tails give simultaneous coverage at least 1−α. Transform the interval endpoints by log, then propagate intervals through (2). A zero lower endpoint correctly produces an unbounded log uncertainty. This avoids a prespecified p_min for *reporting* an achieved interval, although planning a uniform finite budget still requires a rate/empty-probability bound. It is often substantially tighter than (3). This particular binomial likelihood certificate is for stationary sampling, not a replacement for the nonstationary concentration argument in section 5.

If actual attenuations differ from their recorded values by at most ξ_i, then on the physical cube the model obeys

    |v(g_actual)−v(g_recorded)| ≤ Σ_i a_i ξ_i.            (6)

Indeed a≥2K1 componentwise, so −a_i≤∂_i v≤0. This bound includes leakage through nominally closed bins. An upper bound on the total rate is consequently relevant to actuator precision even for a sparse mask. Add this systematic log error, timing-model error, and the drift error derived below to e in (4). Increasing N cannot defeat these floors.

For instance, off-diagonal accuracy ε requires the sum of systematic log errors to be strictly less than 2εh²/3 before allocating a statistical budget. The theorem explicitly excludes recovery to arbitrary precision with fixed actuator error.

## 3. Attenuation and window duration

### An optimal design for the uniform guarantee

For the selected masks write g=h u, where u is a singleton or an allowed pair indicator; a half mask only improves the following bound. Suppose a certified bound A_* satisfies aᵀu≤A_* for all these full masks. Since K is nonnegative,

    p(g) = exp(−h aᵀu+h²uᵀKu) ≥ exp(−h A_*).

For small requested error, (3)–(4) therefore require, per setting,

    N ≥ 27 L exp(hA_*)/(ε²h⁴)          [off diagonal],
    N ≥ 432 L exp(hA_*)/(ε²h⁴)         [including loops]. (7)

The additional e≤1 condition in theorem 1 is retained. The minimizer of these sufficient bounds is exactly

    h_* = min(1,4/A_*).                                 (8)

At h_*<1, p_min≥e^(−4), so an exponentially rare-empty regime is replaced by a constant-empty-probability regime. The price is the h² signal attenuation: N grows as A_*⁴/ε², not exponentially in A_*. Singleton backgrounds enter A_* even though they cancel from K.

Equation (8) optimizes a conservative uniform bound, not every possible experiment. It requires a valid rate bound. A separate pilot can guide attenuation, but an uncertified plug-in rate estimate is not a substitute for the assumption in theorem 1. With no upper rate bound, no fixed finite-window budget works uniformly: rates can make every chosen nonzero mask almost surely nonempty.

**Near-optimality in background scaling.** The fourth power is unavoidable in a high-background subfamily, even with arbitrary masks and known nuisance coefficients. Take two bins, a_1=a_2=A/2, K_12=k, K_11=K_22=0, and 0<k≤A/8. This is physically realizable with unit efficiencies, a pair stream, and nonnegative singleton backgrounds adjusted to hold a fixed. For g=(x,y), let z=(x+y)/2. The empty exponent satisfies

    −v = A(x+y)/2−2kxy ≥ Az/2,

and the Fisher information per bit about k is

    I_k(g)=4x²y²/(exp(−v)−1)
           ≤ (64/A⁴) sup_{t≥0} t⁴/(e^t−1).             (9)

The supremum is finite. This follows from xy≤z² and t=Az/2. Hence every regular locally unbiased estimator has variance at least A⁴/(64N C_4), C_4=sup t⁴/(e^t−1). The same order is a local two-point testing lower bound: the squared distance between Bernoulli square-root densities is at most (Δk)² sup I_k/4; the bound accumulates at most linearly across N trials, including conditional/adaptive choices. Distinguishing k values separated by O(ε) with fixed nontrivial success probability requires N=Ω(A⁴/ε²). This comparison is for one coefficient as A grows; it does not prove globally optimal total dependence on n, confidence, or the number of masks. The full matrix design remains a constructive simultaneous guarantee.

### Local allocation when probabilities are known approximately

For a linear contrast θ=Σ_r w_r v_r, independently sampled masks have leading variance Σ_r w_r²(e^(−v_r)−1)/N_r. For a total N_tot, the variance-minimizing allocation is

    N_r ∝ |w_r| sqrt(e^(−v_r)−1),
    Var(θ̂) ≈ [Σ_r |w_r| sqrt(e^(−v_r)−1)]²/N_tot.       (10)

This is a local large-sample design; use a disjoint pilot and keep theorem 1 or exact binomial intervals for certification. The full probabilities in (10), including their positive quadratic terms, can materially improve constants. A shared singleton mask contributes to many edge contrasts, so joint matrix-optimal allocation is a separate design problem.

### Shorter windows can beat stronger attenuation

Let a=τ A and K=τ C; let R_* bound Aᵀu. Assume independent complete-source windows can be made as short as τ_min, without extra overhead or crossing losses. For fixed error in C, the conservative elapsed observation time scales as

    T ∝ exp(τR_*h)/(τh⁴ ε_C²).                         (11)

Its joint optimum over τ≥τ_min, 0<h≤1 is

    τ_min R_*≤1:       τ=1/R_*, h=1;
    1<τ_min R_*≤4:     τ=τ_min, h=1;
    τ_min R_*>4:       τ=τ_min, h=4/(τ_min R_*).          (12)

Differentiate log T in τ and h, or minimize on each boundary. The two interior stationarity equations would require τR_*h=1 and =4 simultaneously, so no interior optimum exists. At unrestricted short-window optimum, full transmission and expected linear occupancy one are preferred. This is elapsed-time optimization, not optimization of the number of windows: the latter has a different τ factor. A finite event duration, detector recovery time, or switching overhead changes the feasible set and must be included before applying (12).

### Events crossing an actual window boundary

There is an exact correction in a separately specified stationary temporal model. Let source event origins form a Poisson process of rate R. A mark of endpoint type i,j has two arrival times separated by a random delay Δ, possibly depending on that mark. In a window of length τ, integration over event origin times gives

    C^(τ)_ij := K^(τ)_ij/τ = C^∞_ij w_ij(τ),
    C^∞=R Dη J Dη,
    w_ij(τ)=E[(1−|Δ|/τ)_+ | endpoint type i,j].          (12a)

Proof: the set of origin times putting both arrivals in the window is the intersection of two translated intervals of length τ; its length is (τ−|Δ|)_+. Each single arrival still has an origin interval of length τ, so the linear coefficient scales with τ. Poisson integration then gives (1) with this reduced quadratic coefficient. Loops require the same two-opportunity timing assumption.

Thus finite-window acquisition identifies C^(τ) exactly under this temporal model, not automatically C^∞. If w is known and bounded away from zero it can be divided out. If delays are unknown but bounded by Δ_max<τ,

    0≤C^∞_ij−C^(τ)_ij≤(Δ_max/τ)C^∞_ij,
    |R_c(C^(τ))−R_c(C^∞)|
       ≤||c||_1 [−log(1−Δ_max/τ)].                    (12b)

With an upper entry bound C_max, add C_max Δ_max/τ to the entrywise rate error from (4). This supplies a real timing-driven lower bound on useful τ for a requested precision. Unknown mark-dependent delays need not factor into endpoint gains, so even balanced odds are biased. Without a delay restriction or an explicit timing calibration, a source component whose two arrivals never share a window is indistinguishable here from a missing pair association plus singleton counts.

Adjacent windows may share a source event and therefore violate independent-window concentration. A sufficient implementation with bounded delay is to separate sampled windows by a guard interval of length Δ_max. The sets of Poisson origins affecting two sampled windows are then disjoint, conditional on each mark. Use τ+Δ_max, plus switching overhead, as elapsed cost per sample; the simpler optimization (12) no longer applies verbatim. Source-event brackets are still not observed. This is a timing/access condition that can be specified without knowing any pair identity.

## 4. What can be recovered reliably

Let δ_K be the simultaneous entrywise error bound from theorem 1, including systematic terms.

**Support above a threshold.** If every present allowed entry is >2δ_K, thresholding K̂ at δ_K distinguishes all present and absent entries on the certified event. Without such a minimum strength, exact support recovery has no uniform finite-sample guarantee. Positive but arbitrarily small efficiencies cause the same obstruction.

**Endpoint-gain invariants.** Let c be a contrast on a fixed positive support with zero incidence sum at every endpoint: Bc=0 (a loop has incidence two). Then Σ_e c_e=0 and

    R_c = Σ_e c_e log K_e = Σ_e c_e log J_e.             (13)

Unknown λ and η cancel. This uses J entries; unordered probabilities have known factors of two off the diagonal. If K_e≥k_min and δ_K≤k_min/2, then

    |R̂_c−R_c| ≤ 2 ||c||_1 δ_K/k_min.                  (14)

For the four-edge odds log(K_13 K_24/(K_14 K_23)), this is 8δ_K/k_min. Thus relational invariants remain quantitatively estimable in a regime where physical pairing weights are exactly ambiguous or calibration is unstable. Their reliability still deteriorates near zero edges; taking logarithms does not create information.

**Unknown efficiencies and unrestricted singleton backgrounds.** Write t_i=1/η_i. The complete full-control physical fiber is

    t≥1,   Kt≤a/2;
    λ=tᵀKt,   J=D_t K D_t/λ,
    β= D_t(a−2Kt).                                     (15)

Every such t realizes the same complete binary experiment, and conversely. Remove inactive bins and assume λ>0. This is the earlier calibration fiber enlarged by nonnegative singleton nuisance. Even invertible K no longer identifies t in general. Background and losses can exchange with physical pairing weights without affecting any mask probability. The data determine (13), but need not determine physical row marginals, source rate, or individual pairing probabilities.

**Known efficiencies.** Set H=Dη^(−1) K Dη^(−1) and J=H/(1ᵀH1); backgrounds do not interfere. With entrywise error δ_K, the sum of absolute H errors is at most E=δ_K(Σ_i η_i^(−1))². If E≤λ/2, normalization gives ||Ĵ−J||_1≤4E/λ. This conservative bound also shows the cost of very small known efficiencies.

**No background, unknown efficiencies.** The equality Kt=a/2 returns. If σ_min(K)>nδ_K, the previous inverse perturbation result gives

    ||t̂−t||_2 ≤ [||Δa||_2/2+nδ_K||t||_2]
                  /[σ_min(K)−nδ_K].                    (16)

Near singularity, exact uniqueness does not promise useful calibration. A safe finite-data output is the set of physically feasible (a,K,t) consistent with all log-probability intervals, rather than forcing a unique inverse of noisy coefficients. Projecting this set onto J or R_c yields honest uncertainty ranges. Under backgrounds use the inequalities in (15).

Pooled output labels remain unnecessary. If actuator addresses are known only up to a fixed geometric permutation, every result is correspondingly up to that permutation. Arbitrary unknown mixing of controls is outside this access contract.

## 5. Drifting rates: controlled recovery and a sharp obstruction

### Randomized, short-block acquisition

Within a block of T independent windows let deterministic coefficients a_t,K_t vary with time, but let the source be unaffected by the randomly selected mask. Choose mask r independently with probability π_r>0 at each time. Define

    p̄_r = T^(−1) Σ_t exp[v_t(g_r)],
    p̂_r = #{windows assigned r and empty}/(Tπ_r).       (17)

The numerator is a sum of independent Bernoulli variables with mean Tπ_r p̄_r. Hence theorem 1's log bound holds simultaneously when

    Tπ_r p̄_r ≥ 12 log(2M/α)/e²                         (18)

for every r. The estimator may be clipped above at one; this only improves log error relative to p̄_r≤1. Using the fixed denominator Tπ_r is deliberate: it estimates the same average time distribution for every mask. Deterministic round-robin schedules need an additional drift bound tying their unequal sampling times together.

Let ā=T^(−1)Σa_t, K̄=T^(−1)ΣK_t and v̄_r=−āᵀg_r+g_rᵀK̄g_r. Suppose, uniformly over the selected masks and block,

    |v_t(g_r)−v̄_r|≤d.                                 (19)

The centered deviations have mean zero. Jensen's inequality and the bounded-variable exponential inequality give

    0 ≤ log p̄_r−v̄_r ≤ d²/2.                          (20)

Thus equations (2) recover **the block-average K**, with (4) valid after replacing e by e+d²/2, plus other systematic errors. This is an actual finite, nonstationary guarantee. It makes explicit both required exposures per block and allowed within-block variation. A simpler bound |v_t−v_ref|≤d yields log bias ≤d relative to a chosen reference; it does not require centering.

If efficiencies and J remain fixed while only λ_t and singleton rates drift, K̄=λ̄ Dη J Dη, so its balanced log contrasts still equal those of J. Source-rate drift cancels **after local coefficient recovery**, not by averaging arbitrary raw windows. If J or relative efficiencies change, the result is a time-averaged detected association, whose log contrasts generally are not the time average of physical log contrasts.

A Lipschitz log-rate bound |v_t(g_r)−v_s(g_r)|≤L_v|t−s| gives d≤L_v Δ for block duration Δ. Combining (18) with d²/2 below the available log-error budget gives an explicit feasibility test. If the shortest adequately sampled block is too long to satisfy it, this apparatus cannot certify the requested temporal precision. More data taken over a longer drifting interval can make the bias worse.

### Why randomization alone is insufficient

Even mask-independent randomization gives log E_t exp(v_t), not E_t v_t. For singleton-only sources with a random common intensity Λ and endpoint rate vector b,

    v_mix(g)=log E exp(−Λ bᵀg),
    ∂_i∂_j v_mix(0)=Var(Λ)b_i b_j.                     (21)

There are no paired source events, yet pooled drift produces a positive apparent association matrix. More generally the q-th derivative is (−1)^q cum_q(Λ) times a product of b entries. A time-resolved conditional source model or a sufficiently small drift bound is indispensable for the claimed interpretation. Higher derivatives do not solve the problem automatically.

Unrestricted drift synchronized with masks is worse: even with perfect efficiencies and a fixed mark pattern, any prescribed negative log value at each selected nonzero mask can be reproduced by choosing that window's positive source rate appropriately. Thus sequential mask-specific probabilities cannot identify association under adversarial, unmeasured source drift. Independent random assignment prevents this particular confounding, but leaves the mixture bias (20) unless heterogeneity is bounded or observed.

## 6. Higher-order marked sources

This is an additional marked-source extension, not a claim that canonical two-arm casting has q arms. A mark b∈N^n specifies endpoint multiplicities; 1≤|b|≤Q. Independent Poisson sources have window rates ρ_b≥0. All opportunities of one source lie in the same window and are independently thinned. Then

    v(g)=Σ_b ρ_b [ Π_i(1−η_i g_i)^(b_i) − 1 ].         (22)

For a multi-index α with |α|=q, write (b)_α=Π_i(b_i)_(α_i), using falling factorials. Differentiating gives the exact statistic

    T_α := (−1)^q ∂^α v(0)
          = η^α Σ_b ρ_b (b)_α.                         (23)

This is an intensity-weighted within-source factorial co-occurrence measure. All source sizes below q vanish. Larger sources contribute; a nonzero result is not automatically evidence for an exactly-q source. Unknown efficiencies enter as endpoint products. At a nonzero bias, extra factors (1−η_i g_i)^(b_i−α_i) reweight contributing marks, so (23) specifically refers to zero attenuation coordinates, meaning all bins blocked before opening them.

**Top-order acquisition.** If the maximum mark size is q, only b=α contributes and

    T_α = α! ρ_α η^α.                                  (24)

Thus the entire top-order marked-source rate array is recovered up to endpoint gains, without event matching. If η is known, all rates through order Q can be recovered by descending triangular subtraction. Unknown η and lower-order backgrounds prevent that physical inversion in general. At a fixed total order, balanced contrasts satisfying Σ_α c_α α=0 cancel both endpoint efficiencies and any common source-rate scale, after dividing the known α! factors out of T_α.

**Beyond Poisson clusters.** For any finite endpoint-count vector Y before programmable thinning,

    v(g)=log G_Y(1−g).

Whenever the required factorial moments exist, (−1)^q∂^αv(0) is the factorial cumulant of the detected count vector. This remains a valid acquisition statistic, possibly signed. It equals the nonnegative within-source sum (23) only under the independent Poisson marked-source model. Infinite-support counts require the stated moment/differentiability assumptions at the boundary; an analytic generating function in the interior does not guarantee every boundary derivative is finite.

### A finite stencil and its cost

For q distinct bins S, set

    D_S(h)=h^(−q) Σ_{T⊆S} (−1)^(q−|T|) v(h 1_T).       (25)

If total mark size is at most q, D_S(h)=∂_S v(0) exactly for every h≤1. The same equality holds for arbitrary total sizes if each mark is simple, b_i∈{0,1}: in that case (25) recovers the inclusive rate η_S Σ_{b⊇S}ρ_b, not exclusively size-q rates. The reason is multi-affinity and setting all coordinates outside S to zero.

If all stencil logs have error at most e, then

    |D̂_S−D_S|≤(2^q−1)e/h^q.                           (26)

The all-closed log is exactly zero under the model. More generally repeated-index derivatives use Π_i(α_i+1) grid points, gains j_i h with j_i≤α_i and α_i h≤1, and absolute stencil weight at most 2^q/h^q. Under degree≤q this is exact too. For higher-degree repeated marks, or an arbitrary smooth log-empty law, (25) is an average of ∂_S v over the h cube. If every ∂_i∂_S v there is bounded in absolute value by H, the bias relative to ∂_S v(0) is at most qhH. Without a degree or smoothness bound, a finite stencil cannot promise the derivative at zero.

For one distinct-bin statistic, M_q=2^q−1 measured masks, p≥e^(−Ah), and error target ε, theorem 1 implies the sufficient per-mask budget

    N ≥ 12 log(2M_q/α) (2^q−1)² exp(Ah)
                         /(ε²h^(2q)),                 (27)

with e≤1 and any systematic/stencil bias budget added separately. The minimizer of this bound is h=min(1,2q/A). For fixed q and heavy background, the cost grows as A^(2q)/ε². There is also the explicit subset-stencil factor: naïvely total windows multiply (27) by M_q. This is a sufficient design, not a minimax claim about the exponential-in-q factor; shared masks and stronger source structure may reduce it.

The general polynomial of degree≤Q without a constant has D=binomial(n+Q,Q)−1 coefficients. Arbitrary positive marked-source rates with known η provide an open D-dimensional family because the map in (22) is triangular with nonzero diagonal. At least D exact scalar probability settings are therefore necessary to recover the full polynomial, and generic feasible interpolation points suffice. For simple marks use D=Σ_{r=1}^Q binomial(n,r), taking r≤n; subset masks up to Q give a triangular design. Known mark support changes the relevant rank. A high derivative cannot evade the dimensional cost of reconstructing an unrestricted high-order array.

### Acquisition order is not irreducible interaction order

A decisive example is a Poisson source with exactly q endpoints chosen independently from a categorical law r. For distinct indices,

    T_{i_1…i_q}=λ q! Π_j(η_{i_j}r_{i_j})>0.             (28)

The within-mark endpoint distribution is a product; nevertheless the q-th mixed log-empty derivative is nonzero. It measures shared event multiplicity, not failure of within-event factorization. All positive balanced contrasts of this rank-one top tensor vanish. A nonzero balanced contrast diagnoses departure from this product baseline under the declared cluster model, but for q>2 it still need not isolate an irreducible q-body interaction: lower-order dependence can contribute to it.

### The actual endpoint-restricted κ_q hierarchy

The user supplied the defining construction from the independent report **independent_investigation.md, section B, “Endpoint-restricted hierarchy, including zeros.”** The report was located at `/Users/will/Documents/Codex/2026-11-15/files-pasted-by-the-user-independent/outputs/independent_investigation.md`. It is a comparison result, not canon. Its maximum-entropy uniqueness, KL decomposition, and continuity at support zeros are relied on from that report; they have not been independently reverified here.

For a joint law p of m finite-alphabet variables, let

    A_q={J⊆[m]: {1,m} is not a subset of J}
         ∪ {J⊆[m]: {1,m}⊆J and |J|≤q}.

Let p_q maximize entropy subject to matching all p-marginals indexed by A_q. Then

    κ_q(1,m)=H(p_{q−1})−H(p_q)=D(p_q || p_{q−1}),
    Σ_{q=2}^m κ_q(1,m)=I(U_1;U_m | U_2,…,U_{m−1}).    (29a)

The baseline already admits **every** interaction that does not jointly contain both endpoints, including interactions of high order among the remaining variables. Thus κ_q is neither the full q-way interaction content nor a cumulant. It is the additional conditional information allocated to endpoint-spanning marginal constraints of size q. This differs from (23) in its underlying probability object, its baseline, its normalization, and its notion of order.

### An explicit response → joint law → κ mapping

A map exists when the relevant variables are actually encoded in the acquired marks. The clean sufficient case is this independently specified apparatus/source contract:

1. Variable ℓ has a finite known alphabet X_ℓ. Addressable bins are indexed by (ℓ,x), x∈X_ℓ. These are variable/category labels, not supplied hidden pair identities.
2. Every main source event contributes exactly one opportunity in each variable group. Its hidden tuple U=(U_1,…,U_m) has an unknown joint law p. Events are independent Poisson with rate λ. No source larger than m contributes to this top tensor; sources smaller than m may occur arbitrarily within the independent Poisson model.
3. Efficiencies η_(ℓ,x)>0 are known, or have been independently/stably identified. The required masks independently address these categories, and all opportunities share a window.

For a tuple u, the m bins (ℓ,u_ℓ) are distinct. Equation (24) becomes

    R(u):=(−1)^m ∂_(1,u1)…∂_(m,um) v(0)
         =λ p(u) Π_ℓ η_(ℓ,uℓ).
    W(u)=R(u)/Π_ℓ η_(ℓ,uℓ),
    p(u)=W(u)/Σ_w W(w).                                (29b)

This is the actual acquisition-to-joint-law map. Apply the specified maximum-entropy programs to this p to obtain κ_q. It is a nonlinear projection of an identified table, not one derivative equated to κ_q. The m opportunities are an additional marked-source model, not a deduction from two-arm geometry.

More generally, if the complete bounded-size mark-rate law is recovered with known efficiencies, any **declared deterministic variables U_ℓ=f_ℓ(b)** have a recoverable joint law obtained by summing mark probabilities over their common fibers. If U represents unobserved cell state, memory, or other information not determined by the acquired mark, this map does not exist without additional observation or a justified model. Acquisition does not recover an arbitrary externally chosen hierarchy merely because both constructions use endpoint terminology.

There are D=Π_ℓ|X_ℓ| entries in (29b). A sufficient shared stencil uses

    M_cat = Π_ℓ(1+|X_ℓ|)−1

masks, one for each nonempty selection of at most one category per group. A single m-way entry uses 2^m−1 of them. This is a constructive count, not a minimality claim. Recovering an unrestricted D-dimensional top tensor requires at least D exact scalar constraints in an open model with freely varying lower-order source nuisance. This does not assert that D additional settings remain necessary if other measurements already constrain the joint law. The finite-window bound (27), union-bounded over the shared masks, applies. These costs are not supplied by an oracle for κ.

**Finite precision of the mapping.** If every estimated R(u) has error at most δ_R, set negative estimates to zero before efficiency correction and normalization. Define

    E = Σ_u δ_R / Π_ℓ η_(ℓ,uℓ).

Provided E<λ, the reconstructed probability table obeys

    TV(p̂,p) ≤ E/λ.                                    (29c)

To prove this, clipping cannot increase the coordinate error, so ||Ŵ−λp||_1≤E and Ŵ has positive total. For any nonnegative vectors the sum-normalization inequality gives ||Ŵ/ΣŴ−p||_1≤2E/λ. In particular, η≥η_min yields E≤D δ_R/η_min^m: even an exactly identifiable hierarchy can be very expensive to acquire through losses.

For an observable certificate, λ≥Σ_u Ŵ(u)−E. When this lower bound is positive, replace λ in (29c) by that lower bound. Planning a guaranteed relative/table precision in advance requires a source-strength lower bound as well as the upper occupancy bound used for rare-empty control.

For an explicit κ error bound assume additionally p(u)≥γ>0 on the **full specified alphabet**, and let δ=TV(p̂,p)<γ/2. Set

    u_* = δ + δ/(γ−δ),
    ω_D(u)=h_2(u)+u log(D−1),  0≤u≤1−1/D,
             log D,           u>1−1/D.

Here h_2 is binary entropy in nats. Then, taking ω_D(u)=log D also if u≥1,

    |κ_q(p̂)−κ_q(p)| ≤ 2ω_D(u_*).                       (29d)

The nontrivial case is D≥2; a one-point alphabet has zero entropy and zero hierarchy. An observed lower bound min_u p̂(u)−δ>0 can supply a certified γ after acquisition; a planned uniform guarantee needs such a floor specified in advance.

**Proof of the additional stability bound.** Let x maximize entropy subject to any one of the hierarchy's marginal constraint families for p. Write Δ=p̂−p. The table y=(1−t)x+t p+Δ has the required p̂-marginals, total one, and is nonnegative if t≥||Δ||_∞/γ. Also TV(y,x)≤t+δ. Since ||Δ||_∞≤δ, the reverse construction from p̂ uses at most t=δ/(γ−δ)<1. The finite-alphabet entropy continuity inequality then bounds the difference of the two maximum-entropy values by ω_D(u_*). Apply it to both successive levels. This argument proves the stated interior bound independently, conditional only on the supplied definition of the programs. ∎

At exact zeros this particular γ-bound is unavailable. Do **not** restrict every projected law to the observed support of p: the prescribed marginal constraints, rather than arbitrary observed zeros, determine the projection's admissible support. A rigorous finite-data alternative is the image of the entire joint-law confidence region under the specified κ functional: optimize its minimum and maximum over that region, allowing support zeros. Coverage follows immediately from coverage of the joint law; computational tractability is not promised. The external report's continuity result ensures qualitative shrinking for a shrinking joint-law confidence region, but is not claimed here as a numerical conditioning bound.

### Two explicit separations of order, and an efficiency obstruction

**Product marks, nonzero responses.** In contract (29b), take p(u)=Π_ℓ p_ℓ(u_ℓ)>0. Every κ_q is zero: p itself is the conditional-independence baseline. Yet every top response R(u) is positive, and every lower-order co-occurrence response permitted by the mark is positive too. Thus a nonzero q-th response is not evidence of κ_q>0. The cause is the shared source event, even with independent categories inside it.

**Hidden parity order.** For m binary variables x_ℓ∈{−1,+1}, take

    p_θ(x)=2^(−m)(1+θ Π_ℓ x_ℓ),   |θ|≤1.

All proper marginals are uniform. Consequently every acquisition derivative of total order <m in the category encoding is independent of θ. Every p_q for q<m is uniform; p_m=p_θ. The only nonzero hierarchy component is

    κ_m = [(1+θ)log(1+θ)+(1−θ)log(1−θ)]/2.             (29e)

This follows directly from the supplied constraints and entropy, with 0log0=0. Full m-th-order table recovery distinguishes θ; all lower responses fail, despite their generally nonzero values. At the top level a signed sum of the corrected table gives θ. An efficient one-parameter parity estimator is possible only after specifying that model family; it does not recover an arbitrary joint table or arbitrary κ hierarchy.

**Unknown efficiencies can preserve odds and change κ.** With two binary variables take p=[[0.4,0.1],[0.1,0.4]]. Apply a positive gain s to its first row and normalize:

    p_s = [[0.8s,0.2s],[0.2,0.8]]/(1+s).

Every p_s has the same odds ratio 16. But κ_2=I(U_1;U_2) is log2−h_2(0.2) at s=1 and tends to zero as s→0. These row gains can be absorbed into unknown category efficiencies and a rescaled source rate in the observed top tensor. For the full binary experiment with arbitrary singleton backgrounds, choose sufficiently large common a; the fiber (15) realizes at least any fixed finite collection of these alternative positive row tilts with exactly the same (a,K). Thus the ambiguity persists even after all first- and second-order data, not just after discarding the linear coefficient. In a background-free identifiable model additional lower-order data can sometimes calibrate η; that is a separate assumption and must be verified.

Therefore stable gain-invariant relational recovery does **not** by itself imply recovery of κ_q. The correct sequence is: acquire the marked statistic; establish which joint law it identifies after nuisance calibration; then evaluate the external report's endpoint-restricted hierarchy for that law.

## 7. What geometry changes, and what it does not

On the canonical two-landings domain 0<D≤r≤1, both landing points share azimuth and have radii D,r. Strict exterior cells have D<r. Every ordered radial pair 0<D<r≤1 is realized by such a fixed cell: take height 1−D and radial coordinate r. Consequently a single resolved meridian admits the full ordered triangular pair set. Geometry supplies coordinates and allowed support, not pair-event statistics or occupied weights.

If n radial bins are used on that meridian, any distinct-bin ordered pair is possible. With pooled identical endpoint access this is one unknown symmetric weight per unordered bin pair. Compared with a generic ordered network on the same n bins, with the same masks and observation, there is **no extra reduction**: both have n(n−1)/2 off-diagonal weights. Ordering removes an orientation ambiguity already absent in the generic ordered comparator. It does not reduce this dimension further.

Coarse radial bins can contain both D and r for a strictly exterior cell, so same-bin pairs cannot be deleted merely by invoking D<r. Loops may be excluded only by an independently justified support/resolution restriction. Omitting genuine loops invalidates the linear nuisance estimates and the setting count.

With s disjoint resolved azimuth sectors and r radial bins per sector, n=sr, sharp two-arm landing permits only within-sector pairs. Under that known support,

    |E_off| = s r(r−1)/2;
    M = s r(r+1)/2             if loops excluded;
    M = s r(r+3)/2             if loops allowed.          (29)

These counts include n unknown linear background coefficients. With arbitrary singleton backgrounds the feasible coefficient family has an open interior, so M is the sharp number of exact scalar settings for recovering the **full polynomial (a,K)**. A generic dense ordered network on n bins needs n(n+1)/2 settings without loops, or n(n+3)/2 with loops. The leading reduction is a factor s when r is large. It is entirely a known block-support advantage. A generic ordered network with the same forbidden edges has exactly the same count and statistical experiment; no cone-specific advantage survives that matched comparison.

Ring-integrated controls do not expose those angular blocks: they recover angularly aggregated association, not the individual sector matrices. No angle label is manufactured from pooled ring data. Spatial blur, cross-sector registration, or distributed casts invalidate the sharp block support and require a revised known forward map.

### K-only targets and partial controls

The full-polynomial setting count must not be mislabeled as an optimal K-only count. For any finite binary-mask design, write v=X_a a+X_K k using the allowed symmetric coefficients k. With unrestricted linear singleton nuisance, all k are identifiable iff

    rank([X_a X_K])−rank(X_a)=dim(k).                   (30)

Proof: no nonzero change in k may be canceled by a change in a. This criterion can certify a smaller task-specific design without knowing occupied edges. Finite precision then depends on the smallest singular value of the projected matrix (I−P_Xa)X_K, not just its rank. Small singular values erase any nominal advantage in setting count.

For affine controls g=g_0+Uz, the binary quadratic coefficients are

    constant: −aᵀg_0+g_0ᵀKg_0;
    linear:   Uᵀ(−a+2Kg_0);
    quadratic: UᵀKU.                                   (31)

Only these combinations are accessible. This is weaker than separately observing means and second factorial cumulants on the same affine controls: the linear nuisance can cancel the cross term. The earlier full-count partial-control theorem should not be transferred verbatim to binary-only affine access. For full-dimensional control, (1) still uniquely separates every coefficient.

More generally, two geometries with the same allowed mark incidence, same known attenuation map, same observation, and same rate/noise constraints define identical statistical experiments after relabeling. Every estimator and lower bound transfers. Geometric support improves acquisition exactly to the extent that it removes unknown coefficients or improves the restricted design's conditioning; its conical origin alone supplies no extra measurement information.

## 8. Scope and provenance

The new result is a finite, operational continuation: a nonasymptotic simultaneous error guarantee; an attenuation rule optimal for that guarantee and order-optimal in high singleton background; an elapsed-time/window design; a drift-bias bound and drift impossibility example; and a higher-order factorial acquisition theorem with explicit stencil and precision costs. Support comparisons use the actual two-landings domain rather than attributing a physical emission process to the cone.

Cells remain fixed exterior places. The axiom, normalized geometry, externally supplied L2, L3's approved residual-volume meaning, and V=L2 L3 remain untouched. These association statistics are not substitutes for any of them and do not recover the full state, trace, or unknown remainder. No trace or holonomy construction is used.

Variable-efficiency on/off reconstruction and cumulant tomography are established precedents, not inventions claimed here. Primary arXiv abstracts checked during this continuation: [Genovese et al., quant-ph/0601175v1](https://arxiv.org/abs/quant-ph/0601175v1), on variable-efficiency binary photodetection; [Lev-Ari, Ephraim and Mark, 2012.07224v1](https://arxiv.org/abs/2012.07224v1), on higher-order cumulant matching for network tomography. The arXiv metadata API attempt failed; the primary arXiv pages were then read. The new bounds and comparisons above are derived here, not attributed to those abstracts. No exhaustive novelty search was performed.

Verification and numerical design examples are recorded separately in CHECKS.md and results.json. These are checks of the stated mathematical model, not empirical evidence that the source assumptions hold in Obelisk.

# A common mechanism for association and writable memory

16 November 2026. Conditional theory-building investigation; no canon changes.

## 1. Why change trajectory?

The reflection investigation starts with a full-state involution and characterizes its hidden completion. An orthogonal starting point is to specify a local, reciprocal interaction between the fields and derive what an exterior observer experiences after eliminating the interior. This gives a mechanism generating a relational response and a history-dependent response together.

I considered three routes: compatibility of overlapping boundary marginals; geometry-specific propagation and synchronization; and mediated relations through hidden interior dynamics. The first would primarily constrain admissible probability models, and the second needs a much more specific physical realization. The third directly addresses the missing coupling in FRONTIER.md and admits a small, fully solvable construction. This is a research-priority judgment, not a theorem that it must outperform those alternatives.

The main result is a common operator identity, plus a constructive separation: static hidden-mediated associations equal integrated memory, yet can conceal arbitrarily many distinct memory timescales. Controlled configuration-returning writes can reveal that temporal structure. This does not require reversible dynamics or a physical realization of the meridional swap.

## 2. Declared model and its possible boundary origin

Use finite exterior expressed coordinates q∈R^n and interior response coordinates z∈R^m. Configuration is q together with other fixed expressed coordinates; z is a hidden part of complete state. This is a model, not an identification of the whole canonical interior field with storage.

To avoid collisions with canonical A and S, write the symmetric quadratic potential as

    E(q,z) = (1/2)qᵀFq − qᵀBz + (1/2)zᵀHz,
    J = [[F,−B],[−Bᵀ,H]] ≻ 0.

Thus H≻0 and F−BH^{-1}Bᵀ≻0. Declare unit-mobility gradient dynamics,

    qdot = −Fq+Bz+u,
    zdot = −Hz+Bᵀq.

Without forcing, Edot=−||∂q E||²−||∂z E||²≤0. The system is stable and dissipative. Time here is an additional chronological parameter of the realization, not height or log scale.

Reciprocity is substantive: the forward and return couplings are transposes because they arise from one scalar potential. It is more restrictive than arbitrary two-way coupling. General mobilities or nonreciprocal interactions require different formulas.

A possible local origin is a discrete energy with positive springs or conductances across an interface,

    (1/2) Σ_(i,j in boundary edges) γ_ij (q_i−z_j)²,

together with within-field interactions and positive pinning terms. Expanding yields the blocks above. A continuum counterpart would use a boundary integral of squared field-side differences, but requires separately justified traces, coefficients, and well-posed dynamics. The finite model proves no continuum limit.

The cone can index the two domains and which local boundary contacts are allowed. It does not supply the potential, coupling strengths, pinning, mobility, or observation access. No 45-degree advantage is asserted.

## 3. Three consequences of one hidden subsystem

### Static mediation

Complete the square in z:

    E(q,z) = (1/2)(z−H^{-1}Bᵀq)ᵀH(z−H^{-1}Bᵀq)
             +(1/2)qᵀ(F−Σ_hid)q,
    Σ_hid := BH^{-1}Bᵀ.

Despite the letter Σ, Σ_hid is a stiffness/precision correction, not a covariance. It is positive semidefinite and can generate interactions between exterior coordinates without a direct exterior edge.

For an explicitly declared Gibbs preparation proportional to exp(−E/τ), τ>0, Gaussian integration gives

    Cov(q) = τ(F−Σ_hid)^{-1}.

This law is stationary for the additional Langevin realization d(q,z)=−J(q,z)dt+sqrt(2τ)dW with identity mobility. The stochastic model is not needed for the deterministic write theorem below; it supplies a coherent probabilistic realization of the same potential.

### Dynamic mediation

Solve the hidden equation exactly:

    z(t)=e^{-Ht}z(0)+∫₀ᵗ e^{-H(t−s)}Bᵀq(s) ds.

Substitution gives the reduced exterior equation

    qdot(t)=−Fq(t)+∫₀ᵗ M(t−s)q(s) ds+B e^{-Ht}z(0)+u(t),
    M(t)=B e^{-Ht}Bᵀ.

The memory kernel and the initial hidden-state response have been derived from the same field coupling. They were not independently chosen. The positive sign of the convolution comes from the chosen potential; stability is guaranteed by J≻0.

### The sum rule

Since H≻0,

    ∫₀^∞ M(t) dt = BH^{-1}Bᵀ = Σ_hid.

Therefore

    τ Cov(q)^{-1} = F − ∫₀^∞ M(t)dt.

This is the exact association–memory relation in this model. It compares a calibrated precision correction to a memory integral; it is not the statement that an arbitrary correlation matrix equals memory. Recovering Σ_hid from Cov(q) requires F and τ or other identifying structure. Marginal covariance alone does not separate direct and mediated interactions.

## 4. Reciprocity makes a returning write observable

Assume an exterior clamp can prescribe q while leaving hidden evolution governed by the same equation. Prepare (q,z)=(0,0). Hold q=v for duration T>0, then reset q to zero without resetting z. These ideal clamp steps are separately declared controls.

At release the whole expressed configuration is zero but

    z_T=H^{-1}(I−e^{-HT})Bᵀv.

The reference preparation stays at (0,0). Release both into the same unforced dynamics. Their initial exterior velocity difference is

    Δqdot(0+) = W(T)v,
    W(T)=BH^{-1}(I−e^{-HT})Bᵀ=∫₀ᵀ M(t)dt.

**Theorem: collocated write/read positivity.** For every T>0,

    vᵀΔqdot(0+) > 0  iff  Bᵀv ≠ 0.

**Proof.** H^{-1}(I−e^{-HT}) is positive definite because each eigenvalue is (1−e^{-λT})/λ>0. Pairing W(T)v with v gives its strictly positive quadratic form on Bᵀv. ∎

Thus every directly coupled write direction is visible in its matching exterior response. This removes the arbitrary writable-but-unobservable cancellation possible in a general independently specified write/read model. An unrelated scalar sensor O may still miss the response; its criterion is OW(T)v≠0.

The response at the instant of release is a deterministic velocity, or a derivative of the mean under a suitable noisy experiment. Individual Langevin sample paths have no such velocity. A finite-time measurement of displacement instead has Δq(t)=tW(T)v+O(t²), which establishes a nonzero response at sufficiently small times but not a universal sample budget.

Furthermore W'(T)=M(T), W(T) increases in positive-semidefinite order, and W(T)→Σ_hid. If λ_min I≤H≤λ_max I, then

    (1−e^{-λ_min T})Σ_hid ≤ W(T)
        ≤ (1−e^{-λ_max T})Σ_hid ≤ Σ_hid.

These inequalities quantify how dwell duration approaches the static-mediated response. This is fading memory: with J≻0 every written response eventually relaxes. Persistent memory would need additional structure.

## 5. Same static association, arbitrary dynamic memory complexity

The sum rule does not determine the temporal kernel from its integral. The ambiguity is unlimited even with one exterior coordinate.

Fix scalar F=f>s>0 and τ>0. Choose any integer m≥1, distinct rates λ_i>0, and positive weights w_i satisfying Σ_i w_i=s. Set

    H=diag(λ_1,…,λ_m),
    B=(sqrt(λ_1 w_1),…,sqrt(λ_m w_m)).

Then

    Σ_hid=s,
    Cov(q)=τ/(f−s),
    M(t)=Σ_i λ_i w_i e^{-λ_i t},
    W(T)=Σ_i w_i(1−e^{-λ_i T}).

Every choice has exactly the same equilibrium exterior distribution and the same integrated memory. Every distinct rate with positive weight contributes a noncanceling pole to the Laplace transform of M. Any finite-dimensional linear realization producing this kernel therefore needs at least m hidden dynamic coordinates; the displayed construction attains m. Equivalently, the sampled response Hankel rank below is m.

This is a sharp distinction: static rank(Σ_hid)=1 does not bound the dynamic memory dimension. A single exterior mode can be coupled to arbitrarily many temporally distinguishable hidden modes. The minimality statement is within finite-dimensional linear time-invariant realizations, not arbitrary nonlinear encodings.

For multiple exterior coordinates, the same construction uses positive-semidefinite residue matrices R_i with Σ_i R_i fixed, and M(t)=Σ_i λ_i R_i e^{-λ_i t}. Static mediation again fixes the sum while leaving the relaxation spectrum open.

## 6. A concrete route to identifying the memory spectrum

In the scalar construction, measure the returning-write response W(jδ) at equally spaced hold durations, δ>0. Define

    d_j=W((j+1)δ)−W(jδ)
       =Σ_i w_i(1−r_i)r_i^j,    r_i=e^{-λ_i δ}∈(0,1).

The p-by-p Hankel matrix with entries d_(j+k), 0≤j,k<p, factors as

    H_p=V_p diag(w_i(1−r_i)) V_pᵀ,
    (V_p)_(j,i)=r_i^j.

Because the r_i are distinct and the weights positive, rank H_p=min(p,m). Thus the exact population response curve identifies the number of visible relaxation modes; with m known, samples also determine their poles and weights by standard finite-exponential reconstruction. No new reconstruction algorithm is claimed.

If an estimated Hankel matrix has certified operator-norm error at most η, every singular value above η certifies a corresponding nonzero true singular value and hence a lower bound on dynamic dimension. Closely spaced rates and tiny weights can make reconstruction ill-conditioned; exact identifiability does not imply inexpensive finite-sample recovery.

This is a new experimental target for Obelisk's research program: histories of varied duration, each returning configuration, followed by the same read. It needs the clamp and response observations declared in §4. Acq's pooled empty/nonempty bits do not automatically supply these observations.

## 7. Checked example

Take f=2, s=1, τ=1. Compare:

- one hidden mode with r=1/2 and weight 1;
- three hidden modes with r=(1/2,1/3,1/5) and weights (1/6,1/3,1/2), using δ=1 and λ_i=−log r_i.

Both have exterior equilibrium variance 1 and integrated memory 1. The first has W(1)=1/2. The second has W(1)=127/180. Their exact rational Hankel ranks are respectively one and three. The accompanying checks verify the moment-factorization and ranks, and numerically compare the full coupled dynamics after a returning write to the predicted initial response.

## 8. Boundary between this route and existing lanes

This construction supplies a mechanism-level bridge between induced statistical organization and operational historical trace, conditional on a reciprocal potential and its dynamics. It gives a more constrained starting point than stipulating an arbitrary observation kernel and a separate write/read law.

It does not yet join the exact Acq and Min source models. Acq's K is an entrywise nonnegative detected Poisson association matrix and need not be positive semidefinite. Σ_hid here is a positive-semidefinite Gaussian precision correction. They are different objects. A map from one to the other requires a source/readout model.

Fixed-coefficient linear Gaussian dynamics also expose a useful limit: deterministic writes shift conditional means but do not themselves change the equilibrium covariance or the coefficients F,H,B. They therefore do not demonstrate a history-written association matrix K(z). That stronger target needs adaptive coupling, metastable parameters, nonlinearity, or another independently specified mechanism. Section 9 supplies a smooth adaptive-coupling example, while preserving the distinction between its response coefficient and Acq's Poisson K.

General higher-order dependence is also outside the Gaussian model. The model is a tractable starting point for joint association and memory, not a claim that all Obelisk relationships are pairwise.

The geometric gap G and L2/L3 remain unassigned. Chronological duration T is not ℓ. No reflected-volume KL quantity or scale-to-time conversion is used.

## 9. A constructive next step: history writes the relation itself

The baseline's limitation can be overcome in a small smooth model. Introduce two expressed exterior amplitudes q1,q2 and one hidden interior constitutive coordinate z. Choose k0>α>0 and the single potential

    E(q1,q2,z) = (k0/2)(q1²+q2²)
                − α tanh(z) q1 q2 + (z²−1)²/4.

Its q-quadratic form is positive definite uniformly in z, so E is bounded below and confining. Set unit-mobility gradient dynamics. The three equations are

    q1dot = −k0 q1 + α tanh(z) q2 + u1,
    q2dot = −k0 q2 + α tanh(z) q1 + u2,
    zdot  = z−z³ + α sech²(z) q1 q2.

The last term is a correlation-dependent write rule derived by differentiating the same potential that supplies the expressed cross-coupling. It is not an independently appended learning equation. This is a mathematical model of adaptive coupling, not a claim of a new biological learning rule.

### Two stable memories, identical complete configuration

At q1=q2=0, z=−1 and z=+1 are equilibria. The Hessian at either is block diagonal with q-block eigenvalues k0±α tanh(1)>0 and z-block 2, so both are strict local minima and stable. Their entire configuration (q1,q2) agrees, while their cross-response coefficients have opposite signs.

### Finite configuration-returning write theorem

Prepare (q1,q2,z)=(0,0,−1). Clamp q1=q2=a. For −1≤z≤0,

    zdot ≥ −2/(3sqrt(3)) + α a² sech²(1) =: η.

Here the most negative value of z−z³ on [−1,0] is −2/(3sqrt(3)), and sech²(z)≥sech²(1). Therefore, if

    α a² sech²(1) > 2/(3sqrt(3)),

holding for T>1/η forces z to cross zero. The flow cannot cross back under this positive drive because its derivative at zero is αa²>0. Reset q1=q2=0. The expressed configuration has returned exactly; z>0 remains in the positive basin and relaxes to +1. The unchanged reference remains at z=−1. Anticorrelated clamping q1=a,q2=−a provides the reverse write by symmetry.

During unclamped release, Edot is minus the squared gradient. The write requires external work through the clamps. Bistability, nonlinearity, and the local boundary coupling are explicit additions to the model, not consequences of geometry. Exact configuration reset assumes the declared ideal controls.

### A common read reveals the learned sign

Apply the same small expressed perturbation q1=ε,q2=0 to each returned preparation. Immediately,

    q2dot(0+) = α tanh(z) ε.

This response is positive in the written state and negative in the reference. It is an exact instantaneous formula; for sufficiently short positive read time the signs also appear in q2(t). At q=0 the effect of q on z is second order, so the linear read response about either settled memory keeps z fixed. Writing c=α tanh(1), that response is

    q2(t)/ε = ± exp(−k0 t) sinh(c t)

to first order in ε, with sign selected by the stored history. The q1 response is exp(−k0 t)cosh(c t). Thus a controlled cross-response, and not only an unobserved hidden coordinate, changes permanently in the noiseless model.

If z is explicitly held fixed while q is sampled from its Gibbs conditional law, the conditional covariance is

    Cov(q | fixed z) = τ/(k0²−c(z)²) [[k0,c(z)],[c(z),k0]],
    c(z)=α tanh(z).

Its off-diagonal sign is also learned. This formula is not an unconditional equilibrium assertion for freely fluctuating z: mixing the two wells can erase the sign, and noisy switching limits retention. The deterministic response theorem does not need a Gibbs sampling protocol or a time-scale separation.

### Why this is the stronger construction

One potential now supplies (i) a relational coefficient, (ii) a correlation-dependent write, (iii) retention after complete configuration return, and (iv) a common read whose sign changes. The learned coefficient is still not Acq's Poisson K; an event-generation model is required to connect to that exact instrument. But the missing mechanistic step—history changing a recoverable relation—has an explicit smooth realization here, with a sufficient write threshold and a derived read response.

For k0=2, α=1, a=1 the sufficient margin η is positive. The accompanying numerical check uses a hold of duration 30, longer than 1/η, verifies positive z after the write, and checks opposite read signs. It also checks the reverse write. Numerical examples supplement the scalar differential inequality and local response proofs.

## 10. Closest literature and what is new here

This pass used targeted retrieval of arXiv primary texts. It did not perform an exhaustive novelty search.

1. Chandrasekaran, Parrilo, and Willsky, *Latent Variable Graphical Model Selection via Convex Optimization*, arXiv:1008.1290v1. Read the introduction and §2.1–2.2, including the hidden-variable Schur complement. Static precision correction and its identifiability issues are established mathematics. https://arxiv.org/html/1008.1290v1
2. Dörfler and Bullo, *Kron Reduction of Graphs with Applications to Electrical Networks*, arXiv:1102.2950v1. Read abstract/introduction and model setup for elimination of interior nodes. Local networks producing effective boundary interactions are established mathematics. https://arxiv.org/html/1102.2950v1
3. van der Schaft, *Reciprocity of nonlinear systems*, arXiv:2401.00305v1. Read introduction for the relation between reciprocity, passivity, and relaxation; no nonlinear theorem is imported into this report. https://arxiv.org/html/2401.00305v1
4. Indiveri, *Neuromorphic Bisable VLSI Synapses with Spike-Timing-Dependent Plasticity*, NIPS 2002. Official proceedings abstract inspected. Bistable activity-written couplings are established prior art; the adaptive example in §9 is not claimed to invent that mechanism. https://papers.neurips.cc/paper_files/paper/2002/hash/273448411df1962cba1db6c05b3213c9-Abstract.html

The differential elimination, Gaussian marginalization, spectral decomposition, and finite-exponential Hankel factorization used here are standard methods. All needed identities and the write/read positivity claim have explicit derivations above. Their assembly into a targeted Obelisk research trajectory is the contribution of this pass; no global mathematical priority is claimed.

The strongest next question is now: **which local boundary realizations support the adaptive potential in §9, or a justified analogue, and what constraints does the conical geometry impose on its learnable relational patterns?** Section 9 supplies one conditional advance from fading state memory to learned relational organization; it does not derive that potential from canon.

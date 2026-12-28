# Reflection, hidden dimension, and a writable echo

Targeted mathematical investigation, 16 November 2026.

Status: conditional research, not canon. The proofs below were derived in this pass. The accompanying computations check selected examples, not the general proofs. No independent review, formal verification, empirical validation, or global novelty claim is made.

## Result in one paragraph

For a finite-dimensional expressed response Q required to be the compression of a single full-state involution R, the exact minimum hidden dimension is rank(I−Q²). A configuration-returning write and fixed read can expose precisely this defect, provided a stated exterior control is allowed. For a symmetric contraction, a tolerance-ε version has exact minimum dimension equal to the number of eigenvalues of I−Q² exceeding ε. These are useful conditional answers to the pasted note's question. They do not follow from Obelisk's geometry alone: its swap commutes with apex contraction and permits memoryless dissipative models. The literature contains the underlying dilation constructions; the contribution here is a focused derivation and its explicit connection to a writable, observable echo and scale-dependent tolerance.

## 1. Foundation and the geometric distinction

Read foundation: the five canonical files in the supplied worktree, canon commit 8ffde112, with the latest local implementation at 12d781ef. Relevant commitments are geometry §6.5, reference §3, fields §§1–3, state §§2–4, and measurement §§1–7. Also consulted: FRONTIER.md, SOURCE_MAP.md, and the local boundary-memory report of 16 November (Min).

On the off-axis, below-apex portion of the cone-plus-cell domain, put D=1−h, s=−log D, and ℓ=log(r/D). The domain is s≥0, ℓ≤s, with exterior ℓ≥0 and interior ℓ<0. At fixed angle,

    T_c(s,ℓ) = (s−log c, ℓ),
    Φ(s,ℓ) = (s−ℓ, −ℓ).

Therefore ΦT_c=T_cΦ wherever defined. This also follows directly by swapping (r,D) after multiplying both by c.

With u=s−ℓ/2, the domain is u≥|ℓ|/2 and the maps become

    T_c(u,ℓ) = (u−log c, ℓ),
    Φ(u,ℓ) = (u,−ℓ).

Reflection reverses the signed separation between endpoint scales. It does not reverse the simultaneous shift of both endpoint scales. These are different operations. Contractions are one-sided maps of the bounded domain; this calculation does not turn them into a global group of admissible transformations.

The existing identities remain valid:

    ℓ = s(a)−s(b),    J_Φ = exp(−ℓ),    ℓ(ΦP)=−ℓ(P).

Neither the Jacobian nor a comparison between differently normalized volume ensembles is an information-loss theorem: Φ itself is bijective on these domains.

### A memoryless dissipative countermodel

Give each geometric site a two-component probability vector p. All these vectors, on the two distinct domains, are part of configuration; there is no hidden remainder. Let chronological transitions apply, independently and identically at each site,

    Q_t = Π + exp(−t)(I−Π),
    Π = (1/2) [[1,1],[1,1]],    t≥0.

The swap acts by relabeling sites, (Rf)(P)=f(ΦP). Then R²=I and RQ_t=Q_tR. The state is predictively sufficient and memoryless at the configuration level. The dynamics relax toward the uniform distribution. An even stronger erasure example replaces Q_t by a discrete idempotent update Π, which deletes the sitewise distinction in one step while still commuting with R. Constant fields extend this example over the excluded axis and apex without affecting the argument.

Thus reflection covariance, two domains, and dissipation do not force hidden state. This countermodel does not claim to implement a reversible physical erasure: its irreversible transition is simply a permitted realization under the unspecified canonical dynamics.

## 2. The exact additional contract

Declare an expressed vector space E=R^n, hidden space H=R^m, and complete state E⊕H. Configuration is q∈E. H is a non-configuration remainder, not automatically the canonical historical trace or the entire interior field.

Require an actual full-state operation R with:

1. R is linear and R²=I.
2. In the fixed expressed/hidden splitting, R has upper-left block Q:

       R = [[Q,B],[C,F]].

   Equivalently, preparing hidden state zero and applying R gives expressed output Qq.
3. The same operation R and the same identification of expressed coordinates apply on the return. No reset of H occurs between the two applications.

This contract is stronger than geometrical covariance. Identifying the actual operation R with a realization of the meridional swap is an additional model commitment. It is also stronger than allowing different outward and return operations. If Q is invertible and the return is Q^{-1}, no hidden coordinates are needed. For example, multiplication by 1/2 followed by multiplication by 2 is exactly reversible on real amplitudes. Attenuation alone is not loss of mathematical information.

For distinct full-state outward and return operations M and N with NM=I, whose expressed blocks are Q and P, the more general lower bound is

    dim H ≥ rank(I−PQ),

because the expressed block of NM says PQ+N_EH M_HE=I. No same-response assumption should be silently used in this case.

## 3. Exact minimal hidden-dimension theorem

**Theorem 1.** For any real square Q, among all finite-dimensional linear involutions R on E⊕H whose expressed compression is Q,

    min dim H = rank(I−Q²).

There is no positivity, stochasticity, passivity, or norm bound in this theorem.

**Lower bound.** The upper-left block of R²=I is

    Q²+BC=I.

Consequently rank(I−Q²)=rank(BC)≤dim H.

**Attainment.** Put D=I−Q² and H=im D, a subspace of E used as a separate hidden copy. Q preserves H because QD=DQ. Define

    R(q,z) = (Qq+z, Dq−Qz),    z∈H.

The output hidden vector lies in H. Applying the map twice gives

    q'' = Q²q+Qz+Dq−Qz = q,
    z'' = DQq+Dz−QDq+Q²z = z.

Thus R²=I and dim H=rank D, attaining the bound. This also covers nonsymmetric and nondiagonalizable Q. The construction need not have a controlled operator norm. ∎

This dimension counts linear coordinates over R, not bits. A nonzero real coordinate can carry unbounded ideal precision. Neither this rank formula nor its proof is a Shannon-capacity theorem.

### Symmetric contraction specialization

If Q=Q^T and −I≤Q≤I, let S=(I−Q²)^{1/2} and H=im S. Then

    R(q,z)=(Qq+Sz, Sq−Qz)

is an orthogonal involution on E⊕H. The proof uses SQ=QS and S²+Q²=I. Its hidden dimension is again rank(I−Q²). The conserved quantity is the declared squared Euclidean norm ||q||²+||z||², not a derived physical energy.

For an eigenvalue k with |k|<1 the two-dimensional block is

    [[k, sqrt(1−k²)], [sqrt(1−k²), −k]].

An eigenmode k=±1 needs no hidden partner. Even when 0<|k|<1 and q↦kq is injective, a hidden partner is required by the same-operation involution contract. Its necessity is not proof that the one-step amplitude map has erased a distinction.

## 4. From an extension to actual configuration-returning memory

An algebraic hidden coordinate is not automatically writable memory. Fix the following additional intervention menu before considering observations:

- prepare (q,0);
- add a prescribed vector u to expressed q while leaving z unchanged;
- apply R;
- read an already specified linear observable Oq.

Identity waiting is allowed for the reference. The additive control and R are stipulated operations; geometry does not provide them.

**Theorem 2: write/read identity.** For any x∈E, start at (Qx,0). Apply the expressed displacement (I−Q)x and then R. This is a configuration-returning write:

    (Qx,0) → (x,0) → (Qx,Cx).

The entire expressed vector returns to Qx. Compare the written state with the unchanged reference (Qx,0). Apply the same fixed continuation R to both. Their expressed outputs are respectively

    x,    Q²x,

so the observation contrast is exactly

    Δy = O(I−Q²)x.

**Proof.** The first two transitions follow from the operation menu and the block definition. The written state's continuation is R²(x,0)=(x,0). The reference output is Q(Qx). Subtraction gives the result. Equivalently, the hidden contribution is BCx=(I−Q²)x. ∎

If writes restrict x to a linear subspace V, a detectable write exists exactly when O(I−Q²)V≠{0}. The number of independent one-read contrasts is rank(O(I−Q²)|_V). That is generally smaller than the minimum hidden dimension. It is the discrete, fully explicit counterpart of Min's writable-space versus unobservable-space criterion.

**Common-preparation variant.** Every write can instead start at the same (0,0). Use the allowed sequence

    (0,0) → (x,0) → (Qx,Cx) → (0,Cx),

where the first and last steps are expressed displacements x and −Qx. The fixed continuation R now gives expressed output BCx=(I−Q²)x, against zero for the unchanged reference. Thus the whole contrast family is writable from one preparation. It requires calibrated knowledge of Q to return configuration exactly; errors in that control would be additional experimental errors.

The two preparations in this protocol have identical configuration but different hidden remainder, and a common future operation distinguishes them. Within this declared model the remainder is historical trace in the canonical role. No new notion of physical storage is needed.

The result says nothing about a geometric gap unless a configuration-dependent drawing and its sensitivity to q are separately supplied. Nor does it establish the paired-Poisson association model of Acq. O is a declared linear read, not Acq's association matrix K.

## 5. Sharp dimension at a specified return tolerance

Exact rank changes discontinuously when a small defect becomes nonzero. A useful robust question is instead:

For fixed symmetric contraction Q and ε≥0, what is the smallest m for a block operator R with expressed block exactly Q and

    ||R²−I||_op ≤ ε ?

Use Euclidean direct-sum norms. Orthogonality is not required in this approximate class; requiring it would change the problem.

**Theorem 3.** If k_i are the eigenvalues of Q, then

    m_ε = #{i : 1−k_i² > ε}.

**Lower bound.** Write R=[[Q,B],[C,F]]. Compression gives ||(I−Q²)−BC||≤ε, and rank BC≤m. Let V_ε be the span of eigenvectors with 1−k_i²>ε. If dim V_ε>m, the restriction of BC to V_ε has a nonzero kernel vector v. On this vector ||((I−Q²)−BC)v||=||(I−Q²)v||>ε||v||, contradiction.

**Attainment.** Use the exact two-dimensional reflection block for every eigenmode with 1−k_i²>ε. For each remaining mode use the one-dimensional block [k_i] without hidden partner. The expressed block is Q. Exact blocks have zero squared-return defect; discarded modes have defect k_i²−1 of magnitude ≤ε. The direct-sum operator therefore has ||R²−I||≤ε and exactly m_ε hidden coordinates. ∎

Here ε is a worst-case deterministic return error for unit state vectors. It is not a p-value, sample count, or automatic empirical detection threshold.

### Response-estimation robustness

If Q and its estimate Qhat both have operator norm ≤1 and ||Q−Qhat||≤δ, then

    ||(I−Q²)−(I−Qhat²)|| ≤ 2δ,

since Q²−Qhat²=Q(Q−Qhat)+(Q−Qhat)Qhat. Thus if an approximate-return model satisfies tolerance ε, the number of singular values of I−Qhat² exceeding ε+2δ is a certified lower bound on hidden dimension. The same kernel-subspace proof applies to this empirical defect with total error ε+2δ. Calibration that establishes δ remains a separate statistical task.

## 6. A scale-dependent spectrum with an explicit operational meaning

As a further model, choose a symmetric positive semidefinite L and stipulate the reset-hidden response

    Q_ℓ=exp(−ℓL),    ℓ≥0.

This is a response indexed by relational separation, not chronological evolution and not the apex contraction itself. For an eigenvalue λ_i≥0,

    d_i(ℓ)=1−exp(−2ℓλ_i).

Consequently, for ℓ>0,

    m_exact(ℓ)=rank L,
    m_ε(ℓ)=#{i: λ_i>−log(1−ε)/(2ℓ)},    0≤ε<1.

At ℓ=0 both counts are zero. At ε≥1 no hidden coordinates are required for the approximate-return criterion.

In the write/read protocol with full expressed readout and a unit write along eigenmode i, d_i(ℓ) is also the exact return contrast. The same spectrum therefore controls both minimal reversible completion and the amplitude of an accessible memory witness, under the declared operations.

All ℓ>0 exact lifts can share the fixed hidden space im L. Their family need not satisfy R_{ℓ1+ℓ2}=R_{ℓ1}R_{ℓ2}; no such claim is made. Reduced responses Q_ℓ do compose, but they describe zero-hidden preparations. Reusing the hidden state changes the reduced dynamics, precisely as the echo demonstrates.

This is a quantitative research bridge, not a determination of L from the cone. A generic interval system with the same response and controls has the same formulas. Obelisk contributes the exact relational coordinate ℓ and the candidate involutive operation; the dynamics and access contract remain substantive assumptions.

## 7. Explicit checked example

Choose Q=diag(1,3/5,0,−1). Then

    I−Q²=diag(0,16/25,1,0),    m_exact=2.

The two hidden partners have coupling amplitudes 4/5 and 1. Both full-state reflection blocks use rational entries, so the involution, norm conservation, and write/read identity can be checked with exact rational arithmetic. The included script also checks a nondiagonalizable Q=[[1,1],[0,1]], whose minimal hidden dimension is one, and an actual irreversible stochastic projection commuting with domain exchange.

For this symmetric example the tolerance count is two when 0≤ε<16/25, one when 16/25≤ε<1, and zero when ε≥1. The strict inequalities in Theorem 3 are essential at the thresholds.

## 8. Targeted prior-work check and novelty status

The arXiv metadata helper failed on network access. The pass then used web retrieval of arXiv primary texts and a publisher record. It was targeted, not exhaustive.

- P. L. Robinson, *Julia operators and Halmos dilations*, arXiv:1803.09329v1 (2018), HTML full text read. Theorem 2 gives the standard unitary block completion of a contraction. Its self-adjoint specialization is exactly the orthogonal construction used above. https://arxiv.org/html/1803.09329v1
- Jean-Christophe Bourin and Eun-Young Lee, *Involutions and angles between subspaces*, arXiv:2602.19599v1 (2026), §3 and relevant context read. Proposition 3.3 gives general doubled-space involution completions, including a block arrangement equivalent to the construction preceding our restriction to im(I−Q²). https://arxiv.org/html/2602.19599v1
- Bourin and Lee, *Dilating contractions into involutions and projections*, Linear Algebra and its Applications 732 (2026), 26–32. Publisher abstract/introduction and displayed-section preview inspected; full paper not retrieved. This is additional directly relevant prior work, not an open problem claimed solved here. https://doi.org/10.1016/j.laa.2025.11.022

The underlying reversible-completion idea is established mathematics. The elementary rank minimization and tolerance arguments are proved here, but this search does not establish their originality. The configuration-returning protocol and scale-spectrum interpretation are an Obelisk research synthesis; they too carry no global priority claim.

## 9. What the pass settles and what it does not

Settled within stated assumptions: the exact minimum hidden dimension; a construction attaining it; an explicit configuration-returning write and fixed read; its exact observable contrast; and a sharp approximate-return dimension count for symmetric contractions.

Settled geometrically: reflection commutes with simultaneous apex contraction. It reverses endpoint separation, not the scale-translation operation.

Still open: an independently justified field-side response law that realizes the same full-state involution in both directions; why a particular reduced Q or L is realized; availability and cost of the stipulated write/read operations; a connection to Acq's detected association; and any advantage unique to the conical geometry.

The next physical or constitutive commitment is now sharply identifiable: **does the system implement a retained full-state return while its reset-hidden expressed response has a nonzero round-trip defect?** If yes, the defect bounds the missing state and specifies an observable write/read contrast. Mere coordinate symmetry does not answer that question.

# Certified acquisition of mechanical constraint relationships

17 November 2026. Conditional research above canon. This note proves a useful acquisition statement for the declared unstressed spring benchmark. It does not prove an advantage from cone coordinates or from the existing residual-score heuristic. The proof combines standard self-stress projection and pivoted-Cholesky identities with the benchmark's scalar access and Shannon consequence target.

**Main result.** With n available contact handles, exact response measurements, and known weakening fraction eta < 1, the whole signed response matrix can be recovered after at most

`n + nr - r(r+1)/2`

distinct scalar reads, where r is the rank of its self-stress complement. The learner is not given the mechanical network, the stiffness matrix, the participating dependencies, their ordering, or r. It discovers a spanning set by measurements. For m independent-or-redundant spring constraints acting on d retained displacement coordinates, `r <= min(n,m-d)`. Even when the response matrix itself has full rank n, its complement can have small rank.

After any completed pivot, the learner also has observable error bounds for unmeasured entries and all group entropy consequences. Low rank determines when the acquisition becomes cheap; the error certificate itself does not assume low rank.

## 1 Assumptions and access

Use the model declared in [mechanical-learning-bench-v0](../lab/specs/mechanical-learning-bench-v0.md): unstressed linear springs, removal of the prescribed zero modes, positive-definite stiffness on the retained displacement space, and a fixed weakening fraction `0 < eta < 1`. All coordinates and actuator signs are fixed for the acquisition episode. Readouts are exact scalars in the mathematical theorem.

Let `B` be the m-by-d stiffness-weighted compatibility matrix, with row e equal to `sqrt(k_e) a_e^T`. We use B to avoid confusing this matrix with the canonical reference A. Then

`K = B^T B > 0`.

Select n distinct spring handles and let L be their n-by-m signed selection matrix. Each row selects one contact with an optional sign reversal, and `L L^T = I_n`. Set

`W = sqrt(eta) B^T L^T`,

`T = W^T K^-1 W = eta L B(B^T B)^-1 B^T L^T`.

The learner receives n, eta, persistent handle identities, and the callback `probe(i,j)=T_ij`. Each distinct unordered pair, including a diagonal, costs one scalar read. The matrices B, K, W and L are evaluator-only. This is exactly the existing supplied interior actuator/readout interface; it does not identify hidden sensors from exterior-only measurements.

## 2 The missing structure is low-rank self stress

**Theorem 1.** Let `P=B(B^T B)^-1 B^T`. Then P is an orthogonal projector of rank d. The defect

`D = eta I_n - T`

satisfies

`D = eta L(I_m-P)L^T`,

`0 <= D <= eta I_n`,

`rank(D) <= min(n,m-d)`.

**Proof.** P is symmetric and `P^2=P` by cancellation of `B^T B`. Since B has full column rank, `rank(P)=d`. Therefore `I-P` is a positive-semidefinite orthogonal projector of rank m-d. Substitute `L L^T=I_n` in `eta I_n-T` to obtain the identity. Congruence by L preserves positivity, cannot increase rank, and gives the upper bound because `I-P <= I_m`. This proves all claims. The range of `I-P` is the space of stiffness-weighted tensions annihilated by `B^T`, the states of self stress in these coordinates. ∎

In the unit-spring benchmark B is the reduced extension matrix already used in `spring_world()` and `build_surrogate()`. No thermal assumption or new geometric embedding is used in this result. The constraint count m-d is an upper bound; the selected handles may see fewer independent self-stress directions.

**Acquisition consequence.** A read of T_ij provides D_ij immediately:

`D_ij = eta * 1(i=j) - T_ij`.

No extra read is needed. Random sign reversals and handle permutations preserve the theorem, since they conjugate D by a signed permutation.

This corrects the choice of a natural low-rank baseline. Near a minimally rigid spring system, it is the complement of the response that can have low rank. A low-rank fit to T itself may be the wrong model.

## 3 Acquire the complement without knowing its rank

First read all n diagonal entries. Initialize `Q_0=0`. At stage k retain the known residual diagonals

`rho_i = D_ii - (Q_k)_ii`.

If all are zero, stop. Otherwise choose a handle p with maximal positive rho_p. Read the as-yet-unmeasured entries of column p. Form

`v = D_:p - (Q_k)_:p`,

`Q_(k+1) = Q_k + v v^T / rho_p`.                         (1)

Caching prevents repeat charges. Complete a column before claiming the next certificate. If a scalar budget cannot finish the next column, stop at the previous completed stage. The diagonal-maximizing rule is concrete; any positive residual pivot suffices for the exact finite-rank statement.

**Theorem 2.** In exact arithmetic, for every stage:

1. `0 <= Q_k <= D` and `R_k = D-Q_k >= 0`.
2. Previously selected rows and columns of R_k are zero.
3. A positive pivot reduces `rank(R_k)` by exactly one.
4. `|(R_k)_ij| <= sqrt(rho_i rho_j)`.
5. Zero residual diagonal certifies `R_k=0`.

**Proof.** The initial statement is D >= 0. Reorder a positive pivot to the first position and write

`R = [[a, b^T], [b, C]]`, with a > 0.

The update subtracts the positive rank-one matrix formed from the first column, leaving

`R' = [[0,0], [0,C-b b^T/a]]`.

The Schur complement is positive semidefinite. The usual invertible block elimination gives `rank(R)=1+rank(C-b b^T/a)`, proving the rank drop. The new Q is a sum of positive rank-one terms, and the residual is PSD, so `0<=Q<=D`. A selected row already equal to zero stays zero in subsequent updates. Nonnegative two-by-two principal minors give `R_ij^2 <= R_ii R_jj`; hence all-zero diagonal forces every entry to vanish. Induction completes the proof. ∎

**Corollary 2a, exact unknown-structure acquisition.** If `rank(D)=r`, the algorithm stops after r pivots and recovers `T=eta I-Q_r` exactly, including signs. Rank need not be supplied.

**Corollary 2b, measurement count.** The initial diagonal costs n reads. Pivot k, numbered from one, needs n-k new off-diagonal entries: its diagonal and entries connecting previous pivots are already known. Thus after r pivots the cost is

`B(n,r) = n + sum_(k=1)^r(n-k) = n+nr-r(r+1)/2`.

For n=24, r=1,2,4,8 costs 47,69,110,180 reads, respectively. Full-table acquisition costs 300. At full rank the bound is 300, so there is no promised saving. These compare with full-table acquisition, not with the best existing low-rank algorithm. Standard factor storage and arithmetic are O(nr) and O(nr^2); the simple rational checker materializes dense matrices for auditability.

The recovered representation is also the Nyström skeleton

`D = D_:S (D_SS)^-1 D_S:`

once the measured pivot handles S span its rank. S is discovered by probes; the relation subspace is not handed to the learner.

## 4 Every stage certifies Shannon consequence error

Set `delta=1-eta>0` and use the upper response approximation

`T_hat = eta I-Q_k = T+R_k`.

It obeys `0 <= T <= T_hat <= eta I`. For any group U of handles define

`h_T(U) = -0.5 log2 det(I-T_UU)`.

This is the change of differential entropy of the explicitly declared Gaussian reference law after weakening group U. It is not measured heat or released energy.

For completeness, the weakening gives `K_U=K-W_U W_U^T >= (1-eta)K > 0`. At fixed positive scale c, the reference Gaussian has covariance `c K^-1`, and the weakened Gaussian has covariance `c K_U^-1`. Their differential entropy difference in bits is `0.5 log2(det K / det K_U)`. The matrix determinant lemma gives `det K_U = det K * det(I-W_U^T K^-1 W_U)`, yielding the definition of h above. Thus the Shannon connection follows from the stated Gaussian law and the same mechanical response matrix; it is not an additional inference about the physical archive's temperature.

**Theorem 3.** The observable residual diagonal gives the uniform certificate

`0 <= h_(T_hat)(U)-h_T(U) <= sum_(i in U) rho_i / [2 delta ln 2]`.       (2)

**Proof.** Put `M(t)=I-T_UU-t(R_k)_UU` for `0<=t<=1`. Since `T+tR_k<=eta I`, `M(t)>=delta I`. Differentiating the log determinant and integrating gives

`h_(T_hat)(U)-h_T(U)`

`= [1/(2 ln 2)] integral_0^1 tr[M(t)^-1 (R_k)_UU] dt`.

Both factors are PSD, giving the lower bound. Also `M(t)^-1 <= delta^-1 I`; taking the trace against the PSD residual gives the upper bound. Its trace is exactly the sum of the known residual diagonals. ∎

For joint excess `J_T(U)=h_T(U)-sum_(i in U)h_T({i})`, the same constant bounds absolute error:

`|J_(T_hat)(U)-J_T(U)| <= sum_(i in U) rho_i / [2 delta ln 2]`.          (3)

To prove this, both the group entropy error and the sum of singleton entropy errors lie between zero and the right side of (2). Their difference therefore has absolute value at most that same bound.

These bounds hold simultaneously for every group, including a group chosen after seeing the transcript. No union bound or held-out sample is needed for an exact algebraic certificate. A target-specific stopping rule is to require the right side of (2) below epsilon for the relevant groups. For all groups of size at most q, the sum of the q largest rho values suffices. Trace of the whole residual gives a stronger all-subsets stopping condition.

## 5 The retained modes also compress group decoding

At exact recovery write `D=F F^T` with F having r columns. For a group U,

`I-T_UU = delta I + F_U F_U^T`.

The determinant lemma gives

`h_T(U) = -|U|/2 log2(delta) - 0.5 log2 det(I_r + F_U^T F_U/delta)`.    (4)

Thus the same acquired r-dimensional representation supplies every group's response and its Shannon consequence. One need not enumerate all groups or reconstruct K. The singleton corrections needed for J use the same representation. Equation (4) is a statement about the declared family; it is not a universal reduction of arbitrary higher-order probability laws.

## 6 What remains impossible without structure

For the broader class `0<=T<=0.9 I`, set `T0=0.45 I` and

`T1=T0+0.4(e_i e_j^T+e_j e_i^T)`.

T1 has eigenvalues 0.05 and 0.85 in the selected two-dimensional block, and 0.45 elsewhere. Both worlds are valid. They agree on every entry except the pair i,j, yet

`h_T0({i,j}) = -0.5 log2(0.55^2) = 0.862496...`,

`h_T1({i,j}) = -0.5 log2(0.55^2-0.4^2) = 1.405483...`.

A transcript omitting that pair cannot distinguish the worlds. Every common numerical estimate has absolute error at least 0.271493 bits in one of them. This is an entry-access impossibility in the broad PSD class; it does not assert both worlds arise in the specific archived particle cohort. It also does not refute Theorem 2, which charges enough reads to distinguish them or leaves a nonzero certificate.

For the current cone/no-cone code, hold the callback, settings and random streams fixed. Cone coordinates affect recorded display stages, not fitting or query selection. Induction on successive successful iterations therefore gives identical observations, fitted matrices and predictions. No strict acquisition advantage of that chart can be proved for the current algorithm. Numerical failures in optional diagnostic calculations are outside this ideal equality statement.

## 7 Verification and implications

Run `python3 2031/check_certified_boundary_acquisition.py`. The checker uses exact rational matrix arithmetic for the acquisition, projector, inverse and PSD identities, and floating logarithms for entropy comparisons. It verifies:

- Low-rank response examples with n=24 and ranks 1,2,4 recover in 47,69,110 reads.
- Full-rank response examples with self-stress complement ranks 1,2,4 also recover in 47,69,110 reads. These arise from explicitly constructed compatibility matrices B=[I;C]; they are algebraic spring-constraint examples, not particle packings.
- Exact projector identity, nullspace relation and stiffness inverse identity for those fixtures.
- Every tested intermediate residual remains PSD, all entry bounds hold, and group/synergy error bounds hold; one eight-handle case checks every group of size one through four at every stage.
- A budget of 96 stops at 90 reads after three completed columns in a rank-four example and correctly retains a nonzero certificate.
- A generic full-rank eight-handle case consumes all 36 entries rather than reporting a false saving.
- The indistinguishable-world example has identical available entries and different consequences.

Machine-readable results: [checks](certified-boundary-acquisition-checks.json). Prototype and reproducible examples: [code](check_certified_boundary_acquisition.py).

This establishes a conditional acquisition theorem under the same scalar-entry access model as the mechanical benchmark. It does not establish low self-stress rank in the held-out packing cohort, floating-point robustness, noisy-probe guarantees, or an advantage over existing pivoted-Cholesky methods. It neither alters the frozen benchmark nor reads held-out packing data. The natural next comparator is complement-pivoted acquisition, rather than only a low-rank fit to T. Any benchmark amendment must be declared before accessing its held-out results.

The learned geometry here is the response/self-stress Gram geometry. The canonical cone may index its pairs and refinement trace; the proof supplies no extra role for the 45-degree metric, golden indexing or angle labels. This distinction prevents attributing an established algorithmic saving to unused coordinates.

## Development implementation and evidence

The subsequent [40-packing development experiment](../lab/results/complement_acquisition_development_v1/REPORT.md)
implements this acquisition in [complement_acquisition.py](../lab/complement_acquisition.py).
All 40 responses had numerical rank 24; complement ranks were 5–10. Adaptive
acquisition recovered them within floating-point error in 129–209 scalar reads.
The report separates the original upper approximation from an outcome-motivated
diagonal-corrected point estimate, which restores already observed singleton
responses. The exact-model bound remains attached to the upper approximation.
These are development findings for an unstressed surrogate, not held-out or
noisy-measurement guarantees. The theoretical proof above is unchanged.

## Prior art

The compatible-stress/self-stress decomposition and its use in mechanical response are established in [Rocks et al., Designing allostery-inspired response in mechanical networks](https://arxiv.org/html/1607.08562), especially its theoretical approach and methods. Selected passages on the orthogonal subspaces and response calculations were checked.

The acquisition update, PSD residual and Nyström interpretation are established pivoted-Cholesky mathematics; see [Chen, Epperly, Tropp and Webber, Randomly pivoted Cholesky](https://onlinelibrary.wiley.com/doi/full/10.1002/cpa.22234), published online 2024 and in volume 78, 2025. The present exact proof works with any positive pivot and does not claim their randomized near-optimal approximation theorem for the greedy rule.

The complement specialization, scalar-read bookkeeping and Shannon-target bounds are assembled and proved here for this benchmark. Their appearance here is not a claim of first discovery or exhaustive novelty clearance.

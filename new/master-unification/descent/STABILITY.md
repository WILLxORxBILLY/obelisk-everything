# A uniform two-panel inverse without testing rank

[One-step identity](ENTROPY.md) · [Exact fibres](CORNER.md) · [Control](stability.py)

The corner solution has an apparent discontinuity. A detector cannot reliably decide whether a small eigenvalue vanishes exactly. There is a way to avoid that decision entirely on the common signed module.

**Theorem.** On an arbitrary real pure target, perform the initial 36 local product tests and one more such panel after a selected elementary mixed pulse. The actor is selected from initial data alone. For exact data the returned squared marginal radius is at most 17/25, optimal uniformly over all pure targets and all single native pulses. Exact uniqueness holds against all real density matrices. With additive error at most ε on each scalar on both panels and exact rotations, the trace-distance diameter from the true pure state to all compatible real density matrices is O(ε) as ε tends to zero, uniformly in the state. The power of ε is optimal, including for adaptive algorithms with more settings under adversarial scalar errors. Constants below are explicit and conservative. Repeatable preparations, fixed read signs and trusted control are hypotheses.

## An observable selection rule

For actor (ij,k) from the [compression lemma](CORNER.md), the five left coefficients after the turn are, up to known signs and permutation, three unchanged marginal entries and two cross coefficients Cᵢₖ,Cⱼₖ. This follows by multiplying the two hit generators by the acting word. For the reversed type use the right side. Thus all candidate five-vectors use only entries already present. Choose the shortest measured vector, breaking ties by actor mask. This is finite arithmetic on observations. The model does not automatically supply a comparator on exact real scalars.

By the [one-step law](ENTROPY.md), removing the twenty local stays leaves mean squared radius (7t+10)/25 over the hundred candidates, at most 17/25. At a rank-one corner with both marginal directions flat in absolute value every candidate gives exactly 17/25, and local pulses stay at one. Hence no single-pulse rule has a better uniform bound. This concerns the marginal radius, independently of the conditioning of a particular estimation algorithm.

Put R=√17/5+2√5 ε. The true selected radius is at most R by two triangle inequalities. Suppose R<1 and set α=(1−R)/2. In the second panel the target quaternion matrix X has squared least singular value at least α. For zero error the invertible-state argument now applies **everywhere**. The branch for exact rank one can be deleted. In the bounded-error experiment we allow any competing state consistent with the same transcript and tolerance. It sees the same controlled pulse.

## Explicit trace-distance bound

Work in the returned frame. Write the competing density as a real sum of outer products of amplitudes Yᵢ. Use Frobenius norm on quaternion matrices with real trace, and let Γ₀=I, Γ₁,…,Γ₅ denote the Hermitian basis on the right. For each right test C from this basis, the difference of the two output Hermitians has six real trace pairings bounded by 2ε each. The left basis has squared norm two per element. The Frobenius norm of that difference is therefore at most √12 ε. Conjugate by X⁻¹ and put Zᵢ=X⁻¹Yᵢ. Then

    ‖Σ Zᵢ C Zᵢ* − C‖ ≤ δ = √12 ε / α.

For any quaternion matrix Z and any traceless basis generator Γ,

    ‖Γ Z − Z Γ‖² = 2 ‖Z‖² − 2 Re tr(Γ Z Γ Z*).

Write Zᵢ=cᵢI+Dᵢ, with cᵢ real and Dᵢ perpendicular to I. Each nonidentity element of the sixteen-element orthogonal signed basis of M₂(ℍ) anticommutes with at least two of the five axes. Indeed an edge hits two and a point hits four. The corresponding conjugations are diagonal in this basis. Consequently summing the commutator squares over the five axes bounds 8‖Dᵢ‖² from below. Summing also over i and using the six preceding inequalities, the total is at most 20√2 δ. Here the identity test controls 10 times the change in the trace of Σ Zᵢ Zᵢ*, and each other test contributes at most 2√2 δ.

Set D=Σ‖Dᵢ‖², s=Σ cᵢ² and A=Σ cᵢDᵢ. We have

    D ≤ (5√2/2)δ,      |s−1| ≤ h = (√2 δ + D)/2.

The second estimate follows by tracing the identity test and using orthogonality. An infidelity bound alone would lose a square root. To keep the correct order, expand the six inequalities and retain the cross term

    ‖A C + C A*‖ ≤ u = δ + √2 h + D.

Indeed ‖Σ Dᵢ C Dᵢ*‖≤D. Subtract C times the identity-test cross term from the cross term for C. This bounds ‖A C − C A‖ by 2u. Since A is perpendicular to I, the same gap implies ‖A‖≤√(5/2)u. Return to the real density on amplitudes. Its difference from the pure target is the sum of (s−1)|X⟩⟨X|, the two cross terms between X and XA, and a positive part of trace at most D. We used ‖X‖=1 and operator norm at most one. Consequently the trace distance is at most

    min(1, (h + 2√(5/2) u + D)/2).

All right sides are increasing in D so the displayed bound on D may be substituted. Orthogonal return preserves trace distance. This is a certificate on the compatible set. A feasible density may be sought by ordinary positive semidefinite feasibility with interval constraints. No exact real-oracle complexity or preparation cost is being inferred. For example independent ±1 sample means within ε on at most 72 entries have failure probability at most 144 exp(−N ε²/2) with N trials per entry, by conditional Hoeffding and the union bound. The second panel must use fresh independent draws under that probabilistic contract.

**Matching order.** Mix any orthogonal pure state into the target with weight ε for 0<ε<1. Trace distance is ε. Every expectation of norm at most one differs by at most 2ε. Midpoint readings are admissible on both, also successively when the choice is adaptive. This lower bound applies to consistent mixed alternatives. It does not model a drift of the physical pulse or failure to reuse the same preparation.

The only analytic inputs beyond the local comparison algebra are finite-dimensional norm bounds and trace orthogonality. The [control](stability.py) applies the rule to exact real amplitudes, verifies the Clifford commutator gap and checks the numerical constants. The continuum proof, including optimal order, is written.

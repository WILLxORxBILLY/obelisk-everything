# Can one sign correction attain all orbit costs?

An additional reduction prompted by the advancing [Gauss comparator](https://github.com/WILLxORxBILLY/obelisk-everything/blob/55469b89d591b89fb0f90f5999773428ecd1059a/new/joint-acquisition-frontier/GENERAL-COMPARISON-GAUSS-SIGN-20270102.md). That proof computes a **single** coefficient by reducing to a quadratic sum. Here the constraints from *different* coefficients have to agree.

## A joint criterion

Supply the free binary action and signed read service of [the orbit theorem](THEOREM.md). Choose a binary quadratic refinement p of the command commutator β, p(0)=0. For example take the square exponent of a real triangular signed lift. Corrections are linear characters l on the command space H. For each attained profile orbit use the stabilizer K and the normalized scalar experiment

    A_K(l) = | Σ_{k∈K} (−1)^(p(k)+l(k)) | / |K|.

This is a formal comparison of sums. It requires neither an amplitude oracle nor an empirical distribution. A **shared** choice l is charged once and used for every orbit. Different orbit weights here are one per orbit as in the carrier formula. Distinguish the problem of estimating D from the physical implementation of its encoder.

**Theorem.** D/|H| = Σ_O max_l A_K(l). The maximum of the *sum* over one l attains that value iff every XOR dependency among the union of radical vectors v in rad(β|K) has XOR sum of p(v) equal to zero.

**Proof.** Square the unnormalized sum and replace the second summation variable by the first plus v. Summing over the first variable annihilates precisely v outside rad(β|K), by pairing inputs that differ by a vector with pairing one. On the radical p+l is linear. Thus the normalized absolute value is either 0 or 2^(−s_K), and reaches the latter precisely when l=p on that radical. Each separate restriction extends to H. The orbit theorem gives the first equality. Joint equality requires every individual maximum since no summand can exceed it. Applying the force test to linear equations l(v)=p(v) gives the stated dependency criterion, sufficient by defining l on the span then extending a basis. An inconsistent dependency is a verifiable negative certificate. Given explicit radical bases, elimination takes polynomial time in their total size. Listing orbits from a succinct circuit is a separate task. ∎

## Sharp gap for the nonlinear family

Take the case bank, H, R, j and s of §1.3. Write scores scaled by |H|. Then

    separate score = 2^(j−s)+2^s,
    best shared score = 2^(j−s)+1.

Consequently exactly 2^h(2^s−1) units of the carrier formula are missed by an optimized single character if s>0. This gap concerns a scalar diagnostic and does not increase the optimal physical dimension. The minimum number with per-orbit selection is s+1, as proved below.

Let T=rad(β|R). The stabilizers are R twice and every hyperplane ker α of R once. If (p+l)|T is nonzero, the R terms and every hyperplane containing T fail. For α not vanishing on T the radical is T∩ker α. Exactly the 2^(2s) extensions of (p+l)|T contribute, each 2^(−s). Total 2^s.

Otherwise p+l descends to a quadratic refinement on the symplectic quotient of dimension 2s. Both R terms and the 2^j−2^(2s) hyperplanes missing T contribute 2^(−s) each. The remaining hyperplanes are indexed by nonzero vectors v of the quotient via the symplectic pairing. Their extra radical line gives contribution 2^(1−s) iff the descended refinement vanishes at v. Its number of zeros including zero is (2^(2s)±2^s)/2 by the same squared sum. The positive sign is attainable by choosing the hyperbolic refinement in paired coordinates. Adding gives 2^(j−s)±1, with only the plus case at s=0. Since j≥2s the displayed maximum follows.

**Smallest obstruction.** At j=2,s=1 the stabilizers include the three lines through e,f,e+f with β(e,f)=1. Any character sums to zero on these three vectors while their p values sum to one. No pair of distinct nonzero binary vectors has a dependency. The separate score is 4, the best shared score 3. For m=h=2, H the two a directions, this is a scalar estimate of 12 against actual D=16.

## Minimum number of character settings

Allow a list of characters fixed before the orbit is specified, then select one setting per orbit. Only settings agreeing on T can help on R and the hyperplanes containing T. At least one such setting is required and it covers all hyperplanes missing T. On the quotient V=R/T, the eligible settings give refinements q₁,…,q_r differing by arbitrary linear forms. They must have no common value-one vector. Equivalently on the common kernel W of q_i+q₁ for i>1, q₁ must vanish identically. This forces W isotropic and dim W≤s. But dim W≥2s−r+1, giving r≥s+1. Choose q₁=Σ aᵢ bᵢ in paired coordinates and the further s refinements q₁+aᵢ. A point with q₁=1 has some aᵢ=1. This attains the bound including s=0. A program choosing the first such index is sufficient. In a fixed binary selector interface all s+1 settings are indispensable for any minimum list, hence ceil(log₂(s+1)) selector bits suffice and are necessary. A basis and the orbit identification are supplied, with no claim that the current state knows them.

[Exact replay](gauss.py) enumerates the sums and optimizes the setting cover directly on small banks. The all-size proofs above are written arguments.

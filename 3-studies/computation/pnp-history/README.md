# One history and the degree of a separating identity

[Code](verify.py) · [Receipts](receipts.json) · [Lean](Probe.lean) · [Log](lean.log) · [Diagram](joint.svg)

## What is observed

Let N=2ⁿ with n≥2. Charge arbitrary binary ANDs on the affine span of 1, inputs and all previous products. XOR, constants and reuse are free. Let C_s be the set of truth tables of single outputs of such circuits with at most s gates. Every row in what follows comes from one whole circuit. Gates from different histories are never pooled to form a legal circuit.

Work over F₂. For a table y let V_d(y) have entries ∏_{i∈S} y_i for sets of input positions S of size at most d, including the empty set. Define

    J_d(f) = least s such that V_d(f) belongs to span{V_d(y) : y in C_s}.

Then J_d ≤ MC, J_d is nondecreasing in d, and J_N=MC by invertibility of the subset incidence matrix. The span is a relaxation. Its linear dual consists exactly of multilinear truth-table polynomials of degree at most d vanishing on every complete s-gate computation. A separating identity must additionally be nonzero at f. The degree here counts truth-table entries, independently of the degree of a function in its input bits. One may replace table entries by algebraic normal form (ANF) coefficients using the invertible binary subset transform.

## A sharp barrier for the whole class of identities

Let B(n,d)=max_f J_d(f). For 1≤d≤N,

    B(n,d) = Θ(n + √(d log₂(2N/d))).

Equivalently this is the minimum budget at which no nonzero degree ≤d Boolean polynomial identity remains. The statement concerns the full degree class with no limit on the number of terms or the computation used to find the identity.

### Lower bound

Parity of the output table vanishes for s<n−1, since s products give input degree ≤s+1. Replace the first product by a fresh variable and induct, restoring its quadratic expression at a cost of at most one degree. Parity is the coefficient of the full monomial. The point function has odd weight.

Also M=Σ_{j≤d} binom(N,j) columns require at least M distinct circuit outputs for full rank. Every ordered history has two affine operands per gate plus an affine final output. Hence

    log₂ |C_s| ≤ L = s²+2ns+2s+n+1.

This allows all fan-out, sharing and cancellation. For d≤N/2, log₂ M ≥ d log₂(N/d) by the product formula for the binomial coefficient. For d>N/2, log₂ M≥N−1. Thus log₂ M = Ω(d log₂(2N/d)). Together with s≥n−1 this proves the lower estimate.

### Upper bound by actual executable histories

It suffices to realize all indicators of sets of size ≤d. On their tables the matrix of V_d is triangular with ones on the diagonal when ordered by size. No low-degree polynomial can vanish on them unless all its coefficients vanish, by induction on the support. No single execution is required to generate all the rows simultaneously.

Here is a constructive existence proof for membership in a t-element set in m bits. Use cost zero for empty or full sets. First, an arbitrary a-bit lookup with b output bits costs O(√(2ᵃ b)) shared products. For b≥2ᵃ compute every point indicator by a branching tree, with one child obtained by XOR from the parent and its sibling. Otherwise split the address so the first part has L between √(2ᵃb) and twice that many addresses and the other has R=2ᵃ/L. Compute both indicator lists. Each output uses at most R products, multiplying each second-part indicator by its required XOR of first-part indicators. Total cost O(L+R+bR).

At a recursive step, if t≤m, change affine coordinates to the affine hull of the points, of dimension m'≤t−1. Test the discarded coordinates for zero and conjoin that condition with the recursive answer. The total number of products charged for all such restrictions is at most n by telescoping dimensions. After compression the current dimension m is at most t.

If 2t≥2^m, use a direct one-bit table. Otherwise choose a=ceil(log₂(2t)) and an invertible linear change of input such that the first a bits distinguish at least half the t points into different buckets. For a uniform invertible change, a given nonzero difference has probability (2^(m−a)−1)/(2^m−1) ≤ 2^(−a) of vanishing in the prefix. The expected number of colliding pairs is below t/4. Each excess element beyond one per bucket costs at least one colliding pair. Such a change exists.

Keep one point per occupied bucket. Look up the presence bit and its remaining m−a bits jointly. Test all suffix bits against the actual input and gate on presence. This accepts exactly the chosen points. XOR with a recursive test for the disjoint remainder of at most t/2 points. This is one ordered DAG, with shared table indicators and no free equality operation. Local cost is O(√(t b)+b) with b=1+m−a ≤ t+1, hence O(√(t log₂(2N/t))). At depth j the size t_j≤d/2^j. With x=t_j/d and H=log₂(2N/d)≥1, x(H+log₂(1/x)) ≤ 2^(-j)(H+j+1) by writing x=2^(-j)u and using u log₂(1/u)≤1. Summing square roots is a convergent geometric series times √(dH). Add the telescoping charge. The bound holds uniformly in d.

For 1≤d≤3 the exact threshold is n−1. A pair is an affine line and three distinct points are a plane minus one point. Check the outside coordinates and exclude the missing point with one product inside the plane. The single point attains the bound. In fact for d=4 the same holds. Four points form a plane or an affine copy of 0,e₁,e₂,e₃. In the latter hull use 1+(x+y)(x+z)+x, then enforce the n−3 outside equations.

## A target-specific converse

If f is outside C_s, there is a separating identity of degree at most min(N,L), with L as above. For proof, failure to separate means V_d(f) is a sum of distinct rows of C_s. Moving it to the same side yields a nonempty set E of at most |C_s|+1 distinct tables summing to zero in all moments through d. Such a set has ≥2^(d+1) elements. At order zero cardinality is even. Otherwise split on a varying truth coordinate. Multiplying any test of degree ≤d−1 by this coordinate or its complement proves the same vanishing through d−1 on both nonempty sides. Induct. With d=L, 2^(L+1)>2^L+1, impossible. For d=N use the full basis.

Thus for s=n^k and fixed k>1 the least degree of any nonzero identity is Θ(n^(2k−1)) for sufficiently large n. The lower estimate follows from the construction taking d=c s²/n for small c. For the upper estimate use the count with d=C s²/n and log₂(N/d)=n−O(log n) for large C. A specific hard target, if one exists outside C_s, admits a separator of degree O(n^(2k)). Counting alone does not select which target. In particular this leaves a factor O(n) between the necessary degree and the conditional sufficient degree.

## Explicit NP target and the multiplication law

Take A on k bits to encode satisfiable 3-CNF instances, rejecting malformed encodings. Use n=k+2 and F(x,t,v)=t A(x)+(1+t)v[x=0]. This has odd weight, is verifiable in NP and contains A on t=1. The choice of the two padding bits preserves polynomial-size circuit complexity in both directions, by restriction and the direct formula. For every d≤4, J_d(F)=n−1 exactly, by parity and the threshold. For every fixed polynomial d(n), J_d(F) is polynomially bounded even if F is extremely hard.

The previous multiplication tensor has entries Σ_x y_x y_{x+a} y_{x+b}, each cubic in truth bits. Thus an identity of degree D in these entries, valid on all C_s, pulls back to degree ≤3D. The same obstruction applies on the odd-only domain: parameterize odd tables by all but one position and fill that position by the affine parity constraint. All sparse assignments on those free positions have odd extensions of weight ≤3D+1. Therefore the same upper bound applies with d=min(N,3D+1) for any identity nonzero at some odd target. Centering is unnecessary for this tensor. This addresses polynomial identities on outputs and tensor entries, not inequalities, arbitrary internal-wire proofs or arbitrary nonlinear decoders.

## A genuine joint obstruction at two gates

For five input bits let c_S be the ANF coefficients of the output. Define

    Q = Σ_{|S|=2} c_S c_{[5] minus S}.

Every two-gate output has Q=0. Strip affine terms and operand constants. With first gate ab the second can be written (p+αab)(q+βab), for linear a,b,p,q. Including any XOR of the first gate, the nonlinear output is pq+γab+abℓ with ℓ=αq+βp. If ℓ=0 the cubic vanishes. Otherwise the cubic part in the exterior algebra is a∧b∧ℓ. The quadratic parts of pq and ab wedge to zero with this cubic, since ℓ belongs to span(p,q). The quadratic terms produced by repeated coordinates of abℓ are

    (a⊙b)∧ℓ + (a⊙ℓ)∧b + (b⊙ℓ)∧a,

where ⊙ is coefficientwise product. Each shares a factor with the cubic. Thus the coefficient of the top exterior product is zero. This coefficient is Q. Affine offsets on the first gate can be absorbed into p,q and the affine output. Omitting the second gate gives no cubic.

The target x₁x₂x₃+x₄x₅ has Q=1. It needs exactly three products. Its truth table is the XOR of two individually attainable tables, so no linear identity can separate it. Hence J₁=2 by the cubic input degree, while J₂=MC=3. The separation charges incompatibility within the same history.

## Reproduction

Run python3.12 -B verify.py, python3.12 -B figure.py and bash check.sh here. Python checks all 697 four-bit tables of weight ≤3 with explicit histories, 25 larger membership tests and all 28,304 two-gate five-bit output classes modulo affine functions. The native engines evaluate three selected membership DAGs, the three-gate target and the identity on 255 classes plus the target. The latter receives ANF coefficients from Python. Lean verifies triangular coefficient elimination given its hypotheses and a fibre-collision implication. The general theorems are written proofs.

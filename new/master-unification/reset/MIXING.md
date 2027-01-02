# A visible score forces a hidden mixing rate

[One detector](SENSOR.md) · [Execution and calibration](TRIALS.md) · [Independent controls](controls.py) · [Lean components](Gap.lean) · [Peer storage result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/RESET.md)

## 1. What is forced

Let S be the d-level visible carrier, d≥2, E the complete participating hidden memory of dimension m≤d. Put τ_d=I/d. A fixed unitary U acts on S⊗E at each actual contact. Full visible randomization R replaces S by τ_d and leaves E and every spectator untouched. In the native application d=16 and R is the eight-read channel, without random settings. After R and one U, measure a fixed visible rank-one projector |φ⟩⟨φ|. Let h be a lower bound on the **largest possible** success probability over hidden states. A score achieved on any hidden state supplies such a bound. [Trials](TRIALS.md) gives a prospective way to infer it with confidence without independently preparing E.

**Theorem.** If h>1−1/d then m=d. Define

    Δ = dh−(d−1),     r = 1−Δ,     g = (Δ/d)(1−2r/d)²,     κ = √(1−g).

On the hidden system the forward update between nonselective visible replacements is

    Φ(X) = tr_S U(τ_d⊗X)U†.

For all traceless operators X, ‖Φ(X)‖₂ ≤ κ ‖X‖₂ in Hilbert–Schmidt norm. Thus for k actual contacts with a replacement before, between and after them, the accessible output on SE differs from a fresh τ_d⊗τ_d by at most

    η_k = min(1, d κ^k / 2)

in trace distance, **including any untouched reference**, retaining its actual marginal. Equivalently this bounds half diamond distance to complete replacement. No access to E, inverse U, random prefix length, spectral normality, detailed balance, initial equilibrium, or second independently initialized sample is needed.

The threshold is sharp for a certificate based on this score alone. For d≥3 the guaranteed gap has the optimal order Δ/d with universal constants. The numerical coefficient is a sufficient bound. Even h=1 does not guarantee exact replacement in any finite number of these forward steps.

## 2. Supplied premises and proof

The tracial input has operator norm ≤1/d and the pass projection rank m. Thus h≤m/d, forcing equality of dimensions above threshold. This is the rank argument in [Reset §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/RESET.md). Take a unit hidden vector e attaining at least h by linearity. The new step is to use the **same** high score against every potential transported hidden distinction, including changes of its eigenbasis.

Choose any two orthonormal bases i and j of E, respectively before and after contact. Put

    C_ji = (1/d) ‖(I⊗⟨j|) U (I⊗|i⟩)‖₂²,
    B_ji = ‖(I⊗⟨i|) U† (φ⊗j)‖.

B here is a nonnegative amplitude matrix local to the proof, distinct from the native comparison form. C is doubly stochastic by unitarity. Each row of B has square sum one, and d C_ji ≥ B_ji² by retaining just the output φ. For v_i=|⟨i,e⟩|, the triangle inequality gives

    ‖Bv‖² ≥ Σ_j ‖(I⊗⟨e|) U† (φ⊗j)‖² ≥ dh.

Write the singular values of B as a,b₂,…,b_d in decreasing order. Then a²≥dh=d−r and Σ bᵢ²=d−a²≤r. For a top unit left singular vector l every coordinate satisfies a² l_j²≥1−r=Δ since the residual on **any** row is bounded by the entire tail. This is the part that makes the estimate uniform even on rare eigendirections.

Take real coordinates y on the output basis with Σ y=0. Let Y=diag y, X=diag x for unrestricted real x. Rotate Y into the left singular basis and X into the right one. Write uᵢ and vᵢ for their respective entries between mode 1 and mode i. The two corresponding entries of YB−BX contribute

    (a uᵢ−bᵢ vᵢ)²+(bᵢ uᵢ−a vᵢ)² ≥ (a²−bᵢ²)² uᵢ²/(a²+bᵢ²).

Multiplying through leaves the square ((a²+bᵢ²)vᵢ−2abᵢuᵢ)². Each multiplier on uᵢ² is at least (d−2r)²/d. Moreover

    Σ_{i>1} uᵢ² = min_t Σ_j l_j² (y_j−t)² ≥ (Δ/d) Σ_j y_j²,

since a²≤d and the unweighted optimum is t=0. Consequently

    Σ_ji C_ji (y_j−x_i)² ≥ ‖YB−BX‖₂²/d ≥ g ‖y‖².

Minimizing the left over x gives ‖y‖²−‖Cᵀ y‖² by double stochasticity. For any traceless Hermitian observable Y on E choose j diagonalizing Y and i diagonalizing Φ*(Y). In those bases the eigenvalues of Φ*(Y) are exactly Cᵀ y. This proves contraction of the adjoint on the full Hermitian traceless space. The channel is unital and trace preserving, so that space reduces it. Duality gives forward contraction. Splitting real and imaginary Hermitian parts extends the estimate to complex operators.

Now test a pure input on E with a reference of dimension at most d by Schmidt decomposition. Subtract τ_d tensored with the reference marginal. This is orthogonal projection off the identity component on E and has 2-norm at most one. Tensoring the Hilbert–Schmidt contraction with an identity preserves its norm on this subspace. After k contacts the difference has 2-norm at most κ^k. The joint support dimension is at most d², giving trace norm ≤d κ^k. Convexity and purification handle arbitrary inputs. Initial R decouples S while preserving ER, final R leaves τ_d tensored with the result. This proves the stated complete bound. The proof also allows different unitaries in a sequence when each has its own independently justified score bound, with the product of the κ's. Calibration of one arbitrary device cannot supply such bounds for switched devices.

## 3. Sharp obstruction and order of the bound

Use bases 0,…,d−1 and φ=e=0 in the respective factors. For j=1,…,d−2 exchange |j,0⟩ and |0,j⟩ up to a sign. For j=d−1 rotate that plane with squared sine Δ. Fix every other basis vector. This unitary gives h=(d−1+Δ)/d. The pass effect on E is diagonal with remaining entries zero except (1−Δ)/d at the last level. Thus the stated h really is the maximum. At Δ=0 a whole hidden level is sealed, so no score at or below threshold guarantees convergence. With m=d+1 even a perfect score admits a sealed level by adjoining one to a full exchange. The size cap must count flags, coherent histories, clocks and every re-entering environment.

On diagonal hidden states the channel is the lazy walk on a star, with probability 1/d across every ordinary spoke in either direction and Δ/d across the last one. On the centered indicator of the last vertex the Rayleigh quotient of I−Φ is Δ/(d−1). Hence a nonconstant eigenvalue λ≥1−Δ/(d−1) survives. Positive and negative parts of a corresponding traceless eigenvector normalize to two disjoint distributions whose distance after k steps is λ^k. At least one is at distance ≥λ^k/2 from the tracial law. In particular no finite k forces exact reset when d≥3, even at a perfect score. Nor does a random, almost surely finite length independent of the input help this example, since the average of λ^k stays positive.

For d≥3 we guarantee 1−κ≥g/2≥Δ/(18d). The star forces a possible gap at most Δ/(d−1). This matches the dependence on both dimension and score margin up to universal constants for the contraction exponent. The upper bound on diamond mixing time includes a log d factor whose optimality is open. At d=16 the worst coefficient difference in the two gap bounds is less than 2.79. [Checks](logs/controls.log) construct the unitary at four sizes including the two endpoints and verify the transitions by exact contraction. A perfect tracial-output test of **storage** and an exact finite reset of **all memory** are distinct.

## 4. Next reduction and prior work

[Emergent §4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b84c4eef7eb3814eacf2364d138c9019d543bf6c/new/quaternionic-descent/EMERGENT.md) explains how irreducibility gives Cesàro convergence. Absence of a sealed sector by itself permits periodic correlations. For example use a hidden qubit, apply controlled Z from a visible fair bit then hidden X. The two controlled hidden unitaries X and XZ have scalar common commutant, but a tracial input on the control induces dephasing followed by a flip, preserving the signed population difference up to reversal forever. The high score excludes even that kind of transmitted distinction under the cap.

The finite-memory channel viewpoint and exponential forgetting belong to established work, including [Kretschmann and Werner, Quantum channels with memory](https://arxiv.org/abs/quant-ph/0502106). The Hilbert–Schmidt tools are standard. The specific deduction here goes from **one visible population score on some prior state** to contraction on **arbitrary future entangled inputs**, with the exact threshold, the star obstruction and a native repeated acquisition protocol. No literature-wide priority is asserted.

The remaining quantitative problem is the extremal singular norm at fixed d,h over all allowed U. The proof discarded every output direction orthogonal to φ inside the transport cost. Joint unitarity may constrain exactly how cheaply those directions can carry the difference.

# How many times has the device been used?

**A calibrated clock is unnecessary for most elapsed counts in the partially retaining model.** From the full observed map one can recover both the number of uses and the amount of loss per use whenever the observation falls strictly between full passes. This can hold long after every nonconstant observable has lost perfect sharpness.

This is an inference within the [channel family](Channel.md). Let B=Tᵗ for an unknown integer t≥1. Assume 0<u=|λ|<1 but leave u unknown. The system has dimension d=2ᵐ. Put L=2m, so the full operator space has dimension 2ᴸ. The clock is just the number of uses. The proof does not assume a duration per use. It requires access to the whole linear map, for example by process tomography, on the specified system. It does not require the observer to know the operator frame.

## The counter

Write t=qL+r with 0≤r<L. In the trace-orthonormal subset-product basis, B is a signed permutation with real column weights. In t shifts each of L−r axes passes the loss q times, and each of the other r axes passes it q+1 times. A product collects the weights of its members. Thus the singular values, in the normalized Hilbert–Schmidt inner product, are

    u^(q a+(q+1)b)     with multiplicity binom(L−r,a) binom(r,b),
    0≤a≤L−r,  0≤b≤r.

Add multiplicities at coincident values. In particular the largest singular value is 1. Each axis occurs in half of the subsets, so

    δ = |det B|^(1/2^(L−1)) = uᵗ.

Let s be the largest singular value strictly below 1. Both it and its multiplicity are invariant under a change of orthonormal operator basis. The reconstruction uses just the two largest distinct values with their multiplicities and the determinant.

* If 1 has multiplicity M>1 then q=0. Exactly the subsets avoiding the r attenuated axes still have full norm. Hence t=r=L−log₂ M and u=s.
* If 1 is simple, q≥1. The smallest positive loss exponent is q and comes exactly from singletons among the L−r axes that crossed q times. Consequently s=u^q, with multiplicity N=L−r. Recover r=L−N. When r>0,

      q = r / (log δ / log s − L),       u = s^(1/q),       t = qL+r.

  Equivalently, s divided into the next attenuation scale gives u. Indeed the second-smallest positive exponent is q+1 when r>0, including a tie with 2q at q=1. If u is already known, simply use log δ / log u at every t.

No new metric is imposed on the original two fields. The trace inner product enters in the finite quantum reading, where the observable algebra supplies normalized trace. The reconstruction returns the magnitude of retention. It need not recover its sign.

## The exception is real, even with the whole map

When 1 is simple and N=L, all axes have equal attenuation. Now t=qL. On grade k the entire map is multiplication by cᵏ with c=(−λ)ᑫ. For any positive odd integer j choose λ′=−sign(c)|c|^(1/j) on the same initial frame. The map after jL uses is identical on every input, including entangled inputs by linearity. Thus without independent calibration no experiment on B alone can count the completed passes at this exceptional phase. Even restricting to λ>0 leaves the parity-compatible alternatives. A clock reading need not be a function of the instantaneous end answer.

At |λ|=1 there is no attenuation to count. At λ=0 the map has rank 2^(L−t) up to t=L and rank one thereafter. The question of maximum identical subdivisions is different from this inverse problem. [Resolution](Resolution.md) proves coincidence with the count in the first partial pass for 0<u<1.

## Three gaps, fifteen uses

Take u=7/25. There are six axes. After fifteen uses, three axes have passed the loss twice and three have passed it three times. The only unit singular value belongs to identity. The next is 49/625 with multiplicity three, so r=3. The next scale is 343/15625, giving their ratio 7/25. Since 49/625 is its square, q=2 and t=15. The one-endpoint probability is still ½. After eighteen uses every axis has passed three times. The entire channel can then also arise after six uses with λ′=λ³.

This calculation uses exact ranks and multiplicities. In the first partial pass the count is stable under an additive error in induced Hilbert–Schmidt operator norm strictly less than (1−u)/2, using the calibrated threshold (1+u)/2. Indeed on the M-dimensional surviving subspace the perturbed norm of every unit vector exceeds the threshold, while on its orthogonal complement it is smaller. The variational characterization of singular values gives exactly M above threshold. For late times the leading nonconstant values can be very small. No uniform finite-precision reconstruction at arbitrarily long times is asserted.

[Exact rational checks](age.py) · [Results](age.txt) · [Native preparations](ages_native.py) · [Signed gains](ages_native.txt)

In the native three-gap experiment we prepare the positive eigenstate of the target direction at each lag and read each original generator at the output. This recovers the six signed gains in the canonical order. The six-use rival implements three successive dephasings of the complementary sign per use. These compose to retention (7/25)³. Full state matrices are carried between batches of six uses. The proof for all 64 operator directions comes from the product law. The six selected gain experiments are a separate operational check.

## Can the single update itself be recovered?

**Within the classified family, the answer is yes exactly when t and L are coprime.** This is an identification from the exact channel B on a specified system. Here the single-update map is the object to recover. Kraus representations, choices of internal coordinates and global phases of unitaries are immaterial. No assumption about the existence of a time direction outside this experiment is made.

Suppose gcd(t,L)=1. Since L is even, t is odd and the count is between passes. The singular-value argument identifies t unambiguously. Put Y=Tᴸ. It is invertible and diagonalizable with real eigenvalues (−λ)ʲ on grade j. We have

    Yᵗ = Bᴸ.

An odd power is injective on real numbers. Therefore Y is uniquely recoverable on the **whole matrix space**. On each eigenspace of Bᴸ take the unique real t-th root of its eigenvalue, including the sign. Any other admissible Y commutes with Bᴸ and its restriction to each such eigenspace is diagonalizable with that one real eigenvalue, hence scalar. This does not claim uniqueness among arbitrary complex matrix roots.

Choose integers a,b with at+bL=1. Then

    T = Bᵃ Yᵇ.

Negative powers are used only for algebraic reconstruction. Implementing a nonpositive inverse as a physical channel is unnecessary. This calculation works without knowing A, J, the hand of any turn or the intermediate questions. Once T is recovered the initial axis is identifiable up to sign too. The grade-one Hermitian span is the second-largest absolute spectral subspace of Y. On it let M be T restricted in normalized trace coordinates. Then I−MM*=(1−λ²) times the orthogonal projector onto the line through A. Iterating A reconstructs the frame. J is the phase-adjusted full product up to sign, and R=−iAJ follows up to interchange of its answer labels.

Now let g=gcd(t,L)>1. Choose a pattern of signs dᵢ constant on residue classes modulo g, fixing d₀=1. There is a *-automorphism D sending each Qᵢ to dᵢ Qᵢ, by the subset-product relations. Each use of T advances each index by one cyclically, with the scalar −λ at wrap. Consequently D commutes with B on all products, since advancing by t preserves every chosen sign. Put T′=D T D⁻¹. Then

    (T′)ᵗ = B,       T′(Qᵢ) = dᵢ d_(i+1) T(Qᵢ)

with cyclic subscripts. Each such T′ has the same original A, the same covariance relative to J and the same λ, because D(J)=±J. It has the same early operational properties. Distinct patterns fixing d₀ give distinct maps since adjacent sign ratios determine the pattern. Thus there are at least 2^(g−1) candidate updates even when both t and λ are independently supplied. These are different maps in fixed laboratory coordinates, related by relabelings invisible at the observed times. Requiring the same unknown initial frame in full would supply additional data.

In the three-gap example the count 15 is detectable, but at least four distinct updates fit it. At 17 the elementary map is recoverable by T=B⁵Y⁻¹⁴. At 18 even the count is ambiguous. These statements distinguish the recovery of a number of uses, an individual operation and the reason for a first event.

[Finite reconstruction and collision checks](recover.py) · [Results](recover.txt)

# The two advanced panels can measure the entire parity leakage

[Core XIV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dc788b239bac6f6f3372d34304ddbbcf7ce954a7/new/joint-acquisition-frontier/core-concordance-v1/LOCALITY-DYNAMISM-AND-MASK-PRESERVATION.md) · [Core XV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dc788b239bac6f6f3372d34304ddbbcf7ce954a7/new/joint-acquisition-frontier/core-concordance-v1/PARITY-GAUGE-DYNAMISM-AND-F09-RETURN.md) · [Master VI panels](../../reference/DYNAMISM.md) · [Read menu](../../reference/READER.md) · [Controls](leak.py)

## Question and precise cut

A trusted intervention establishing localization at the input leaves the subsequent interaction open. Can the five Gram scalars certify that the motion stays on the logical mask? Here is a collision **after a perfect input port**. It coexists with successful tests of the port isolating its own action. It makes no claim about a test that separately certifies every subsequent channel. Keeping the unused paired bits from the same advanced measurements resolves the collision within a large class of coherent continuations.

Take n odd, n≥3, and the supplied Core XI carrier Ωₙ(P)=j(P)/16^(n−1), with j(Jₐ)=Jₐ^⊗n in either E or U. Write A=J₉₆, J=J₃, B=JA and Y=iAB=−iJ. The three Hermitian involutions A,B,Y anticommute. The symbol i is a complex proof coordinate. In the reader the only Y measurement needed is Y⊗Y=−J⊗J, which is real. The primitive input to obtain the exchange of A,B is the common positive grade h=produce(1,2) followed by the represented quarter (I+J)/√2. Its grade action and paired reading follow from [the original native replay](../../reference/native.py). Supplied are the signed representation, independent encoded repetitions of one real logical density P, a stable phase convention at each terminal, access before decoding and a repeatable advance. No interaction or reset follows from the word grammar.

Write u=tr(PA), v=tr(PB), T=u²+v². Use both Gram panels, indexed by b=0 (original) and b=1 (all terminals turned by h before the advance). The two starting pairs are (u,v) and (−v,u). The promised continuation on every run is the **same** unitary

    U = Σ_τ Π_τ exp(−i θ_τ L),     L=A^⊗n,     Gᵢ=L Aᵢ,

where Π_τ projects onto joint eigenvalues τ of Gᵢ and θ_τ are arbitrary real angles. Aᵢ denotes A at site i. The Gᵢ commute with the entire logical algebra since each contains an even number of A factors. Their product is identity. The sectors are precisely the N=2^(n−1) strings of product +1. Indeed the two physical A sign strings s and −s yield the same τᵢ=sᵢ∏sⱼ, and each eigenspace has rank 16ⁿ/N. The mask gives each sector weight 1/N independently of the logical state. This uniform average comes from a represented trace and counting equal ranks. It is not a postulated distribution of physical errors.

Core XV gives the subfamily θ_τ=Σᵢ tᵢ τᵢ from U=∏ᵢ exp(−i tᵢ Aᵢ). Here any function on the sectors is allowed, with a sharp boundary for this enlarged class. Set

    z_τ = exp(2i θ_τ),      φ = mean_τ z_τ,      c = Re φ.

The five original Gram means for both panels depend only on u,v,c. In particular even the two **full** triples (T,R,S) cannot distinguish the single-site advance exp(−it A₁) from the all-share advance exp(−it L) at the same t. Both give c=cos(2t), yet only the latter preserves the encoded algebra at every time. The single-site motion at t=π/4 has φ=0 and maximal leakage as defined below.

## Keep the bits the scalar discarded

At each terminal on an advanced/advanced pair let C=(A⊗A+B⊗B)/2 be the old ternary read. Its flag already supplies H=−J⊗J=Y⊗Y. They commute and C vanishes on H=+1. On each trial retain the n pairs of outcomes, or stream just the statistic

    Z = Πᵢ(2Cᵢ+Hᵢ) − Πᵢ2Cᵢ − ΠᵢHᵢ.

This is the sum over all nonempty proper subsets F of sites of the products using H on F and 2C elsewhere. Denote by q_F the sum of the two panel expectations of that product. It is computed on independently repeated joint preparations. Phase rotations need only be common to the two repetitions at a given terminal. They leave H and C unchanged.

**Theorem.** The exact lost squared coherence can be read without new quantum measurement layouts. For T>0,

    Δ = (E₀ Z + E₁ Z)/T = Σ_F q_F/T = 1−|φ|².

Vanishing is necessary and sufficient for a single logical binary unitary on **all encoded inputs**, including external references, at the tested endpoint. For arbitrary θ_τ it does not identify the internal history. It cannot determine sector signs on a coherent superposition outside the mask. At T=0 the active carrier is unexcited in this read and both sums vanish independently of the angles.

**Proof.** For F⊆[n], write χ_F(τ)=∏_{i∈F} τᵢ. Let M_F use Y on F and B elsewhere, with one operator per terminal. On sector τ,

    M_F = i^|F| χ_F(τ) L^|F| j(B)
        = ±χ_F(τ) j(B)   if |F| is even,
        = ±χ_F(τ) j(Y)   if |F| is odd.

The first equality follows from Aᵢ=L Gᵢ and Y=iAB. In a sector the logical evolution rotates the B,Y expectation pair from (v,0) to (v cos(2θ_τ),−v sin(2θ_τ)) on the original panel. The turned panel replaces v by u. Every other term in the product read on nonempty F has both an A site and a B or Y site. Its trace vanishes. To see this, expand Π_τ as a sum of even products of Aᵢ. On each sector the state is a logical operator times Π_τ. Multiplication by any A product leaves the first kind of site in {I,A} and the second kind in {B,Y} up to scalar. No diagonal word Jₐ^⊗n has nonzero inner product with such a string. The same argument on the empty set leaves exactly the two hot diagonals. These are (u,cv) and (−v,cu). This proves the original Gram collision, including both advanced self-means.

The product of the paired reads sums the squares of these one-copy correlations. Thus q_F/T is exactly the squared Fourier coefficient at χ_F of cos(2θ) for even |F|, or sin(2θ) for odd |F|. Two subsets give the same character precisely when equal or complementary. Since n is odd, each character occurs once with either parity. Removing the empty and full sets deletes just the two constant coefficients. Parseval proves the identity. A mean of unit complex numbers has modulus one precisely when all coincide. This says all sector unitaries agree up to scalar signs. Such signs cancel on every masked input and any external reference. Conversely, if two sectors differ in relative phase, choose a coherent superposition between the two eigenspaces of A. Its advanced logical state depends on the sector. The joint output is outside the masked family, proving necessity.

**One additional scalar after acquisition suffices** if the two Z expectations are reported as their sum. No scalar beyond the Gram record fails by the explicit collision above. This is a statement about the augmented expectation record, not about identifying a real number from a single trial. For detection alone one may threshold the sum at zero with exact means. If the menu instead allows only individual q_F, every bin is needed in the worst case even at T=1. To see this, fix c=0. Take constant z=i for the null case. For each proper nonempty F choose z_τ=χ_F(τ) for even |F| and z_τ=iχ_F(τ) for odd |F|. Only that bin responds. All hot Gram records coincide. The [native case bank](Leakage.obl) takes the n=3 instances generated by the actual contraction, asks for the least collisions on each deletion and checks forcing of the missing distinction. Other additional observable menus can have different prices.

Computing Z in a stream takes three products of signed integers of O(n) bits, O(n) small-factor updates and O(n²) elementary bit operations by direct accumulation. No need to enumerate the exponential family. The absolute single-trial bound is 3ⁿ−2ⁿ−1 by expansion. A two-panel sum has double that bound. With independent trials and known T>0, estimating Δ to additive ε with failure probability at most δ by this direct procedure takes at most ceil(8(3ⁿ−2ⁿ−1)² ln(2/δ)/(T² ε²)) independent pairs of trials by Hoeffding. This loose ceiling pays no overhead for acquisition of T. It is not an efficiency theorem. Neither protected K calls nor new controlled exchanges are added when both full paired self-reads already exist. The marker return and the separate physical cost of actual repeated advances are as in [Master VI](../../reference/READER.md).

## Sharp additive bounds and exceptions

For the product subfamily put aᵢ=cos²(2tᵢ). Even-sign averaging gives φ=∏ cos(2tᵢ)+iⁿ∏ sin(2tᵢ). Consequently

    1−c²−(1−|c|^(2/n))ⁿ ≤ Δ = 1−c²−∏(1−aᵢ) ≤ 1−c².

At fixed ∏aᵢ=c², maximize ∏(1−aᵢ) by taking all aᵢ equal. This follows from concavity of log(1−exp x) for x<0 and the boundary by continuity or direct evaluation. The upper bound is attained with just one nontrivial site. Both signs of c are available. The lower bound is strictly positive for 0<|c|<1, so the extra scalar then separates **every** product from a logical unitary. At c=0 all aᵢ=0 gives Δ=0 and at |c|=1 all aᵢ=1 gives Δ=0. In these cases a product can genuinely agree on the mask with a logical Clifford at that endpoint. Interventions strictly inside the interval are needed to distinguish physical realizations. This is consistent with Core XIV's continuous all-time obstruction.

## Distance to the nearest masked state

For a **pure** real P, let d be the trace distance of UΩₙ(P)U† from the entire masked family, allowing arbitrary logical densities there. It has an exact geometric expression

    d = (√(1−u²)/2) min_{z∈ℂ} mean_τ |z_τ−z|.

In particular

    √((1−u²)Δ/(N−1))/2 ≤ d ≤ √((1−u²)Δ)/2.

To prove the formula, unpack the carrier to the logical system and a uniform environment. Its sector blocks are the rotated rays with equal weights. The trace norm splits by blocks, leaving the problem of approximating all these rays by a common density. They lie in the two-dimensional span of the positive and negative A projections of the input vector. A channel that compresses to that span and sends its complement to a fixed density in it cannot increase any distance. In the degenerate one-dimensional case d=0. On the two-dimensional span the Bloch vectors have common height u and transverse radius √(1−u²). Orthogonal projection to their convex hull reduces every Euclidean distance. This hull is inside the Bloch ball. Trace distance is half Euclidean distance, yielding the expression.

For the upper bound choose the centroid φ and use the quadratic mean. For any candidate z put dᵢ=|zᵢ−z|. Then

    N² Δ = Σ_{i<j}|zᵢ−zⱼ|²
         ≤ Σ_{i<j}(dᵢ+dⱼ)² ≤ (N−1)(Σᵢ dᵢ)².

The last step follows by expanding and using Σdᵢ²≤(Σdᵢ)². This proves the lower bound. Both multiplicative constants are best possible for the sector-controlled family. Equal populations at two distinct phases attain the upper bound. One exceptional phase among N−1 identical ones attains the lower bound. In the single-site collision the first case gives d=√(1−u²)|sin(2t)|/2. On the two sharp axes one can therefore obtain distance 1/2 versus zero with identical original five scalar readings. This distance is evaluated **after** the advance, separately for each starting panel.

The derivation assumes the parity-controlled unitary class and physical calibration of the representation. General substitution, arbitrary coupling to a private memory, unequal angles across nominally matched panels, or correlations between runs require separate tests. A vanishing scalar alone does not rule them out.

## A bounded additional read and the original F09 defect

There is a cheaper statistical route if the mixed Gram means are already being estimated. Retain **only the product of the relative sign bits** H on every site in each advanced self-panel. This is a ±1 read. Write W for the sum of its two expectations. The F=[n] formula above has trivial character and odd parity. It gives

    W = T (Im φ)²,
    R + R′ = (1+c)T,
    Δ = 1 − ((R+R′−T)/T)² − W/T.

Thus a **single additional scalar, measured without any new layout**, suffices. No normalization by G is needed, even near a full period. This does not contradict minimality within the proper-bin menu, which excluded the full bin. The identity also provides a cross-check against the independent Z expansion. Missing one of the five original hot Gram scalars need not destroy this particular leakage test. It uses only T, R, R′ and W.

For simultaneous absolute errors bounded by ε on those four numbers with T>ε, clip the estimated c to [−1,1] and the estimated W/T to [0,1]. Quotient perturbation bounds their errors by 4ε/(T−ε) and 2ε/(T−ε), respectively. The inferred Δ, clipped to [0,1], therefore has error at most 10ε/(T−ε). In particular, if the base hot Gram estimates are already charged, the marginal price for estimating W to ε with failure probability at most δ is at most ceil(8 ln(2/δ)/ε²) independent paired trials, with no n-dependent factor. The base Gram samples still pay their own 2ⁿ rescaling. Independence is required between trials, not between measurements contributing to the same trial.

The scalar measured here is exactly the off-diagonal **compression defect** of [Core XV §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/dc788b239bac6f6f3372d34304ddbbcf7ce954a7/new/joint-acquisition-frontier/core-concordance-v1/PARITY-GAUGE-DYNAMISM-AND-F09-RETURN.md#L51-L64) in the enlarged angle family. Let E be the trace-preserving projection onto the logical algebra and V the represented evolution as an operator on matrices. On its logical range,

    E − E V† E V E = E V† (I−E) V E.

The compressed forward action fixes the two diagonal blocks of A, multiplying the off-diagonal blocks by φ and its conjugate in one order. Following it by the independently reset compressed reverse therefore costs exactly Δ on those blocks. The actual inverse with the same environment has zero loss. Core XV supplied the defect law in the additive case. The additional result here is its recovery from the original paired registers without access to the frequency labels or a calibrated reverse. These two records together distinguish endpoints under specified operations. They do not infer the occurrence of an actual inverse.

### Evidence

[leak.py](leak.py) reruns the E and U h-turn programs. The active restrictions A=Z, B=X follow by choosing a positive A basis and its J images. For n=3 the program contracts integer real and imaginary parts of the active density directly against all 27 A,B,Y strings for every one of 256 assignments of fourth-root phases to four sectors. The two input directions are (3,4)/5 and (−4,3)/5. It checks all Walsh coefficients through their squares, the full-sign shortcut, the streamed product expansion, purity on each sector and the one-bin controls. The least collision pairs for all 63 insufficient subsets of the six proper bins are read from the interpreter, along with the single sufficient subset. The aggregate XOR in [Leakage.obl](Leakage.obl) applies only to this single-bin bank. The general statistic is the signed arithmetic above. [Lean](Leak.lean) verifies the variance and zero-energy implications on arbitrary finite lists of rational unit points, four-character Parseval and the shortcut identity. It does not formalize the complex operator argument.

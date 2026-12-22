# A signed finite-band test for periodic Navier–Stokes

[Overview](Report.md) · [Interactive calculation](explorer.html#flow) · [Fourier calculation](flow.py) · [Packet check](packets.py)

## The target and the measurement

Take the unforced incompressible 3D periodic problem with viscosity ν>0 and smooth data, [Fefferman's problem B](https://www.claymath.org/wp-content/uploads/2022/06/navierstokes.pdf), rescaled to the 2π torus. Use normalized Haar measure, Euclidean Fourier lengths and a cube cutoff in the integer index. A constant velocity may be removed by a Galilean change. The standard H¹ local continuation result is the analytic input. See [Tao's periodic formulation](https://arxiv.org/abs/0710.1604). Related work includes the [dissipation wavenumber approach of Cheskidov and Shvydkoy](https://arxiv.org/abs/1102.1944) and [Miller's strain criterion](https://arxiv.org/abs/1710.05569). These provide context. The specific estimates and observation protocol below are derived directly.

Let ω=curl u. Use E=‖ω‖₂², D=‖∇ω‖₂² and T=∫ω·(ω·∇)u. Thus E is twice the convention using half the squared norm. The identity E′/2=T−νD follows by curl, integration by parts and zero divergence. A subscript K means taking the Fourier modes |k|∞≤K of u and evaluating the entire quantity on that filtered field. In particular T_K retains only triples with **all three** modes inside the cube. We observe actual coefficients of the full solution. A closed finite Galerkin trajectory is a different input.

## A bound on the unobserved interaction

For integer K≥1,

    |T−T_K| ≤ C √(E/K) D,                C=6√53.

Here is a direct proof with an explicit, deliberately loose constant. Write bⱼ=|ω̂(j)|. For nonzero j, |j|₂ |û(j)|=bⱼ by incompressibility. Each summand of the trilinear stretching form is bounded by bⱼ bₖ bₗ for j+k+l=0. For an omitted triple choose a smallest frequency j in cube norm. The largest frequency has norm M>K and the middle one has norm at least M/2. Hence |k|₂ |l|₂≥max(K,|j|∞)²/2. Allow three choices of smallest position. For fixed j, the sum over k+l=−j of |k|₂ bₖ |l|₂ bₗ is ≤D by Cauchy–Schwarz. It follows that

    |T−T_K| ≤ 6 D Σⱼ bⱼ / max(K,|j|∞)².

The weight squared sums to at most 53/K. The inner cube contributes ≤(2K+1)³/K⁴≤27/K. The outer shells contribute at most Σᵣ₊ (24r²+2)/r⁴≤26/K, where r runs over integers above K. Another Cauchy–Schwarz proves the claim.

## A continuation test using an evolving finite record

Choose any θ strictly between 0 and 1 and any finite B₀>0 with E(0)≤B₀. At each stage start with E≤B. Set

    K(B) = max(1, ceil(2 C² B / ((1−θ)² ν²))).
    A(t) = 2 ∫ from the stage start to t of (T_K − θν D_K) ds.

Keep K fixed within the stage. At the first time A reaches B, replace B by 2B, reset A to zero and use the new K. Keep the negative contributions to A. The only inputs after initialization are ν and the finite signed reading T_K−θνD_K as a function of the solution's physical time. The times are those of the PDE. This adds no clock or metric to the Obelisk primitives.

**Theorem.** On a smooth solution, E(t)≤B+A(t)≤2B throughout each stage. A finite maximal time of smooth existence is equivalent to infinitely many stage completions accumulating in finite time. If there is a finite maximal time, that accumulation occurs exactly there.

As long as E≤2B the tail estimate gives |T−T_K|≤(1−θ)νD. Thus E′/2≤T_K−θνD≤T_K−θνD_K. Integration proves the bound up to the first crossing of 2B. Such a crossing cannot occur before A reaches B. At that instant E≤2B, exactly the next starting allowance. This proves the induction. If only finitely many stages occurred before a finite maximal time, E would be bounded there, contradicting H¹ continuation. Conversely on any compact smooth interval, T_K and D_K are uniformly bounded independently of K, by the bound just proved and bounded E,D,T. Completing infinitely many stages would require an infinite total positive variation, since the thresholds form a geometric sequence. This proves the converse.

A useful quantitative obstruction follows immediately. For any completed stage of duration Δt,

    mean(T_K − θνD_K) = B/(2Δt).

Therefore a singularity requires a sequence of increasingly large **signed** integrated finite-band transfers. Instantaneous high stretching alone does not imply this. The theorem allows arbitrarily many modes as the budget rises, continuous observations and exact integration. It supplies neither a uniform finite cutoff nor a method to compute these traces without the solution.

## Why the scale B/ν² appears

A lower bound can be proved for the related instantaneous question. Given E, D, all individual Fourier powers and the full velocity coefficients below a cutoff, decide whether E′ is positive. No cutoff o(E/ν²) as E/ν²→∞ can answer this uniformly. In fact the ambiguous examples have T=±2νD, far from the threshold. The same examples defeat uniform small-relative-tail estimates at that smaller scale. This does not assert that E′ is decidable from the larger cutoff for arbitrarily small margins, or that every possible continuation test needs this resolution.

**Constructive proof.** For real fields use û(k)=i aₖ with real odd a and k·aₖ=0. Then

    T = Σ_{p+q=k} |k|₂² (aₚ·q)(aₖ·a_q).

This follows by pairing the Fourier equation with |k|₂² û(k). The pressure is orthogonal. Take three centers c₁=(1,0,0), c₂=(0,2,0), c₃=c₁+c₂ and polarizations b₁=(0,1,0), b₂=b₃=(0,0,1). Near each positive center put

    aₖ = |k|₂² bⱼ − (k·bⱼ) k    when |k−N cⱼ|∞ ≤ floor(δN).

Reflect oddly and set all other coefficients to zero. For small fixed δ the boxes are disjoint and the only resonant triples are permutations and sign reversals of the center relation. Indeed every nonzero integer center mismatch has cube norm ≥1 and the perturbation is at most 3δ in scaled units.

Group all terms associated to p from box 1, q from box 2, k=p+q from box 3, including their other orderings and opposite triples. Dividing this grouped quantity by N⁹ gives a polynomial in p/N and q/N. At the centers the three coefficients after division by N² are b₁,4b₂,5b₃. Only the advection by ±c₁ survives. Its grouped value is 2·(5−4)·2·4·5=80. Continuity makes every grouped value at least 40 for sufficiently small fixed δ>0. There are Θ(N⁶) such groups, by restricting the first two offsets to half the box for the lower bound. Consequently

    T ≍ N¹⁵,       D ≍ N¹¹,       E ≍ N⁹.

The last two estimates use Θ(N³) frequencies of magnitude comparable to N with amplitudes comparable to N². Multiply the entire field by λ=2νD/T, using the unscaled D,T. The new T equals 2ν times the new D, and the new E is comparable to ν²N. Negate the field. The powers, E, D and every coefficient below (1−δ)N agree, while T reverses. These are valid smooth initial data for the full equation. This proves the claimed order obstruction. The [finite packet calculations](packets.log) independently verify the signs for up to 2,058 modes. The existence proof uses small δ by continuity, with no inference from those finite cases.

## The exact Obelisk calculation

The seven positive wavevectors are the nonzero vertices of the binary cube, ordered 100,010,001,110,101,011,111. Give them the transverse vectors

    (0,1,2), (2,0,−1), (1,3,0), (1,−1,2), (2,1,−2), (1,2,−2), (2,−1,−1).

Independently change their signs, extend oddly and multiply by i. There are 128 real divergence-free fields with the same Fourier powers. An independent curl computation checks stretching directly and the nonlinear kinetic-energy contribution is zero for every row.

| Triad in 1-based indices | 124 | 135 | 167 | 236 | 257 | 347 |
|---|---:|---:|---:|---:|---:|---:|
| Signed coefficient | 12 | 14 | −8 | 10 | 18 | 4 |

Multiply each coefficient by the product of its three signs and add. The result is T. All fields have E=172 and D=340. At ν=1/10 fields with T=50 and −50 have E′=32 and −168. The first is the all-positive input. Flipping signs 4,5,6 gives the second. This is a growth test at one instant.

The native minimum repair is [four triad signs](native/stretch.result.json), with 12 optimal menus, compared with [seven individual signs](native/signs.result.json) in the other menu. The four triads 124,135,167,236 suffice. Snapshot T has 14 values. Under the seven allowed single-sign flips the [smallest reusable record](native/future.result.json) has 16 states. Zero-based rows 3 and 4 both give −14. Flipping the last sign changes them to 46 and 30 respectively. These are specified interventions on data, not a claim that the PDE spontaneously executes those flips.

**General law.** For a scalar reading f on binary signs x∈F₂ᵐ write its unique Walsh expansion f(x)=Σ cₐ(−1)^(a·x). Combine repeated characters before discarding zero coefficients. Let r be the binary rank of the remaining a's. The smallest record preserving f under all future sign flips has exactly 2ʳ states. The minimum number of parity probes to recover f at one instant, when the support characters are available, is r.

Indeed f(x+h)=f(y+h) for every h precisely when a·(x−y)=0 for every supported character, by uniqueness of the expansion in h. The equivalence classes are cosets of that annihilator. Any fixed panel of parity probes has a linear kernel. Its cosets can recover f only if every kernel element preserves f under all translations. Thus the probe rank must be at least r. A basis of the support suffices. This uses the [Obelisk recovery condition](../../obelisk-v7/core/Obelisk/Recovery.lean) with the actual admissible interventions. For general Boolean threshold readings the required characters need not belong to a restricted menu, so the code checks both quantities separately.

The native sweep at thresholds 0,6,14,18,22,30,46,50 finds minimum triad counts 3,4,4,4,4,3,4,0 for the predicate T strictly greater than the threshold. It also computes the corresponding reusable records. The result is a separation between a spectrum, a present reading and the record needed for all allowed interventions. The unresolved PDE question is whether the actual dynamics exclude finite accumulation of the signed stages for every smooth datum.

## The geometric meaning of the quotient

Each of the 16 native states is precisely one orbit of translations x ↦ x+πh, h∈{0,1}³. Such a translation changes the sign on k by (−1)^(k·h). Every triad product survives, because its three labels sum to zero modulo two. The unit modes distinguish all eight translations. There are 128/8=16 orbits, exactly the computed state count. [Direct check on every input](translation.log)

This extends to arbitrary finite Fourier cubes. Keep one member of every pair ±k in 0<|k|∞≤L, with m=((2L+1)³−1)/2 independent signs and arbitrary fixed real transverse polarizations in the imaginary coefficient convention. For **generic** polarizations the minimal reusable record for stretching has 2^(m−3) states. Its only ambiguity under the specified sign interventions is half-period translation. For the nonnegative octant with its negatives, replace m by (L+1)³−1.

To see this, write the invisible sign change as a binary function d(k)=d(−k). Every nonvanishing triad coefficient forces d(p+q)=d(p)+d(q). It suffices to keep the relations obtained by splitting a signed unit coordinate q off a vector k with at least two nonzero coordinates, taking p=k−q within the same closed orthant. These terms are generically nonzero. Indeed p and q are nonparallel with p·q≥0. Choose the polarization at q in their plane perpendicular to q with a nonzero dot product with p. Choose equal unit normal polarizations for p and k. The grouped coefficient is twice that dot product times |k|²−|p|², which is nonzero. Each required coefficient is therefore a nonzero polynomial on the space of transverse polarizations. No other signed relation among the same three nonparallel pairs can cancel it, since the relation is unique up to overall reversal and ordering, already grouped. The finite product of these polynomials is nonzero. The exceptional set is contained in its zero locus.

In each orthant subtract the linear function k·h matching the three unit values. The remainder vanishes on units. For each axis i choose another axis j. The remainder at r eᵢ+eⱼ vanishes by repeatedly removing eᵢ until only eⱼ remains. Removing eⱼ instead shows it vanishes at r eᵢ, including every multiple up to L. Here eᵢ and eⱼ are signed unit vectors of that orthant. Applying the splits to every mixed vector now finishes by induction. Evenness identifies the unit values across orthants. Thus the only surviving ambiguity is the three translation bits. Conversely they always survive. This proves rank m−3. The [checker](translation.py) independently computes the ranks of the generating relations through L=10 at selected sizes.

For nongeneric polarizations, the exact additional ambiguity is 2^(m−3−r) translation orbits per reusable state, where r is the actual Walsh rank. This is the necessary and sufficient test. A single vanishing interaction need not reduce rank. Nothing here asserts that binary sign controls model arbitrary continuous phases or the future evolution of the unforced fluid.

## Continuous phases and full translations

Allow an independent continuous phase on each Fourier pair instead. Fix the nonzero transverse coefficients, use opposite phases for negative frequencies to preserve reality, and allow arbitrary future phase offsets. The same result now identifies **all spatial translations** of the torus. This assertion concerns the specified phase family with fixed polarization and amplitude.

Here is the proof. Stretching is a real trigonometric polynomial in the m phases. Each noncollinear triple contributes a complex coefficient times exp(i(φₚ+φ_q−φₖ)) and its conjugate, with φ₋ₖ=−φₖ. The coefficient is generically nonzero for the required splits by the preceding real example. Terms involving a repeated wave pair vanish by collinearity and incompressibility. Equality of the response for every future offset is equivalent by Fourier uniqueness to equality of all supported characters. The invisible differences therefore satisfy the same additive relations in ℝ/(2πℤ), this time with d(−k)=−d(k). The signed-unit proof works verbatim with that change. It gives precisely d(k)=k·a modulo 2π for a point a of the physical three-torus. Conversely each such difference is a translation and cancels in every triple. The quotient is a torus of dimension m−3. One explicit coordinate system subtracts the unique linear phase making the three positive unit phases zero.

Even the finite offset grid {0,2π/3,4π/3}ᵐ suffices to distinguish all these equivalence classes. Each phase frequency is −1,0 or 1 because collinear repetitions vanish. These are distinct modulo three, so the discrete Fourier transform separates every supported character without aliasing. This is an existence bound on a diagnostic family, not an efficient experimental prescription. On the two-point grid the opposite characters alias. This explains why lifting binary interventions to general phases requires a separate argument.

## A linear number of controlled readings

The exponential grid can be avoided. For the generic cubes above, **at most 12(m−3) scalar stretching evaluations** recover the continuous phases modulo translations. The count assumes repeatable phase changes on the same initial field, an absolute stretching reading, calibrated nonzero triad coefficients and noiseless data. There is no claim of numerical stability near a vanishing coefficient.

For a chosen noncollinear relation p+q=k, write its contribution as Re W, with W=c exp(i(φₚ+φ_q−φₖ)) including the known complex weight. Let Δⱼ(h) be the difference between the response after shifting mode j by h and the original response. Choose the orientation of the shifted member of each conjugate pair to match the displayed relation. All shifts refer to the same underlying field. Apply a mixed difference on precisely these three pairs,

    A = Δₚ(π) Δ_q(π) Δₖ(π) T,
    B = Δₚ(π/2) Δ_q(π) Δₖ(π) T.

Every term missing any one of the three variables cancels. Only the chosen triad and its conjugate remain. On W the multipliers are −8 and 4(i−1), so

    Re W = −A/8,           Im W = −(2B−A)/8.

Dividing by c gives the exact phase character. The two differences together use at most 3·2·2=12 distinct evaluations. This is an inclusion-exclusion measurement on three interacting Fourier pairs.

Exactly m−3 relations suffice for a triangular reconstruction. Set unit phases to zero by translation. For each positive axis i choose helper axis j cyclically. First compute phases of r eᵢ+eⱼ in increasing r by adding eᵢ to the preceding member, beginning with eⱼ. Then solve for each multiple r eᵢ with r≥2 by removing eⱼ, using the measured relation (r eᵢ)+eⱼ. These helper chains are disjoint when axes are chosen cyclically. Their negatives are known by conjugacy. Fill all remaining mixed vectors by increasing sum of absolute coordinates, removing one signed unit as in the rank proof. Each step obtains one previously unknown pair from one relation with coefficient ±1 on the unknown. This avoids modular division and its possible ambiguities.

In the seven-mode example the reconstruction order is 124,135,236,167. The [exact phase test](phase.py) enumerates the 256 quarter-turn fields with the three unit phases fixed. It computes each scalar response directly from the ordered Fourier convolution terms using the exact cosine values at quarter turns. It reuses offsets shared by triangles and verifies reconstruction in **38 distinct settings** for every field. The [native decoder](native/phase.result.json) recovers the four relative phases from the resulting eight quadratures. This is a tested upper bound. Minimality of the 38 settings is open.

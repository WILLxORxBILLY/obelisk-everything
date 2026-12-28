# When a hidden orientation can open the next contact

[Interactive experiment](index.html) · [Lean proof](Probe.lean) · [Native runs](exact.log) · [Feedback checks](trigger.log)

## The question

An initial site is an ordered pair (i,j) drawn from an arbitrary probability matrix P on n bins. A pooled read reports one endpoint, chosen by an independent fair coin, without its label. We use ensembles of identically prepared sites. A single pair of outcomes cannot identify an unknown distribution. All identifiability statements refer to exact laws.

The observation is [fine_pooled](../../obelisk-v7/engine/arena/evaluate.py#L139). The host is the existing [MatchedCylinder](../../obelisk-v7/engine/arena/hosts.py#L128). The new permission is to keep two draws on the **same site trajectory**, with independent endpoint coins and no disturbance. There are two trial types. The baseline takes both draws at time zero. A response trial inserts a transition before the second draw. This changes the observation contract in the old [blind-space test](../../obelisk-v7/engine/arena/observe.py). No second sheet, private-state read or external label is supplied.

Write A and B for the row-stochastic kernels giving the later first and second coordinate marginals from their respective starting bins. The joint transition need not factorize. A future scalar score h has contrast z=(A−B)h. A response channel records its joint expectation with each of the n possible first bins. One channel is a vector of n numbers. With a fully logged later bin, many channels can be calculated from the same trials.

## 1 · A collision that lasts forever

Let S=(P+Pᵀ)/2 and Q=(P−Pᵀ)/2. The isolated pooled reading at a fixed time is (P1)ᵀA/2 + (Pᵀ1)ᵀB/2. Any antisymmetric circulation Q with Q1=0 changes neither marginal. This holds at every time for coordinate-local dynamics, including the cylinder. For n≥3, the space of these perturbations has dimension (n−1)(n−2)/2. Use a small positive and negative multiple about the uniform law to get honest probabilities. They are transposes, hence have identical Shannon entropy. All additive energies a(i)+b(j) have identical means. Every statistic of any one pooled observation agrees.

The default four-bin witness is P± = 11ᵀ/16 ± Q with

    48 Q =  0   0  −1   1
            0   0   3  −3
            1  −3   0   2
           −1   3  −2   0 .

All isolated looks, all zero-lag pairs, and even the first response column agree. The second response column separates them.

## 2 · Exactly how much remains invisible

Let M(P) be the first-by-later joint probability matrix. Expanding the two fair coins gives

    4 M(P) = [diag(P1)+Pᵀ] A + [diag(Pᵀ1)+P] B.

The zero-lag law M₀ has A=B=I, so S=2M₀−diag(M₀1). All remaining differences are skew. For q=Q1,

    4[M(P)−M(S)] h = [diag(q)−Q] z.                         (1)

Thus the relevant object is the **difference of the two response laws**, acting on the unresolved part of the preparation. Equal endpoint dynamics kill it even with unlimited samples. For the circulation witness the right side is −Qz, a literal contraction of a skew form. In four bins the zero-sum subspace is three dimensional. This is the cross product in the interactive figure.

**Dimension theorem.** Put U=span{1,z₁,…,zₖ}, d=n−dim U and let U² span all pointwise products of two vectors in U. The exact dimension of the unresolved linear space is

    d(d−1)/2 + n − dim U².                                    (2)

This counts real directions, attained around every strictly positive law. Positivity can further restrict solutions on a face of the probability simplex.

**Proof.** The kernel condition is Qx=diag(q)x on U. Since Q is skew, comparison of ⟨y,Qx⟩ and −⟨Qy,x⟩ forces q perpendicular to U². Conversely any such q makes diag(q)U perpendicular to U. In the orthogonal split U ⊕ U⊥ let C be diag(q) restricted to U with values in U⊥. Choose the block operator

    Q = [ 0   −Cᵀ ]
        [ C     J ]

for arbitrary skew J on U⊥. This extends the prescription, and Q1=q because 1 lies in U. These are all extensions. The dimensions of J and q add, proving (2). When both initial marginals are known, q is fixed for differences at zero, so only the first term remains. The pointwise products here are operations on supplied vectors. No physical multiplication law is inferred from reversibility.

**Exact criterion.** Recovery holds iff d≤1 and U² spans all bins. For d=1 let v span U⊥. If v has two nonzero entries it is proportional to a bin difference, and all products keep those two bins equal. If at least three entries are nonzero, every potential blind matrix diag(q)−Q has rows uᵢvᵀ. Off-diagonal skew gives uᵢvⱼ=−uⱼvᵢ. Three nonzero coordinates force the three ratios uᵢ/vᵢ to vanish. Then every uᵢ vanishes. This final argument and decoder implication are checked over rationals in [Probe.lean](Probe.lean). For example v=(1,−3,5,−3) is the four-bin missing direction. A bad design is U={x:x₁=x₂}. It misses only one direction yet cannot distinguish the ordered point masses (1,2) and (2,1) under these joint columns.

## 3 · Sharp response budget on the original cylinder

Use one uniformization tick I+Lᵀ/4 on functions for the repository's amount generator L. The total outgoing rate is at most four, so this is a stochastic matrix. This is a discrete step with the same generator structure, not the heat semigroup at elapsed time 1/4. For D=A−B the exact radial face and volume weights yield, in zero-based bins,

    4(2i+1)(Dh)ᵢ = h[min(i+1,n−1)] − h[max(i−1,0)].

This also describes the continuous-time derivative after removing the factor 4. For any positive sufficiently small fixed heat lag the same successful minors persist by analyticity after dividing the contrast by lag. No universal finite lag is assumed.

**For every n≥3 exactly n−2 response channels suffice and are necessary**, given the full zero-lag baseline. This holds even against arbitrary fixed scalar scores, each paired with the full first bin. Fewer leave d≥2. Choose independent u,v in U⊥. Then uvᵀ−vuᵀ is an invisible nonzero circulation. The same lower bound applies to sequential exact-law choices by answering as the uniform law until the last probe, then perturbing within its common kernel. It does not apply to arbitrary nonlinear access to P.

For attainment use the first n−2 indicator columns of D. A vector perpendicular to these columns has vᵢ=(−1)ⁱ(2i+1)v₀ for i=0,…,n−2 by the first-column equation and the two-step recurrence. Orthogonality to 1 fixes the last component to (−1)ⁿ⁻¹(n−1)v₀. This line has full support. Section 2 applies. For n=2 a single nonconstant contrast suffices and is necessary. For n=1 nothing is required.

An attaining decoder computes S, subtracts its predicted joint columns, solves (1) for the n(n−1)/2 skew entries by ordinary elimination, then returns S+Q. For n=4 the six unknowns fall to two after one indicator, then zero after any two. One surviving direction after the first read is a circulation and one changes the marginals. This is why a direction count in the circulation subspace alone would be wrong.

## 4 · From information to an actual permission

Fix a strictly positive reference law π. For each unordered pair redistribute its observed total in the proportions πᵢⱼ : πⱼᵢ. Call this linear map Eπ and its result R. Diagonal entries are unchanged. Eπ is idempotent and is the orthogonal projection in the inner product Σ xᵢⱼ yᵢⱼ/πᵢⱼ. Indeed (P−R) sums to zero on each pair while R/π is constant there.

Define the hidden square Hπ(P)=Σ(P−R)²/π. It has three exact forms,

    Hπ(P) = ||P−R||²_{1/π}
           = χ²(P||π) − χ²(R||π)
           = Eπ-law[ Varπ(P/π | unordered pair) ].

The last expectation is under π. Likewise D(P||π)−D(R||π)=D(P||R) by cancelling log(R/π) on every pair. Both deficits vanish exactly when P=R. For uniform π, R=S and D(P||S) is the Shannon entropy increase on randomizing order. The gate below measures the quadratic deficit exactly. It detects the positivity of the logarithmic deficit. These magnitudes are different.

**Construction.** Give each fresh trial a fair, logged choice of baseline or lag. Let T map a probability vector to that labelled outcome law. When retaining only selected lag bins, discard other lag outcomes to a null symbol with score zero. Since the selected laws recover P linearly, choose a score matrix Z with ZT=I−Eπ. Explicitly, reconstruct R from the baseline, subtract its lag prediction, and invert the response on skew differences. In [trigger.py](trigger.py) the columns of V are the six skew basis elements, U is their eight-row measured response, and the left inverse is V(UᵀU)⁻¹Uᵀ. This U is local to the code.

For two independent trials with outcomes a,b, open the next contact with probability

    g(a,b) = 1/2 + ⟨Zₐ,Zᵦ⟩_{1/π}/(2B),
    B = max |⟨Zₐ,Zᵦ⟩_{1/π}| > 0.

Independence gives the exact feedback law

    Pr(open) − 1/2 = Hπ(P)/(2B).                              (3)

The action can simply enable one additional joint observation. This rule never queries the hidden site. A positive residual increases access in expectation. It does not guarantee an opening or a correct inference from one event. The available connection, the reference, the controlled timing, the independent preparations and the gate rule are supplied. The residual does not create a physical port out of nothing.

**Two independent preparations are minimal** for a fixed rule with strictly higher mean on every departure, including both signs. Any processing of one initial draw, even a full adaptive trajectory with fixed conditional law, has mean affine in P. Opposite small skew perturbations average back to the reference. Their two means cannot both exceed its mean. Two copies attain (3).

**Zero false openings are impossible at finite copy count** if the reference has full support. Every outcome with positive probability for some population has positive probability under the full-support reference by mixture over starting tuples. A nonnegative gate with zero reference mean must vanish everywhere accessible. This forces a baseline or a change of contract.

No fixed finite number of independent copies can measure the logarithmic deficit exactly in expectation over the whole simplex. Any such expectation is polynomial in P. On a line exchanging mass between two orientations with their sum fixed, the logarithmic deficit has second derivative proportional to 1/p+1/(s−p), which is not polynomial. This explains the exact quadratic versus logarithmic distinction without postulating a new entropy.

## 5 · Energy test and the choice of zero

The actual cylinder stationary law is πᵢⱼ=(2i+1)/n³. The equal-split trigger fires above baseline by 247/18874368 at this reversible stationary law for n=4. This refutes its interpretation as a universal detector of thermodynamic disequilibrium. With the equilibrium split the excess there is exactly zero. At the uniform law the roles reverse. These fractions use the uncalibrated response norm, with bins 0 and 1. [Exact checks](trigger.log)

If a physical model supplies π∝exp(−βE) with fixed microscopic reference counting and a bath, then kBT D(P||R) is the corresponding free energy difference F(P)−F(R), by direct substitution. The same stationary probabilities can instead arise from unequal volumes, precisely what the cylinder uses. A stationary weight alone cannot distinguish energy from multiplicity. No heat or work in joules is inferred.

More precisely, fix the pair totals and start at R. Tilt each conditional law by exp(−tV), renormalizing inside its pair. The derivative is −R(V−E_R[V|pair]). Therefore

    D(P_t||R) = t² E_R Var_R(V|pair)/2 + O(t³).

At R=π the calibrated gate excess is t² Eπ Varπ(V|pair)/(2B)+O(t³). For V an energy and t an inverse-temperature increment this is exactly the within-pair energetic variance at leading order. At fixed preparation the orthogonality belongs to the residual relative to the retained pair, not to a new form of energy. The quadratic response and entropy curvature coincide locally after the specified normalization.

## 6 · What was checked

- [Canon](canon.log) · [Replay](prior.log). Existing arena certificates passed, including detailed balance and the one-time blind rivals. The multiplication and thermal-vacuum objections remain in force.
- [Exact computations](exact.py) use original rational transition and observation matrices at n=2…10. [Core receipts](exact.log) cover n=3…7 on finite rival families constructed to collide against every undersized bin set. Both a tick and half-mixed tick were replayed with expected digests. The local core_compile also checked each tick minimum. The all-n proof is above, independent of finite enumeration.
- [Dimension tests](fast.py) compare direct ranks against (2) for 1,360 binary designs and 112 seeded signed designs. [Results](fast.log). The last score ranges concern a separate full-contrast inversion, not a bound on the minimal design.
- [Lean](lean.log) verifies the rank-one obstruction, its decoder consequence and scalar inequalities. The dimension theorem, cylinder recurrence and general probabilistic arguments are written proofs. [Feedback](trigger.py) verifies all 256 pairs of latent point masses for each four-bin matrix identity, hence arbitrary mixtures by bilinearity. [Calibrated gate](chi.json) uses B≈641198.62. Large normalization suppresses signal. A different score tuned on the first example improves its uncalibrated excess 3.045× but weakens the second tenfold. This is an in-sample contrast, not a universal improvement. [Probabilities](tuned.json)
- [Visualization tests](visual.log) compare 1,536 control combinations and 101 reference mixtures against analytic and rational results. The model is classical and finite. The Hilbert diagram uses a literal orthonormal basis, not a physical-space reconstruction.

The squared-mean estimator is a standard independent-copy idea, related to kernel mean tests in [Gretton et al.](https://www.jmlr.org/papers/volume13/gretton12a/gretton12a.pdf). The specific contribution claimed here is this derivation within the recovered Obelisk study. No global priority claim.

# Approximate exchange without a numerical dimension cap

[Forward experiment](EMERGENT.md) · [Native coefficients](lift.obl) · [Finite checks](tracial.py) · [Lean arithmetic](Tracial.lean)

Use [the formulation protocol](../../algorithm-20261223/ALGORITHM.md#41-the-protocol) at enactment. The original bank A acts on S of dimension d=16. The hidden space E has **arbitrary finite** dimension m. All participating memory is counted. The case is one fixed unitary T on S⊗E, used **twice forward**. Prepare a Bell input on S with a protected reference, use T, privately randomize S by the actual 256 grades, use T again, and test Bell return. Write g for the true pass probability and ε=1−g. Here the hidden marginal before the input is **tracial** I/m. This is a substantive population assumption. The resulting score measures an average over the whole specimen. A stationary state confined to one sector need not have this property.

The target is whether the same T implements exchange of S with a hidden copy of S, allowing other memory to evolve. Our distance is the Hilbert–Schmidt norm normalized by the dimension of the space on which the operators act. Write τ for normalized trace and ‖X‖₂²=τ(X†X). The result is uniform in m.

## 1. What the score forces

Write m=16k+r with 0≤r<16 and h=min(r,16−r). Then

    m ε ≥ h (1−h²/256).

For r=0,1,2,4,8 this bound is attained at every such m. For instance m=17 caps g at **4097/4352**. Claims of sharpness here are confined to these residues.

There is a choice of hidden coordinates E=(S′⊗K)⊕R, of dimensions 16k and r for the two summands, with S′ a copy of S. There are unitaries U on K and W on S⊗R such that

    T₀ = (SWAP_{S,S′} ⊗ U) ⊕ W,
    ‖T−T₀‖₂² ≤ 8 ε + 4 r/m ≤ 72 ε.

The r levels cannot in general be avoided in the original space, since a unital matrix factor of order sixteen needs dimension a multiple of sixteen. If r≤8 the upper estimate improves to (40/3) ε. If r>8 one can instead **add** 16−r missing levels to the mathematical comparison, extend T by identity there, and obtain squared distance ≤(56/3) ε to a whole-space exchange in that enlargement. In either nearest-multiple choice the fraction of levels added or set aside is at most 4ε/3 relative to m. Padding supplies no physical hardware.

At perfect return the entire hidden space is S′⊗K and T=SWAP⊗U in one choice of hidden coordinates. Thus two forward calls with the selected visible word between them perform that word on S′ and apply U² to K. Two forward calls without the word have the **same** action on K. A relative controlled word therefore needs no control of T. T² need not itself be scalar when there is additional memory. At nonzero ε, replacing T by T₀ in any fixed product of unitaries with N calls costs at most N‖T−T₀‖₂ in this metric, by telescoping. The basis and U are existence statements. The physical forward sequence is known regardless of them.

## 2. A hidden channel directly from the native return

Put A_x=J_x⊗I for the 256 real signed grades, and define channels from matrices on S to matrices on E by

    F(X)=tr_S[T (X⊗I) T†]/d,     G(X)=tr_S[T† (X⊗I) T]/d,
    L=(F+G)/2.

They are unital and preserve normalized trace. The [comparison table](lift.obl) gives all conjugation characters. Their average keeps only zero grade, so a uniform mask acts by the orthogonal projection onto I⊗End(E). The 256 inputs J_x are orthonormal for normalized trace. Expanding Bell fidelity in this basis gives

    g = mean_x Re τ_E(G(J_x)† F(J_x)),
    p = mean_x ‖L(J_x)‖₂² = g + ¼ mean_x ‖F(J_x)−G(J_x)‖₂².

Indeed the first T and the masked partial trace transfer each input (J_x⊗I) into I⊗F(J_x). Move the second call to the tested observable by conjugating with T†. This computes the diagonal entries of the induced channel on S in the grade basis. The mean of those entries is its normalized superoperator trace, the Bell fidelity. Taking the average channel L allows **one and the same hidden basis** to work in both directions.

Use a Stinespring isometry V:E→S⊗H for L, so L(X)=V†(X⊗I_H)V. This is a mathematical factorization of a unital completely positive map. One can obtain it by stacking Kraus operators. Let P=VV† and D=tr_S(P)/d. In an eigenbasis of D stack V into maps V_i:E→S. Then

    D has eigenvalues q₁≥q₂≥…≥0,     0≤q_i≤1,     Σ q_i=m/d=s=k+t,    t=r/d,
    Σ V_i†V_i=I_E,     Σ V_i V_i†=s I_S,     tr(V_i V_i†)=d q_i.

The second sum uses normalized trace preservation. Twirling P by J_x⊗I_H yields I⊗D, hence

    p = tr[P(I⊗D)]/m = Σ q_i²/s ≤ 1.

## 3. The dimension obstruction

Let B=Σ_{i≤k}(1−q_i), v=q_{k+1}, adding zeros as needed. Using q_i≥v in the first k terms and q_i≤v in the rest gives

    Σ q_i² ≤ k−(1+v)B + v(t+B) = k−B+vt.

In particular B/s≤1−p≤ε. Also convexity gives Σ q_i²≤k+t² by concentrating mass at the endpoints. Thus mε≥r(1−r/d) and r/m≤16ε.

**Small remainder.** If t≤1/2, choose a kd-dimensional subspace of E containing the ranges of V_i† for i≤k. The remaining weight of Σ V_i†V_i on this subspace is dB. On its orthogonal complement the part of V_{k+1} acting there has rank at most r. Its output covariance on S is bounded by

    s I_S − Σ_{i≤k} V_i V_i† = t I_S + Σ_{i≤k} (I_S−V_i V_i†).

Each term in the last sum is positive, with total trace dB. Tracing on the rank-at-most-r output support gives at most rt+dB. Including the first subspace yields v≤t²+2B. Substitution gives Σ q_i²≤k+t³ since 2t≤1.

**Small shortfall.** If t>1/2 put α=1−t and Z=Σ_{i>k+1} q_i. The row W=[V₁† … V_{k+1}†] is a contraction from k+1 copies of S to E. Its kernel has dimension at least dα. In I−W†W split off the projection onto any dα-dimensional subspace of that kernel. The positive remainder has trace dZ. The sum of the diagonal blocks of I−W†W is

    α I_S + Σ_{i>k+1} V_i V_i†.

Each diagonal block of the split-off projection has rank at most dα and is bounded by this sum. Its trace is therefore at most dα²+dZ. Including the remainder shows μ=max_{i≤k+1}(1−q_i)≤α²+2Z. The first k+1 deficits sum to α+Z, and the tail eigenvalues are at most 1−μ. Hence

    Σ q_i² ≤ k+1−2(α+Z)+μ(α+Z)+(1−μ)Z
            ≤ k+1−2α+α³.

Together the two cases prove the stated obstruction. Since h≤d/2 it implies h/m≤4ε/3.

**Attainment.** On k complete copies of S in E use ordinary exchange. On the remaining r levels for r=1,2,4,8 decompose S as r times d/r and exchange only its r-level factor with the remainder. In that sector a uniformly random grade acts after return on the unexchanged factor as a complete erasure. Bell pass there is (r/d)². Tracial sector weights give g=(k+t³)/(k+t). For r=0 exchange every copy. The two-step calls here are actual permutations and the [replay](tracial.py) sums the signed Bell amplitudes.

## 4. Constructing the nearby unitary

In the Stinespring space take the projection Q onto S⊗K where K spans the top k eigenvectors of D. Put n=dk, ξ=r/m and b=B/s. Take a coisometry C:E→S⊗K given by the polar decomposition of QV, extending on the kernel if needed. This is possible because n≤m. Then

    tr(QVC†) = ‖QV‖₁ ≥ tr(QVV†Q) = n−mb.

Here ‖·‖₁ uses ordinary trace and all singular values of QV are at most one. Put Y_x=C†(J_x⊗I_K)C on E. Its support is the common projection C†C. The mean alignment

    c = mean_x Re τ_E(Y_x† L(J_x))

is at least 1−ξ−2b. Indeed for Z=VC†, regarded as a rectangular map from S⊗K to S⊗H, mc is the squared ordinary Hilbert–Schmidt norm of its grade twirl. This twirl is an orthogonal projection. The inclusion of S⊗K lies in its range and has squared norm n. Cauchy gives mc≥(n−mb)²/n for n>0. At n=0 the desired bound holds directly.

On operators M on S⊗E take two averages

    P₁(M)=mean_x (I⊗Y_x†) M A_x,
    P₂(M)=mean_x A_x† M (I⊗Y_x).

They are commuting orthogonal projections. The original multiplication signs cancel between the two sides inside each average, including inverses, and the two different averages use commuting left and right factors. The zero grade of Y acts by its support projection. Thus the averages also remove the excluded output or input coordinates respectively. By the definitions, ⟨T,(P₁+P₂)T⟩=2c. Consequently

    γ = ‖P₁P₂ T‖₂² ≥ 2c−1 ≥ 1−2ξ−4ε.

Identify the range of C† with S′⊗K. The joint range consists of SWAP⊗M_K on the retained block and zero elsewhere. Indeed, after removing exchange, both copies of the entire grade basis commute with this map. Only the K factor is left. So P₁P₂ T has this form with M_K a contraction since both averages contract operator norm. Replace M_K by its unitary polar extension U. The resulting normalized trace pairing with T is at least γ, since each singular value dominates its square. Add a unitary polar extension of the discarded diagonal block as W, contributing a nonnegative pairing. This gives ‖T−T₀‖₂²≤2(1−γ) as asserted. When padding by h levels, the new error is (mε+h(1−1/256))/(m+h)≤(7/3)ε and the divisible estimate applies.

## 5. What cannot be improved by taking more hidden dimensions

The square-root **exponent** in the norm estimate is necessary. At m=d take T=(exp(θJ₁)⊗I) SWAP, with J₁ the original charged axis squaring to −I. Then ε=sin²θ and |τ(T²)|=cos²θ. Every exact exchange model on these dimensions has scalar square. Telescoping twice yields ‖T−T₀‖₂≥√(ε/2). We do not claim an optimal upper constant.

No vanishing operator-norm bound on the whole specimen follows. Use exchange on k−1 complete hidden slots in direct sum and identity on a final complete slot. Error is (1−1/256)/k. On the last slot the commutator of T A₁ T† with A₂ has operator norm two because the actual pair is hot. For every exact whole-space exchange the commutator is zero. Telescoping bounds its change by four times the operator-norm displacement. Even as k tends to infinity the distance stays at least 1/2.

Finally a tracial initial state or a known domination bound is essential to this population argument. If σ≥β I/m with β>0, the failure probability for that state bounds the tracial failure by ε_σ/β by positivity. Without quantitative coverage a large bad sector may receive arbitrarily little weight. A perfect test on a single occupied exchange block leaves the unused sectors entirely undetermined.

## 6. Replay and background

Run `python3 -B tracial.py "$OBELISK_LANG"` and `lean Tracial.lean`. The replay consumes the native masks and the signed real representation, checks the explicit equality and obstruction examples and tests the spectral estimates. Lean verifies scaled scalar consequences. The operator arguments above are mathematical. The method uses the standard Stinespring representation, matrix polar decomposition, unitary twirling and projection rounding. The general theme of approximating representations in a normalized matrix norm with a possible size adjustment appears in [Gowers and Hatami](https://arxiv.org/abs/1510.04085). Here the starting datum is the forward-only return score with a fixed visible algebra, and one hidden basis must work simultaneously for both directions.

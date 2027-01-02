# An unbounded precision obstruction on the actual grid

**Theorem.** Write n=Bb with B=2^a and b odd. Let s=(b−1)/2. Use the integral-at-two density convention C,Y in [STAIRS](STAIRS.md), and any integer 1≤r≤a+2. There are at least

    max(0,B−r) s

linearly independent directions in residue with integral lifts x satisfying

    Y C^j x ≡ 0 mod 2^r     simultaneously for every j≥0.

In particular, for n=3·2^a even the entire passive history has at least 2^a−a−2 such directions at precision a+2. No fixed number of binary digits can certify a single survivor by a full-row-rank test on the unrenormalized order-(n+1) stack over those digits. The obstruction persists if one takes arbitrarily many additional derivatives. This is a statement on **Smith valuations**. It does not give a rational counterexample or a real noise estimate.

## 1. Select a whole invariant sector on the actual E sheet

Assume s>0. On E modulo two the slow space is killed and the fast paths are individually semisimple as in STAIRS. Use the monic polynomial q=Q_s over the residue field with Q as there. Its roots are the b-th root parameters z+1/z, excluding z=1 and pairing inverses. Select every fast mode at every root of q. The resulting invariant summand has dimension

    t = Σ_{d|b,d>1} (n/d) φ(d)/2 ≥ B s.

Indeed a root coming from order d dividing b occurs at precisely n/d rows with d dividing 2i+1. This proves the count and gives equality in the lower bound for prime b. In what follows we obtain the stronger bound t−rs.

Lift this summand to a free invariant direct summand over the 2-adic integers. For clarity, the residue minimal polynomial is square-free and splits as q times a coprime factor. Its polynomial projector is obtained by the Chinese remainder theorem. Lift the projector coefficients arbitrarily, evaluate on the exact E matrix, and iterate P↦3P²−2P³. The idempotence error squares up to an integral factor and each change is divisible by the current error, so the limit is an idempotent commuting with E. Choose an integral basis of its image reducing to a residue basis. Denote its columns by X on E and the restricted generator by G. Then q(G)≡0 modulo 2 for any monic integral lift of q. This argument requires no simple spectrum in characteristic zero.

## 2. Complete the rectangle with the same diagonal density

Let H be the free radial density generator and w the vector of ring weights 2i+1. For matrices W of size n by t put

    T(W)=2W+WG−HW,         D₋₁=D₀,       D_{j+1}=T(D_j)−D_{j−1},

where D₀ is the actual E depth-zero column of X (one row for each radius). At every i≥j this recurrence reproduces the E data D_j(i)=X(i,j), by propagation up to the diagonal. Use its values at i<j as I data, with identical diagonal densities on the two halves. Write Z for the resulting two-sheet embedding of the t parameters.

The only free-rectangle equation yet to check is the last depth wall. In residue T acts as right multiplication by G, since H is even. The companion operator

    M = [ T  −I ]
        [ I   0 ]

satisfies M^b≡I modulo 2. Indeed T in residue is semisimple with eigenvalues z+1/z as above, and on each scalar block the two distinct companion eigenvalues are z and 1/z. Repeated squaring gives M^n=I modulo 2^{a+1}. Therefore M^n−M^{−n} is zero modulo 2^{a+2}, since for V=M^n−I the difference is (2V+V²)(I+V)⁻¹. The lower left block of this difference is 2 U_{n−1}(T) with the integral recurrence U₋₁=0, U₀=1, U_{j+1}=T U_j−U_{j−1}. To retain the extra bit use the full identity

    M^n−M^{−n} = (M−M⁻¹) diag(U_{n−1}(T),U_{n−1}(T)).

The multiplier is invertible in residue (there it is diag(T,T)). Thus U_{n−1}(T)≡0 modulo 2^{a+2}. By telescoping the reflecting recurrence,

    Σ_{j=0}^{n−1} D_j = U_{n−1}(T) D₀,     D_n−D_{n−1} = (T−2I) Σ_j D_j.

Both expressions vanish to the claimed precision. All radial marginal readings therefore vanish, since two half-volumes make one. The full rectangle equations hold modulo that same power, including both outer walls. At the split diagonal the free equation is the average of the two half-volume equations at equal density. The E equation holds exactly, so the I equation follows by doubling the free equation and subtracting E. This includes the corners. Consequently

    C Z ≡ Z G mod 2^{a+2}.

No exchange, reset, new site or altered face has been introduced. The rectangle is only a construction of initial states.

## 3. The remaining reading costs at most rs constraints

The depth readings are wᵀ D_j. Since wᵀ H=0, each is wᵀD₀ times an integral polynomial in G. Impose on a parameter v just

    wᵀ D₀ G^j v = 0    for 0≤j<rs.

These are rs equations on t parameters over the 2-adic field. Their integral kernel is saturated and therefore provides at least t−rs independent residue directions. Equivalently, choose a unit minor of a normalized kernel basis. Since the monic polynomial q(G)^r vanishes modulo 2^r, division by q^r gives the same reading congruence at every higher power. Combining with the intertwining congruence and the radial sums proves the assertion for x=Zv. The embedding is injective in residue by restriction to E. Any integral lifts can also be represented by ordinary integer coordinates modulo 2^r.

For a finite stack in Smith form, independent primitive directions killed modulo 2^r can only project in residue onto zero columns and columns of valuation ≥r. In particular, if the order-(n+1) kernel really is one-dimensional, at least t−rs−1 **nonzero** elementary divisors must have valuation ≥r. The proof rules out a uniform direct precision cutoff. It leaves open adaptive divisibility arguments, including tests on rescaled subspaces such as [PERIOD](PERIOD.md).

[precision.py](precision.py) checks the embedding, last wall, slope intertwining, residue independence and the whole generating recurrence on the pinned n=24 host modulo 32.

# 158 · The number of possible F18 counts and the size of an exact uniform seed

[December experiment](../../../beal/Experiment.md) · [positive existence and certified inequalities](../../../beal/Proof.md) · [prior support bound](../../../beal/Memory.md) · [minimum cap](../../../beal/Budget.md) · [transport boundary](../../frontier24/beal/README.md)

## Scope and results

Take the independent-actor experiment in the first link. Start at the first-member span of m independent silent-across positive pairs. Each F18 request applies one common uniform actor, zero included, to the whole current subspace, independently of past actors. Choose the nonnegative integer T independently of all actors. Require the final intersection dimension J to have **exactly** the conditioned law τ, with mass proportional to 1/Dⱼ for j=0,…,m and Dⱼ=∏ᵢ₌₁ʲ(2ⁱ−1). This is stronger than meeting the TV tail optimum by domination. Silent requests count. No stopping policy, physical source of randomness or external clock is derived.

**Theorem A.** Even allowing arbitrarily large requested lengths, exactness requires at least

    m − 4⌈√⌊log₂(2m)⌋⌉

distinct counts. The lower bound holds for signed real combinations too. With the original cap 2m, at most m+1 suffice by the prior positive existence proof and affine elimination. Thus the leading coefficient of the minimum is **1**. The average deficit below m is bounded uniformly over initial intervals of m. The more precise loss test below costs only a few binary digit sums, and cannot give a uniform constant error. Independently, with cap 2m the exact positive minimum is m+1 at 2≤m≤10 and 1 at m=1. The finite data do not settle the all-m additive term.

**Theorem B.** Suppose a single uniform seed in N states selects T deterministically, with cap 2m. For every m≥2, N exceeds 2^{m(m+1)}. Write S=ΣⱼDₘ/Dⱼ, O=S/2^{m mod 2}. Every such N is divisible by O, and **every sufficiently large multiple of O works**. In particular exactly this odd part is attainable. There exist exact positive implementations with

    log₂ N ≤ (5/4)m² + O(m).

The total minimum remains open. The odd obstruction rules out any bounded number of independent fair bits for exact selection. The count alphabet, uniform seed size and Shannon entropy are different resources. The one-seed restriction means a deterministic map of one uniformly sampled symbol into T. There is no rejection, redraw or hidden additional randomness in this model. In particular the [bounded entropy result](../../../beal/predictive/Clock.md) is compatible with both theorems.

Both theorems concern count selection. They impose no constraint on a freely supplied population of Hermitian matrices. For example the same selector can precede either a constant readout or a count-dependent readout. A cost conclusion needs the specific map and a specified sharing protocol. See [151](../../frontier24/beal/README.md).

![Support deficit certificates and equal-seed resources](Plate.png)

## 1. Arithmetic coordinates

Use [the spectral identity, §1](../../../beal/Proof.md) and its [necessity by cyclicity](../../../beal/Memory.md). For clarity, the first m+1 step laws from J=m are triangular with nonzero edge probabilities, hence span. Equality of two polynomial operators on the initial law forces equality on all its iterates. The step matrix has the distinct eigenvalues below, so exactness of F(x)=Σ pₜxᵗ is equivalent to interpolation at every node.

    n=m+1,   g=2ⁿ,    c=m(m+1)/2
    zᵣ=2^{n−r}−2ʳ,    λᵣ=(1+zᵣ)/g,     0≤r≤m
    B(y)=Σ_{j=0}^m 2^{j(j−1)/2} ∏_{r=j+1}^m(y−zᵣ)
    F(λᵣ)=B(zᵣ)/(2ᶜ S).

Indeed B(gx−1)=2^{m(m−1)/2} A(x) by setting i=m−j in the linked proof. There G(1)=S=2^{-m}A(1). Write v for the exponent of two, extended by v(0)=∞. Use ordinary integer determinants and valuations of rational numbers only. The unknown real pₜ never have to be assigned valuations.

## 2. A central group of nodes forces many columns

Choose ℓ≥1 with s=m−2ℓ−1≥1. Put b=ℓ+1. Keep r=b,…,m+1−b, exactly s+1 nodes. Then Yᵣ=zᵣ/2ᵇ are distinct integers. The key asymmetry is

    C(Y)=2^{−b(m−b)} B(2ᵇY) is integral and has degree exactly s modulo 2.

In term j the common power has exponent

    wⱼ=j(j−1)/2 + Σ_{r>j} min(b,v(zᵣ)).

The sum ends at m. Adjacent differences are j−min(b,v(zⱼ₊₁)), equal to −1 for j<b, zero at b and positive after. This uses min(b,v(zᵣ))=min(b,r,n−r) for 1≤r≤m, including the central zero. Thus only j=b,b+1 survive after division by the minimum power, w_b=b(m−b). Each remaining factor after stripping its power is a unit constant modulo 2 off the central group and monic linear inside it. Term b retains precisely s central factors, term b+1 retains s−1. This proves the assertion.

Take any s distinct counts t₁<⋯<tₛ. On the kept nodes use columns (1+2ᵇY)^{tᵢ}, followed by C(Y). Divide the determinant by

    V(Y) V(t) 2^{b s(s−1)/2} / ∏_{i=1}^s (i−1)!,

where V denotes the ordinary ordered Vandermonde product. Expand the first s columns in increasing powers 0≤k₁<⋯<kₛ by multilinearity, grouping permutations. Put E=Σᵢ(kᵢ−i+1). Each term has valuation at least

    b E − Σᵢ v(kᵢ!/(i−1)!).

Indeed the monomial determinant with last column C is divisible by V(Y) over the integers by alternation. The minor of binomial coefficients has denominators ∏ kᵢ! after writing falling factorials. The resulting integer-polynomial alternant is divisible by V(t) for the same reason. The unique E=0 term has valuation zero. Its falling-factorial quotient is one, and modulo two the Y-quotient is the leading coefficient of C in degree s. Reduction takes place **after polynomial division**, so coinciding residues of the nodes cause no problem.

## 3. The hook test, loss and its tails

The row lengths kᵢ−i+1 in reverse order form a Young diagram. At row r, column j the factorial debit is v(s+j−r). Partition it into diagonal hooks, each consisting of the diagonal box with its rightward and downward arms. One hook uses precisely the consecutive integers s−a,…,s+h with 0≤a<s, h≥0. Consequently the following test suffices for every set of counts.

    For all a,h as above, v((s+h)!/(s−a−1)!) < b(a+h+1).            (H)

When (H) holds, every E>0 term is even in the ring of rationals with odd denominator. The normalized determinant is nonzero. In particular the target cannot be a combination of s or fewer columns, since a smaller list could be padded. Undoing the scalings, the integer determinant on columns (1+zᵣ)^{tᵢ}, B(zᵣ) has valuation exactly

    v(V(z)) + v(V(t)) − Σᵢ v((i−1)!) + bℓ.

This proves the adaptive lower bound m−2ℓ without enumerating exponents.

For an interval of d consecutive positive integers, summing counts of multiples of each power of two gives total valuation at most d−1 plus the largest individual valuation. Hence (H) follows from

    v(u) ≤ ℓ(|u−s|+1)   for every positive u.                     (P)

Values u>2m are automatically harmless since v(u)≤u/2<u−s+1. If (H) fails then d≤L=⌊log₂(2m)⌋, by choosing a maximizing u and applying the same estimate. This yields a fast exact (H) test. Use v(q!)=q−popcount(q) by summing the binary floors. Check that

    max_a [popcount(s−a−1)−ℓa] − min_h [popcount(s+h)+ℓh] < ℓ

with both arms cut at L. Conversely a violation gives a single legal nonempty hook, so (H) is exact for the strict termwise factorial bound over all diagrams.

Let A≥1 be an integer and m≥4A+2. If (P) fails at both ℓ=A and ℓ=2A with both offending valuations at most A², the offending integers are within distances strictly less than A and A/2 of centers separated by 2A. They are distinct, less than 4A apart and both divisible by 2^{A+1}≥4A. This is impossible. Taking A=⌈√L⌉ proves Theorem A. Smaller m in the comparison m≤4A+1 only need the trivial one-count bound.

More generally, a deficit strictly larger than 4A requires one of these two tests to have an offender of valuation k>A². For m≤M there are at most 2M/2ᵏ choices of u for that k, and fewer than or equal to 3k/A possible m for the two tests together, by (P). Thus the fraction of m≤M with such deficit is bounded by

    (6/A) Σ_{k>A²} k 2^{−k} = 6(A²+2) 2^{−A²}/A.

Summing these tails bounds the average positive deficit. In contrast the method itself has unavoidable exceptional losses. At m=2ᵏ take a single row of length 2b ending at m. It starts at s and incurs at least k, so (H) fails whenever 2b²≤k. Such a diagram already fits the original cap. No claim of actual linear dependence follows.

## 4. Equal seeds require a large block giving exactly the longest count

Let aₜ be the number of seed values mapped to t. Write P(x)=Σ aₜxᵗ and H=deg P. The [minimum-cap theorem](../../../beal/Budget.md) gives H≥2m−1 for m≥2. Since τₘ=1/S and every fixed-time law is dyadic, O must divide N. Indeed S₀=1 and Sₘ=1+(2ᵐ−1)Sₘ₋₁, whence S₁=2 and subsequently even m give Sₘ≡3 mod 4 and odd m give Sₘ≡2 mod 4.

Put Q(X)=∏ᵣ₌₁ᵐ(X−1−zᵣ), with odd constant term and leading coefficient one. By interpolation at r=1,…,m, there is a rational polynomial R of degree H−m satisfying

    P(x) − N B(gx−1)/(2ᶜ S) = Q(gx) R(x).

Expand 1/Q(X) as a formal power series with odd denominators. Multiplying the left side by this inverse with X=gx gives the following bound on the coefficient Rᵢ of xⁱ in R.

    v(Rᵢ) ≥ min(0, ni−c−(m mod 2)).

The P contribution is integral at two. The B contribution contains gⁱ at degree i, including all cancellations. Now n(H−m)≥n(m−1)≥c+(m mod 2) for m≥2. In every coefficient of Q(gx)R at t≥m the summands therefore have valuation at least n(t−H+m), using i≤H−m. The subtracted target has the same bound. In particular

    g^{max(0,t−H+m)} divides aₜ  for m≤t≤H.

At t=H at least gᵐ seeds must yield the longest count. This conclusion continues to hold for longer finite caps. Since O>1 is odd and divides N, equality N=gᵐ is impossible.

## 5. Achieving the exact odd part with only quadratically many seed bits

First find a strictly positive interpolant M on all t=0,…,2m. At 2≤m≤9 the linked positive solutions on m+1 independent columns allow adding arbitrarily small masses to all other slots, correcting on the basis. For m≥10 we need a quantitative version.

Use the matrix M₀ and right side b₀ of [positive existence §§3–5](../../../beal/Proof.md) in their **row-scaled, unnormalized** form. Its solution has coordinates >0.044. The certified row inequalities imply η<1/2 by combining v−ρ>7η+0.044 and |v|+ρ<7(1−η). Thus each approximate left-inverse row has norm <2¹³ since ε=2⁻¹⁴, and its residual has 1-norm <1/2. Applying such a row at a largest coordinate gives ‖M₀⁻¹‖∞≤2¹⁴. These bounds depend on the prior finite integer certificate, not a new floating-point estimate.

Set f(t)=⌈(2n−t)²/8⌉. Add the polynomial with coefficients

    δₜ=2^{−20−f(t)}/(2m+1),    0≤t≤2m.

In paired row k the absolute contribution of xᵗ after scaling is at most 2^{2k(n−k)−kt}≤2^{f(t)}, by completing the square and |λ|≤2^{−k}. Correct on the old columns by solving against this perturbation. Each change has magnitude ≤1/64, so all old basis weights remain positive. Their raw polynomial coefficients are nonnegative. At x=1 the prescribed unnormalized total is at most 4 by the series bound in §4 there. Normalize to give Mₜ≥δₜ/4.

Now let U(x)=(x−1)Q(gx). Its integer coefficients uⱼ satisfy

    Σ_{j≤t}|uⱼ| ≤ gᵐ 2^{m+1−h(t)},     h(t)=⌊max(m−t,0)²/4⌋.

Indeed U/gᵐ is monic with roots λ₀,…,λₘ. In absolute value these are bounded by powers 2^{-k} with indices drawn from 0,1,1,2,2,… in order of increasing k. Every product contributing to j≤t uses at least m+1−t roots for t≤m. The smallest possible sum of indices is at least h(t), and at most 2^{m+1} subsets occur in all.

Choose N=O·2ᵏ with k≥c+(m mod 2). The signed polynomial N B(gx−1)/(2ᶜ S) has integer coefficients. The difference from N M vanishes on every node, hence is U times a real polynomial of degree ≤m−1. Round each multiplier coefficient to the nearest integer and add the resulting multiple of U to the signed polynomial. Interpolation and total N persist. Coefficient t changes from N Mₜ by at most half the displayed partial norm. Thus positivity follows for

    N > gᵐ (2m+1) 2^{m+23+maxₜ(f(t)−h(t))}.

For t≤m the unrounded difference of exponents is m²/4+m+1/2−t/2−t²/8. For t≥m the unrounded difference decreases. Hence the maximum is ≤m²/4+m+3. Taking the next allowed N costs at most a factor two for m≥10 since S≤(m+1)2ᶜ. This proves the stated upper bound. For smaller m strict positivity alone suffices by taking k large. Reduction by a common factor cannot remove any factor of O. For m=1 simply use T=1. In fact the dyadic factor restriction on N can be removed. For any multiple N of O let G=N B(gx−1)/(2ᶜ S), a polynomial with dyadic coefficients. In the formal series −G/Q(gx), coefficients of index i≥m are integral at two since ni≥c+(m mod 2). For every i<m choose a dyadic rational rᵢ congruent to its coefficient modulo rationals of odd denominator. Such a representative exists by inverting the odd factor of the denominator modulo its power-of-two factor. Put R=Σ_{0≤i<m} rᵢ xⁱ. Then G+Q(gx)R is integral at two in every degree and dyadic, hence integer. Since G(1)=N and Q(g) is odd, the dyadic number R(1) is itself integral. Replacing R by R−R(1) gives an integer signed interpolant at **all** nodes including 1, of degree ≤2m. Use that interpolant instead of G in the same rounding argument. The positivity threshold remains unchanged, proving the assertion for all sufficiently large multiples.

This argument concerns the size of a single equiprobable source. It neither lower-bounds the expected number of bits of a variable-time exact sampler by m² nor charges a turn per possible seed.

## 6. Evidence and replay

* [check.py](check.py) checks the Newton valuations, exact determinants including counts beyond the original cap, the one-row obstruction and [all-length lower bounds](support.csv) through m=4096.
* [small.py](small.py) uses the original tridiagonal counts, with no eigenvalue arithmetic. Project away the target by a pivot, recursively project away each chosen column and check every final column is nonzero. Invertible pivots modulo 2⁶¹−1 witness nonzero integer determinants. The leaf count is checked against each binomial coefficient. For m=2 the only singular two-column set gives signed masses (−1,8)/7 at counts 1,2. Its two columns are independent, so this rules out positive support two. For m=1 one count suffices. Exact positive upper examples are checked with [Certificates.py](../../../beal/Certificates.py), using affine elimination for m=10.
* [seeds.py](seeds.py) constructs positive laws with minimal odd denominator, verifies them by raw actor counts and checks every multiplicity divisibility. [Integer seed multiplicities](seeds.json) are in ascending count order. Each test uses a conservative full-norm rounding scale. The upper bound above uses the sharper partial norm.
* [native.py](native.py) uses the existing F18 actor generator, checks both judgments and each individual reversal, and confirms the signed exception against the m=2 transition table. The sums and rank checks are external arithmetic. [Hooks.lean](Hooks.lean) verifies scaling, weight arithmetic, strict summation over hooks, the two-scale separation and the numerical obstruction. It also checks the seed valuation step, the exponent comparison and the residual inequality. The general determinant, interpolation and rounding proofs are written mathematics.
* [replay.py](replay.py) imports none of the generators. It evaluates the original A on every node and independently tests the seed laws. It also repeats the support search with direct node determinants modulo a second prime. The m=2 exceptional pair is checked separately over the integers in small.py.
* [plate.py](plate.py) reads only the CSV and integer seeds. Regenerate the illustration with `python3 -B plate.py` using Matplotlib 3.10.8. The plot uses floating point for display only.
* [verify.sh](verify.sh) rechecks the generated files and compares all logs. Use Lean 4.36.0 with Mathlib on LEAN_PATH, Python with python-flint and B set to the native obelisk-lang executable. Run `./verify.sh` in this directory. [Combined replay](verification.log).

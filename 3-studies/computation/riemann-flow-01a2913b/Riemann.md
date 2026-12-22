# Counting off-line zeros from exterior readings

[Overview](Report.md) · [Interactive calculation](explorer.html) · [Interval and rational code](xi.py) · [Numbers](xi.json)

## What is supplied

Use the completed function ξ(s) = s(s−1)π^(−s/2) Γ(s/2) ζ(s)/2. Set F(z)=ξ(1/2+z) and g=F′/F. This rotates the variable relative to Bombieri's real-axis convention. The target is the number of **distinct** zeros of F with positive real part, without multiplicities. Each ordinary off-line quartet contributes two. The Riemann hypothesis is the zero target. [Official statement](https://www.claymath.org/wp-content/uploads/2022/05/riemann.pdf)

The record is the list of real values g(x) at positive x>1/2. With s=x+1/2 each is given by

    g(x) = 1/s + 1/(s−1) − (log π)/2 + ψ(s/2)/2 + ζ′(s)/ζ(s).

Here ψ is the digamma function. All samples lie in the half-plane of absolute convergence. No zero ordinates are inputs. The analytic ingredients are classical. See [Lagarias on log-derivative positivity](https://websites.umich.edu/~lagarias/doc/positivity.pdf) and [Suzuki on related positivity criteria](https://doi.org/10.1112/jlms.12785). What follows is a direct derivation of a discrete signature formula, including the indefinite case. No literature priority claim is intended.

## The exterior sampling theorem

Take any distinct real xⱼ>1/2 tending to infinity with Σ 1/xⱼ divergent. Integers work. The subsequence of primes also works. For the first n readings form the symmetric matrix

    Kᵢⱼ = (g(xᵢ)+g(xⱼ))/(xᵢ+xⱼ).

Then

    supₙ n₋(Kₙ) = # {distinct a with F(a)=0 and Re a>0},

where n₋ counts strictly negative eigenvalues and either side may be infinite. More strongly, the same answer is obtained after dropping any samples for which the remaining reciprocal sum still diverges. In particular it is obtained on every tail.

**Step 1. The pairing.** The classical order-one factorization, grouped into ±a pairs using evenness and F(0)≠0, gives g(z)=Σₐ mₐ/(z−a) in this paired convention. Here a ranges over distinct zeros and mₐ is multiplicity. The order-one canonical product has cancelling linear exponentials in opposite pairs, and its remaining linear exponent vanishes by evenness. Also Σ mₐ/|a|² is finite. Pairing the two evaluations by a and −a yields the absolutely convergent identity

    K(x,y) = Σₐ mₐ / ((x−a)(y+a)).

On the complex Hilbert space with one coordinate per distinct zero, take vₓ(a)=√mₐ/(x−a) and let J permute coordinates by a ↦ −conj(a). Then K(x,y)=⟨vₓ,Jvᵧ⟩ with the second argument conjugated. The permutation is a self-adjoint involution. Every on-line zero is a fixed coordinate. Each reflected pair off the line gives one positive and one negative direction. Repeated zeros change the positive weights only. Restriction to any finite span cannot increase the negative index.

**Step 2. Why the exterior readings span.** Suppose h is orthogonal to every vₓⱼ. The meromorphic function

    H(z) = Σₐ conj(hₐ) √mₐ / (z−a)

vanishes at all xⱼ. The series converges locally uniformly away from its poles by Cauchy–Schwarz and the square summability above. For Re z>1 all denominators have modulus ≥1/2. A convenient uniform bound follows directly from

    |a| / |z−a| ≤ 1 + 2|z|.

Thus H(z)/(1+z)² is bounded and holomorphic there. A nonzero bounded holomorphic function in this half-plane cannot have these zeros. Indeed map to the disk by w=(z−2)/z. For x>2, 1−|w|=2/x. Jensen's formula bounds the partial sums of log(1/|wⱼ|) by a constant after removing a possible zero at the origin, whereas −log|w| ≥ 1−|w|. The sum diverges. Hence H vanishes identically, first in the half-plane and then by continuation. Every residue is zero. This proves density without assuming RH.

**Step 3. Exact index.** Pick r orthonormal negative eigenvectors of J. Approximate them simultaneously by finite linear combinations from a common prefix of the v's. Their indefinite Gram matrix is arbitrarily close to −Iᵣ, so some finite prefix has at least r negative eigenvalues. This gives the reverse inequality for every finite r. The real matrices have the same inertia over real and complex scalars.

**Step 4. Scalar test.** Under RH every Kₙ is strictly positive definite. A dependence of the v's would give a rational function Σ cⱼ/(xⱼ−a) vanishing at infinitely many distinct a, forcing every residue to vanish. Conversely, if all leading determinants are positive, every prefix is positive definite by Sylvester's criterion, so the index theorem proves RH. One can therefore use a single sequence of Schur pivots

    dₙ = Kₙₙ − kᵀ Kₙ₋₁⁻¹ k,      k = K₁:ₙ₋₁,ₙ.

Here d₁=K₁₁. A first zero pivot with earlier positive pivots already rules out RH by strictness. For computing inertia beyond a zero pivot use symmetric pivoting. The prefix inertia never decreases by restriction. The test is exact in infinite extent. Its proof gives no cutoff at which all possible failures become visible.

## Why finite agreement can mislead

For any m prescribed samples, set y=z² and D(y)=∏(y−xⱼ²)². Take a monic degree 2m+1 polynomial P with one double negative root and all other roots simple negative. For small ε, P±εD have the same values and first derivatives at each sampled y. The simple roots stay real negative. At the double root one sign splits into two real roots, and the other into a conjugate pair, since D is strictly positive there. Equivalently solve (y−a)²=∓ε D(y)/Q(y) where P=(y−a)²Q. Both even functions have their zeros in |Re z|<1/2 for sufficiently small ε. One obeys the line condition and one violates it.

There is a stronger obstruction conditional only on using an all-on-line reference F with infinitely many distinct imaginary zeros. One can preserve **its actual finite values and derivatives** and its asymptotic ratio at infinity. Choose 2m distinct positive squared ordinates bⱼ and vary one copy of each factor y+bⱼ by a real increment. The derivative of the map from these increments to log ratios and their y derivatives at the m nodes is the confluent Cauchy matrix with columns

    (1/(yᵢ+bⱼ), −1/(yᵢ+bⱼ)²)ᵢ.

Its nullspace is zero. A null vector gives a rational function with numerator degree ≤2m−1 and m double zeros. Separately replace two further high factors (y+B)(y+C) by (y+√(BC)+i)(y+√(BC)−i). Its ratio to the old pair tends to one in value and derivative at every fixed node as min(B,C)→∞. The inverse function theorem now adjusts the 2m low factors by small real increments to cancel the log ratios and derivatives exactly, keeping the low roots negative. The high pair gives a quartet with arbitrarily small nonzero real parts. The finite monic factor change preserves order, evenness, real symmetry, the asymptotic ratio one and all other zeros. This is a countermodel to a deduction from those data alone. It changes the arithmetic function and need not preserve the Euler product.

## Executed controls

The [script](xi.py) computes g via the first two coefficients of an Arb zeta series at each real s, then performs interval LDL elimination at 1,536-bit working precision. The normalized pivot is dₙ/Kₙₙ. Each of the 96 pivot intervals has strictly positive lower endpoint. At size 48 their base-ten log ratios are approximately −69.76127 for x=1,…,48 and −44.81900 for the first 48 primes through 223. The two schedules cover different ranges. The ratio measures a residual in this ordering, not a zero distance or a probability. The decimals shown are rounded from intervals.

For the matched controls take

    P=(y+4)²(y+1)(y+2)(y+6)(y+8)(y+10)(y+12)(y+14)
    D=∏ᵢ₌₁⁴(y−i²)²,      f=P±10^(−d)D,      d=10,14,18,22.

Rational root counts certify nine distinct negative roots for minus and seven for plus, with the remaining two inside |Re(y)+4|≤1/4, |Im(y)|≤1/4. In the latter box |Re √y|=|Im y|/(2|Im √y|)<1/2. All eight controls agree in the first four exact log derivatives. Every plus control has zero negative directions through size 16, one at 17 and two at 18. Every minus control has zero throughout. The [Obelisk run](native/xi.result.json) tests a menu of six binary questions asking whether a negative direction is present at sizes 4,8,12,16,17,18. One question suffices on these eight rows, with two choices. A size-17 question consumes 17 samples. The menu cost does not count raw evaluations. No such finite menu is established for ξ in general.

**Remaining problem.** Prove the scalar Schur inequality at arbitrarily large prefixes using additional structure of ξ, or certify a violation. The index theorem translates the question and gives the count under failure. The positive finite prefixes do not settle it.

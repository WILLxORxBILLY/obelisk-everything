# When the December parity prices detect hidden nonseparability

[Historical sources](README.md) · [Independent calculations](cost.py) · [Rational inequalities](Witness.lean)

## A two-setting test

Use the [Core XI](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b6ead674be0a8833ac40c58f023013af07e61e5e/new/joint-acquisition-frontier/core-concordance-v1/PHASE-LOSS-AND-HIGHER-ORDER-RESOURCE.md) real E or U phase fixture. Take h=3 and the joint +1 ray P of 6,9,96,144. The two symmetric grades are a=96 and b=a+h=99 (binary addition). They anticommute. On each of n odd registers, n≥3, measure the same grade and retain the parity of the outcomes. The comparisons for a and b use separate preparations. The n-fold readings on Ωₙ(Pθ) have absolute means |cos(2θ)| and |sin(2θ)|. The first follows by expanding Rθ* Jₐ Rθ with Jₕ²=−I. The other uses J_b=±JₐJₕ, with its sign irrelevant. The two measures require access to phase-sensitive grades. Mere possession of phase-invariant controls cannot implement these requests.

For arbitrary test inputs define the price from the absolute mean t of each parity. To interpret this as the actual December law one may independently randomize the individual signs uniformly subject to product +1. This preserves the parity and makes the conditional string uniform on its parity class. It costs n−1 independent fair bits and distribution of the constrained signs if physically performed. It is unnecessary on the promised Ωₙ family. The score here uses only the two measured means. Inputs for the two settings must represent the same preparation.

Let f(t)=[(1+t)ln(1+t)+(1−t)ln(1−t)]/2 and Cₙ(t) be the Wyner common information of the parity law in nats. Define

    Dₙ(t) = [ Cₙ(t) + f(t) ] / n.

This is the minimum mean individual entropy deficit conditional on an auxiliary making all terminals independent, by the [December entropy identity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v7-ship/papers/parity-wyner/parity-wyner.tex#L154-L175). It is not the entropy or physical cost of the auxiliary.

**Theorem.** Write c≥s for the sorted absolute parity means. Any fully separable input satisfies

    Dₙ(c)+Dₙ(s) ≤ ln 2.

On the phase family the excess above ln 2 is at least s/60. In particular the test has strict violation at **every** nonstabilizer angle, for every odd n≥3, including arbitrarily near a stabilizer. The four axial pure rays give equality and are fully separable after encoding. In contrast, even the optimal upper-threshold test using only the scalar sum Cₙ(c)+Cₙ(s) misses open neighborhoods of the four axial points. This last claim concerns the sum, not access to both individual prices.

**Operational boundary.** The two native settings are sufficient under exact means. One setting of either kind individually cannot give a universal separability certificate. The projected parity law for any one fixed grade and any t has a fully separable realization by mixing its local eigenvectors. This contrast applies to unrestricted competing preparations. Within a promise fixing the phase circle one exact cosine magnitude already determines the other. No positive uniform finite-sample margin follows as s approaches zero.

## Proof

On a product input let uᵢ,vᵢ be the two local means. Anticommutation gives uᵢ²+vᵢ²≤1, also for complex local density matrices. Then |∏uᵢ|+|∏vᵢ|≤1 by applying Cauchy to the first two sites and bounding every remaining absolute value by one. Convexity gives c+s≤1 for any fully separable mixture. Uniform active signs of prescribed parity at strength one, mixed with the uniform independent law at strength zero, cost t ln 2 per terminal in the corrected score. Hence Dₙ(t)≤t ln 2 and the separable bound follows.

Two useful lower bounds hold simultaneously for 0≤t≤1 and n≥3.

1. Dₙ(t)≥f(t). Given the auxiliary, write Z for the product of the conditional means. Each absolute conditional mean is at least |Z|. Apply monotonicity and Jensen to the convex even extension of f and use E Z=t after adjusting one sign.
2. Dₙ(t)≥37t/60. The positive series f(a)=Σₖ≥₁ a²ᵏ/[2k(2k−1)] gives 60 f(a)≥30 a²+5 a⁴+2 a⁶≥37 a³ for a in [0,1]. Subtraction leaves a²(1−a)(30−7a−2a²−2a³)≥0. Take the mean over terminals and use the arithmetic-geometric mean inequality on the cubed magnitudes. Then |Z|^(3/n)≥|Z| and E|Z|≥t. These lower bounds do not require evaluating the tangent root.

On the phase circle c²+s²=1, so c≥1/√2. For s>0 put y=(1−c)/2. With h the binary entropy in nats,

    [ln 2−f(c)] / s = h(y) / [2√(y(1−y))].

The right side is increasing for 0<y≤1/2. Its derivative has the sign of (1−y)ln(1−y)−y ln y, a concave function on this interval with zero endpoint limits. The ratio is therefore bounded by its value at c=1/√2. This value is at most √2(ln 2−1/4−1/48−1/240)<3/5. The rational controls use √2<1.415 and ln 2<0.694, the latter by six nonconstant positive terms of the exponential series. Combining the two lower bounds gives the excess s/60. For s=0, c=1 the two prices are exactly ln 2 and zero. Rθ at a multiple of π/4 permutes signed words by conjugation, so the four axial projectors are stabilizers. Their Ωₙ encodings are diagonal in a common product eigenbasis.

**Why taking out the deficit loses this uniform threshold.** The [historical envelope and contact analysis](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/4-outside-problems/20261222-repo-obelisk-research-20261220/frontier-closure-20261220/Parity.md) implies Cₙ is continuously differentiable on (0,1). Below contact its second derivative is −1/(1−t²). Above contact write t=aⁿ, z=a² and A=artanh. Then Cₙ′(aⁿ)=a^(1−n)A(a)−A(aⁿ). Multiplying its derivative with respect to a by aⁿ gives

    −(n−1)A(a) + a [Σ_{j=0}^{n−2}(j+1)zʲ] / [Σ_{j=0}^{n−1} zʲ] < 0.

The ratio is ≤n−1 while A(a)>a. The left limit of Cₙ′ at t=1 is (ln n)/2 by the logarithm formula and (1−a)ln(1−a)→0. Thus Cₙ is strictly increasing and strictly concave. On the separable diamond its summed price is largest at c=s=1/2. This is feasible by mixing two aligned product eigenstate ensembles equally, choosing a uniform prescribed positive parity pattern in the selected basis. In the other basis all means vanish. The maximal sum 2Cₙ(1/2) strictly exceeds Cₙ(1)+Cₙ(0). Continuity proves the asserted blind intervals. This witnesses a loss from compressing the two prices to one particular scalar, not a defect of Wyner's definition.

**Cost and evidence.** Each paired trial takes 2n single-grade readings, 2(n−1) binary XORs and two independent n-register preparations. With mean estimates accurate within ε each, interval certification uses the lower endpoints max(0,|estimate|−ε) since Dₙ is increasing. A sum above ln 2 at the lower endpoints certifies nonseparability. The arithmetic proof is uniform. [Exact numerical bounds](cost.py) and [Lean component proofs](Witness.lean) check the constants. The latter do not formalize the logarithmic inequalities or the physical preparation. The score is a mathematical use of the previously published parity variational principle, with no priority claim on entropy inequalities generally.

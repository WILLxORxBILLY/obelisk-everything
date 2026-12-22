# One parity moment determines the optimum for growing boundaries

Use n charge positions and **n quantum levels**. Along n=2^q this means q qubits, far below a positive rate of qubits per charge. Keep the same all-interval questions, independent publication noise t and exact private readback as in [the eight-position experiment](README.md). Write P=binom(n,2)V. Even without publication, P≤n−1 because a row has at most n entries. Equality without publication follows by averaging all one-bit neighborhoods.

**Theorem.** Suppose n≥16 is divisible by four, m=n/2, 0<t<1/2 and W is binomial (n,t). Define

    C(2j) = (−1)^j binom(m,j) / binom(n,2j),      C(2j+1) = 0,
    F(u)  = E [ C(W) / (1+u C(W))² ].

If F((n−1)/16)≤0, let u be the unique root on [0,(n−1)/16]. Then

    P = n E [ 1/(1+u C(W)) ] − 1.                            (3)

Every optimum is supported on one-bit neighborhoods with amplitudes proportional to 1+u C(W) inside each one. In particular every optimum erases all coherences of distance four or greater, even with access to private labels. The root condition holds eventually for every fixed t in this range, and more generally whenever n^(3/2) t → ∞. This is a sufficient finite condition. The small-noise branch for n=8 in [Proof](Proof.md) illustrates why a star-only argument should not be presumed universally valid.

## Where the statistic comes from

Pick a uniformly random set of m positions. C(w) is the mean product of their binary signs on a word of weight w. To see it, interchange the word and the set in the intersection count. Summing signs over w-subsets gives the coefficient of z^w in (1−z)^m(1+z)^m. This is the normalized middle Krawtchouk polynomial. The Walsh description is standard, see [Kirshner and Samorodnitsky, §2](https://arxiv.org/pdf/1909.11929#page=8). It has two properties essential here.

* On every one-bit neighborhood the sum of C is zero. Each character has exactly half its signs reversed by the n possible flips.
* Under the actual public law E C(W)=(1−2t)^m>0.

Consequently the unconstrained maximum P=n−1 cannot hold. Every maximizing row would need n equal entries on a clique. Such cliques are one-bit neighborhoods by the intersecting-pairs argument in [Proof](Proof.md). Their mixture cannot produce the public parity bias. The scalar u adjusts the amplitudes to the necessary bias while keeping the price sum equal to one on every clique.

## Dual inequality without enumerating supports

Put z_w=(1+u C(w))/n. The row inequality to prove is

    vᵀ(I+A)v ≤ Σ_y v(y)² / z_|y|

for nonnegative v supported on at most n words of a single parity, where A is distance-two adjacency. Pad to n words by zeros. Since |C(2j+2)/C(2j)|=(2j+1)/(n−2j−1), the endpoint values are one, the weight-two and n−2 values are −1/(n−1), and every other positive value is ≤3/((n−1)(n−3)). All prices z are positive.

First omit the two endpoint words of weights zero and n. A clique satisfies the inequality by weighted Cauchy–Schwarz since Σ z=1 there. For a nonclique, two nonadjacent vertices share at most six neighbors. They must differ at four positions to share any, and a common neighbor changes two of those four. Thus at least n−7 unordered edges are missing. The norm of I+A on the support is at most its Frobenius norm, bounded by √(n²−2n+14) ≤ n−1/2. Multiplying by the largest z gives at most

    (1−1/(2n))(1+3/(16(n−3))) < 1.

If an endpoint occurs, each endpoint touches only its own adjacent layer, and these neighbor sets are disjoint. Put h=1/z₀−1>0. In the quadratic slack, minimize over the endpoint entry x using h x²−2x Σ_neighbors v ≥ −(Σ_neighbors v)²/h. This costs at most (n−1)/h times the squared mass of that adjacent layer. The relation z₀+(n−1)z₂=1 gives

    1/z₂ − (n−1)/h = n−1.

On every other remaining layer the unadjusted inverse price exceeds n−1. The remaining complete all-ones quadratic form is bounded by n−1 times total remaining squared mass. This proves the claim, with equality only if there is one endpoint and n−1 equal positive neighbors forming a clique. Zero remaining mass cannot give nonzero equality. In either case all nonzero tight rows are full cliques proportional to z. The environmental argument of [Proof](Proof.md) applies verbatim.

## Positive construction

Write T_w=Pr(W=w), p_w=T_w/z_w². A center of weight j, given squared scale M_j, contributes j M_j to p_{j−1} and (n−j)M_j to p_{j+1}. We need nonnegative M. Here a linear solution without positivity would not suffice.

### Even errors

Multiply the layer equations by |C(2i)|. Each center between two layers now pays equally to both since its signed sum is zero. Thus we need a nonnegative edge weighting on the path 0,…,m with incident sums proportional to

    q_i = binom(m,i) r^(2i)/(1+u C(2i))²,     r=t/(1−t).

The alternating sum is zero by F(u)=0. A positive unimodal sequence with zero alternating sum is sufficient. Solve from the left by successive alternating sums up to a mode and from the right down to it. Each obtained edge is nonnegative by pairing consecutive terms on its monotone side. The alternating-sum identity then gives the mode equation. Undo the strictly positive scaling on each edge.

In fact q is strictly log-concave. The binomial factor in q_i²/(q_{i−1}q_{i+1}) is (1+1/i)(1+1/(m−i))≥1+8/n. At odd i the correction only increases it. For i=2 or m−2 a lower bound for the full ratio is

    (3/2) (15/16)^4 / (1+η)^4 > 1,       η=3/(16(n−3)).

For other even interior indices both neighboring deviations have absolute value ≤η, so a lower bound is (1+8/n)((1−η)/(1+η))^4 ≥ (1+8/n)(1−8η)>1. This proves positivity of the required construction.

### Odd errors

There are single-layer centers at the ends. Set M_n=0 and solve from weight n−1 down. Scale the successive equations at weights 2i+1 by factors d_i with d₀=1 and d_{i+1}/d_i=(2i+2)/(n−2i−2), again equalizing the two payments of internal centers. Up to a common positive factor the demands are a_i x^i where x=r²,

    a₀=1,  a_{i+1}/a_i=(2m−2i−1)/(2i+3),    0≤i<m−1.

The coefficients are symmetric, with a_{m−1}=1 and a_i≥1. For each l, the residual reaching the left edge of layer l is

    U_l(x)=Σ_{i=l}^{m−1} (−1)^(i−l) a_i x^i.

It is positive for 0<x<1. Indeed the recurrence gives

    2x(1−x) U_l′ + (1+(2m−1)x)U_l
      = (2l+1)a_l x^l + (−1)^(m−1−l) x^m > 0.

The polynomial is positive near zero and its derivative would be strictly positive at any first zero inside (0,1), impossible. This supplies all the even-center scales including M₀.

The resulting tight rows are turned into an instrument by random permutations and the error-coordinate construction of [Proof](Proof.md). This proves (3) and the asserted rigidity. The [independent checker](many.py) solves the unscaled equations using rational root brackets from the rare end, retaining the final consistency equation as an interval test.

## The size of the loss

F is strictly decreasing while all denominators are positive. Write T₀=(1−t)^n, Δ=(1−2t)^m and r=t/(1−t). Since each term decreases,

    F(u)/T₀ ≤ (1−r²)^m − 1 + (1+u)^(−2).

At u=(n−1)/16 the last term is O(n⁻²). The quantity 1−(1−r²)^m dominates it whenever n^(3/2)t→∞, proving the claimed sufficient condition.

### Fixed noise

Let A=E C(W)². Vandermonde gives binom(m,j)²≤binom(2m,2j). Consequently for fixed 0<r<1,

    A/T₀ = Σ_j binom(m,j)² r^(2j)/binom(2m,2j) → 1/√(1−r²),

by termwise convergence to binom(2j,j)r^(2j)/4^j and geometric domination. Here Δ/A→0. Expanding F at zero, uniformly using |C|≤1, gives F(u)=Δ−2uA+O(u²A). Evaluating at u=Δ/A first brackets the root, then u∼Δ/(2A). Thus

    (n−1)−P ∼ (n/4) √(1−r²) (1−r)^n.

The loss in pair units is exponentially small. The optimum contrast itself is asymptotic to 2/n, not close to one. At 20% noise the computed pair deficits for n=16,32,64,128 are respectively 0.05523, 0.0009402, 1.6624×10⁻⁷ and 3.1780×10⁻¹⁵.

### Shrinking noise and the stabilizer crossover

If √n t→c in (0,∞), put d=exp(−c²/2). Then Δ/T₀→d and A/T₀→1. The latter follows from the same geometric bound since r→0. All squared moment outside weight zero is o(T₀). Uniformly for bounded u≥0 the contribution of those layers to F(u)−F(0) is o(T₀), since the negative C values have magnitude at most 1/(n−1). Hence F(u)/T₀→d−1+(1+u)⁻². The root tends to (1−d)^(-1/2)−1 by monotonicity. Using 1/(1+uC)=1−uC+u²C²/(1+uC) in (3) yields

    ((n−1)−P)/(n T₀) → (1−√(1−d))².

The [unlimited stabilizer bounds](../public-record-channels/README.md) place its contrast between 4t² and 4t²+2t(1−t)^(n−1)/(n−1). Thus with log₂ n stored qubits along powers of two the ratio against unlimited stabilizer storage tends to 1/(2c²). To locate the transition more closely set t₀=1/√(2n), B=(1−t₀)^n and t=t₀(1−a B) with fixed real a. In this window T₀/B→1. The stabilizer correction in pair units is at most nt(1−t)^(n−1)=o(n B). It follows that

    (P−P_stab)/(n B) → 2a − (1−√(1−exp(−1/4)))².

This determines the eventual winner on either side of the displayed threshold in a window exponentially small in √n. No finite-size uniqueness of a crossing is claimed here for n>8.

### Very accurate publication

For any sequence t→0 there is a simple uniform comparison. On each layer 1≤w≤n−1 form a clique by adding one position to a fixed (w−1)-set. It gives pair score n−w on that layer after symmetrization. Singleton rows cover the endpoints, so P≥n(1−T₀)−nt. Conversely all entries other than the origin contribute at most (n−1)(1−T₀) among themselves. Cross terms with the origin are ≤2√((n−1) T₀ T₂) by row and then aggregate Cauchy–Schwarz. Therefore for nt→α finite, P/(n−1)→1−exp(−α). If nt→∞ while t→0 the limit is one. If nt→0 with t positive, T₂=O((nt)²) sharpens this to P∼n²t. In particular the absolute contrast is then asymptotic to 2t.

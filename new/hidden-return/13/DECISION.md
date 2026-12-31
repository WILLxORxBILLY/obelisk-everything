# Appendix A · Prediction and completion

## A1 · A one-sided finite certificate

Here and below the experiment is [§1](REPORT-13.md). Time-average a completion and discard zero-mass points. Let $S$ shift a response by one date. Define
$$
 d_C=\dim_{\mathbb R}\operatorname{span}\{S^j C:j\ge0\}.
$$
Equivalently this is the first $d$ for which a linear combination of the first $d$ signs predicts the next with zero mean squared error. In a periodic law the first dependence propagates by shifting. All weights on the support are positive, so zero error is pointwise there. Changing these weights preserves this rank.

**Theorem 13.1.** For $r\ge1$ the following are equivalent.

1. A finite device exists with $d_C\le r$.
2. There is a probability law on blocks of $r+1$ triples with equal prefix and suffix distributions of length $r$. It satisfies the local and internal step means, all $E[A_iC_j]=k$ within the block, and
$$
 \det (E[C_iC_j])_{0\le i,j\le r}=0 .
$$

Global sign symmetrization is understood. The result holds with A and C exchanged. In particular the unrestricted problem is exactly existence of such a certificate for **some** $r$. The Gram in this criterion is a completion variable. Its entries generally exceed what the menu discloses.

Necessity follows by restriction. Conversely use a null vector with last nonzero coordinate $d$. We have $1\le d\le r$. Normalize that coefficient to one. The resulting recurrence holds on each supported initial $(d+1)$-block. Prefix-suffix equality propagates it to all internal positions. Marginalize to $d+1$ triples. Each supported $d$-prefix of C has only one successor prefix. Balance supplies a predecessor for every prefix. The successor is therefore a permutation of the supported C prefixes.

<!-- page -->

## A2 · Compiling the certificate

Take as vertices a C prefix of length $d$ and the current A and B signs. Each block gives an edge to the shifted vertex, of mass equal to its probability. The graph has at most $4\cdot2^d$ vertices and four outgoing edges per vertex. Its flow balances. Subtract a minimum edge mass around a simple directed cycle, repeating until no edges remain. Give such a cycle weight its length times the mass subtracted.

The resulting stationary mixture preserves all edge features. It preserves $E[A_0 C_j]$ through $j=d$ because the current vertex predicts this entire C segment, including the last symbol. The lag sequence obeys the same recurrence. Its first $d+1$ values equal $k$, so the constant sequence also satisfies the recurrence. All forward lags follow. Periodicity supplies the remaining offsets. This is why no recurrence on A or B was needed.

Writing $Q$ for the order of the prefix permutation, every simple cycle has length $mq$ where $q$ is its prefix period and $1\le m\le4$. Each prefix occurs at most four times. The wait order therefore divides $12Q$. There are at most $16\cdot2^d$ cycles by edge subtraction. With both signs the construction uses at most $128\cdot4^d$ points. The bounds concern the existence of a representative. They do not bound additions to a given device that the interface cannot see.

**Effective test.** The first monic dependence has rational coefficients by elimination on the sign table. It divides $z^N-1$ for some order $N$. Thus enumerate square-free products of cyclotomic factors of total degree at most $r$. Only indices $n\le2r^2$ matter. Indeed $\varphi(n)^2/n$ factors into $\ell^{a-2}(\ell-1)^2$ over prime powers $\ell^a$, each at least one except for $2^1$, which contributes one half.

<!-- page -->

## A3 · Varying the predictor within one law

For each polynomial keep the sign prefixes whose predicted successor is a sign prefix, deleting failures to stability. The constant coefficient is nonzero so every surviving component of this deterministic shift is a cycle. Attach the other two signs freely. Solve for nonnegative balanced edge mass, total one, with all specified means. Test the lags by A2 or A5. This is a rational linear program. Its feasibility gives rational plans, even if the original probabilities were real.

**Corollary 13.1a.** A second exact invariant is the least possible
$$
 r_{\rm mix}=\max_{w}\min(d_A(w),d_C(w))
$$
over finite positive mixtures of words $w$, using ranks on the individual orbits. Decide its cap by taking the **disjoint union** of all the graphs in A2 for both choices of endpoint and all candidate polynomials. Solve one common flow problem. Every allowed word lifts into the union. Cycle extraction preserves its component's chosen recurrence. The lag equations are imposed after mixing, so cancellations across different periods and choices survive. No component identifier is provided to the script.

Every extracted word has length at most $4\cdot 2^r$. A common cutoff is
$$12\operatorname{lcm}(1,2,\ldots,2^r).$$
A sharper computable value replaces the lcm by that of the surviving prefix periods. Alternatively each order $n$ selected by a cyclotomic factor is at most $2r^2$, so $12\operatorname{lcm}(1,\ldots,2r^2)$ works as well.

For the all-zero ten-vector, a single rank-one endpoint is impossible. Its self step would be $+1$ or $-1$. Mixing free constant and alternating signs independently for each probe works and costs rank one per word. This also exhibits two distinct quantifiers for the word “predictive.” See [mixed plans](data/mixed.json) and [global tests](data/lift.json). Without a bound on either invariant the successive tests are a positive semidecision.

<!-- page -->

## A4 · When the readings give a bound

Suppose the legal menu also supplies consecutive C self products $\rho_j=E[C_0C_j]$ at all starting dates, $\rho_0=1$. A negative pivot before first singularity in the Toeplitz Grams rejects. At the first dependent column $d$, solve the preceding positive definite system to obtain the monic recurrence. Every finite realization must follow it. Run A2 and impose all supplied self products using the predicted C phases. Thus the first singularity is an **input-dependent cutoff**. If a finite list ends with a positive definite Gram, this test alone gives no upper bound.

For example $\rho_1=\rho_2=\rho_3=-1/3$ forces
$$ C_0+C_1+C_2+C_3=0 . $$
All three comparisons have four positive cells. Uniformly sample the six balanced length-four C words and independently choose A and B from fair independent length-four sign arrays. The ten-vector vanishes except for $e=-1/3$. Replacing $k$ by $1/10$ is impossible because summing four consecutive cross equations gives $4k=0$. The first two self products alone leave the order certificate undetermined. [Exact controls](calibrate.py).

An infinite self law given as $\rho_j=xT^j y$ with rational dimension $R$ also decides. If it comes from a finite order $N$, the Hankel matrix has rank at most $R$. Its leading $N$ square is the whole cyclic Gram up to row reversal modulo $N$. Hence $d_C\le R$. Seek dependence by column $R$ or reject. Verify that the forced recurrence annihilates all of $\rho$ by checking $xT^j f(T)y=0$ for $0\le j<R$ and applying Cayley-Hamilton. Match the initial values by the graph test. This argument requires a law for that **self** sequence. The rank of the public cross sequence cannot replace $R$.

<!-- page -->

## A5 · A criterion on the support alone

Let a finite directed graph carry triple labels. Its closed walks give the permitted words, with phase and common sign copies allowed. This can be an outer constraint derived from the data. For example delete forbidden edges from deterministic products. More generally take a balanced block relaxation of chosen length $l\ge2$, requiring the endpoint identities inside the block. Retain each block that can have positive weight in some feasible solution, by maximizing its weight. Use length-$(l-1)$ overlaps as vertices, labelled by their first triple. Every exact realization survives. A closed walk still has to satisfy the moment test in the mixture.

For a walk $w$ put $r_w(h)=\operatorname{mean}_i A_iC_{i+h}$. Call a side fixed in a cyclic strongly connected component if at each vertex its entire future label sequence within the component is determined by that vertex.

**Theorem 13.2.** The real span of all $r_w$ is finite-dimensional exactly when each cyclic component has at least one fixed side among A and C. Different components may use different sides. This property is decidable. When it holds, deciding realization on the graph takes one finite linear program. With $V$ vertices, a sufficient order is $\operatorname{lcm}(1,\ldots,V)$.

**Positive direction.** Ignore edges between components. For a chosen side start with its label vector over the component. At each vertex inspect the previous vector on its successors. A disagreement witnesses failure. Otherwise the common value gives the new vector. Continue to repetition. Since each vertex has a predecessor, equal new vectors imply equal old ones. The orbit is periodic from the start. At any vertex a cycle through it gives a period for its sequence. All other sequences are shifts of this one by reachability, so the common least period $q$ is at most the component size.

<!-- page -->

## A6 · Why the test terminates and when it must fail

If C is fixed, $A_i C_{i+h}$ is a vertex feature. If A is fixed use $C_i A_{i-h}$ in the cyclic average. Knowing the forward phase of A determines its past on every closed walk by periodicity. The lag profiles are annihilated by the product of $z^q-1$ over **distinct** periods. With degree $R=\sum q$, impose only $0\le h<R$. The constant target obeys the same recurrence. Impose local and step rows on the same flow. Every simple cycle obtained by extraction stays on the graph, and the reconstruction preserves all these equations. This proves the positive direction and the cutoff.

**Converse.** Suppose both sides vary in one component. At a common base construct two loops of equal length differing on A. Follow the same path to a vertex of disagreement, follow two continuations to the differing labels and close both to the base. Include the differing slots before closing. Repeat each loop to a common length. Do the same for C and take another common multiple. Among these length-$L$ loops two differ on both sides. Indeed if two with different A have equal C, a third with different C differs in A from at least one of those two.

Concatenate the selected loops according to an arbitrary cyclic binary word $x$. At inner index $i$ the two labels are $a_i+\alpha_i x_j$ and $c_i+\gamma_i x_j$ in block $j$. Both difference vectors are nonzero. For two binary words of equal mean subtract their lag functions. At offset $hL+r$, $0\le r<L$, the result is
$$
 f_r\Delta\Gamma(h)+f_{r-L}\Delta\Gamma(h+1),\qquad
 f_s=L^{-1}\sum_{0\le i,i+s<L}\alpha_i\gamma_{i+s},
$$
where $\Gamma(h)$ averages $x_j x_{j+h}$. The constant and linear terms cancel. At least one coefficient survives since the two nonzero finite Laurent polynomials multiply to a nonzero polynomial.

<!-- page -->

## A7 · Arbitrarily late first differences

Choose equal long binary lengths greater than $4J+8$. Put exactly two ones at separation $J$ in one word and $J+2$ in the other. All shorter separations agree through $J-1$. At $J$ the difference is nonzero. If some $f_{r-L}$ survives, use $h=J-1$ at that residue. Otherwise take $h=J$ at a surviving $f_r$. Thus nonzero differences vanish on arbitrarily long initial segments. This contradicts finite-dimensionality, since finitely many evaluations separate the elements of any finite-dimensional sequence space. For any fixed block length the words can also be chosen with identical block counts. Each short window meets at most one marked block, and both placements have the same phase counts around each mark.

![A direct sign example on the free graph.](atlas/06.png)

**Boundary of this obstruction.** The span concerns all closed walks on the graph before imposing the target mixture. A particular vector can still be easy. For instance the free graph fails the test even though the zero vector is attained at order two. Conversely $f=1,j=-1$ forces $(A',B')=(B,-A)$ while C remains free. The graph test decides the residual target. With all other entries zero it passes. A nonzero $k$ contradicts the zero mean of A on every cycle. The graph was extracted from actual rows, without assuming any C spectrum. [Classifier](support.py).

<!-- page -->

## A8 · The five-step family forces predictive rank

**Theorem 13.3.** For $m\ge3$, $p=2m-1$, $r=1/p$, $q=r/m$, $k=2q-r$, take [Report 11 §3](../11/REPORT-11.md)'s vector
$$
 (k,-k,-r,2r-1,1-4r,2r-1,2r+k,-r,-2r+k,r-2k).
$$
Even on 35678 the minimum $d_C$ is $p$. Moreover $r_{\rm mix}\ge m-1$. Thus neither of the new tests has a constant cutoff.

By [11 A1–3](../11/COUNTING.md) good intervals have start density at least $r=mq$. Lengths $2i-1,2i$ together have density at most $q$. They occupy at most $(1+r)/2=m/p$, which is exactly the cost of filling the first $m$ groups with the shortest length each. Equality forces density $q$ at every such odd length, zero elsewhere. At a length-$p$ start, $C_{t-1}=C_t$ and the next $p-1$ arrivals are flips. Thus $C_i+C_{i-1}$ has a nonzero value followed by $p-1$ zeros. A cyclic sequence with that pattern has shift rank at least $p$, since a shorter recurrence would force it to stay zero. Filtering cannot raise rank. The construction [11 A4](../11/COUNTING.md) attains $p$.

For the same start, the event of this C repetition and $A_{t+2i-1}=C_t$ has probability $q$ for each $i$. It is exhausted by the good starts of group $i$. Thus the first $m-1$ odd offsets have A opposite to $C_t$, while the $m$th matches. The step-two subsequence has rank at least $m-1$. Otherwise its recurrence would first predict a continuation of the constant run and then force that continuation forever. Step-two shifts and restriction to one orbit cannot increase rank. This proves the mixed bound.

<!-- page -->

## A9 · Arithmetic visible in the forced means

**Lemma.** If a cyclic integer word of length $L$ has mean with reduced denominator $n>1$, its shift rank is at least
$$ 1+\sum_{\ell^a\parallel n}(\ell^a-1), $$
summing over distinct primes. For $\ell^e\parallel L$ consider its coefficient polynomial $P(z)$. Every absent frequency of exact order $\ell^j$ forces divisibility by the full cyclotomic factor $\Phi_{\ell^j}$ over the integers. The factors are distinct and each takes the value $\ell$ at one. Since $P(1)$ has valuation $e-a$, at least $a$ of these orders occur. Their smallest possible total degree is $\ell^a-1$. The constant mode occurs too. The cyclic Fourier basis diagonalizes shifting, so the number of present modes is the rank. This is a divisibility lower bound, valid without a probability law. [Exhaustive checks](mixed.py).

On [Appendix B](PAIRS.md)'s equality surface the oriented means of A and C are $1/p$ and $1-2/p$ on each word. In particular $r_{\rm mix}\ge p$ for odd prime powers $p$. With isolated defects the length-$p$ construction attains this for odd prime powers.

For every $p$ on that surface the minimum $d_C$ at $h=0$ is $p$. On each orbit the constant vector lies in the C span because the mean is nonzero. Hence the defect indicator does too. Density $1/p$ implies some gap of at least $p$, giving the rank lower bound as in A8. At rank $p$ no gap can exceed $p$, so every gap is exactly $p$. In particular $h>0$ requires strictly higher rank. The construction at zero has $p$-periodic C even for even $p$. This separates the minimum endpoint rank from the minimum physical order $2p$ in that case.

<!-- page -->

## A10 · Sharp classification at orbit rank one

**Theorem 13.8.** For any subset of the original rows, realizability with $r_{\rm mix}=1$ is exactly a mixture test on 96 explicitly generated rows, with one extra scalar equality. The least universal common period is twelve. This includes every feasible target with $|a|=1$ or $|e|=1$, since a specified deterministic self product forces rank one on that endpoint.

Choose a side $Z=A$ or $C$ and a sign $s$ per orbit. Rank one means precisely $Z'=sZ$. Write $Y$ for the other endpoint times Z and $X=BZ$. Now $(Y,X)$ walks freely on four vertices. Local products depend only on this vertex and step products only on an edge and $s$. For instance with $Z=A$ the step vector is
$$
 s(XX',1,YY',X',YX',X,XY').
$$
The cross profile for either choice is $s^h\bar Y$ at lag $h$. Thus one extra coordinate $s\bar Y$ with target $k$ suffices along with row zero. The two equalities are imposed on the mixture. No component needs to meet the constant tail on its own.

Decompose each flow into simple cycles. There are $4+6+8+6=24$ oriented cycles up to cyclic shift on four vertices, including loops. For the two sides and two signs this gives 96 candidate rows before deduplication. Lift each cycle by starting Z positive and applying its prescribed sign update. Double odd lengths when $s=-1$. All resulting periods divide twelve. The fair common sign and uniform phase implement the laws. [Four-state solver](four.py) · [Exact comparisons with the general solver](data/four.json).

The mixed choice matters even away from deterministic steps. In coordinate order take
$$ (0,0,0,0,1/2,1/2,1/2,1/2,-1/2,-1/2). $$
Mix equal weights of the triples of words `(----,--++,+--+)` and `(--++,----,+--+)`. Restricting every orbit to A would force $f=j$. Restricting every orbit to C would force $g=i$. Both fail, although all ten requested pairs have full support.

<!-- page -->

## A11 · Why the common period cannot be shorter

**Factor three.** In the ten coordinates prescribe
$$ (1,1,-1,-1,3,-1,1,3,1,-1)/3 .$$
A stays fixed on every supported orbit. For $Y=AC,X=AB$, the three means $E Y,E X,E YX$ give the uniform law on
$$ (+,+),\quad(-,+),\quad(+,-) .$$
No other vertex occurs. In this order the oriented weight $YX'-XY'$ equals $2,0,2$ along the three cyclic edges. Reverse edges negate the weight. The target asks for $g-i=4/3$. Loops and two-cycles give zero. Of the two oriented triangles only the displayed one has that maximum. Decompose each closed walk into simple cycles. All of its mass must run around this triangle, forcing every period to be a multiple of three. Following it with $A=+$ and then symmetrizing realizes the target.

**Factor four.** Require $f=1,j=-1$ and all other coordinates zero. Then $(A',B')=(B,-A)$ and the pair returns only after a multiple of four. Take the uniform four-cycle of this map. Independently sample C equally from constant and alternating fair signs. The A and B self products average to zero, C's two self products cancel in the mixture and all cross lags with C vanish. This is a rank-one C choice on each orbit.

These two examples force twelve by divisibility even if an alternative realization can use arbitrary rank. This is a sharp statement about a **common** period. It asserts neither that a particular law needs order twelve nor that every feasible target has a rank-one side per orbit. In fact the mixed lower bound of A8 excludes the latter already at $m=3$. Thus a finite decision on the rank-one class cannot be used as a general rejection test.

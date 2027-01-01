## 23.16 · One matched experiment on the recovered shifts

Use the [December 21 Fork reconstruction](source/Fork.md), especially XIV. A site is an integer modulo 52. A move advances one or two sites. In the following extension the public frame is the current site and an open or closed gate. All sites can be named as open entrances. There are exactly three requests.

* Open **wait** gives a fixed blank and preserves the frame.
* Open **move** emits the actual shift, updates the site and closes the gate.
* Closed **repair** reopens at the current site with a fixed acknowledgement.

Any other offer emits refusal and idles. This common rule is supplied. It specifies neither the private transition nor the occurrence weights. First admit the two constant deterministic shift tapes or, separately, all binary tapes. In either model one move has both possibilities. Only the latter permits net three in two moves. The two length-two joint supports are the diagonal and the full square. A deterministic start on the diagonal needs its bit. An observer of the whole diagonal family has three possibilities for that bit's support, both, just one or just two.

Now supply equal weight once, or independent fair draws. Between moves insert repair. For two moves the masses of displacements $2,3,4$ are respectively $(1/2,0,1/2)$ and $(1/4,1/2,1/4)$. For $m$ moves they are two atoms at $m,2m$ or binomial masses $\binom mj/2^m$ at $m+j$, combined at congruent sites. A known starting position is required for net motion. An observation that withholds the individual shifts is a deliberate coarsening.

The shared-bit law has rank four per site counting both gate frames, with three possible normalized rows per open site and two per closed site. A previously revealed shift can be carried through an arbitrarily long silent wait. Independent resampling has rank two per site, just the two gates. It requires no remembered prediction bit, yet no fixed finite set of deterministic tapes supplies all its positive cylinders forever.

<!-- page -->

## 23.17 · Looking back, acting forward

Let $\pi$ be a supplied initial law and $M_{a,y}$ the supplied nonnegative hidden transition matrix on a reported branch, using column laws. A realized prefix gives $\alpha=M_{a_t,y_t}\cdots M_{a_1,y_1}\pi$. Future test $v$ gives backward likelihood $\beta=M_v^\top\mathbf1$. Filtering normalizes $\alpha$. Smoothing normalizes the componentwise product $\alpha_i\beta_i$ at positive total. It uses the same actual intervention regime. If actions themselves encode private observations, their selection mechanism has to enter the data model.

For a controlled stochastic step $P$ with input law $\mu$ and output law $\nu=P\mu$, the reverse conditional on positive support is $B_{ij}=\mu_i P_{ji}/\nu_j$. This is the weighted adjoint of $P^\top$ acting on functions, in the corresponding $L^2$ spaces (using $B^\top$ on functions). Overlapping output supports can erase the input. An actual inverse has to undo the transition on the same point with lawful control. A physical time reversal needs its own state reversal convention and dynamics.

**Coarsened example.** Take a diagnostic of the first shift with symmetric accuracy $3/4$, conditionally independent of the second draw given the first. Upon a report of one, the first-shift posterior is $3/4$ on one. Under fresh shifts the second forecast stays $1/2$. Upon learning net three, smoothing gives $3/4$ on path $(1,2)$ and $1/4$ on $(2,1)$. The second marginal is now $1/4$ on one. For the retained bit this event is impossible. Replacing the retained bit at repair by a fresh draw would **create** the missing event while retaining both single-use marginals. The diagnostic and replacement are optional interventions, not consequences of the ring.

On the live stock, a passive comparison at $x$ and a tap report exactly the same current legality. After a hit the latter flips every remote permission of that child. Neither Bayesian conditioning nor a reverse walk implements that write.

<!-- page -->

## 23.18 · Exact dimension boundary for a resetting read

Specialize the common interface to one sequence $p_j$ giving the probability of shift one after $j$ legal waits since opening. The result is independent of site and all earlier history. Reopening restores this law. Refusals do not advance it. This is a **renewal** condition on the kernel, violated by the hidden fixed bit. Assume $\delta\le p_j\le1-\delta$ for some $\delta>0$. Let $H_{ij}=p_{i+j}$, $i,j\ge0$.

**Theorem.** On this interface the following are exact existence criteria.

1. Finite-dimensional quantum realization by stationary instruments with a strictly nonsharp binary read on the private open block is equivalent to finite real rank of $H$.
2. Finite classical stochastic realization is equivalent to finite rank and every unit-modulus pole mode being a root of unity. Equivalently the sequence tends to a periodic sequence. Here the word equivalently presupposes finite rank.
3. A finite deterministic observer of conditional answers exists exactly when the sequence is eventually periodic. With no new draws or ancillary releases, a finite seed followed by deterministic operation cannot generate the full law.

The quantum instrument may use completely positive trace-preserving evolution, classical frame blocks, disposal and re-preparation. Strict nonsharpness means both effects are bounded below by a positive multiple of identity on the private block. Frame labels are sharp. This is an existence theorem for the specified instruments. It does not construct physical Obelisk hardware from formal words.

**Necessity.** One fixed start, $j$ silent waits and one effect produce a matrix coefficient of a finite linear power in either implementation. A finite nonnegative stochastic matrix has only roots of unity on its peripheral spectrum. For instance apply the triangle inequality at a maximum-modulus coordinate of an eigenfunction. Equality propagates that phase ratio along every enabled edge until a vertex repeats. A finite record under repeated identical waits eventually cycles. Conversely its initial and cyclic indices implement an eventually periodic predictor. Full support gives $2^m$ possible issued shift sequences in $m$ rounds, excluding any fixed finite deterministic seed set.

<!-- page -->

## 23.19 · Stable part and the classical construction

Finite rank is equivalent to a constant-coefficient recurrence, by dependence of successive shifted columns and closure under shift. In a minimal representation the shift is power bounded. Indeed finitely many evaluation coordinates separate a basis of shifted columns, whose subsequent entries stay bounded. Jordan decomposition over the complex numbers therefore gives
$$
       p_j=f_j+t_j,\qquad f_j=\sum_{\lambda\in L}c_\lambda\lambda^j,
       \qquad t_j=b A^j v,\qquad \rho(A)<1 .
$$
Here $L$ is a finite set of distinct unimodular modes with nonzero coefficients, conjugates paired for real output. The stable realization is real and includes nilpotent transients. Simultaneous positive powers of the modes approach the identity along an unbounded sequence by compactness of the torus (take differences of arbitrarily far apart close powers). Thus each $f_j$ is a tail limit of $p$ and obeys the same two bounds. A finite exponential sum tending to zero vanishes, by averaging against each conjugate frequency. This also proves the periodic-limit characterization by taking periodic differences.

**Implement the stable correction.** There is an invariant polytope about zero for $A$. Choose $m$ so $A^m$ maps the unit cube into itself. Take the convex hull of that cube and its first $m-1$ images. Scale down until $|b x|$ is at most $\delta/4$ on it. For sufficiently large $J$, $A^Jv$ belongs to it. Represent the initial point and each image of a vertex by convex coefficients of vertices. These are an initial distribution and stochastic columns. Reading the vertex labels $b x$ gives the correction in expectation. These labels may be signed. Only their **sum** with the main effect will be used as a probability.

When all phases are periodic, take their common cyclic clock starting at phase $J$, tensor it with this finite chain and use effect $f_j+b x$ on the current clock and vertex. Prefix $J$ transient states spelling the initial probabilities and enter the product at the correct date. This proves classical sufficiency.

<!-- page -->

## 23.20 · Finite quantum construction for arbitrary phases

The difficulty is a strictly interior trigonometric answer with many possibly related frequencies. Taking a separate two-level mixture per frequency can exceed the available probability budget.

Let $G$ be the multiplicative group generated by the modes. For finite $F\subset G$, set $n=|F|$ and $N_\lambda=|\{(u,v)\in F^2:v/u=\lambda\}|$. Choose $F$ so that $N_\lambda/n$ is simultaneously close to one for $\lambda\in L$. Indeed balls of word radius $s$ in the commuting generators and inverses have size at most $(2s+1)^{|L|}$. Thus the ratio of consecutive sizes is arbitrarily close to one along a subsequence. In the larger ball every point of the smaller has its translate. No independence of frequencies is needed.

On coordinates indexed by $F$ let $U$ be diagonal with entries $u$ and $\psi_j(u)=u^j/\sqrt n$. Set missing coefficients to zero. The Hermitian matrix
$$
             T_{uv}=c_{v/u}
$$
lies between $\delta I$ and $(1-\delta)I$. To see this average $f_j|\sum_v z_v\bar v^j|^2$ over nonnegative dates. Distinct phases have zero cross mean and the resulting form is $z^*Tz$.

Now set $E_{uv}=c_{v/u}n/N_{v/u}$. For each ratio the position matrix is a partial permutation, of norm at most one. Hence
$$
 \|E-T\|\le\sum_{\lambda\in L}|c_\lambda|\,|n/N_\lambda-1|<\delta/4
$$
by choosing the ball large enough. Yet $\langle\psi_j,E\psi_j\rangle=f_j$ **exactly**. Each frequency's multiplicity cancels its correction. The approximation has secured a positivity margin. No prediction was approximated.

<!-- page -->

## 23.21 · Joining the experiment and separating the models

Start the phase state at $\psi_J$ and tensor with the stable chain, implemented by measuring the vertex label and preparing the next according to its stochastic column. Add $I\otimes\operatorname{diag}(b x)$ to $E\otimes I$. Both binary effects remain at least $\delta I/2$. Use transient classical states for the first $J$ waits as before. The move can measure and prepare the appropriate closed site block. Repair prepares the entrance anew. These completely positive maps reproduce the entire kernel by conditional multiplication, also under adaptive requests. This proves quantum sufficiency. The [rational check](shift.py) verifies the multiplicity correction for sixteen characters mixing an order-two factor with an infinite cyclic one.

**Explicit separation.** Put $z=(3+4i)/5$ and
$$
                p_j=1/2+\operatorname{Im}(z^j)/4 .
$$
A qubit starts in the equal real superposition. Use diagonal wait $(1,z)$ and read $I/2+\sigma_y/4$ with eigenvalues $1/4,3/4$. Its sign convention is $\sigma_y(1,2)=-i$ in one-based notation. Both blank and zero-wait repeated move experiments agree with fresh fair draws. After one wait the probability becomes $7/10$. The scalar rank is three. Since $z+\bar z=6/5$ is rational and is not an integer, $z$ cannot be a root of unity. This gives no finite classical stochastic carrier and no finite observer despite a two-dimensional private open system. Dimension one would give a constant law.

Per site the open and closed linear ranks are three and one. The full rank is therefore 208, exactly that of the retained-bit law, with entirely different implementation properties. A closed classical block costs one dimension and each open block needs two under this sharp public frame convention. This result uses a nonsharp instrument with an actual change in subsequent permission. No theorem about arbitrary nonrenewing quantum kernels or closed unitary delivery follows.

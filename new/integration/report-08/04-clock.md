# 04 · One identified cyclic port, three exact prices

## Theorem 4 · A dimension formula at every worst-case error

Let the cases be $\mathbb Z/n$ with a single cyclic call $x\mapsto x+1$. Start at zero. One true inverse can be added. Fix a symmetric set $D$ of nonzero differences. For every edge of the resulting Cayley graph there is a terminal probe whose two possible **promised** inputs are its endpoints. The bit names the endpoint in a fixed order. The controller supplies only the call or the probe name. The receiver sees no date. Stops at arbitrary times and the full simultaneous graph of legal choices are part of the specification. There is no demand on a probe outside its two cases. A probe need not be applied to learn its menu. If a legality report is required, use the variant below.

At a given dimension $d$ define $\omega=\exp(2\pi i/n)$ and
$$
 r_d=\min_{p\ge0,\ \sum p_j=1,\ |\mathrm{supp}\,p|\le d}
        \max_{h\in D}\left|\sum_{j=0}^{n-1}p_j\omega^{jh}\right| .
$$
For an empty menu put $r_d=0$. The minimum possible supremum error of a quantum register of dimension at most $d$, with mixed preparation allowed, is exactly
$$
 \boxed{\quad e_Q(d)=\frac{1-\sqrt{1-r_d^2}}2.\quad}
$$
For classical reversible memory with a definite start and any terminal stochastic decoder, the minimum number of points at **every** $e<1/2$ is
$$
 \boxed{\quad \min\{k:k\mid n,\ \ D\cap k\mathbb Z/n=\varnothing\}.\quad}
$$
Here $k\mathbb Z/n$ means the subgroup of multiples of $k$. For mixed preparation, mixing shorter periods can improve positive-error performance on non-prime-power clocks. The divisor formula holds at zero and for definite starts, and at all interior errors for prime powers.

### Proof and corrected classical optimization

At zero the orbit length $l$ of each positive atom must avoid every conflict. Two dates differing by a multiple of $l$ can realize a forbidden difference exactly when $\gcd(l,n)$ divides that difference. Thus every used orbit costs at least the stated minimum. A counter modulo the minimizing divisor works. The same holds below half for a definite start. For a general mixture, average over shifts by multiples of $n$. Each orbit of length $l$ now gives a mixture of uniform residue classes modulo $\gcd(l,n)$ with a shift. Replace that orbit by a counter on the gcd, retaining its total mass. A difference divisible by the gcd gives identical contributions on the orbit for the two endpoint laws. Other differences can contribute at most their orbit mass to trace distance. With a known initial zero residue the bounds for all edges are attained simultaneously: on ambiguous orbits guess fairly, and elsewhere answer the unique endpoint. Use one counter per divisor with positive mass. Thus the exact classical answer is
$$
 \min \sum_{k:w_k>0} k,\qquad
 w_k\ge0,\quad\sum_{k\mid n}w_k=1,\qquad
 \sum_{k\mid n,\ k\mid h}w_k\le 2e\quad(h\in D).
$$
For a chain of divisors the largest used divisor must itself avoid every conflict below half. At $n=6,D=\{\pm2,3\}$ the zero price is 6, but equally weighted counters 2 and 3 achieve $1/4$ error in 5 points. At less than 5 points one of these edges is invisible on every used counter. This is a counterexample to the tempting single-period formula at positive error.

For the quantum converse take the Cesàro mean over shifts by multiples of $n$ of the prepared density. Every individual terminal test still satisfies its error bound by convexity. In the eigenbasis of $U$ this average eliminates entries between distinct eigenvalues of $U^n$. On each remaining block the eigenvalues of $U$ are a common phase times $n$th roots of unity. Decompose the averaged density into pure states inside those blocks. For each state the overlap at separation $h$ has modulus $|\sum p_j\omega^{jh}|$ for its spectral weights. Take the same phase convention in each block for all these states. In a convex mixture the trace distance is at most the average of their pure distances, hence at most
$$
 \sqrt{1-\left|\sum_j \bar p_j\omega^{jh}\right|^2}
$$
by concavity on the disk, or Cauchy and the triangle inequality. The aggregate weights use at most $d$ indices, because each distinct index comes from at least one basis direction. A common test accurate on both endpoints needs distance at least $1-2e$. This proves necessity **without** assuming $U^n=I$, a pure start, stationarity or time-dependent decoders.

Conversely prepare amplitudes $\sqrt{p_j}$ and rotate by the indicated roots. For each edge use the positive/negative spectral subspaces of the difference of the two pure states, splitting ties fairly. The conditional errors are equal, as follows by exchanging the two rays in their plane. Each equals half of one minus their trace distance. This attains the formula. Only terminal discrimination is required. With algebraic $e$, enumerate frequency sets and solve disk constraints over the exact cyclotomic coordinates. No hidden-history lookup is needed.

### Strict separations and an exact product law

For an odd prime $n$ take $D=\{\pm1\}$. The static deterministic repair of the endpoint tasks costs three colors, since a cycle of odd length is not bipartite and is three-colorable. Classical closed memory needs $n$ points at any error below half. A qubit has optimal error
$$
 (1-\cos(\pi/(2n)))/2
$$
by the shortest chord distance from zero, attained at equal weights on two most opposed roots. Three dimensions achieve zero. With $j=(n-1)/2$ and $c=\cos(\pi/n)$ put weight $c/(1+c)$ at 0 and $1/(2(1+c))$ at each of $\pm j$. A single physical inverse works. Charging fixed-width bits gives $\lceil\log_2 n\rceil$ versus two qubits at zero, and one qubit at the threshold. Standard nonorthogonal rays cannot supply a deterministic classical bit on arbitrary inputs. The promises here are essential.

Now let several odd prime clocks of distinct periods share the **same** public tick. On their product allow endpoint probes whenever at least one coordinate differs by $\pm1$, with both full endpoints specified. Chinese remaindering makes the shared orbit the full product. The exact classical and quantum dimensions are
$$
 \prod_i n_i,\qquad 3^k .
$$
A proper divisor omits a coordinate, whose unit difference then defeats it. On the dual product, a probability law annihilating every required difference has zero first Fourier coefficient in each coordinate conditional on **every attained assignment of the other frequencies**. Indeed the relevant differences allow every lag in the other coordinates, so invert their complete Fourier transform. Each nonempty fibre has at least three entries. Projection onto the other coordinates preserves their vanishing constraints. Induction gives $3^k$, attained by the product of the displayed three-point laws. No product encoding or independent initialization was assumed. If one merely ticks two identical odd clocks together starting at $(0,0)$, only the diagonal is reached. The same coordinate test on that orbit still costs three quantum dimensions. Multiplying the two local optima would overcharge by three.

### Exactly what changes on adding a port

A common clock can also be specified by a hidden matching value. If the monitor must report **availability** for every edge on the original cycle, the vertex is now determined by its incident edges for $n\ge3$. At zero every two distinct cases conflict and both models need $n$ dimensions. Equivalently require a joint named report of the entire mask, even though each elementary answer still has two values. Granting the date to the terminal decoder would remove the clock altogether. None of these is the benchmark with promised endpoints.

The experiment has explicit adversarial games. A private challenger chooses the date and a legal edge, and rewards the correct endpoint. At dimension $d$ the guarantee is $1-e_Q(d)$ quantumly or the corresponding classical optimum. If all rewards of row oscillation at most one on the same endpoint decision are admitted, this is also the loss witness against an ideal endpoint reporter: a coupling that gets the endpoint right can apply any prescribed postprocessing at total loss at most the error. The simulation statement presumes the ideal agent needs only that endpoint and has the same other information. It does not grant the date or other private history to either player.

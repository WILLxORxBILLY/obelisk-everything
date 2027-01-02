# One word, every probe, and the cost of watching the steps

On 64 binary states a family of reversible exchanges can have no common proper nonzero invariant subspace even though **every single word** has one. The quantifier matters. Every probe can work for a suitable repeated word. No repeated word works for every probe when only its boundaries are observed.

A different experiment records the same bit after each elementary swap. Then one predetermined list does work for all 63 nonzero linear probes. Its shortest length is **30 swaps**, plus the initial reading. The construction extends to every odd prime number of coordinates.

## The six-dimensional example

Use the even-weight subspace $V$ of $\mathbb F_2^7$ with ordinary binary dot product $B$. This pairing is alternating. Orthogonality to every pair forces all coordinates equal, and the nonzero constant word has odd weight, so the pairing is nondegenerate. Every linear bit is $f_v(x)=B(v,x)$ for a unique $v\in V$.

Number coordinates from zero. For $1\le i\le6$ put $q_i=e_{i-1}+e_i$. The turn $S_i x=x+B(q_i,x)q_i$ is an adjacent swap. These swaps generate every coordinate permutation. For an order-three version use the five generators $R_i=S_iS_{i+1}$, $1\le i\le5$. Each cycles the three nonzero directions in the plane of $q_i,q_{i+1}$ and fixes its orthogonal complement. They generate all even permutations. Indeed every pair $S_iS_j$ with $i<j$ telescopes as $R_i\cdots R_{j-1}$, and inverses are positive powers.

**Family.** Any nonzero even vector has both a one and a zero. Adding its image under a three-cycle on a nonconstant triple produces a weight-two vector. Even permutations act transitively on unordered pairs, and pairs span $V$. Thus every nonzero invariant subspace of the exchange family is all of $V$.

**One word.** A permutation with at least two coordinate cycles fixes a nonzero even vector. Take an even cycle or combine two odd cycles. For a seven-cycle, index coordinates in cyclic order and represent vectors by polynomials modulo $X^7+1$. The even vectors are multiples of $X+1$. Here

$$1+X+\cdots+X^6=(X^3+X+1)(X^3+X^2+1)$$

over $\mathbb F_2$. The two cubic factors are irreducible because neither has a binary root. Multiplying each by $X+1$ gives generators for complementary invariant spaces of dimension three. Their coefficient masks are 29 and 23, respectively. In particular, even an update with equal nonzero periods seven need not be irreducible.

**Readout.** Repeating $P$ and reading $f_v$ at boundaries yields rows $P^{-j}v$. Their span dimension determines the number of distinct histories. On a seven-cycle, the two cubic summands are simple and distinct. Every nonzero vector in one spans just that summand under repetition. A vector with both projections nonzero spans both, by the relatively prime factor identity. Thus 14 probes give eight profiles each and 49 give 64. The first six readings suffice to attain the eventual ranks, since a first linear dependence closes the span under further powers. Every failing vector has weight four. Across all 720 seven-cycles each fixed weight-four probe works for exactly 432, and every weight-two or weight-six probe works for all 720. This follows from coordinate symmetry since each cycle loses 14 of the 35 weight-four probes.

## The sharp schedule at every odd prime

Let $p$ be an odd prime and replace seven by $p$. Fix one nonzero probe $h$ on the positions, let the unknown even initial state travel with its tokens, and record the initial answer and every subsequent answer. The decoder knows the schedule and probe. The schedule is independent of both probe and state.

A swap at edge $i$ changes the answer only if $h_{i-1}\ne h_i$. Call such an edge active. If the tokens before that swap were $u,v$, the difference of consecutive answers is precisely the initial bit $x_u+x_v$ when active, and zero otherwise. Therefore the data have the same row span as $h$ and all active token pairs.

**Lower bound.** For each edge there is one nonzero even probe active only there,

$$h_i=\mathbf1_{[0,i)}+(i\bmod 2)\mathbf1.$$

With $r_i$ uses of this edge its trace has rank at most $1+r_i$. Recovery requires $p-1$, so every edge needs $p-2$ uses. At least $(p-1)(p-2)$ swaps are necessary.

**Attainment.** Sweep through the edges $1,2,\ldots,p-1$ in this order, and repeat the sweep $p-2$ times. Each sweep rotates the tokens one place. In sweep $j=0,\ldots,p-3$ the pair exchanged at edge $i$ is

$$\{j,j+i\bmod p\}.$$

These are all edges of the step-$i$ cycle on $\mathbb Z/p$ except those starting at $-2$ and $-1$. The resulting forest has two components and $p-2$ independent pair rows. Pair sums along a path produce its endpoint pair, so the rows span exactly the vectors with even parity separately on each component.

One component is

$$F_i=\{-2+ki\bmod p:1\le k\le d\},\quad 1\le d<p,\qquad di\equiv1\pmod p.$$

It contains $-1$ and excludes $-2$. Two different edges give different cuts. Indeed its indicator $f_i$ satisfies

$$f_i(x)+f_i(x+i)=\mathbf1_{\{-2,-1\}}(x).$$

If two cuts agreed, their indicated sides would agree, and subtracting these identities would give a nonzero period for the common nonconstant function on a prime cycle. Thus any two active edges contribute distinct hyperplanes in $V$ whose sum is all of $V$.

With just one active edge the probe must be $h_i$. The count of members of $F_i$ in $[0,i)$ is

$$\sum_{k=1}^d \left(\left\lfloor\frac{ki-2}{p}\right\rfloor-
\left\lfloor\frac{(k-1)i-2}{p}\right\rfloor\right)=\frac{di-1}{p}.$$

Each difference is one exactly when the new residue lies in that interval. Hence $h_i$ has parity $(di-1)/p+id$ on $F_i$, which is odd because $p$ is odd. The initial reading supplies the missing direction. This proves the bound sharp.

At $p=7$ the list is five copies of $1,2,3,4,5,6$. Mask 63 first attains full rank at the last swap. The composite update of one sweep is itself a seven-cycle. The intermediate records are exactly what boundary sampling discards. These 31 readings have six independent bits per nonzero probe.

**Limits.** The lower bound assumes one ordinary adjacent swap per step and includes the initial reading. The order-three generators establish family irreducibility under a separate menu. The schedule bound counts individual swaps. At odd composite lengths, the identical sweep fails on an edge with $g=\gcd(i,p)>1$. All those token pairs stay inside residue classes modulo $g$, giving rank at most $p-g$ before adding the single initial row. No claim about alternative schedules at those lengths is needed.

## Checks and connections

- [seven.py](seven.py) and [seven.log](seven.log) enumerate all 5,040 permutations, every nonzero probe, both generated groups and the orbit ranks. The reported family depths count the largest allowed word length across separate histories.
- [schedule.py](schedule.py) and [schedule.log](schedule.log) reconstruct all 64 initial histories for each of the 63 probes directly from token positions. They separately test the one- and two-edge span conditions for every odd prime through 47. [schedule.json](schedule.json) exports all 31 token frames, every edge use, the cuts and each probe's first full-rank step. Run either Python script with standard Python 3.9 or newer. Use the schedule script's **--export** option only to regenerate the JSON.
- The worktree's **Otherness-Dynamics/Linear.lean**, theorem **dynamic**, characterizes one repeated linear update. **Growth.lean**, theorem **optimum**, prices its finite histories. The present counterexample changes the order of the word and probe quantifiers. It leaves both results intact.
- **charge-separation/README.md**, The Least Change Theorem, supplies the binary turn. **Otherness-Foundations-2148/endpoint/Endpoint.md** uses the analogous path on an even number of coordinates modulo the all-ones vector. Here odd length makes that quotient unnecessary.
- In the v6 checkout, **core/Obelisk/Readings/Dynamics/InterfaceComposition.lean**, theorem **heisenberg_mod3_holonomy_sharp**, already separates a 27-state joint orbit from repeated single-word orbits of size at most three. That distinction concerns point reachability. Here even the whole group preserves Hamming weight. The separating property is linear span, and the measurement is one ideal nondisturbing classical bit.

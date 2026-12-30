# 03C · Critical cycles and the exact growth exponent

Consider $n$ control-distinct reachable blocks, all admitted at initialization. Fix $R\ge1$ and the input known during undo. Work in **dependency orientation** throughout. A target looks back toward its sources. For target $i$ the available rows are $e_i$ (the algebraic lower bound on the previous width) and $1_S/R$ for each nonempty incoming fibre $S$ of a single input into $i$. The unit row is bookkeeping, never a new legal move. Define $F_i(x)$ as the maximum of those dot products. A policy matrix $P$ takes one such row independently at each target. These are proof witnesses. They do not choose a physical action.

Start $c(0)=\mathbf1$ and take $c(t+1)=\lceil F(c(t))\rceil$ componentwise. This measures the cumulative capacity closure. Equivalently it is the exact phase-by-phase minimum with a public clock and every original start admitted afresh at each stage. In that model the stage recurrence only needs a floor of one and the incoming sums. Monotonicity from ones makes the previous-width row redundant. Use the packing construction letter by letter. For a stationary machine the same sequence bounds reachable codes up to depth $t$ from below, since all predecessors reached earlier must fit with the same letter. A time-dependent start set with no re-entry can have smaller requirements.

## 1. Spectral theorem

Let $\lambda=\max_P \rho(P)\ge1$. For a policy attaining this value take its strongly connected components of spectral radius exactly $\lambda$. Let $d+1$ be the largest number of such components along one directed path, maximized over those policies. A path may pass through smaller components. Then
$$
             \|c(t)\|_\infty=\Theta((t+1)^d\lambda^t).
$$

In particular there is a finite stationary lift iff $\lambda=1$ and $d=0$. If $\lambda>1$ the live index grows at rate $\log_2\lambda$ bits per step, with the additional $d\log_2(t+1)+O(1)$ term. At $\lambda=1$ and $d>0$ the index grows only logarithmically, yet no fixed finite capacity suffices. These are copy bits for the largest block. For fixed $n$ summing instead of maximizing changes the log by at most $\log_2 n$. Input history, public time and external receipt costs are separate.

### Proof

**One policy near the boundary.** For $0<z<1/\lambda$ every $v_P=(I-zP)^{-1}\mathbf1$ exists with nonnegative inverse. Choose a policy maximizing the sum of entries of $v_P$. If some other allowed row improved its coordinate, replace just that row to form $Q$. The difference $v_Q-v_P=(I-zQ)^{-1}z(Q-P)v_P$ would be nonnegative and strictly positive somewhere, a contradiction. Thus
$$ v=\mathbf1+zF(v),\qquad v\ge v_Q\ \text{for every policy }Q. $$
The second conclusion follows by multiplying the inequalities by each nonnegative inverse. There are finitely many rational functions in $z$. All comparisons stabilize on an open left neighborhood of $1/\lambda$. One fixed policy $P_*$ attains this envelope there. No adaptive product of row choices needs to be guessed.

**Poles.** For a fixed policy put its matrix in component order. Expand the block inverse along the acyclic component paths. Each path contributes the product of diagonal resolvents and connecting $zP_{ij}$ blocks. A subcritical component has a finite positive resolvent on its component at the boundary (also for a zero singleton). On an irreducible critical component the Perron root is simple and its projection has strictly positive entries. The resolvent has a simple pole there with positive coefficient in $(1-\lambda z)^{-1}$. Periodicity does not change this real pole. Every nonzero connection contributes, with no cancellation of the highest positive terms. Thus the maximum pole order for $v_{P_*}$ is exactly $d+1$ by envelope domination.

**Lower bound.** For any policy, $c(t)\ge P^t\mathbf1$. Choose a path realizing $d+1$ critical classes. Fix connecting walks and a vertex in each class. In each of the first $d$ critical classes insert a return walk at that vertex. For sufficiently large multiples $l$ of its period the total weight of returns of length $l$ is at least a fixed positive multiple of $\lambda^l$ by Perron convergence on a cyclic subclass. Choose these lengths independently up to a fixed small fraction of $t$. Distinct time allocations give disjoint walks by their component exit times. Spend all remaining steps in the final class. The unrestricted endpoint sum there is bounded below by a positive multiple of the appropriate power of $\lambda$, using a positive Perron eigenvector. There are $\Omega((t+1)^d)$ allocations. Fixed connections cost only constant factors. This also handles $d=0$.

**Upper bound and rounding.** Let $U$ index the divergent entries of $v$ and $J$ the regular ones. Every allowed row at a regular coordinate uses only regular coordinates, by nonnegativity and the envelope inequality. For $i\in U$ let $q_i(t)$ be the coefficient of $z^t$ in the principal polar part of $v_i$ at $1/\lambda$, expressed in negative powers of $1-\lambda z$. For regular coordinates set $q_i=0$. These coefficients are $\lambda^t$ times polynomials of degree at most $d$, eventually positive on $U$.

For every row $p$ at $i$, $v_i-zpv\ge1$. If its difference has a pole, the leading coefficient is positive, so $q_i(t+1)-p q(t)$ is eventually positive. If it has no pole the difference of these coefficient sequences is eventually zero. Indeed multiplying a principal part by $z$ discards at most a constant polynomial in $z$. The conclusion holds simultaneously for all rows.

If $\lambda=1$, all entries diverge because of the unit rows. The principal parts have rational coefficients. Shift forward by a common finite time and multiply by one positive integer so the sequences are integral, positive and dominate the initial ones. They dominate the rounded recurrence, giving the upper bound **without an extra polynomial power from rounding**.

If $\lambda>1$, the unrounded iterates restricted to $U$ alone on ones are bounded by $O((t+1)^d\lambda^t)$ by the same shifted supersolution over the reals. If $J$ is nonempty its closed subsystem has maximum policy radius strictly below $\lambda$, since extending a maximizing regular policy of radius $\lambda$ would make some regular entry diverge. Choose $1<\mu<\lambda$ above the regular radius. Its envelope at $1/\mu$ gives a positive $w$ with $F_J(w)=\mu(w-\mathbf1)$. Thus rounded iterates there are bounded by $\mu^t w$. Contributions from $J$ in a $U$ step including ceiling error are $O(\mu^t)$, also valid for empty $J$. The row maximum is subadditive and positively homogeneous. Unroll this upper recurrence on $U$ and use $\sum_{j\ge0}(\mu/\lambda)^j<\infty$. This proves the claimed order.

## 2. Certificate interpretations

* A policy with radius above one forces expansion. At radius one a chain of two critical components prevents boundedness. Even one external predecessor feeding a critical component **on a selected row** suffices, since the external point can take its unit row. An external edge on a different letter can be harmless.
* A polynomial-size obstruction in either case is a nonnegative combination of capacity rows whose target-minus-source coefficients are nonpositive and somewhere negative. The [LP test](CERTIFICATES.md) decides boundedness without enumerating policies.
* For $R=1$ capacities cannot increase along dependency edges, so they are constant on each union strongly connected component. A fibre containing an internal predecessor and any second source is impossible. Conversely if none does, assign common capacities per component in dependency order large enough for every external incoming sum and one. Internal rows then hold. On total actions this reduces to permutations by summing all target inequalities for each letter.

The spectral formula is exact. No polynomial runtime claim is made for computing all spectral exponents by policy enumeration.

## 3. Sharp controls

For two reset letters with internal sources $x,y$, take $R=2$. Place a third source $z$ on a separate letter to $x$. All ones work. Move the same external predecessor into the first reset fibre. Now $2x\ge x+y+z$ and $2y\ge x+y$ imply $z\le0$. Both examples have the same union dependency graph. The critical one has exact capacities $(1+\lceil t/2\rceil,1+\lfloor t/2\rfloor,1)$. With $R=1$ instead the active values have sum $3\cdot2^t-1$.

For arbitrary degree $d$, take a singleton source and $d$ layers of two states each. Each destination in a layer has a separate reset letter from both members of that layer plus one fixed member of the preceding layer. Each diagonal two-state block has both rows $(1/2,1/2)$ and the external source takes its unit row. Directly, equal layer widths satisfy $w_j(t+1)=w_j(t)+\lceil w_{j-1}(t)/2\rceil$, $w_0=1$, giving $\Theta((t+1)^j)$ by summation.

The [slow finite family](src/fixtures.rs) has $k+2$ states, $v_0=z$, and rows
$$ 2x\ge x+v_k+z,\qquad 2v_i\ge x+v_{i-1}\quad(1\le i\le k). $$
Thus $x-v_k\le(x-z)/2^k$ but $x-v_k\ge z$, forcing $x\ge(2^k+1)z$. With $z=1$ equality and $v_i=x-2^{k-i}$ give the simultaneous least real and integer solution. The all-ones iteration maintains $v_i\le x$ and increases $x$ by at most one per round. At least $2^k$ rounds are necessary. This exponential delay is specific to the old scan. The [integer threshold obstruction](INTEGER.md) gives the separate complexity result.

## 4. A polynomial three-way decision

More can be decided without spectral enumeration. Decompose the union dependency graph into strongly connected components. For each component restrict every row to its internal sources, deleting empty rows. Solve the certificate LP locally as well as globally.

| Global result | Component tests | Exact regime |
|---|---|---|
| feasible | all feasible | bounded |
| impossible | all feasible | critical polynomial growth, degree at least one |
| impossible | at least one impossible | exponential growth |

To see this, all policy matrices are block triangular in union component order. Thus the maximum spectral radius is the maximum of the restricted ones. Any positive local supervector bounds every local policy by one via diagonal scaling. Conversely when the local maximum is one, normalize its discounted envelope by its largest entry and take a convergent subsequence as $z$ tends to one. The limit has maximum one and satisfies $F(u)=u$ by continuity. If some entry were zero, every dependency of that entry would have to be zero, hence every entry by union strong connectivity. The strictly positive limit scales to a feasible real vector. Therefore the failure of one local LP detects exactly $\lambda>1$. If all pass, the global LP distinguishes bounded from unbounded critical behavior by the theorem. [Rust](src/lib.rs) exports the component memberships and proofs. [The independent check](check.py) recomputes both membership and projected fibres.

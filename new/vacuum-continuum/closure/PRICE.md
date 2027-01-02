# When the hit count is the least possible record

## 1. What is forced

F22's terminal state alone forgets many routes. To ask what history a controller must retain, give the decoder a **single deferred query**. After the run it may ask for one of the permitted F8 comparisons at one of the intermediate cuts. The encoder knows neither choice. All cuts and the installed probe menu are legitimate requests. The queries are Boolean, and no observation is made at a random time.

Take the compiled path of [Two](TWO.md), a starting list with known order and an ending subset. Hold these fixed as decoder information. Movement preserves the sorted ranks, so there is no additional ambiguity from naming moving entries. A clock interval contains either exactly one accepted move ($s=0$) or at most one ($s=1$). If no move occurs, duplicate attempts, names of refusals and the empty history answer every specified comparison identically. They are one class. Require that each indicated alternative really be feasible at each step, including concatenation. Denote the subset adjacency of accepted hits by $A$ and set $B_s=A+sI$.

Let $K_m(X,Y)$ be the minimum number of different supplemental labels for the deferred question on the histories of length $m$ between those endpoints, zero for impossible fibres. This is the exact alphabet before rounding to bits, separately for each endpoint pair. A label is assigned from the known history. This is the terminal record price, with unrestricted encoding and decoding. Working space, access to the requested comparisons and physical event processing are separate. On a fixed bank with a single shared alphabet the price is $\max_{X,Y}K_m(X,Y)$. These are distinct costs.

**Theorem.** Write $F(S)$ for the tuple of permitted comparison answers at one cut. The following are equivalent.

1. On every subset the distinct one-interval successor subsets have distinct $F$ values.
2. $K_2(X,X)=(B_s^2)_{XX}$ for every $X$.
3. $K_m(X,Y)=(B_s^m)_{XY}$ for every $m,X,Y$.

*Proof.* The coarsest sufficient record is the complete answer row, i.e. the string of intermediate colors. If the successor test holds, from the known initial state its colors reconstruct each succeeding subset in turn. The known final state completes the string. Conversely two equal-colored successors of one subset give indistinguishable two-step returns by reversing either first step, including staying where allowed. Thus length two decides all lengths. A ranking of distinct strings attains the lower bound. In particular in the exact case
$$
K_{m+r}(X,Y)=\sum_Z K_m(X,Z)K_r(Z,Y).
$$
The addition counts mutually distinguishable middle subsets and the multiplication counts independently composable halves. The identity is forced by the recoverability test, not by imposing a weight per history. For endpoints allowed to vary with a required root answer, the minimum number of labels for closed loops is $Z_m=\operatorname{tr}B_s^m$ because different roots must then be distinguished. If the root is supplied to the decoder, the uniform closed-loop price is the maximum diagonal instead. Use the trace only for the former experiment or as a sum of separate prices.

### Minimum comparison menu

Write $b_i$ for the binary color column of address $i$ and $d_j=b_j\oplus b_{j+1}$ for the difference on edge $j$. In an alternating subset **all** $n-1$ edges are enabled simultaneously. An accepted move adds the corresponding difference to the current color. Thus the criterion is exactly distinct $d_j$, avoiding zero if $s=1$. The minimum number of binary wires is
$$
q_s=\lceil\log_2(n-1+s)\rceil .
$$
This lower bound holds even for nonlinear colors by the same simultaneous fork. Set $b_1=0$ and $b_{j+1}=b_j\oplus d_j$ using any such distinct differences. Each row is a genuine fixed F8 comparison by nondegeneracy. No `change` nodes are required. For even $n\ge4$ both clocks have the same minimum. All seven nonzero three-bit differences suffice in the J8 bank. One deferred bit from this menu is enough to force the entire route price.

### Even getting the growth rate right forces the menu

For a **linear F8 menu** the preceding conditions are also equivalent to
$$
\limsup_{m\to\infty}\left(\max_{X,Y}K_m(X,Y)\right)^{1/m}=s+L,
\qquad L=\csc\!\left(\frac{\pi}{2(n+1)}\right)-1 .
$$
This is stronger than the finite collision test. One missed fork destroys the exact exponential rate at that fixed size. A rate arbitrarily close in large sizes need not certify the menu.

*Proof.* For exact prices use the spectral radius formula for matrix powers in fixed dimension, or bound any matrix norm by fixed multiples of its maximum entry. The [path spectrum](../selection/VACUUM.md) gives $L$ as the maximum eigenvalue of $A$, achieved uniquely in the half-filled sector. Occupying any other number loses at least $\Delta=2\sin(\pi/(2(n+1)))$. Each sector is connected by moves into vacancies. Since each block is nonnegative symmetric its spectral radius is its largest eigenvalue.

For failure of a linear menu there are equal-colored successors of an alternating half-filled $X$. Choose one of the two returns $X,U,X$ with $U\ne X$ to forbid. Replacing it by the other preserves both endpoints and every color. There exists a representative avoiding this pattern altogether, since each replacement strictly decreases the total number of visits to $U$. In the half-filled block write $B=B_s$ and $E$ for the single diagonal unit at $X$. Among triples of steps the exact matrix counting those that avoid this pattern is
$$
D=B^3-EB-BE .
$$
Indeed it may occur in the first or second window but cannot occupy both since $U\ne X$. Grouping a longer walk into disjoint triples and ignoring straddling restrictions gives an upper bound $D^{\lfloor m/3\rfloor}B^{m\bmod3}$ on representative counts. Entrywise $0\le D<B^3$ in the sense of domination with at least one strict entry. The comparison matrix $B^3$ is irreducible even for the hit-only clock, since every edge admits a three-step traversal by backtracking. Thus $\rho(D)<(L+s)^3$ by strict Perron comparison. For instance equality would make a nonnegative top vector of $D$ maximize the quadratic form of $B^3$, hence strictly positive, impossible on the decreased entries. The upper rate is at most
$$
\max\{s+L-\Delta,\ \rho(D)^{1/3}\}<s+L.
$$
This proof uses the half-filled collision. For arbitrary nonlinear colors the weaker condition of separating all forks **in the half-filled sector alone** is necessary and sufficient for the full exponential rate. An erased fork in a lower sector need not reduce it.

## 2. What is supplied

No bare algorithm forces an audit of the past. The mechanical and temporal interfaces are explicit. A time interval with at most one hit supplies one no-motion class. F20's empty trace is a concatenation identity and carries no clock ticks by itself. The [clock-free-of-idles calibration](CALIBRATION.md) needs only the number of accepted changes. The selection of the actual next action is not inferred from a table of possible continuations. Unavailable routes may reduce the price.

## 3. Minimum repair and countermodels

* With only terminal questions, all trajectories in a feasible endpoint fibre agree. One label suffices for every horizon.
* With a missing distinction at the alternating fork, two different two-step returns have identical deferred answers. For a linear panel, add enough new F8 rows to distinguish occurrences within each old difference class, including an extra zero for stay when applicable. The exact augmentation width is $\lceil\log_2 \max_c m_c\rceil$ where $m_c$ counts those occurrences. New edge differences are arbitrary by path integration and the idle's extra code is fixed to zero. Thus the largest old multiplicity is both necessary and attainable.
* With a separate obligation to name the attempted edge at any cut, different misses may all be distinct. Issuing one of the $n-1$ path commands at each clock step and including one separate idle choice then gives the attempt matrix $A+\operatorname{diag}(n-\deg X)$, whose rows sum to $n$. This is a different forced price for a different target. Repeatedly declining an explicit request is not silently merged when refusals are owed.
* Even equal numbers of binary storage bits after rounding can disguise different alphabets. The trace calibration uses exact label counts. It must not exponentiate a rounded bit report.

## 4. Next irreducible reduction

The answer to “why count hits?” is a necessary-and-sufficient deferred recoverability criterion. To import it into an instrument, show that the relevant comparisons can actually be requested after the history, that each alternative is feasible with its cost paid, and that the clock treats refusals according to the declared contract. No primitive prior or thermodynamic entropy has been assumed.

# 10 · What must be built before the question arrives?

## Theorem 9 · The order of commitment is measurable

Take the entire finite strategic experiment of 01. Before the case and future request are known choose an architecture $c$ from a finite menu at budget $d$. It includes the encoder, the recipient of each wire, and every persistent state update that must be fixed before the challenge. Later choices must use only their actual local keys. A column $b$ for this architecture is a **whole compiler**, a tuple of lawful maps from admissible local recommendations and observations to actions, tied across all cases and challenge rows as in 01. Use the finite causal joint law. Let $t$ run over every required ideal recommendation, case and opposing plan, $P_t$ its ideal terminal law, and $Q^c_{b,t}$ the corresponding actual law. Remove infeasible architectures. For a required shared random compiler define
$$
 v(c)=\min_{\lambda}\max_{t,E}\left(P_t(E)-\sum_b\lambda_b Q^c_{b,t}(E)\right),
 \qquad E\subseteq Z.
$$
Each $\lambda$ is a probability vector on the actual complete columns. For a fixed design with no such lottery use single columns only.

* A design fixed in advance with the allowed compiler lottery attains tolerance $e$ iff $\min_c v(c)\le e$. At each rejected design a probability distribution on row-event bets certifies failure. One design is built and works on **all** rows, or every design has a countergame. The countergame need not be the same.
* If a shared selector independent of the challenge is allowed to choose **both** the architecture and its compiler, then the exact tolerance is
$$
 v_{\rm shared}=\max_{\mu\in\Delta(t,E)}\min_{c,b}
 \sum_{t,E}\mu(t,E)\big[P_t(E)-Q^c_{b,t}(E)\big].
$$
Here the selector is available wherever a column needs it. At most $1+|t|(|Z|-1)$ joint choices suffice, by convex dimension. If the flag must live in closed memory, instead enforce its actual cardinality and transitions. A direct sum with a retained flag generally exceeds $d$.
* If the design may depend on the whole request $a$ before encoding, minimize separately for each such block before maximizing over $a$. This can give a third answer. For a fixed hardware implementation and freely selectable whole-plan recommendations, Theorem 1 identifies its simulation error with the greatest rich-game value loss. For local recommendations the stacked formula compares to a **fixed target** given those recommendations, priced by terminal bets. It does not replace a local compiler by a central chooser.

These statements follow by taking the finite event expansion of TV and applying finite minimax inside the appropriate design quantifier. The same tests work with a hidden mixture of legal opponent plans by linearity. A positive certificate supplies the chosen columns and their common probabilities. A dual witness can be implemented by having the evaluator retain a private test event, with no change to the visible play. The least budget is the first feasible $d$ only where a terminating search is justified. With compact continuous parameters use attainment and the actual convexity rules of 01. In the unbounded problem an infimum need not be attained.

In particular consider a **single forced sharp answer** for each challenge. Even a nonconvex fixed-dimension architecture admits a universal game test when a uniform worst-case challenge is admitted. The correctness game pays one for precisely the required answer and the adversary may choose any row without seeing the private draw. The value shortfall is exactly the minimum worst-row error. Conversely the same reporting strategy followed by any lawful rule on its report simulates every such terminal use at most this badly, by coupling on correct answers. This last assertion requires legal completion even on erroneous answers and row oscillation at most one. No information required before that answer may be borrowed from it. Menus with only separate per-request bets and no simultaneous commitment may fail to test this price.

### A sharp finite game

There are $n\ge3$ cases and a later binary question $f:X\to\{0,1\}$. The register is the only access after encoding. The opponent can choose the case and any question. The output must be $f(x)$. For a classical message of $n-1$ values the optimal worst-case errors are

| Information and commitment | Error |
|---|---:|
| Encoder learns the whole question first | $0$ |
| Fixed encoder, even with private stochastic encoding and private randomized decoding | $1/2$ |
| Encoder and decoder share a free random choice of code independent of both inputs | $\displaystyle\frac{\lfloor n^2/4\rfloor}{n\binom n2}$ |

Indeed a binary answer fits in the first budget. In the second, any $n$ probability vectors on fewer than $n$ symbols have a real dependence. Their coefficients sum to zero. Normalizing the two signs gives identical message laws on two disjoint mixtures. Ask whether the case lies in the positive part. At least one case has error at least half, attained by guessing fairly. Even for a quantum register this obstruction applies when $d^2<n$, using the real dimension of Hermitian matrices.

For the last row it suffices to treat deterministic codes conditioned on the shared seed, since extra private coins can be included in a larger independent plan. Every code has a colliding pair. For a uniform question with $m$ ones and uniform independent case, that pair is split with probability $m(n-m)/\binom n2$ and then costs at least $1/n$ in mean error. Choose $m$ nearest half. Conversely choose a uniform pair to merge and keep all other cases distinct. On a split pair output one with probability $(n-m)/n$. For any particular positive case the error is $(n-m)m/(n\binom n2)$, and for a negative case the same. This proves the table, including the exact exterior witness. One may use $\binom n2$ equally likely codes and a private coin at the terminal. The table does not charge that common index as free in a closed machine.

## Theorem 10 · A sharp quantum acceptance criterion with an inverse

Consider the $n$ **singleton** questions, asking whether the current case equals the queried one. Every probe is legal everywhere. The ideal value is one. Encodings may be mixed. No external seed is shared. A $d$-dimensional device, $1\le d<n$, must incur worst error at least
$$
 \eta(n,d)=\frac{n-d}{d(n-1)+n-d}.
$$
In the static game equality holds **iff** there exists a complex equiangular tight frame of $n$ unit vectors in dimension $d$. With arbitrary permutation calls as in 03, one or more roots reaching all cases and independent letter unitaries with optional true inverse pairs, equality holds **iff** there is such a frame on which the calls are implementable by unitaries on its rays. For additional operator equations include those same equations. These are finite exact tests, including the negative answer when a Gram cannot exist. The infimum over fixed dimension is attained by compactness, since the arbitrarily many word tests are closed conditions. Failure therefore gives a strict gap.

**Proof.** Choose any one attainable state $\rho_i$ per case, put $S=\sum_i\rho_i$ and on its support use $M_i=S^{-1/2}\rho_i S^{-1/2}$. The traces of the $M_i$ sum to at most $d$. For some $i$,
$$
 \rho_i\le\operatorname{Tr}(M_i)S\le(d/n)S .
$$
For the common yes-effect $E_i$ use $\operatorname{Tr}E_i\rho_i\ge1-e$ and $\operatorname{Tr}E_i\rho_j\le e$ for $j\ne i$. This gives
$$
 (n-1)e\ge(n/d-1)(1-e).
$$
At equality each $M_i$ must have norm at least $d/n$ by the same argument for each individual index. Thus the support is full and every $M_i=(d/n)|v_i\rangle\langle v_i|$ is rank one with $v_i$ unit. These vectors are tight. Equality forces $E_i$ to live on the kernel of $S-(n/d)\rho_i$, the ray $S^{-1/2}v_i$, and every cross probability equals $e$. Dividing by the true-positive probability gives
$$
 |\langle v_i,v_j\rangle|^2=\frac{e}{1-e}=\frac{n-d}{d(n-1)}\qquad(i\ne j).
$$
Conversely use the frame states and yes-effects $(1-\eta)|v_i\rangle\langle v_i|$.

For repeated calls **all** attainable states at each case must coincide. Otherwise replace one choice by the average of two different attained states. This list satisfies every singleton inequality by linearity, but its chosen entry has rank at least two. Hence each physical call carries the one state to its successor. It preserves $S$ by permutation and thus transports the normalized frame projectors too. Conversely use the frame action on the starting rays, with no history input. This proves the operational equality criterion for arbitrary repeated calls, including histories on which no inverse command was offered.

### Consequences for the identified port

For a single $n$-cycle, equality holds iff there is a subset $J\subseteq\mathbb Z/n$ of size $d$ in which **each nonzero ordered difference occurs the same number of times**. Indeed at equality the frame rays have one orbit. On that orbit $U^n$ acts by a common phase, hence on the full span. Rephase $U$ to order dividing $n$. Each eigenspace has dimension one since one vector is cyclic. Tightness forces equal frequency masses $1/d$. The squared return overlap at lag $h$ is the Fourier transform of the ordered difference counts divided by $d^2$. Constancy off zero is equivalent by Fourier inversion to the stated condition, with multiplicity $d(d-1)/(n-1)$. The converse uses this very orbit. For extra phase-sensitive operator relations, rephasing requires a separate check. For $n=7,d=3$ use $\{0,1,3\}$ to attain $2/11$. This is a stronger reuse requirement than static Gram positivity.

For $d=2$ the cyclic value has the explicit error
$$
 e_{\rm cyclic}(n,2)=\frac{\cos^2(\pi/n)}{1+\cos^2(\pi/n)}.
$$
Average over multiples of $n$ as in 04. Unless the two eigenvalues have ratio of exact order $n$, the resulting orbit has repeated states and costs at least half. Otherwise choose opposite **lags** whose relative phases are $\exp(\pm 2\pi i/n)$. The mean of the two competing densities equals $c\rho_0+(1-c)Z\rho_0Z$ for $c=\cos^2(\pi/n)$, $Z=\operatorname{diag}(1,-1)$ in the eigenbasis. Testing against the yes-effect gives $e\ge c(1-e)$. Equal spectral amplitudes and yes-effects scaled by $1/(1+c)$ attain it at every date. For $n=4$ the static qubit tetrahedron attains $1/4$ (Bloch dot products $-1/3$), whereas cycling costs $1/3$. A free fixed unitary implementing a four-cycle on a tetrahedron would violate this bound.

For $n=3$ the singleton menu, constants and complements exhaust all Boolean questions. The trine reaches **$1/5$**, even with the cyclic tick and its inverse. This beats $2/9$ for a classical bit even granted shared randomness in the static problem. The worst case is witnessed by a single question game with all rows live. Giving the probe both promised endpoints instead would give $(1-\cos(\pi/6))/2$ from 04. Giving the encoder the question before storage gives zero. All these architectures can represent the same three input cases in the mathematical specification. The subsequent rights to ask, keep, route and act account for their different prices.

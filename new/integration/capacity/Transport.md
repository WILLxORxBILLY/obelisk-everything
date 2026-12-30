# The hidden-predecessor rate for a classical output

This is a replacement for the edge-weight rule. It gives a finite concave maximization, a test for equality with the readable-edge rate, and a matching code using only permutations. The lower bound allows general unitary memory. Logs are binary.

## Model

Let $I$ denote the old vertex, $A$ the full command and $J=f_A(I)$ the new vertex of a finite deterministic partial automaton. Let $E$ consist of all legal $(i,a)$ at reachable vertices. Discard unreachable vertices. Assume arbitrarily long legal words from the initial vertex. At any nonempty stop return the vertex and one sample $Y$ from a prescribed finite law $P_{ia}$ for the last transition. One common decoder receives neither $i$ nor $a$. The same result holds for separate vertex and sample requests by a gentle vertex read, or for diagonal state targets. The initial vertex is known. One unitary per command is fixed for each horizon, including undeclared actions on unused subspaces. Only the initial state may supply randomness. No intermediate output is released. Charge all persistent memory. Require vanishing worst-case error over legal words and stops.

Let $\mathcal F$ be the probability simplex on $E$ restricted by flow balance $\mu_I=\mu_J$. For each $\mu$ use the joint law $\mu(i,a)P_{ia}(y)$ with the prescribed $J$. Then
$$
 \boxed{R=\max_{\mu\in\mathcal F}\big[H(I|J,A)+I(A;Y|J)\big].} \tag{1}
$$
This is concave in the flow because the bracket also equals
$$
 H(Y|J)+H(I|J,A,Y)-H(Y|I,A).
$$
The last term is linear. The feasible set is compact and nonempty by existence of a reachable cycle.

## Converse

For a chosen balanced flow, draw a stationary path of $N$ transitions using initial law $\mu_I$ and command probabilities $\mu(a|i)$. To implement this distribution as a test of the machine, prepend one fixed legal path to each possible starting vertex of the draw. These paths can have different lengths bounded by a constant $L$. Use $N=T-L$. No access to the initial law by the device is required.

Write the path as $V_0,A_1,V_1,\ldots,A_N,V_N$. In the chain rule for its information with final memory, take $V_N,A_N,V_{N-1},A_{N-1},\ldots,V_1,A_1,V_0$. Given the later variables undo the corresponding unitaries. The current vertex term at $t<N$ is at least $H(V_t|V_{t+1},A_{t+1})-o(1)$ by the Markov property and Fano. Given additionally $V_t$, the $A_t$ term is at least $I(A_t;Y_t|V_t)-o(1)$ by decoding the sample. Indeed the future is independent of the incoming pair conditional on $V_t$. Finite alphabets make the continuity losses uniform even for mixtures of actual pasts. Drop the two endpoint vertex terms. The remaining sum is bounded above by $\log D_T$ by Holevo. This proves (1) from below, including for paths in a periodic class.

## Dual certificate

For every $\eta>0$ there exist real vertex potentials $h_i$, strictly positive reference laws $Q_j(y)$ and strictly positive fractions $r_{i|j,a,y}$ summing to one over legal predecessors for each occurring $(j,a,y)$, such that for every legal transition
$$
 \sum_{y:P_{ia}(y)>0} P_{ia}(y)
 \log\frac{P_{ia}(y)}{Q_j(y)r_{i|j,a,y}} +h_i-h_j \le R+\eta . \tag{2}
$$
Here $R$ denotes the maximum on the right of (1). To prove it average the left side over the **unconstrained** simplex on $E$. It is affine in that simplex and convex continuous on the product of the open probability simplices and real potential space. Sion's minimax theorem applies with the first variable compact. Infimizing in the potentials gives minus infinity for any unbalanced flow and zero potential term for balanced flows. Infimizing in the reference laws and fractions gives the conditional entropies $H(Y|J)$ and $H(I|J,A,Y)$ by the cross-entropy inequality, using limits at zeros. The numerator contributes $-H(Y|I,A)$. Thus the infimum of the worst transition cost is (1). The positivity restriction and the slack avoid any boundary convention in the code.

## Reversible achievability

For a fixed probability vector $p$ list the pairs $(x,l)$ with $p_x>0$, $l=1,2,\ldots$ in increasing order of $l/p_x$ with deterministic tie breaking. Write $\mathrm{split}_p(k)=(x,l)$ for the $k$th pair using ranks starting at one and $\mathrm{merge}_p$ for the inverse. Among the first $k$ positions the count for $x$ is $kp_x+O(1)$ by summing floors at the event threshold. The discrepancy on any consecutive interval is therefore bounded uniformly. Also $l=kp_x+O(1)$ and $\mathrm{merge}_p(x,l)=l/p_x+O(1)$, the latter constant allowed to depend on the fixed positive entries.

First allow a positive unbounded integer rank $k$ starting at one. At time $t$, cyclically shift inside each consecutive block of length $M=T^2$ by an initially planned offset, getting $\tilde k$. For command $a$ on $i$ perform
$$
 (y,l)=\mathrm{split}_{P_{ia}}(\tilde k),\qquad
 n=\mathrm{merge}_{r_{\cdot|j,a,y}}(i,l),\qquad
 k'=\mathrm{merge}_{Q_j}(y,n).
$$
Keep $(j,k')$. The last merge allows a common decoder to recover $y$ using only $j,k'$. Given also $a$ and the plan, all steps invert uniquely. Thus different incoming origins never collide under the **same** command. The rank fractions can change across commands. This freedom is the missing degree of choice in the readable-edge bound.

For analysis choose independent uniform offsets at each time. On any fixed legal word, conditional on the past, $Y_t$ has law within $O(1/M)$ of $P_{ia}$ by interval discrepancy. With $B_t=P_{ia}(Y_t)/(Q_j(Y_t)r_{i|j,a,Y_t})$ we have
$$
 k_t\le B_t k_{t-1}+cM,\qquad
 \mathbb E[\log B_t+h_i-h_j\mid\text{past}]\le R+\eta+O(1/M).
$$
All nonzero factors and their logarithms are bounded above and away from singularities for fixed witnesses. The additive constant handles the shift and all rounding errors. Iteration gives a sum of at most $T+1$ suffix products times $1+cM$. For every interval, subtract conditional means from the log increments and apply Azuma–Hoeffding with deviation $T^{2/3}$. A union bound over at most $T^2$ intervals gives failure at most $2T^2\exp(-c' T^{1/3})$ for some $c'>0$. The potentials telescope with bounded endpoints. Since $R+\eta\ge0$, all prefix ranks are then at most
$$
 N=\left\lceil 2^{T(R+\eta)+2T^{2/3}}\right\rceil
$$
for sufficiently large $T$, including polynomial factors.

For a fixed plan reserve ranks up to $N$ at each time and vertex. Prescribe only transitions staying in range. For each letter the resulting partial injection across orthogonal clock layers extends to a permutation. Output by the fixed final split. Its error averaged over plans is $o(1)$ for every fixed word, with a uniform bound. To avoid storing a full random plan, sample $T^4$ whole plans independently. For every legal word and output entry Hoeffding bounds a deviation of the empirical probability from the plan mean by $1/T$ with probability at most $2\exp(-2T^2)$. The union bound over exponentially many words and a fixed output alphabet permits one good list. Hardwire it and store only its uniform immutable index. The cost is at most $(T+1)|V|NT^4$. There are no actual runtime shifts drawn at random. Let $\eta\downarrow0$ by taking successively longer horizon ranges. This proves (1).

## Exactly when the readable-edge answer survives

The chain rule rewrites (1) as a maximum of
$$
 H(I|J)+I(A;Y|I,J)-I(I;A|J,Y).
$$
Appending $I$ to the requested output deletes exactly the last penalty at a given flow. Therefore the two optimal rates coincide **if and only if some maximizing flow for the readable experiment satisfies $I\perp A\mid(J,Y)$**. Compactness gives the only-if direction. Subtracting the penalty at an arbitrarily chosen maximizing flow need not give the hidden optimum.

In the [tuple graph](Sectors.md) with independently choosable coordinates, $I(A;Y|I,J)$ is bounded by the mean of the separate edge capacities. For a fixed vertex flow it attains that bound by choosing capacity-achieving coordinate laws. Maximizing $H(I|J)+\mathbb E C_{IJ}$ gives $\log\rho(B)$ for $B_{ij}=2^{C_{ij}}$ on edges. Indeed normalize the reverse transition by $q(i|j)=u_i B_{ij}/(\rho u_j)$ with $u$ a positive left Perron vector on a strongly connected graph. The difference from $\log\rho$ is the mean divergence to this reverse kernel, since the potential terms cancel. Its stationary law attains equality. Thus the conditional independence test directly resolves the proposed substitution of edge weights. When incoming families coincide one may correlate the tuple coordinates to use a shared symbol, making the penalty zero. In [the two-vertex example](Hidden.md) the penalty cannot be eliminated at the edge optimum.

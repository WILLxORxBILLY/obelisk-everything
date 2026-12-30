# When a spectral radius really determines reversible capacity

**Hidden-origin update.** The edge-dependent rate can strictly decrease if only the destination is readable. See [the counterexample](Hidden.md) and [replacement formula](Transport.md). The stated results below retain their original hypotheses.

## 1. A stateful theorem with unsharp outputs

Let a fixed finite strongly connected directed graph with at least one edge have no parallel edges. Start at a known vertex $i_0$. From $i$ the controller may command a destination $j$ along an edge. A command is $(j,z)$ with a tuple of symbols $z_k$ for **all** predecessors $k$ of $j$, independently selectable. Only $z_i$ matters at that step. Return at any stop the perfectly readable current edge $(i,j)$ and the possibly mixed, noncommuting signal $\rho^{ij}_{z_i}$, in fixed finite dimensions. The next menu depends on $j$. This includes classical noisy outcome laws by diagonal embedding. A tuple allows the **same physical command** to merge different origins with arbitrary local choices. A label revealing the origin would change the problem.

Put $C_{ij}=\max_p\chi(p,\rho^{ij})$ and $B_{ij}=2^{C_{ij}}$ on edges, zero elsewhere. Then in the [closed model](Principle.md)
$$
 R_0=\log_2\rho(B).
$$
This gives a computable specialization between the two December results. One vertex gives [latest command](Commands.md), constant signals give sharp path growth. Two vertices with both destinations always available, capacity $c$ on self loops and zero on changes, give $\log_2(1+2^c)$. Even with the same destination the response can depend on the previous state.

**Converse.** Write $V_0,\ldots,V_T$ for a path. Draw it with probability proportional to $\prod_t B_{V_{t-1}V_t}$. Independently conditional on the path, sample each command tuple $Z_t$ from the product of the maximizing laws for all edges entering $V_t$. Its law depends only on the destination. For final memory $M$, expand $I(V_0^T,Z_1^T:M)$ in the order
$$
 V_T,\ Z_T,\ V_{T-1},\ Z_{T-1},\ \ldots,\ V_1,\ Z_1,\ V_0 .
$$
For the $V_t$ term the true later letters are in the conditioning. Undo them on $M$, read the vertex and apply Fano. Thus the term is at least $H(V_t|V_{t+1}^T)-o(1)$ since later tuples add no information given later vertices. The root costs zero.

For the $Z_t$ term undo the later letters and decode the **joint** edge and signal. The ideal Holevo information conditioned on the later letters and destination equals the conditional average of $C_{ij}$. Indeed the predecessor is in an orthogonal register independent of the tuple under this conditioning, and each predecessor selects its own optimal component. Uniform error changes this by $o(1)$ by finite-dimensional entropy continuity. Summation gives
$$
 \log D\ge H(V_0^T)+\mathbb E\sum_t C_{V_{t-1}V_t}-o(T)
 =\log (B^T\mathbf1)_{i_0}-o(T)
$$
where the superscript is a power. A strictly positive Perron vector sandwiches the row sum between constant multiples of $\rho(B)^T$, also in the periodic case.

**Upper bound.** Use one orthogonal summand for each vertex path at each depth. Within it run separate [latest machines](Commands.md) for occurrences of each edge. For unknown visit counts split each edge stream into chunks of length $m=\lceil\sqrt T\rceil$. On starting a chunk append its **pure** initial vector by an isometry, retaining all completed chunks. This is part of the map into the next preallocated summand. A pure initialization at rate $C_{ij}+o(1)$ follows from the seed purification in the command proof. The current path specifies which chunk to read. Only the current signal is requested, so errors do not add across chunks. For each fixed letter distinct source paths have distinct extended paths. The maps extend jointly across levels to one unitary per letter, including partial menus. With finitely many edges, rounding up the visit counts by at most $m$ per edge gives dimension per summand at most
$2^{\sum C_{ij}+o(T)}$
with the sum over traversals and uniform overhead. Sum over paths and depths to get $2^{o(T)}\sum_{t=0}^T(B^t\mathbf1)_{i_0}$. This proves equality.

**What can be hidden?** If all incoming families at a destination coincide, keeping just the destination and the signal suffices for the same rate. Use the same sampled optimal symbol on all incoming edges, so the conditional output ensemble is independent of predecessor. If only separate tests for edge and signal are available, the edge test is nearly deterministic on each reached state. Its square-root instrument disturbs each such state by $o(1)$ by the gentle measurement bound, so one can produce the joint output for the converse. With arbitrary different incoming signals and no origin test the proof breaks at the tuple term. Conditioning on the predecessor prematurely prevents undoing the current operation in the predecessor term. See the [withdrawn attempt](../attempts/Conditional-chain.md).

**Removing the sharp output altogether.** In a separate family require only $\rho_{x_{t-k+1}}$ after $t\ge k$ unrestricted letters, for fixed $k$. The earlier answers may be constant. The rate is exactly $C$. Append $k-1$ fixed legal letters inside the decoder after any prefix through $T-k+1$ to obtain a latest machine. Conversely update $k$ latest machines cyclically, each with horizon $\lceil T/k\rceil$, and use a charged clock to select the oldest. The product dimension has exponent $C$. This is a genuinely history-dependent noisy test with no reliable sector observation assumed.

## 2. The stable sharp reduction

Here are sufficient hypotheses for the recovered law. Work on a fixed finite algebra $\mathcal A=\bigoplus_i M_{d_i}$ in its standard one-copy representation. All input states on it are available, including every pure sector state. One may dephase the sector label at preparation. All commands are always legal. On this algebra their Heisenberg maps $\alpha_a$ are unital star endomorphisms. A finite family of projective tests and their pullbacks by words of length at most a fixed $L$ generate $\mathcal A$ as a unital star algebra. Equivalently take the stabilized future algebra if it has these properties. A binary effect from a projective measurement counts as a projection. Require uniform error at every legal stop for every input. For fixed-input variants, see the qualification in the converse.

The archived sharp.md starts with physical channels and assumes **every word pullback** of every terminal test remains a projection. A unital CP map taking a projection to a projection is multiplicative there by the zero-error intertwining argument below. Thus each command is multiplicative on the algebra generated by all pullbacks. Finite dimension makes the ascending chain stabilize, with equality at one layer implying invariance and hence permanent stabilization. External representation multiplicities can be traced at preparation. The source includes identity. The layer proof also works without padding when all existing letters are always legal.

In input block $i$, $\alpha_a$ represents block $j$ with multiplicity $n^a_{ij}$ and $\sum_j n^a_{ij}d_j=d_i$. Put
$$
 F_j(m)=\max_a\sum_i n^a_{ij}m_i,\qquad
 \lambda=\max_{R}\rho(R),\quad R_{ji}=n^{a(j)}_{ij}.
$$
Rows may choose independently. For both exact and vanishing-error simulation the limiting exponent is $\log_2\lambda$.

**Realization.** Start with one copy of each sector. At layer $t$ represent the algebra with multiplicities $m=F^t(\mathbf1)$. For action $a$ the representation precomposed with $\alpha_a$ embeds into the next representation by the displayed multiplicity inequality. Choose an isometric intertwiner, one per action and level. Complete across the orthogonal clock as in A. Decode through the represented observables. This gives exact statistics by induction.

For completeness, $F(m)\ge Rm$ for every selector and nonnegative $m$, so $\lambda\ge1$ since a constant-action selector preserves the weighted sum with weights $d_i$. Add $\epsilon J$ to every selector with $J$ all ones. The normalized perturbed maximum map has an interior simplex fixed point by Brouwer. At that vector simultaneous maximizing rows give an ordinary positive matrix eigenpair with eigenvalue at most $\max_R\rho(R+\epsilon J)$. Monotonicity bounds every iterate from above by a constant times this eigenvalue to the corresponding power. Let $\epsilon$ tend to zero after the exponent limit. This is the independent-row mechanism of [Blondel and Nesterov](https://doi.org/10.1137/080723764). The clock sum changes no exponent. This argument does not classify the exact polynomial prefactor.

**Robust sector recovery.** At a prefix $h$ with $L$ steps in reserve, dilate the encoder followed by the memory word to an isometry $V$ from the standard input, keeping its environment inaccessible. For each generating future projection $P$ let $E$ be its simulated effect pulled back to current memory, tensored with identity on that environment. Use an initially sector-dephased encoder so off-diagonal input terms vanish. Uniform probability accuracy gives
$\|V^*EV-\alpha_h(P)\|\le e$.
With $Q=\alpha_h(P)$ a projection and $0\le E\le I$, expanding the square and using $E^2\le E$ gives
$$
 \|EV-VQ\|^2\le e
$$
because the upper bound on the squared operator is block diagonal with blocks of the compression error and its negative. Products telescope. Every central sector projection is a fixed finite linear combination of words in the generators including identity. Its simulated polynomial $B_j$ thus obeys $\|B_j V-V\alpha_h(p_j)\|\le c\sqrt e$ with bounded norm and constant independent of $h$. Symmetrize the polynomial by pairing each monomial with its adjoint. On an input reaching sector $i$ with certainty, $B_j$ acts on the reached dilation vector within $c\sqrt e$ of scalar $\delta_{ij}$. Thresholding at $1/2$ gives a memory-only binary projector with wrong amplitude at most $2c\sqrt e$. Test the finitely many thresholds sequentially, stopping at the first yes with arbitrary fallback. The product of correct projectors through the first correct yes differs on that vector from identity by at most the sum of these amplitude bounds, by telescoping. Thus a single sector read has uniform error $o(1)$. This is where sharpness and the uniform input hypothesis enter. Generating an algebra by noisy effects gives no such estimate.

**Converse.** Choose a maximizing selector and a strongly connected component of radius $\lambda$. Every arrow $i\to j$ has $d_i\ge d_j$. Hence within that component dimensions agree and every used arrow has multiplicity one, consuming all of the source dimension for action $a(j)$. It transports the entire input sector to $j$ with certainty. Take uniform length $T-L$ paths in that component, starting in the sector specified by the path with any fixed state there. The number grows as $\Theta(\lambda^{T-L})$ by positive Perron comparison. Apply the chain rule backwards to the sector string and the final memory. Given later sectors the later commands are known, so undo them and use the preceding sector read. Fano loses $o(1)$ per step and Holevo bounds the total by $\log D$. This completes the converse. If a single starting sector in the component is available, fixing it keeps the exponent by the same Perron comparison, provided sector recovery is still justified.

For the Fibonacci row recursion $(u+v,u)$ the characteristic polynomial is $x^2-x-1$, so the exponent is $\log_2((1+\sqrt5)/2)$. The sequence 46, 76, 122, 198, 320, 518, 838 satisfies that recurrence. These numbers alone do not verify the 32-state controller's physical hypotheses.

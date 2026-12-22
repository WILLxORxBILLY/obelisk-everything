# What the reader can ask

## A general rate theorem

A command $x$ comes from a fixed finite set. At the stop one reader asks a question $j$ from a finite menu. For each promised pair $(x,j)$ fix a required law $p_{xj}$ on a finite output alphabet. Allow total variation error at most $\delta$. Other pairs are unrestricted. The query may include side information.

A one-step realization consists of states $\tau_x$ of any common finite dimension and one POVM per question. Define

$$K(\delta)=\inf_{\text{realizations at }\delta}\max_\pi\chi(\pi,\{\tau_x\}).$$

All message registers count. The infimum is finite since the command itself can be stored.

**Reduction.** Under the reversible dynamics of the preceding chapter, the optimal asymptotic rate with vanishing uniform error is

$$ R_{\rm menu}=\lim_{\delta\downarrow0}K(\delta). $$

Time has disappeared from the optimization. Arbitrarily high one-step dimensions may still be necessary.

**Lower bound.** At a step with prior average memory $\omega$, the family $U_x\omega U_x^\dagger$ realizes the requested menu because averaging over earlier words preserves every error bound. Select a next-symbol law maximizing the Holevo quantity of this family. The entropy increase is exactly this maximum, at least $K(e_T)$. Choosing laws successively uses only the average memory determined by previous laws. Sum over steps.

**Upper bound.** Fix $\delta>0$ and a realization within $\delta$ of the infimum. The preceding theorem prepares the last commanded state to vanishing error. Apply the requested POVM at the stop. First fix a realization, then take long horizons, then diagonalize over increasingly accurate realizations. This avoids assuming uniformity in the one-step dimension. With diagonal states the construction uses permutations, a randomized initial seed and stochastic decoding. The argument also works for distances to convex sets of admissible answers.

A single question asking for a state and several questions asking for individual measurements lead to different optimizations. The latter allows every representation realizing the answers. Substituting a preferred physical realization gives only an upper bound.

## From a finite bank to all horizons

For exact deterministic answers join commands when a jointly admissible query requires different answers. Adjacent supports must be orthogonal. Conversely, for any query the spans requiring distinct answers are mutually orthogonal, so one measurement answers it. Thus the next chapter applies to functional side information. At positive error a decoder for each pair need not give a decoder for a large alphabet.

In J17 take a command to be a vector of cases, one per independent study. A question specifies the study, demand and reading. Two vectors conflict if any coordinate conflicts. Separate component colors give a product coloring. The product of the component cliques is a matching clique. This presupposes full access to the cases at encoding.

For any graph with a clique and coloring of the same size $N$, every length-$T$ string over that clique is distinguishable from every other by undoing the known common suffix at the rightmost difference. Orthogonality forces dimension $N^T$. A cyclic shift register initialized at zeros attains the bound. Shift the oldest cell to the front and add the current color modulo $N$. Throughout the first $T$ updates that cell was unused. Each operation is a permutation.

Consequently the 62-study experiment with a fresh case vector per command and one stop has exact classical and quantum costs

$$ N=3^{18}2^{55},\qquad D_T=N^T. $$

One shot takes 84 whole bits. The rate is 83.529325 bits per update. With the worst fixed advance menu it is 66.584963, a difference of **16.944363 bits per update**. The 17-bit difference compares the rounded one-shot widths. The advance comparison fixes the demands for the experiment. Pooling observations changes the rates again.

## Why small errors preserve this rate

Even vanishing error cannot change the clique exponent for a fixed bank. For a clique symbol $i$, let $B_i$ be the sum of its loss effects against every other clique symbol in the pairwise tests. Use spectral projector $P_i$ for the interval $[0,\sqrt\delta]$ of $B_i$. On true input $i$ its rejection probability is at most $(N-1)\sqrt\delta$.

For input $j\ne i$, let $L$ be the loss of $i$ against $j$. Then $\|\sqrt L P_i\|\le\delta^{1/4}$ and on a purification $v_j$ of the input, $\|(I-\sqrt L)v_j\|\le\sqrt\delta$. Hence $\|P_i v_j\|\le\delta^{1/4}+\sqrt\delta$. Sequentially testing the $P_i$ in fixed order succeeds with probability approaching one. Indeed, replacing each desired projection in the success path by identity, starting at the right, costs at most the sum of individual norm errors. Fano's inequality on uniform clique commands and the entropy increment bound give the rate. The constants depend on $N$.

## An exponential gap in dimension

Take sign vectors of length $m=4r$ where $r$ is a power of two. Query any orthogonal pair with the endpoint promise. Normalized vectors form an orthogonal representation of dimension $m$. A Sylvester Hadamard matrix supplies a matching clique. Thus the quantum cost is exactly $m^T$ using a fresh zero slot and a vector-preparing unitary. The fixed-graph vanishing-error rate is $\log_2 m$.

Classically restrict to negative supports of size $2r-1$. An independent family avoids intersection $r-1$. For each member $A$ the elementary symmetric polynomial of degree $r-1$ on its coordinates, over $\mathbb F_2$, evaluates at $B$ to $\binom{|A\cap B|}{r-1}$ modulo two. Expanding $(1+z)^s$ by binary digits shows this is one exactly for $s=r-1$ or $2r-1$ in range. The evaluation matrix is the identity, so the family has size at most $\binom m{r-1}$. Fractional covering gives

$$
R_{\rm C}\ge\log_2\frac{\binom m{2r-1}}{\binom m{r-1}}
=(1-h_2(1/4))m-O(\log m).
$$

This transfers a classical forbidden-intersection argument to a reversible stream. See [Frankl's bound in the Hadamard graph literature](https://arxiv.org/pdf/quant-ph/0509047#page=2). The input family is a deliberately chosen comparison problem.

**Counterexample to a uniform robustness claim.** At fixed error $\epsilon>0$, hash each command to $K=\lceil1/(2\epsilon)\rceil$ colors with one initially sampled uniform random function. Keep those colors and guess fairly on collision. Each promised edge collides with probability $1/K$. For fixed graph the seed costs a constant in $T$. Hence the classical rate is at most $\log_2 K$ for any graph. The bound uses pair queries, hidden randomness and a command sequence independent of the seed. It does not promise correctness after disclosure of the seed.

# 01 · The price of leaving the observer unchanged

[Journal](JOURNAL.md) · [Source map](MAP.md) · [Exact data](evidence/data.json) · [Checks](CHECKS.md)

**One reader, two calls, and a controller allowed to wait.** On five positions, changing the sign of a correlation from $+1/4$ to $-1/4$ leaves every individual signed-return defect unchanged. In the first case the least passive classical apparatus has **11 states**. In the second case no passive classical apparatus works, even though every four-position restriction works. A four-dimensional quantum apparatus is optimal at both points. A classical apparatus allowed to *write* upon reading works at both points too.

The largest effect occurs even where both theories permit the data. At the classical lower endpoint on odd $n$, the minimum number of passive states is $2\binom{n}{(n-1)/2}$. A reversible writing reader needs at most $2n+4$. The gap persists at fixed nonzero accuracy. Count the available states of the entire device, including those away from preparation. This separates two kinds of access to memory. It cannot certify a quantum substrate.

## 1 · Which experiment?

Choose $n≥5$ and the address set $I=\{0,\ldots,n-1\}$. Supply a finite alphabet of permutations generating the alternating group $A_n$. Write $g(uv)=g(u)g(v)$, maps composed rightmost first. The **address** of a prefix is $g(u)(0)$. The experimenter prepares the same law each time, supplies an arbitrary silent word $u$, reads one sign, supplies an arbitrary silent word $v$, then reads the same instrument again. Both words may be empty. Demand

$$
 \Pr(s,t\mid u,v)=\frac{1+st\,K(g(u)0,g(uv)0)}4,
 \qquad K(i,i)=1,\quad K(i,j)=r\quad(i\ne j).
$$

Equivalently the addresses match iff $g(v)$ fixes 0. No time, address, earlier outcome or group element is handed to the device. These are joint probabilities, so the two marginals are fair. The reader can be used at arbitrary dates. The specification asks for at most two reads per preparation. It does not prescribe a whole sequence of measurement outcomes.

* **Passive classical.** A distribution on finitely many states, a fixed permutation per command, a deterministic sign leaving the state intact. No fresh coins. The hidden permutations need obey **none** of the address relations.
* **Quantum.** A density operator on a finite complex Hilbert space, a fixed unitary per command and one binary projective observable $Z$, with Lüders update $ρ\mapsto P_sρP_s$ on the unnormalized branch. No uncounted memory. No group equations required on the unitaries.
* **Writing classical.** Change one clause of the first model. The sign is emitted before one fixed, reversible state update on reading. This is the natural released-action model. Distinguish it from calling an exact inverse immediately after every read.

### Why this menu belongs here

In F8 take $n$ points with every distinct pair comparing. With alternating binary pairing $B$, actor $v_i+v_j$ compares exactly to the two endpoints, so [F18](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) exchanges them. This works on comparison profiles even when the form has a radical. Two such exchanges with a common endpoint make a three-cycle. All three-cycles generate $A_n$ since a pair of transpositions is either trivial, a three-cycle or a product of two three-cycles. Pairing the commands is **supplied**.

On five positions the [Finster incidence construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f883b115/new/open-exploration-20261228/finster/structure/planes/README.md) gives the small native frame. Use two silent pairs $(a,b),(c,d)$ with each pair internally comparing, and take $a,b,a+b+c,a+b+d,a+b+c+d$. The 12 ordered products $(0i)(0j)$, $1≤i≠j≤4$, suffice. The convention is pullback of the probe through the commands. In a forward state convention the two exchanges are read in reverse. [Five.obl](Five.obl) checks all 10 individual transpositions against all four basis probes. [Five.lean](Five.lean) checks the frame and exchange on labels. The weight, readout, price and clock do not come from F18.

## 2 · A law of extension with exact cost

**Theorem 1.** Set $m_k=(2k-n)/n$, $r_k=((2k-n)^2-n)/(n(n-1))$, $b_k=\binom nk$. The exact passive classical size is

$$
 N(r)=\min_{J\subseteq\{0,\ldots,n\}}
 \left\{\sum_{k\in J}b_k:\ (0,r)\in\operatorname{conv}\{(m_k,r_k):k\in J\}\right\}.
$$

An empty minimum means impossible. In particular the lower endpoint is $-1/n$ for odd $n$, $-1/(n-1)$ for even $n$. For odd $n$ both central layers are necessary at equality by fairness. For even $n$ the middle layer suffices.

**Proof, including a device that hides the address relations.** Form the finite group $D$ generated jointly by the address permutations and the device permutations, the latter acting on the right. Every element is spelled by a positive word since inverse powers are positive powers. This observation uses the universal word menu. It grants no inverse button.

For a starting state $x$ and each address $i$ average the emitted sign $f(xd)$ over all $d∈D$ with $g(d)0=i$, obtaining $z_i(x)$. Compare two independent such elements $d,e$ for addresses $i,j$. Use a word for $d$ and then a word for $d^{-1}e$. Passive reading leaves the second sign exactly $f(xe)$. Thus

$$E_x z_i=0, \qquad E_x z_i z_j=K(i,j).$$

The diagonal forces $|z_i|=1$ on every prepared atom. All words to the same address give that same sign on the atom. Moreover $z_i(xh)=z_{g(h)i}(x)$ by left translation of the averaging set. Hence every realized table brings its whole orbit into the device. Different tables need different states. No prepared atom need have positive weight at all its translates.

An orbit consists of all words with $k$ pluses. Any odd permutation mapping one such table to another can be corrected by swapping two equal entries. Its uniform mean is $m_k$ and its average off-diagonal product is $r_k$, by squaring the sum of signs. Averaging the required pair equations over addresses therefore gives the convex condition and the orbit sizes give the lower bound. Conversely store those tables, permute their coordinates on each letter, read coordinate 0 and prepare the specified mixture of uniform layers. The equations hold on every word. This proves the formula.

**Seeds and states.** Retaining the $n$ means and $\binom n2$ pair products needs at most $1+n+\binom n2$ initial atoms. If more weights are positive, their augmented feature columns are dependent. Move along the dependence to the first zero and repeat. All pair laws survive. All translates still need states. With odd $n$ at the endpoint, each table has absolute sum one. Discarding a position is an actual reduction of the simultaneous requirement, whereas changing basis cannot make an odd sum zero.

### Robust version

Even allow fresh **independent** randomness in passive readout, taking $f$ to be the conditional mean. If each pair law has total variation error at most $ε$, the same argument gives $E z_i^2≥1-2ε$ and $E z_i z_j≤r+2ε$ off the diagonal. Round each $z_i$ to its sign with a fixed rule for zero. Rounding is equivariant. Its mean absolute error is at most $E(1-z_i^2)≤2ε$. Therefore some rounded table has

$$
 |2k-n|^2 ≤ n+n(n-1)(r+6ε).
$$

All $b_k$ translates are still necessary. In particular at $r=-1/n$ for odd $n$ and $ε≤1/48$, the right side is at most $1+n(n-1)/8<n^2/4$. Both colors occupy more than $n/4$ positions. This needs at least $\binom n{\lfloor n/4\rfloor}≥4^{\lfloor n/4\rfloor}$ states. The full-word guarantee is essential. Short-horizon tests alone do not certify this memory lower bound.

### Five, exactly

For each subset of layers intersect its convex hull with zero mean. Each endpoint is attained by two opposite-mean layers, by the same linear-dependence argument with normalization and mean. Thus each subset gives a closed interval, possibly a point. Scanning the 63 nonempty subsets gives the following lower envelope. [Exact intervals and minimizing subsets](evidence/data.json) include the 49 subsets meeting the mean constraint.

| $r$ | Least states | Example layers indexed by number of pluses |
|---|---:|---|
| $[-1,-1/5)$ | impossible | |
| $-1/5$ | 20 | 2,3 |
| $(-1/5,-1/10)$ | 21 | 0,2,3 |
| $-1/10$ | 15 | 1,3 |
| $(-1/10,0)$ | 16 | 0,1,3 |
| $0$ | 11 | 0,3 |
| $(0,1/5)$ | 12 | 0,2,5 |
| $1/5$ | 10 | 1,4 |
| $(1/5,1/2)$ | 11 | 0,1,4 |
| $1/2$ | 6 | 0,4 |
| $(1/2,1)$ | 7 | 0,1,5 |
| $1$ | 2 | 0,5 |

The jumps come from adding an entire orbit, including states of zero preparation weight. At $+1/4$ use mass $25/240$ on **each** one-plus table, $20/240$ on each four-plus table and $15/240$ on the all-plus table. No subset of cost ten works. The two size-five layers together give only $1/5$ at fairness. A single size-ten layer has nonzero mean. One size-five layer with constants needs at least $r=1/2$.

## 3 · A different extension of the same pair questions

**Theorem 2.** Quantum feasibility is exactly $-1/(n-1)≤r≤1$, in dimension at most $2n$. For the five-position menu the exact dimension is four throughout $[-1/4,1)$ and two at 1.

**Necessity.** Choose a single itinerary with prefixes visiting every address. Such an itinerary exists since any two successive desired group elements can be connected by a positive word. Test each pair of dates in a separate run along it. Let $Z_i$ denote the sign pulled back through the silent prefix to the start of the run. Summing the two projective branches gives

$$E(st)=\tfrac12\operatorname{Tr}ρ(Z_i Z_j+Z_j Z_i).$$

Indeed $\sum_s sP_s ρP_s=(Zρ+ρZ)/2$. This makes $K$ the real Gram matrix of $Z_i\sqrtρ$. Its eigenvalues are $1-r$ and $1+(n-1)r$. No joint measurement of all signs was used.

**A small covariant realization for every size.** Take real unit vectors $v_i=\sqrt K\,e_i$ in $\mathbb R^n$ and the invariant unit vector $u=\mathbf1/\sqrt n$. Permutations carry $v_i$ to $v_{gi}$. Let $H_i$ reflect in the hyperplane perpendicular to $u-v_i$, or be identity when this is zero. It interchanges $u,v_i$. On two copies of the space, take the sign with off-diagonal blocks $H_i$ and zero diagonal blocks. Start at $(u,0)$ and read only sign 0. Use inverse permutation matrices on each summand so that pullback sends sign $i$ to sign $gi$. The first mean vanishes, the pair product is $v_i^T v_j$, and the unconditioned second mean is zero because the first dephasing leaves a block-diagonal state. This realizes the full fair joint tables.

**Four suffice at five.** Take five anticommuting Hermitian involutions
$Γ=(X⊗I,Y⊗I,Z⊗X,Z⊗Y,Z⊗Z)$ using Pauli matrices. Write $C=\sum_iΓ_i/5$. Set

$$Q_i=\sqrt{1-r}(Γ_i-C)+\sqrt{1+4r}\,C.$$

They are traceless and $\{Q_i,Q_j\}/2=K(i,j)I$. The common part and the centered part are orthogonal in the coefficient space. Conjugation by $D_{ij}=(Γ_i-Γ_j)/\sqrt2$ sends every axis to the **negative** of its transposed axis. With two exchanges the signs cancel. Command $(0i)(0j)$ uses unitary $D_{0j}D_{0i}$, giving the stated order on pullback. Start maximally mixed and read $Q_0$. First dephasing preserves that mixture. This is a fixed apparatus. At the negative endpoint $\sum_iQ_i=0$.

**Why even a noncovariant qutrit cannot do it.** Dimensions at most three can be padded to three. Fairness excludes a constant read. Choose the rank-one outcome $P$ of the qutrit and let $P_w$ be its pullback along a silent prefix.

For a word $l$ fixing address 0, perfect repeated agreement implies
$\operatorname{Tr}(P P_l)=1$. The first rank-one branch has probability $1/2$ and prepares $P$ itself. Hence $P_l=P$ as operators, even for a singular preparation. To see that **all** pullbacks depend only on address, take $w,w'$ with the same address. Pick a positive word $b$ with public permutation $g(w)^{-1}$. Both $bw,bw'$ fix 0. Pullback through $b$ is injective, hence $P_w=P_{w'}$. Write these projectors as $P_i$. Silent pullback by any $h$ sends $P_i$ to $P_{g(h)i}$, since it prepends $h$.

The itinerary now yields $\operatorname{Tr}(P_iP_j)=(1+r)/2=:t$ for distinct addresses, again by conditioning on the rank-one outcome. Here $0<t<1$. Even permutations of five letters are transitive on ordered triples of distinct letters. Consequently $\operatorname{Tr}(P_iP_jP_k)$ has one common value, real because reversal conjugates it. Choose unit representatives of the lines with inner products to the first line equal to $\sqrt t$. The other mutual inner products are all the same real number $b=±\sqrt t$ by the triple identity. The four-by-four Gram submatrix has eigenvalue $1-b>0$ three times. On the first line and the normalized sum of the other four, the remaining two-by-two block has top entry 1 and thus rank at least one. Total rank is at least four, impossible in three dimensions. At $r=1$ one fair persistent bit works and dimension one fails.

## 4 · Which part of the conclusion belongs to the observer?

**A reversible writing control for every $-1≤r≤1$.** With probability $(1+r)/2$ prepare a constant fair sign, held on two fixed states. Otherwise prepare one of two fair blank states $B_s$. There are also $2n$ marked states $(s,i)$. Silent letters hold blanks and constants and move the mark by the inverse permutation. Reading emits $s$ at a blank or mark 0 and $-s$ at any other mark. The read permutation exchanges $B_s$ and $(s,0)$, fixing other marks and constants. The second read therefore agrees on return and otherwise disagrees in the marked part. This proves the $2n+4$ bound even at $r=-1$. It uses no tape or fresh private coins. Its read is individually invertible and actually changes memory. Undoing that change before continuing would destroy the construction.

### The writing cost is linear on both sides

**Theorem 3.** If $r<(n-3)/(n-1)$, the reversible writing reader requires at least $2n$ states. In particular the sharp leading coefficient at the passive odd endpoint is two. At $r=-1$ the exact writing minimum is $2n+2$.

For the lower bound, use the same group $D$ as in §2 on **silent** letters only. Denote by $X_s$ the random physical state immediately after the first read with result $s$, with no initial delay. For the same functions $z_i$ as before,

$$
 z_0(X_s)=s\ \text{almost surely},\qquad E[z_i(X_s)]=sr\quad(i\ne0).
$$

This follows by averaging the second read over all segments with the given address. There is no passive-read premise. Each sign must put positive mass on a nonconstant profile if $r<1$, since constant profiles with zeroth entry $s$ always return $s$.

Suppose there are fewer than $2n$ points. The only nonconstant orbit of real-coordinate profiles that fits has one exceptional entry $a$ and $n-1$ equal entries $b$. Indeed any other multiplicity pattern with repetitions has at least $\binom n2$ rearrangements, all accessible since repeats correct parity. With distinct entries there are $n!/2$. The exceptional orbit has size $n$, leaving no room for a second nonconstant orbit. Both signs must occur at position zero of this one orbit, so $\{a,b\}=\{1,-1\}$. Condition on the sign $s=b$. Every such profile either stays constant or has at most one of the other $n-1$ entries opposite to $s$. Hence $r≥1-2/(n-1)$, a contradiction.

At $r=-1$, after either sign every nonzero address has the opposite answer with certainty. Thus the two complementary one-exception orbits are required. If at most $2n+1$ states existed, each required profile would have exactly one representative. Equivariance forces equal fibre sizes on the orbit. For each sign there is just one allowed post-read state. The read permutation has unique preimages, so all pre-read states together, over every possible silent prefix, occupy at most two points. Neither large orbit can contain such a point because its full orbit would be reached. There must therefore be at least two more points, as both signs occur. Dropping the two constant points in the previous construction attains this bound.

This argument uses the sign of the first response as a conditioning event in the proof. The controller sends no copy of that response back.

### The sign that the defect lost

**What a scalar misses.** In a two-read experiment take the sign product as the binary answer. On its probability space let $T$ multiply by that answer and project $P$ onto constants. Then $PTP=rP$ on a changed address, and $P-(PTP)^2=(1-r^2)P$. On a return the defect is zero. All words therefore have identical labeled defects for $r=±1/4$, and each changed-address pair has the same conditional entropy and nonzero defect rank. This comparison is on the individual pair laws. It never builds a fictitious joint probability space for the negative table.

On four positions choose a balanced sign vector uniformly with probability $3/4$, otherwise four independent fair signs. Its correlation is $-1/4$. This proves every deletion works as a joint table on the remaining addresses, including reuse within their permutation subgroup. On five positions the requested sum of ten pair products is $-5/2$, below the classical minimum $-2$. The exact minimum worst pair TV error of a passive classical fit at $-1/4$ is $1/40$. Averaging the ten correlations along the itinerary proves the lower bound since a change in correlation is at most twice TV. The endpoint $-1/5$ attains it. A triangle test alone cannot see this failure.

**Boundary with earlier work.** [Avis, Hayden and Wilde, arXiv:1004.3818v1, Eq. 10](https://arxiv.org/abs/1004.3818v1) give the pentagon inequality and a violation consistent with triangle tests. [Budroni, Moroder, Kleinmann and Gühne, arXiv:1302.6223v2, Appendix A2, Eq. 27](https://arxiv.org/abs/1302.6223v2) give the sequential Gram and Clifford method. These are known ingredients, checked against the primary texts. [Hidden Return 04 §§5–6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b28d9b98/new/hidden-return/04/REPORT-04.md) treats inverse-restored odd rings and delayed clocks. The conditions here ask for all pairs, a common movable read and every silent word. The orbit price, unrestricted hidden action argument, fixed-instrument dimension proof and write control above are derivations for this contract. No external priority or hardware claim is made.

**Subsequent convergence.** [Hidden Return 05 §6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c6fcd103/new/hidden-return/05/REPORT-05.md#6-consistency-beyond-the-odd-ring) now gives the same obstruction and optimal repair for every odd size, under pair probes with undo. Its formula $1/[2m(m-1)]$ gives $1/40$ at five. The orbit price for a single movable probe, the instrument comparisons and the later shared-turn experiment ask additional questions. Count the common calculation once.

# Can the packet choose its own clock on one history?

[Study](README.md) · [Exact controls](trajectories.py) · [Results](trajectories.log) · [Source data](trajectories.json)

## 1. A clock obstruction even with fresh equal chances

Grant the [actual all-ready preparation](../reciprocal/README.md#21-what-equal-odds-actually-enforces). On each independent preparation, choose uniformly among the viable indexed incidences at every step. Supply uniform ranks conditional on the eight active names. Per name, in aligned, mixed and active order, the probabilities are
$$
A=447/133424,\qquad B=149/42160,\qquad p=3/620 .
$$
The [parser](../clocks/Return.md) installs the incoming word when fresh, holds through misses, and clears at the next address hit. At a hit grant a perfect temporary reply, read it and undo it as in [the gate](../clocks/Gates.md). Read the pre-attempt word. Every initialized slot almost surely gives uniform held names and uniform conditional ranks at unit attempt cost.

Consider three symmetric status costs $c_0,c_1,c_2>0$ for miss, agreement and effective pivot. On **the same complete trajectory**, the time masses are tilted by
$$
(1-A)c_0+Ac_1,\quad (1-B)c_0+Bc_1,\quad
(1-p)c_0+p(c_1+c_2)/2 .
$$
The incoming request is fresh, and a hit on an active word has equal chances to agree or disagree. These conditional means apply to every held word by the stationary ergodic theorem. Since $A\ne B$, equality forces $c_1=c_0$, then $c_2=c_0$. This is an if and only if. The first comparison tests the flat classes separately. Pooling them loses this argument.

Count each attempt and also each actual temporary pivot once. The resulting clock $(1,1,2)$ gives active share $113/4143$ instead of $4/147$. Both additive counts use existing readings of the interaction. Neither changes a single chance, trace or answer. This already rules out a forced counted measure under the cited contract, even granting the entire fresh source. For general clocks the exact condition is equality of mean credit per occupied raw atom under the counted attempt law. A restriction to clocks measurable only from status makes the preceding solution unique up to scale.

[Step 146](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ace5c29bacd3ea5403617778c409af9640a1c12/framework-20261223/CHAIN.md#L813-L820) fixes positive ready odds under its hypotheses. Its equal-amount argument applies to invariant amounts on ready pairs. Here one reads an attempt and optionally an additional enacted event. The clock neither prices one ready incidence above another nor equates a completed packet with one incidence. [Step 162](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ace5c29bacd3ea5403617778c409af9640a1c12/framework-20261223/CHAIN.md#L964-L971) counts growing kinds, while [step 164](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ace5c29bacd3ea5403617778c409af9640a1c12/framework-20261223/CHAIN.md#L982-L994) imposes a size condition on net counts. Their sample spaces differ from these visits.

[D6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md) requires a law and autonomous selection. [D7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) allows explicit constructions. The [algorithm's strip and composition tests](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c1c5acbd3ffd68ee6da022c952c64d1f61d98674/algorithm-20261223/ALGORITHM.md#L1227-L1269) apply to actual joint outputs. [SlotWire.obl](../clocks/SlotWire.obl) checks the register exchange, [GateReply.obl](../clocks/GateReply.obl) the temporary correction. F18 supplies the turn, F19 an ordered-product identity where admitted, F20 the trace and F21 the future test. One can preserve the entire trace in both readings. Imposing a particular additive count on that trace would add an observation requirement.

## 2. A deterministic trajectory theorem

Fix the unit attempt clock. A path is generic for a stationary input law if every finite consecutive raw word has its prescribed limiting frequency. If that law is ergodic with every name positive, **every generic path from every initialized slot recovers the counted measure exactly when each invariant component of the slot extension does**. This includes exceptional generic paths of probability zero.

Indeed take empirical distributions of translated input paths together with pre-letter slots. Use arbitrary padding before the beginning. By compactness of the finite-alphabet path space each subsequential limit is stationary by telescoping and projects to the stated input law by genericity. Each such joining is dominated by $N+1$ times input law times uniform slot, where $N=294$. It is a mixture of the finitely many ergodic components of that product under the skew shift, by [the transposition proof](../clocks/Return.md). The pre-attempt held rank is determined by the last fresh start. A finite lookback suffices except when no fresh slot occurs in that window. Under each component that exceptional probability tends to zero by recurrence. This proves the same conclusion for raw occupations, including arbitrary initial register contents. Normalize each limit by its positive attempt frequency. Conversely a failing component has typical paths generic for the input law and visits fresh, giving a counterexample even from a fresh start.

In particular every path generic for independent packets with positive name probabilities and uniform conditional ranks works. The name-slot chain has one class by free choice of successive names, and marks are independent given the name path. Even the incoming probabilities need no preferred numerical value. This sufficient input test is stronger than necessary. With no bound on source memory, **no fixed length of contiguous input frequencies suffices**.

## 3. Invisible name bias and its minimum hidden source size

Fix any window length $k\ge1$ and any positive independent name model $p_j$ on $N\ge3$ names. A finite edge source stores a private slot $s$ and the preceding $k-1$ names. For each $k$-word $w$ put flow $\prod_{j\in w}p_j/(N+1)$, counting multiplicities, on its edge from the prefix to the suffix, simultaneously transposing fresh with its last letter. This is stationary since every letter permutes the slots. On $w=0^k$ transfer half the flow of the self-loop at held 2 to the self-loop at held 1. The word law through length $k$ is exactly unchanged. Normalize outgoing flows at each vertex to obtain transition probabilities. The graph remains irreducible because arbitrary letters can set the slot before writing the desired suffix, whose slot action is invertible. A loop makes the chain aperiodic. Every input word remains possible.

Start the external parser fresh with the private slot fresh. They stay synchronized. Generic paths of this class give the same entrance and hit frequencies as before since both modified edges are misses. The occupied shares of 1 and 2 become
$$
(1+p_0^k/2)/N,\qquad (1-p_0^k/2)/N .
$$
Independent uniform rank marks extend this construction to raw windows. This countermodel preserves the specified windows. Its conditional next-letter law with full memory available differs from fresh independent sampling.

For any finite irreducible edge source with full visible word support, failure of uniform **name** occupation requires at least $N+1$ hidden source states. A split of the slot graph is necessary. In a proper component each source vertex carries an $h$-subset of slots, $0<h<N+1$, transported by the letter permutations. Choose one finite word whose successive products visit the entire symmetric group. Such a walk exists because the star transpositions generate it. Full support admits this word, so the carried subsets along its path visit all $\binom{N+1}h\ge N+1$ possibilities. Distinct subsets require distinct source vertices. The construction at $k=1$ attains the bound of 295. This counts the source states and imposes no larger minimum on sign-only failure.

## 4. The entire crossing sphere hides inside four-letter agreement

Keep even the **whole unmarked process** independent with the all-ready probabilities. At a release of active name $i$ at time $t$, let its fair sign use the current name, the sparse sequence of names at $t+k,t+2k,\ldots$ and independent private randomness. Use uniform independent completions within signs. Any $k$ consecutive raw letters are exactly independent with their original law, because the $k$ residue classes use disjoint independent inputs.

Put $a=1-p$, let $T$ be the first positive return time of $i$ and $J$ its first return counted only on sparse inspections. At starts the law of the future is unchanged since starting depends only on earlier names. The held mean is $m_i=pE[XT]$ by time weighting. For $B_j=\Pr(J>j)=a^j$ put
$$
R_j=pE[T\mid J>j]-1=p\sum_{h=1}^j a^{(k-1)h}.
$$
Each successively suppressed trial at $hk$ is reached with probability $a^{(k-1)h}$ after previous suppressions, and suppression adds one attempt in conditional expectation. This proves the sum.

**Sharp range in this inspection class.** Conditional expected wait given the sparse sequence increases with $J$. Indeed condition on the unsampled trials and take the smaller of their first hit and $kJ$. A fair sign maximizing the signed wait is positive above a median and negative below, splitting ties. Subtract the median conditional expectation before applying $|X|\le1$ to prove optimality. Since $B_{142}>1/2>B_{143}$, mix the two signs $2\mathbf1_{J>j}-1$ for $j=142,143$ in fractions $\lambda,1-\lambda$ with $\lambda=(1/2-B_{143})/(B_{142}-B_{143})$. The exact set of active means is the cube $[-M_k,M_k]^8$, where
$$
M_k=2(\lambda B_{142}R_{142}+(1-\lambda)B_{143}R_{143}).
$$
Reverse the sign or mix with an independent fair sign separately on each name to fill the cube. The extremizers require only $143k$ buffered future names. A causal open implementation generates independent names first, delays their release through this queue, and then attaches marks. All rational choices use finite random ranks. Retain the input and outgoing tapes for inversion. The queue and mark law are supplied. In particular release conditioned on the full earlier marked stream need not have fresh odds. The obstruction in section 1 remains even if one prohibits this correlation entirely.

On the crossing section of [report 18](../clocks/README.md#19-all-crossings-with-uniform-attained-names), let $u,q$ be the active mean and second moment. The function $q(u)$ is strictly concave since $t(d)$ is positive, increasing and strictly convex in the displayed square-root formula there. Its tangent at zero has slope $-12/91$. Its chord to $(\beta,\beta^2)$ has slope $\beta<-0.130$. At fixed $u$ the maximum absolute coordinate is
$$
-u+\sqrt{7(q-u^2)}
$$
by equalizing the other seven. With $q=-cu$ on $[-c,0]$ this expression peaks at $c(1+\sqrt8)/2$ by completing the square and Cauchy–Schwarz. The two lines therefore bound the true maximum strictly between $0.248$ and $0.253$. But $M_4>0.288$, $M_5<0.232$ and $M_k$ decreases. Hence four is the **largest window for hiding the entire sphere in this class**.

Every finite $k$ still hides infinitely many rational crossings. Choose rational $z$ approaching $8/9$ from below and put $d=z/(1+3z^2/64)$, $t=zd$. Then $u=(d-6/7)147/4$, $q=1-441t^2/256$. Near the endpoint $q>u^2$. Write $4(q-u^2)$ as four rational squares by clearing a square denominator and applying Lagrange's four-square theorem. The four pairs $u\pm r_j$ from their roots meet the moments and tend to zero. [One exact witness](trajectories.json) works even at $k=100$.

Finally apply the same construction to a different hidden rank bit with the sign independently fair. The entire signed arrival and held path law survives. Individual raw masses change. The required observable depends on whether one asks for the signed operator on its minimal space, the full conditional expectation, or the complete word process.

## 5. Sharp rate without a memory bound

Fix the positive independent name model and independent uniform conditional ranks. Among deterministic inputs with exactly its limiting raw $k$-word frequencies, the worst subsequential total variation error in occupied raw words is of order $k^{-1/2}$. Constants may depend on the packet and source. The lower bound is attainable in order even on typical paths of a mixing finite source depending on $k$.

**Upper bound.** For any raw read in $[0,1]$, subtract its counted mean on held words and put zero on fresh. Under independent inputs the slot carrying the current word is a finite irreducible aperiodic Markov chain. Its stationary law on held words conditional on being occupied is counted. From every initial state the centred $k$-step sum has second moment $O(k)$, since the conditional mean at lag $j$ decays geometrically, bounding each cross term. Thus the expected maximum absolute sum over all initial states on the same word is $O(\sqrt k)$ by summing the second moments. This maximum is a function of the input window alone. Average it over all sliding windows on the deterministic path. Every interior tick occurs $k$ times and at least half the ticks in the limit are occupied. Dividing proves the claim, including the supremum over the finite family of indicator reads.

**Matching construction.** Carry a private synchronized slot as in section 3. Alternate active blocks of $4k$ letters with independent gaps of $k$ or $k+1$ independent letters, lengths equally likely. Begin the calculation with a uniform slot and independent letters. In each consecutive group of four of the active block reveal everything except which of `1221` and `2112` occurred when one of these two occurs. Use names 1 and 2. Both words act identically on the slot and have equal probability. The unrevealed choices are independent fair signs.

For an initial slot $s$ sum the contrast $[\text{held }1]-[\text{held }2]$ over the block. Write $Y_s$ for this sum minus its conditional expectation given the revealed data and $s$. It is a sum of the fair signs with coefficients $3,-3/2,-3/2,0$ according as the slot entering a concealed group is fresh, 1, 2 or other. This follows by tracing the four letters. At every time the sum over initial slots of the contrast vanishes.

Given $s$, multiply the independent block probability by
$$
1+\tfrac14\left(\operatorname{sgn}Y_s-
 \frac1{N+1}\sum_b\operatorname{sgn}Y_b\right),\qquad \operatorname{sgn}0=0.
$$
This is positive. Conditional symmetry preserves every revealed probability, hence the endpoint transition. Averaging over uniform $s$ preserves every block probability. The end slot remains uniform. After an independent gap the next slot is uniform even given that gap since its action is a permutation. Thus each boundary with a gap has the independent visible law, and no $k$-window meets two active blocks. The finite source can store the chosen block and position. It is irreducible on reachable states by free choice of letters, and aperiodic since a held slot can loop with both lengths. Independent marks preserve the full window claims.

The expected block contrast is now $E|Y_s|/4$ under the original uniform calculation. For conditional variance $V$ the fourth moment is at most $3V^2$ by expansion, giving mean absolute value at least $\sqrt{V/3}$ by Hölder. Here $V\le9k$ and $EV=27k p_1^2p_2^2/(N+1)$ by uniformity at group entrances. Hence $E\sqrt V\ge EV/(3\sqrt k)$. Gaps have zero expected contrast. Dividing by mean cycle length $5k+1/2$ and normalizing by the occupied fraction gives the asserted lower order. Start on a fresh visit of the synchronized trajectory. This construction quantifies what a bounded window can miss. It does not assume fresh conditional odds after the hidden block is selected.

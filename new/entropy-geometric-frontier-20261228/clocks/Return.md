# A reversible parser for correlated arrivals

[Study](README.md) · [Exact controls](returns.py) · [Results](returns.log) · [Independent case](../reciprocal/README.md#43-a-single-stream-clock-that-gives-the-raw-ratio)

## The input stream acts by transpositions

Use a two-sided stationary ergodic sequence of names $A_t$ on $N$ attained names, each of positive probability $p_i$. Marks can accompany each name. At a fresh start hold the current record. Count subsequent guest letters through the first occurrence of the held name. The next letter begins another block. No letter is skipped or used twice. These are supplied clock and persistence conventions.

Write $Q_t$ just before reading letter $t$. Its slots are fresh $\bot$ and the $N$ held names. Then
$$
Q_{t+1}=\tau_{A_t}Q_t,\qquad \tau_a=(\bot\ a).
$$
Indeed a fresh slot takes the name, a hit clears it and a miss leaves it fixed. This is a reversible update with the letter retained. For the report of the fresh or held slot, these $N+1$ states are minimal by direct distinguishability. Even if the report says only fresh, each pair of distinct held names can be separated by one common next letter when the full continuation alphabet is available.

**Pathwise identity.** Run all $N+1$ initial slots on the same letters. At every time exactly one is fresh and one holds each name. Thus a single independent uniform slot makes the state uniform even conditional on the entire letter stream at each fixed time. The product law is stationary. Conditional on observing a guest attempt, the held name is uniform, independent of the guest and its whole future. This fixed-time ensemble statement can fail within an individual trajectory.

For a second proof, at every time $t$ look backwards to the most recent occurrence of $i$ strictly before $t$. It exists almost surely by recurrence. The waiting interval from that occurrence, open on the left and closed on the right, is the unique interval initiated by $i$ covering $t$ among **all** possible starts. Taking expectations and shifting each possible lag to the origin gives
$$
1=\sum_{h\ge1}\Pr(A_0=i,\ T_i\ge h)=p_i E[T_i\mid A_0=i],
\qquad T_i=\min\{h>0:A_h=i\}.
$$
This is the return-time identity of Kac. Here the conditioning is at an occurrence, also called the Palm law at $i$. It does not automatically describe an occurrence selected as a disjoint block start. The transposition identity explains when that distinction matters.

## Exact criterion for one history

Write $\sigma$ for the shift on the full path space with stationary probability $\mu$. For an invariant set of the product dynamics write $C(\omega)$ for its subset of slots over path $\omega$. Invariance means
$$
C(\sigma\omega)=\tau_{A_0(\omega)} C(\omega)
$$
almost surely. Since cardinality is invariant under this transport, ergodicity of the stream makes it a constant $k$. Every positive invariant set has probability at least $1/(N+1)$. By successively splitting nonergodic sets there are therefore at most $N+1$ ergodic components. On each component the base law is $\mu$ and the conditional slot is uniform on $C(\omega)$.

For such a component set
$$
b_j=\Pr_\mu(j\in C(\omega)),\qquad
z_i=\Pr_\mu(\bot\in C(\omega),A_0=i).
$$
The frequency of fresh starts of name $i$ is $z_i/k$. The frequency of closing hits at $i$ is the same by stationarity of the indicator for slot $i$. The fresh slot has positive frequency since a held name returns almost surely. It has frequency below one because a fresh letter always begins a wait. Consequently the three distributions and mean durations along the component are
$$
\begin{aligned}
\text{block start and closing name} &\quad z_i/b_\bot,\\
\text{held at guest attempts} &\quad b_i/(k-b_\bot),\\
\text{guest letter at attempts} &\quad (k p_i-z_i)/(k-b_\bot),\\
\text{mean wait given a start at }i &\quad b_i/z_i\qquad(z_i>0).
\end{aligned}
$$
The first three follow by the ergodic theorem for the indicated counts. The last follows by dividing attempts by starts through completed blocks. Equivalently apply the covering argument inside the component to the intervals between the starts and closures of held slot $i$. With zero entry rate there is no occupation at $i$, since every held state eventually exits.

**Necessary and sufficient condition.** Every trajectory outside a null set gives the uniform held-name distribution exactly when the $b_i$ are equal across names in each component. This condition also applies to a prescribed fresh slot with stationary input, since each component intersects the fresh slot with positive probability. It suffices that the extension be ergodic, in which case $k=N+1$, $b_i=b_\bot=1$ and $z_i=p_i$. Ergodicity of the extension can be stronger than necessary.

## Finite test, stability and the role of memory

Let a finite irreducible hidden Markov chain have edges $x\xrightarrow{a}y$ with their supplied positive transition probabilities and stationary law $\pi$. Form the graph of $(x,q)\to(y,\tau_a q)$. Its stationary law $\pi_x/(N+1)$ is strictly positive by permutation of the slots and the stationary incoming flow at $y$. Every vertex therefore belongs to a closed communicating class. In each class the sets $C_x$ of slots have equal cardinality and every edge carries $C_x$ bijectively to $C_y$. Indeed paths give inclusions, and paths back give the reverse cardinality inequality. Compute the preceding formulas using $\pi$ and the outgoing probabilities, replacing $C(\omega)$ by $C_x$.

At any one base vertex form the permutations of all directed loops there. They form a finite group since concatenation is allowed and powers supply inverses. The communicating classes meet that vertex in precisely the orbits of this group. In particular transitivity is equivalent to a single class. This is an exact finite test for persistence of parser memory. It is available directly by graph search.

An equivalent computation runs only at starts. Include the current emitted name in the Markov state, writing $H$ for this enlarged transition and $L$ for the first positive return kernel to the current name fibre. The next start kernel is $LH$. Indeed the closing letter belongs to that fibre and the next letter is read one step later. The stationary input law on the enlarged states is invariant for $L$ by matching each occurrence with its next occurrence of the same name. Each occurrence has one predecessor by bi-infinite recurrence. Summing the incoming mass by lag gives the claimed invariance. Hence the input law is stationary for $LH$, although different classes of $LH$ can select different conditional entrance laws.

**Ordinary Markov names always work.** If the observed names themselves form a finite irreducible Markov chain with transition $P$, the next start after closing at $i$ has law $P_{i\cdot}$ by the strong Markov property. Every slot eventually reaches fresh. The fresh vertices communicate because their successive names follow $P$. Thus there is one class even with periodic arrivals. The mean duration at each start is $1/p_i$. Guest names still have distribution $p$, and the held name and the current guest name have product frequencies $p_j/N$ at attempts. Serial dependence can be arbitrarily strong.

**Quantitative control.** Assume $N\ge2$ and $P_{ij}\ge\eta>0$. In the graph with current name $i$ emitting $i$ and going to $j$, the third power of the lifted transition has every entry at least $\eta^3$. After processing the given first name, two additional freely chosen names take any slot to any other. Two equal letters hold. From fresh to $j$ use $j$ then another name, and reverse this word to clear $j$. Between distinct held names use the two names in order. The third transition also chooses the desired next input state. Two steps cannot give all positive entries since a fresh slot after the forced first letter cannot be fresh after the next. Hence the horizon three is sharp. Removing the common uniform part of each three-step row gives total variation contraction at most $1-N(N+1)\eta^3$ per three input letters. Without positivity, pointwise mixing can fail even with one class. The strictly alternating two-name source gives a six-cycle in the lifted graph.

## Minimal failures with the correct input marginals

For binary names take the periodic stream $001$ with uniformly random phase. Successive start phases follow $0\to2\to0$ or $1\to1$. The waits at phases $0,1,2$ are $1,2,3$. The two attempt occupations in name order are $(1/4,3/4)$ and $(1,0)$. On the first trajectory every name is attained. The input is stationary and ergodic, and even the input's adjacent pair frequencies agree exactly with the ordinary Markov chain
$$
P=\begin{pmatrix}1/2&1/2\\1&0\end{pmatrix}.
$$
That Markov source has uniform held occupation. Period three is minimal since the only shorter primitive binary cycle with both names alternates. For comparison $0000101$ has two classes of widths one and two and both give uniform occupation, with different starts and waits. [Enumeration](returns.log) checks all 230 primitive binary words with both names through length seven, finding the latter to be a shortest primitive cycle with this property.

**Mixing and full support still do not suffice.** Take three hidden states $u=\bot,0,1$. Emit name 0 with respective probabilities $1/2,1/2,3/4$, otherwise 1, then set $u'=\tau_a u$. This is an irreducible aperiodic source with stationary weights $(1/4,1/4,1/2)$ and every finite visible word has positive probability. The arrival law is $(5/8,3/8)$. Either letter can occur at every state. Simultaneous transpositions on the ordered pair $(u,q)$ generate the full permutation group on three symbols acting diagonally. Equality and inequality of the two coordinates are the two classes.

* In the equal class, starts are $(1/2,1/2)$, waits are $(2,4)$ and held shares are $(1/3,2/3)$.
* In the unequal class, starts are $(2/3,1/3)$, waits are $(3/2,2)$ and held shares are $(3/5,2/5)$.

Three hidden states are minimal for this failure with a finite irreducible edge source of full binary word support. Any split of three slots gives a class of width one. Its unique slot at each hidden state must follow the transpositions. The word $0101$ visits all three slots including its starting vertex from any initial slot. Its positive-probability path therefore requires at least three distinct hidden vertices.

## A sharp obstruction on all 294 names

Uniform held names need not preserve the conditional signs. Take the irreducible Markov chain which stays with probability $1/2$ and otherwise moves uniformly to one of the other 293 names. Its stationary name law is uniform. Label each transition leaving an active name by sign $+1$ for a repeat and $-1$ for a departure. With independent probability $\epsilon$ flip that sign, then uniformly choose one of its 256 raw completions. This joint edge emission draws the present mark and next name together. It needs no access to future random inputs. The arrival distribution is exactly the counted raw law for every $\epsilon$.

Before noise, the positive sign gives a one-attempt wait. After a departure one attempt has elapsed and every subsequent attempt has hit probability $1/586$ until closure. Thus the negative mean is 587. Starts have the outgoing edge law because the start is determined before that edge is drawn. Per-name expected duration is 294, but the sign is length-biased. The active held mean and defect are
$$
m=-\frac{293}{294}(1-2\epsilon),\qquad
\delta=1-m^2.
$$
The effect is sharp at zero noise. For any fair starting sign and positive integer wait of mean 294, each conditional mean is at least one and the pair sums to 588. Thus $|m|\le293/294$. More generally for a prescribed waiting distribution the largest signed numerator $E[XT]$ over fair sign couplings is $\min_c E|T-c|$. Indeed $E[X(T-c)]\le E|T-c|$ and a median cut with ties split to balance the sign attains the bound.

For these held records $d=|252+8m|/294$, $U=8\delta/294$ and $r^2=d^2+U$. At zero noise $d=17936/21609$ and $U=587/3176523$. The counted shell fails. At $\epsilon=1/2$ the standard packet returns. Even the law of the entire unmarked name sequence is identical across these experiments. The signed compression defect on an active block has changed despite exact name cancellation. When $m\ne0$ the conditional reflection sends a sign $X$ to $2m-X$, which cannot be a binary output on the full active support.

[Reproduce](returns.py) with `python3 -I returns.py | diff -u returns.log -` here. The program uses only integer and rational arithmetic, reconstructs the 4,096 early words, checks the hidden and visible lifted chains, and compares cycle decompositions to direct block parsing. The stationary and ergodic arguments above are written proofs.

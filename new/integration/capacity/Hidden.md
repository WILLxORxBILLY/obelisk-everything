# Hidden predecessors falsify the edge-weight formula

**Result.** In the closed, stop-at-any-prefix model, with the destination readable and the predecessor hidden, the proposed weight $2^{K_{ij}}$ per incoming edge can strictly overestimate the vanishing-error capacity. Even a single common classical-output request with full support suffices. The error in the predicted exponent can be arbitrarily large. This concerns the proposed extension of [the edge result](Sectors.md). The [weighted sector theorem](Weighted.md) with signals depending only on the destination and commanded symbol survives.

## Two vertices, one common output

Start at vertex 0. All words are legal. A command $(j,z_0,z_1)$ consists of three bits. It sends either current vertex $i$ to $j$. At any nonempty stop return $j$ and a pair $Y=(Y_0,Y_1)$. Given the last transition, $Y_i$ equals $z_i$ passed through a binary symmetric channel of crossover $p$, and $Y_{1-i}$ is an independent fair bit. There is one fixed decoder. It receives neither the command nor $i$. Equivalently demand the diagonal density matrix of this law. No answer is released before stopping. Every command, including the unused coordinate, is under external control.

Write $C=1-h_2(p)$ for $0\le p\le1/2$. Each edge separately has capacity $C$. The proposed matrix has four entries $2^C$ and predicts $1+C$. The actual rate is
$$
 \boxed{R=1+\tfrac12 C.}
$$
In particular it is **1.5 versus 2** at zero crossover and strictly smaller for **every** $0<p<1/2$. Zero crossover still asks for a random two-bit output. All rates on this page allow vanishing worst-case simulation error.

**Lower bound against arbitrary quantum memory.** Draw destinations and both tuple bits independently and uniformly at every step. Expand the mutual information of the word with the final memory in reverse chronological order, destination before tuple. Given later commands undo their unitaries. The vertex read contributes $1-o(1)$ by Fano. At every step after the first, the previous vertex is uniform and independent of the current command and suffix. For fixed tuple $z$, the law $m_z$ of $Y$ averaged over this vertex gives masses
$$
 ((1-p)/2,\ 1/4,\ 1/4,\ p/2)
$$
at Hamming distances $0,1,1,2$ from $z$. Its entropy is $3/2+h_2(p)/2$ by grouping the two middle outcomes. The unconditioned $Y$ is uniform, so the tuple term contributes at least $C/2-o(1)$ by data processing and finite-output continuity. The first tuple may be omitted. Sum and use $I(\mathrm{word}:M)\le\log_2 D$.

**Upper certificate.** In [the classical coding theorem](Transport.md) take the shared output reference $Q_j(y)=1/4$, zero potentials and, for each fixed command, assign rank fractions
$$
 r_{i|z,y}=\frac{P_{i,z}(y)}{P_{0,z}(y)+P_{1,z}(y)}
$$
where $P_{i,z}$ is the demanded law. Use arbitrary fractions if the denominator vanishes. Each used rank expansion is $P_{i,z}(y)/(Q_j(y)r_{i|z,y})=8m_z(y)$. Its expected binary logarithm is the same for either origin by coordinate symmetry, hence equals its expectation under $m_z$, namely $1+D(m_z\|Q_j)=1+C/2$. Unused fractions can be made positive by mixing with a small uniform fraction and then taking the limit. This proves achievability. The next construction proves the basic disproof separately, with no appeal to a general coding theorem.

## Explicit binary reversible code for p = 0

Write $\oplus$ for XOR. A nonnegative integer $k$ retains the past. The low two bits of its **new** value will encode $Y$ as $c(y)=2y_0+(y_0\oplus y_1)$. The other registers are current vertex, clock and an immutable mixed seed. Initially $k=0$. At step $t$ let $s_t$ be the scheduled seed bit below. Form $b=(k\bmod2)\oplus s_t$ and $l=\lfloor k/2\rfloor$.

| Branch | Output $y$ | New integer $k'$ |
|---|---|---|
| $b=1$ | $z$ | $4(2l+i)+c(y)$ |
| $b=0$ | $z$ with coordinate $1-i$ flipped | $4l+c(y)$ |

In both cases replace the current vertex by $j$. For a fixed letter, seed and time this is injective. The low two bits give $y$. Equality $y=z$ identifies the first branch, where the next bit gives $i$. In the second branch the flipped position identifies $i$. Both recover $l$ and then $k=2l+(b\oplus s_t)$. The stopping decoder simply returns the current vertex and the decoded low two bits. It never uses this inverse, which requires the command.

**Balanced schedule.** Let $d=\lceil\log_2(T+1)\rceil$ and let the seed be uniform in $\mathbb F_2^d$. For $1\le t\le T$ take $u_t$ to be its dot product with the binary vector of $t$. Set $u_0=0$ and $s_t=u_t\oplus u_{t-1}$. For each fixed word, in the untruncated code
$$
 b_t=u_t\oplus\bigoplus_{r<t}(1\oplus z_{r,0}\oplus z_{r,1}).
$$
Indeed the low bit of the new integer is $z_{t,0}\oplus z_{t,1}\oplus 1\oplus b_t$. The offsets are deterministic for that word. Distinct nonzero binary vectors are pairwise independent as linear functionals of a uniform seed. Thus the $b_t$ are unbiased and pairwise independent, sufficient both for exact ideal marginals and a variance bound. No new random bit is drawn during execution.

**Finite completion.** For either branch
$k'+3\le 2^{1+b}(k+3)$.
Consequently $k_t+3\le3\cdot2^{t+\sum_{r\le t} b_r}$. Reserve $N=3\cdot2^{T+\lceil T/2+T^{2/3}\rceil}$ integer slots. Prescribe the displayed map on sources with $k<N$ and $k'<N$ at each level below $T$. The time layers have disjoint images. Complete this partial injection to a permutation for each letter, independently per seed. All memory is charged, at most $2(T+1)2^d N$ states. The finite and infinite executions agree until overflow. Extend any shorter word to length $T$. By Chebyshev the probability of any overflow is at most $T/(4T^{4/3})$, uniformly in that word. Hence every prefix is simulated to vanishing total variation error, and the exponent is at most $3/2$. No assumption about the frequency of legal words entered the upper bound.

## Unbounded additive gap

Use $m\ge2$ vertices, complete destination control and a tuple of $m$ symbols from an alphabet of size $q$. Return the vertex and one common $m$-coordinate output. At origin $i$ copy $z_i$ in coordinate $i$ and sample all other coordinates independently uniformly. For the uniform mixture over origins write $m_z$ and let $Q$ be uniform on outputs. If $L$ is the number of matches to $z$, then $m_z/Q=qL/m$. Uniform independent commands give the same reverse lower bound, and the posterior fractions $r_i=P_{i,z}/(m\,m_z)$ give the matching upper by symmetry. Thus
$$
 R=\log_2 m+D(m_z\|Q)
   =\log_2 m+\mathbb E_{L\sim\mathrm{Bin}(m,1/q)}
       [(qL/m)\log_2(qL/m)].
$$
Interpret the zero term by continuity. Jensen under $m_z$ bounds the divergence by $\log_2(1+(q-1)/m)$ using the second moment under $Q$. The edge formula predicts $\log_2 m+\log_2 q$. Set $q=m$ to lose at least $\log_2 m-1$ bits per update. Even with a fixed uniform redraw probability $\alpha\in(0,1)$ on the copied coordinate, the same proof works with likelihood ratio $\alpha+(1-\alpha)qL/m$. Its second moment stays below two at $q=m$, while each edge capacity is at least $(1-\alpha)\log_2 q-h_2(\alpha)$ by conditioning on the redraw bit.

## Where the old argument fails

The predecessor remains perfectly distinguishable **given the command** in the ideal injection. Across different commands, the same memory slot can represent different predecessors. A common readout of $Y$ can use that slot in both cases. Demanding an additional predecessor read removes this reuse. In the example, measuring only the destination and the output loses $C/2$ bits of tuple information relative to also knowing the predecessor. [Transport](Transport.md) identifies the exact conditional information penalty for any finite classical output. [Quantum menus](HiddenQuantum.md) gives a replacement variational law when a single classical output is insufficient.

## A full-rank noncommuting quantum counterexample

Apply a fixed terminal preparation to each of the two output bits of the zero-crossover code. For bit $x$ prepare
$$
 \gamma_x=\tfrac12[I+X/5+(-1)^x4Z/5],
 \qquad \bar\gamma=(\gamma_0+\gamma_1)/2
$$
with Pauli matrices $X,Z$. The demanded quantum signal conditional on the transition is $\gamma_{z_0}\otimes\bar\gamma$ from origin zero or $\bar\gamma\otimes\gamma_{z_1}$ from origin one. Each factor has full rank since its Bloch length is at most $\sqrt{17}/5<1$. The two states even within one incoming family fail to commute. The terminal channel depends solely on the recovered pair. By trace distance contraction this closed construction costs at most $3/2$ bits per update.

On each separate edge measuring $Z$ on its informative factor gives a binary symmetric channel with crossover $1/10$. Hence the separate Holevo capacity is at least $1-h_2(1/10)>1/2$. The strict inequality follows from $10^{10}<2^5 9^9$. The proposed readable-edge answer exceeds $3/2$ on this same experiment. This is a strict separation for noncommuting states without any assumption of a sharp signal, a supplied origin label or an origin-dependent decoder. The exact quantum optimum for this last example is not evaluated here.

# Reversible memory for a late edge query

For the graph of disjoint pairs from six points, the smallest reversible memory has **13 states at two steps**, even with quantum updates. A static code for the same two symbols with suffix information needs only 12. The gap persists at every horizon $T\ge2$. In general, the two models agree in exponential rate.

## Task

Let $G=(V,E)$ be a nonempty finite simple graph and $T\ge1$. A machine starts in one fixed state. Each command $v\in V$ applies a fixed permutation of the state set or a fixed unitary on a finite-dimensional complex Hilbert space. The quantum start is a unit vector. No intermediate measurement, reset, discarded register or external clock is available. The machine may depend on $T$.

After **any** word of length $1$ through $T$, a query presents an edge $\{u,v\}$. If the last command was an endpoint, the machine must name that endpoint. Otherwise either answer is allowed. Each edge has one fixed decoder, a function or a two-outcome POVM. Only one query is made. Write $D_T^{\rm C},D_T^{\rm Q}$ for minimum state count and Hilbert dimension at zero error. All logs are base two.

## Exact flags

Use size $|X|$ for cardinality or dimension and write $X\perp Y$ for disjointness or orthogonality. In either model the exact optimum is the minimum $|X_T|$ over nested sets or subspaces

$$
X_0\subseteq X_1\subseteq\cdots\subseteq X_T,\qquad |X_0|=1
$$

and one family $F_v\subseteq X_T$ satisfying

$$
|F_v|=|X_{T-1}|,\qquad F_u\perp F_v\quad(uv\in E),
$$
$$
|F_v\cap X_t|\ge |X_{t-1}|\quad(1\le t\le T).
$$

**Necessity.** Take $X_t$ to be all states reachable in at most $t$ steps, including the start, or their linear span. For update $U_v$ set $F_v=U_vX_{T-1}$. Then $U_vX_{t-1}\subseteq F_v\cap X_t$. Perfect decoding separates the two endpoint families. Indeed, if $0\le M\le I$ is the effect for $u$, every reachable vector ending in $u$ lies in its eigenvalue-one space and every one ending in $v$ in its kernel. This holds across lengths because the decoder is fixed.

**Sufficiency.** For each $v$ map $X_{t-1}$ into $F_v\cap X_t$ injectively or isometrically, in increasing order of $t$, retaining every earlier assignment. The intersections are nested and the displayed sizes suffice to extend an adapted orthonormal basis at each step. Complete the resulting map on $X_{T-1}$ to a permutation or unitary on $X_T$. The state after $t$ commands belongs to $X_t$ and to the last command's $F_v$. Membership in $F_u$, or projection onto it, decodes edge $uv$.

## Static cost

A static encoder sees the entire length-$t$ word and sends one classical message or one quantum state. Its decoder is given a position, the suffix strictly after it and an edge querying the symbol at that position, with the same endpoint promise. Two words admit a common query demanding opposite answers exactly when their **rightmost differing** symbols form an edge. Indeed, only at this position can the symbols differ while the supplied suffix agrees. Such words must receive distinct messages or orthogonal vectors. These constraints suffice because, for any fixed query and suffix, all vectors requiring one answer are orthogonal to all requiring the other, so a projector suffices.

Reading words backwards gives the lexicographic power $G^{[t]}=G[G^{[t-1]}]$, starting with a singleton. In $G[H]$ two distinct vertices are adjacent if their first coordinates are adjacent or if those coordinates coincide and the second coordinates are adjacent. Thus static cost $a_t$ is $\chi(G^{[t]})$ classically and $\xi(G^{[t]})$ quantumly, with **edges** requiring orthogonality. See [Meng and Ramamoorthy, Lemma 2](https://arxiv.org/pdf/2402.01549#page=16) for the general static confusion-graph argument under their complement convention. Their block source model differs from this suffix query.

For $r\ge1$ let $b(r)$ be the smallest ambient size supporting a family of size-$r$ sets or subspaces indexed by $V$, disjoint or orthogonal along edges. These are the $r$-fold chromatic number and $r$-fold orthogonal rank, respectively. In either model

$$
a_0=1,\qquad a_t=b(a_{t-1}).
$$

Each first-coordinate fibre needs at least $a_{t-1}$ colors or span dimensions. Adjacent fibres have disjoint palettes or orthogonal spans. Restrict each palette or span to size $a_{t-1}$ to obtain the lower bound. Embedding an optimal smaller code in each assigned palette or subspace gives equality. This is the fibre argument underlying [Cubitt et al., Theorem 27](https://arxiv.org/pdf/1310.7120#page=13) on multiplicativity of projective rank.

## Rates

For either model,

$$
a_T\le D_T\le\sum_{t=0}^T a_t.
$$

A final state is a static code because the decoder can undo the known suffix and query the remaining prefix. For the upper bound, take disjoint or orthogonal layers $L_t$ of sizes $a_t$. In each $L_t$ for $t\ge1$ choose an optimal family of size $a_{t-1}$ indexed by commands. For each $v$ map $L_{t-1}$ bijectively or isometrically onto its assigned part of $L_t$. The domains for different steps are disjoint or orthogonal, as are the images. These prescriptions therefore extend to **one** permutation or unitary per command on all layers. Decode using the union or direct sum of the assigned parts for each endpoint.

If $G$ has an edge, $b(r)\ge2r$, so the sum is less than $2a_T$. Also $b$ is subadditive by disjoint union or direct sum. Hence $b(r)/r\to\inf_r b(r)/r$ by Fekete's lemma. Since $a_t\to\infty$, averaging $\log(a_t/a_{t-1})$ proves

$$
\lim_{T\to\infty}\frac{\log D_T^{\rm C}}{T}=\log\chi_f(G),\qquad
\lim_{T\to\infty}\frac{\log D_T^{\rm Q}}{T}=\log\xi_f(G).
$$

Here $\chi_f$ and $\xi_f$ are the respective infima. The latter is [Mančinska and Roberson's projective rank, §6](https://www.sciencedirect.com/science/article/pii/S0095895615001550). No attainment is needed. For an edgeless graph both costs are one.

## Classical error

Even allowing a random initial state, fixed mixtures of permutations per command with fresh independent randomness, and random decoding, the classical rate is $\log\chi_f(G)$ for **every** worst-case error schedule $\varepsilon_T\to0$. With deterministic transitions and a single start, majority decoding already removes any worst-case error below $1/2$.

For the more general model, let $\Delta$ be maximum degree and $\delta=\Delta\varepsilon_T\le1/2$. The fractional coloring LP covers vertices by independent sets with nonnegative weights, minimizing total weight. Its value equals $\inf_r b(r)/r$ by dividing color multiplicities by $r$ and clearing denominators of a rational optimum in reverse. Normalize an optimal dual solution to a probability $\mu$ on $V$. Every independent set $S$ satisfies $\mu(S)\le1/\chi_f(G)$. This is the dual witness behind the [maximum graph entropy identity, Simonyi, Lemma 4](https://www.renyi.hu/~simonyi/perfhgp.pdf#page=10).

Feed independent commands with law $\mu$. At one step let $X$ be the previous state, $V'$ the fresh command and $Y$ the new state. Given $Y$, sample answers $A$ to every edge using independent decoder coins. This is a mathematical coupling of possible classical answers. Let $S(A)$ contain the vertices chosen on all their incident edges. It is independent. Under the joint law, $V'\in S(A)$ with probability at least $1-\delta$ by a union bound. Under the product of the marginals of $V'$ and $A$ the probability is at most $1/\chi_f(G)$. Applying data processing to this event in the relative entropy defining mutual information gives

$$
I(V';Y)\ge I(V';A)\ge (1-\delta)\log\chi_f(G)-h_2(\delta),
$$

where $h_2$ is binary entropy. Conditioned on a command, entropy cannot decrease under a mixture of permutations, so $H(Y\mid V')\ge H(X)$. Telescoping the increments $H(Y)-H(X)\ge I(V';Y)$ yields

$$
\log D\ge T\big[(1-\delta)\log\chi_f(G)-h_2(\delta)\big].
$$

The zero-error construction supplies the matching limiting upper bound. This extends the entropy-growth method of [Nayak's binary automata lower bound](https://arxiv.org/abs/quant-ph/9904093). The simultaneous classical coupling gives no corresponding quantum vanishing-error claim.

## Six points

Let $G=KG(6,2)$. Commands are the 15 unordered pairs from $[6]$ and edges join disjoint pairs. For all $T\ge1$,

$$
\boxed{D_T^{\rm Q}=D_T^{\rm C}=\frac{3^{T+1}-1}{2}},\qquad
\boxed{a_T^{\rm Q}=a_T^{\rm C}=4\cdot3^{T-1}}.
$$

The first three online sizes are $4,13,40$ versus $4,12,36$ static. Their ratio tends to $9/8$.

**Tight representations.** A perfect matching of the six points is a clique of size three, so $b(r)\ge3r$. Suppose rank-$r$ projections $P_{ij}$ realize the bound in dimension $3r$. Their sum on each perfect matching is $I$. Subtracting matching identities with the same remaining pair gives

$$
P_{ij}+P_{kl}=P_{ik}+P_{jl}=P_{il}+P_{jk}
$$

for distinct indices. Thus $A_i=(P_{ij}+P_{ik}-P_{jk})/2$ is independent of $j,k$ since changing one auxiliary index preserves it and any two auxiliary pairs connect by such changes. We have $P_{ij}=A_i+A_j$ and $\sum_i A_i=I$. For $\ell\notin\{i,j\}$, express $A_\ell$ using three indices outside $\{i,j\}$. Edge orthogonality gives $P_{ij}A_\ell=0$. Expressing $A_i$ on a triple avoiding $\ell$ now gives $A_i A_\ell=0$ for $i\ne\ell$. Multiplying the sum identity by $A_i$ proves $A_i^2=A_i$. These are mutually orthogonal Hermitian projections, all of rank $r/2$ by the pair sums. This elementary argument is related to [Ciardo et al., §4.3 and Proposition 6.3](https://arxiv.org/pdf/2609.20678) on Kneser rigidity.

**Static optimum.** Tightness is impossible for $r=1$. Four independent sets cover the commands, namely the stars of points $1,2,3$ and the triangle of pairs inside $B=\{4,5,6\}$. Hence $b(1)=4$ in both models. For even $r$ take $r/2$ copies of each of the six stars, giving each pair exactly $r$ colors in $3r$ states. The static recurrence proves the second formula.

**Online lower bound.** Write $m_t=\dim X_t$ for cumulative reachable spans. We have $m_1\ge4$ and $m_t\ge3m_{t-1}$ by the matching clique. If $m_1\ge5$, then $5\cdot3^{T-1}$ already exceeds the claimed bound. Suppose $m_1=4$ and equality holds at some step $t$, so that the projections onto $U_{ij}X_{t-1}$ in $X_t$ have the tight form above.

In an orthonormal basis adapted to the six blocks $\operatorname{ran} A_i$, a basis matrix for $X_1$ has four independent rows. These touch at most four blocks. Choose two untouched blocks $i,j$. A vector of $X_1$ supported on those blocks vanishes on the four independent rows and must be zero. Yet $U_{ij}$ applied to the start belongs to $X_1$ and is a unit vector supported on those very blocks. This contradiction forces $m_t\ge3m_{t-1}+1$ at every step. Starting at $m_0=1$ gives the claimed bound, also valid for permutations by their unitary embedding.

**Online construction.** Put $n_0=1$ and $n_t=3n_{t-1}+1$. Each state carries a fixed independent set as its label. For $n_{t-1}=2k+b$, $b\in\{0,1\}$, let $X_t$ consist of $k$ copies of every star, one triangle on $B$, and when $b=1$ one extra copy of each of stars $1,2,3$. There are $6k+1+3b=n_t$ states. The multiplicities are nondecreasing, so retain all earlier states. Choose $X_0$ as one state of $X_1$.

Every pair belongs to at least $2k+b$ labels in $X_t$. For each command $v$, inject $X_{t-1}$ into states of $X_t$ labeled by a set containing $v$, extending all previously assigned images. Complete each final injection to a permutation of $X_T$. The current state's label contains the last command and cannot contain both endpoints of any edge. This proves the online upper bound and completes the two formulas.

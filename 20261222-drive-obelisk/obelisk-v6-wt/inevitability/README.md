# What every successful code must agree on

**Obelisk · 11 December 2026 · A conditional theorem and its converse**

Assume $\mathrm P=\mathrm{NP}$. Someone hands you an experiment, a working code for three messages and two named inputs. In polynomial time you can determine whether those inputs must carry equal relative phases in **every perfect three-message code**. Whenever equality can fail, you can construct a code that exhibits the difference. You can also replace the entire interior by a smallest graph with exactly the same answers under every later connection.

For the family below, each algorithmic assertion implies $\mathrm P=\mathrm{NP}$ in return. The hardest part survives even if **the first working code comes free**. A single additional connection can ask the whole question.

There is also a limit on elimination that survives the complexity assumption. An exact record of how $n$ named inputs can respond to later connections can require $(3^n+3)/6$ bits in the worst case, for $n\ge1$. Efficient computation in the size of an explicit experiment and the amount of information that can pass through its boundary are separate quantities.

There is a simpler description of the invariant. Mark zero or two of the three inputs in every cell, consistently wherever an input is shared. Three messages fit exactly when two such markings together cover every input. Under the complexity hypothesis one can compute the span of **all** such pairs and read off every forced equality at once. The [binary proof](critical.md) derives this statement and its converse.

## One linear equation, two different demands

Take a finite list of triples of distinct input labels. Let $H$ be its zero-one incidence matrix, one row per triple and one column per input. Every input occurs. Assume the triples are connected through shared labels. Let $K$ count the most perfectly readable messages whose original port probabilities are identical. The precise experiment appears below.

$$
\boxed{\begin{aligned}
K\ge2 &\iff \exists\,w\ne0,\quad Hw=0,\\
K=3 &\iff \exists\,z,\quad Hz=0,\quad |z_x|=1\quad\text{for every }x.
\end{aligned}}
$$

There is no fourth message. For a pair, entries of a solution can vary in size and even vanish. For three, the receiver needs three disjoint nonempty supports in a three-dimensional space. That forces equal magnitudes. **This is where the extra requirement enters.**

For every three-message code take the amplitude ratio $z_x$ of message 1 to message 0. Even allowing arbitrary mixed inputs, success forces these amplitudes to exist. The same cube occurs everywhere.

$$
z_x^3=z_y^3 \qquad\text{for all inputs }x,y.
$$

The common cube depends on the arbitrary phases of the two vectors. The equality survives all such choices. The invariant one can compare is

$$
L_{xy}=\frac{z_x}{z_y}=\frac{\rho_1(x,y)}{\rho_0(x,y)}
\in\{1,\omega,\omega^2\},\qquad \omega=e^{2\pi i/3}.
$$

A common rephasing of input modes cancels. Whether $L_{xy}=1$ also survives relabelling the messages. The ratio around any closed walk multiplies to one. These are ratios of a global assignment. They differ from the independently adjustable loop phase in the [earlier control experiment](../invariant-reduction/triangle.md).

## What equality of complexity classes buys

For an ordinary connected simple graph $G$, give each edge $uv$ a fresh input $\xi_{uv}$ and use the triple $(u,v,\xi_{uv})$. The input description consists solely of adjacency and any named vertices. The following are equivalent.

1. $\mathrm P=\mathrm{NP}$.
2. A uniform deterministic polynomial-time procedure decides whether three messages fit.
3. Given a graph and one valid three-message code specified by its coloring, such a procedure decides whether $L_{rs}=1$ in **every** perfect three-message code, including unrestricted complex inputs and measurements.
4. Such a procedure decides whether two interiors with the same ordered boundary can replace one another in every graph continuation for this three-message question.
5. A polynomial-time compiler returns a canonical connected graph with the fewest edges preserving every such continuation, with a fixed tie-break.

Here the complexity bound uses the full explicit input. The algorithmic hypothesis is the [open P versus NP question](https://www.claymath.org/millennium/p-vs-np/). The structural statements and reductions below hold unconditionally. The [proof of the equivalences](boundary.md) constructs a graph for each Boolean formula, proves the one-connection test, and gives the minimization and memory arguments.

A particularly direct consequence is universal. Fix any deterministic polynomial-time verifier for candidate explanations of a record, with polynomially bounded candidates. Encode acceptance by a Boolean circuit, then by clauses with private gate variables. For each record the construction gives a working three-message experiment. Two designated phases agree in every successful realization exactly when **no candidate passes the verifier**. Any realization in which they differ supplies a passing candidate by reading its relative phases. The description of the experiment is polynomial in the record length for that fixed verifier.

## Two experiments that agree on the usual summaries

Use ten cells, each receiving three inputs. Every input belongs to two cells. Keep two pentagons joined by five spokes and change the inner step from one to two. A crossing in the drawing is never an extra connection.

| Exact quantity | Pentagonal prism | Petersen |
|---|---:|---:|
| Incidence matrix | $10\times15$ | $10\times15$ |
| Rank and nullity | 10 and 5 | 10 and 5 |
| One common kernel vector | $1$ on rings, $-2$ on spokes | same |
| Unit solutions after fixing the first phase to 1 | **10** | **0** |
| Perfect messages | **3** | **2** |

The two inputs of the binary code are identical across the two experiments in the same coordinate order. For a third, the candidate weights are identical as well. The phases cannot be made consistent on Petersen.

The [same-space version](coherence.md) eliminates even the visible cell label. Both channels preserve every original diagonal and multiply entries by real rational numbers. Each has 30 input and output modes. They have identical spectra both as linear maps on matrices and as matrices of coefficients. Their answers still differ. The [exact replay](paired.log) compares two independent searches, with all arithmetic rational or in the basis $1,\omega$.

The v6 [Petersen calculation](/Users/will/Developer/obelisk-v6/research/causal-boundary-rigidity/petersen.py) asks for alternating planes over a binary space. A three-edge-coloring supplies such an assignment by sending colors to the three standard coordinate planes. Its nonsolvability on Petersen therefore also rules out this coloring. The converse for arbitrary plane assignments is not used. The private-message question here has its own proof.

## The experiment and proof

There are $m>0$ triples. Label $x$ appears $d_x$ times. The sender chooses one density matrix $\rho_j$ per message on the input modes. Every $\rho_j$ has the same diagonal $p$. The original observer's measurement is the basis measurement on the input. It is an alternative test of the preparation. Performing that measurement first would erase coherence.

Send one copy through a fixed channel. Split the amplitude of $x$ equally across its occurrences and erase coherence between distinct triples, retaining coherence inside each. For the three labels in $e$ write $|e,x\rangle$ for the output ports and set

$$
A_e=\sum_{x\in e}\frac{|e,x\rangle\langle x|}{\sqrt{d_x}},
\qquad \mathcal N(\rho)=\sum_e A_e\rho A_e^\dagger .
$$

Every column contributes $1/d_x$ exactly $d_x$ times to the trace, so $\sum_e A_e^\dagger A_e=I$. The receiver has any one common measurement of the output. No external reference or side information is supplied. No phases, target diagonal, purity or predefined codebook are required. This channel, its splitting rule, the exact privacy requirement and the choice of later connections are modeling assumptions.

**Orthogonality.** Perfect identification requires mutually orthogonal supports. Indeed an effect giving certainty is the identity on its own state's support and zero on each other support. Conversely orthogonal projections suffice. The output blocks are mutually orthogonal, so the condition applies separately to every triple. Each block has probability $q_e=\sum_{x\in e}p_x/d_x$ independent of the message. At least one block has positive weight. Hence $K\le3$.

**Two messages.** Factor $\rho_j=B_jB_j^\dagger$ and denote row $x$ by $b_j(x)$. Orthogonality in every triple says

$$
0=B_0^\dagger A_e^\dagger A_e B_1
 =\sum_{x\in e} b_0(x)^\dagger b_1(x)/d_x.
$$

At an occupied input the two row norms are both $\sqrt{p_x}>0$, so this outer product is nonzero. Select one matrix entry nonzero there and take that same entry at each $x$, including the factor $1/d_x$. This gives a nonzero vector in $\ker H$. Its real or imaginary part gives a nonzero real solution $w$.

Conversely choose $p_x=d_x|w_x|/\sum_y d_y|w_y|$. The two vectors $\sqrt{p_x}$ and $\operatorname{sgn}(w_x)\sqrt{p_x}$ share that diagonal. Their inner product in each output block is the corresponding row sum of $w$ divided by the common denominator. Thus the binary criterion is exact. All four triples on four labels have $H=J-I$ up to order and yield $K=1$.

**Three messages.** In every occupied triple the three conditional states must be rank-one orthogonal projections summing to the identity. Their diagonals agree, hence are all $(1/3,1/3,1/3)$. All three inputs there have $p_x/d_x=q_e/3>0$. Occupancy propagates through every shared label. Connectivity and normalization give

$$
p_x=d_x/(3m),\qquad q_e=1/m.
$$

Each triple of rows of $B_j$ now spans a single line since its block has rank one. Shared nonzero rows make all these lines agree. Every global input is pure. Write its amplitudes as $\psi_j(x)$. The ratios $z_x=\psi_1(x)/\psi_0(x)$ have modulus one. The two local vectors are orthogonal exactly when $\sum_{x\in e} z_x=0$.

Three unit numbers $a,b,c$ summing to zero satisfy $|1+b/a|=1$. Hence $b/a$ has real part $-1/2$ and equals $\omega$ or $\omega^2$. The remaining ratio is the other root. In particular $a^3=b^3=c^3$, and shared inputs propagate this identity everywhere. Fixing one phase makes every entry a cube root, with all three occurring once per row. The [Lean proof](Phase.lean) establishes the common cube and equivalence with three colors for arbitrary connected triple families.

Conversely any such coloring supplies $z$, and the amplitudes $\sqrt{p_x}z_x^j$ for $j=0,1,2$ are mutually orthogonal in every output block by $1+\omega+\omega^2=0$. This gives a finite certificate and an exact measurement prescription. For an arbitrary successful code the third vector in each block is fixed up to phase by the other two. After factoring out the phases of $\psi_0$ it is proportional to $\bar z$. The proportionality factors agree on shared inputs. Thus changing the ordered pair of messages only preserves or inverts each $L_{xy}$. This proves all structural claims.

In the graph construction, $c(u)\ne c(v)$ is necessary and sufficient because the new input can take the missing color. A binary code always exists by putting $w=1$ on original vertices and $w=-2$ on edge inputs. Every graph here therefore has exactly two or three messages.

## How little structure is needed

Even if **each input occurs exactly twice**, put one input on every edge of a connected simple cubic graph and take its vertex stars as triples. The ordinary kernel is nonzero since there are $3m/2$ inputs and $m$ equations. Three messages are equivalent to a proper three-edge-coloring. By [Holyer's theorem](https://epubs.siam.org/doi/abs/10.1137/0210055) this decision is NP-complete. Disconnected cubic instances can also be connected by deleting one edge in each of two components and reconnecting the four ends across the gap in pairs, choosing nonbridge edges. Each shore has even size, so each color crosses the two-edge cut an even number of times. The new edges must agree in color. This restores the deleted edges, and the reverse follows by permuting colors in one component. Repeat until connected.

Thus even the real rational channels of [the version without a flag](coherence.md), described by this incidence construction, suffice for the equivalence of polynomial-time three-message feasibility and $\mathrm P=\mathrm{NP}$. The two-port and minimization theorems use the more flexible graph construction of the preceding section.

**A quantitative check.** For the graph construction with a readable block label, three equiprobable messages with exactly the same input diagonal and mean error at most $10^{-6}/m^2$ already imply an exact code. An explicit sequence of impossible graphs achieves error of order $1/m^2$. The [stability proof](robustness.md) includes the constants, arbitrary mixed inputs and arbitrary output measurements. This claim concerns that channel with exact old statistics.

## Scope and verification

The theorem isolates a computational consequence of the equality $\mathrm P=\mathrm{NP}$. The cubic identity comes from exact three-dimensional discrimination. Choosing this interaction law is an independent premise. Computability of a replacement also leaves open which of several possible codes someone actually prepared.

The [verification record](checks.md) identifies the precise Lean statements, the finite controls and replay commands. The analysis is a standalone derivation outside the repository's theorem registry. No physical law, complexity-class separation or priority claim is assumed.

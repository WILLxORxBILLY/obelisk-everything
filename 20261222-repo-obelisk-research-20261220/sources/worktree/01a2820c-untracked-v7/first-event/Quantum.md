# The price of keeping the two fields apart

[Experiment](index.html#offers) · [What happens to the first record](Record.md) · [Exact arithmetic](checks.txt)

## From projections to a question

Each strict site gives two distinct setpoints. For this experiment the two fields independently receive sites on a common meridian. Erase the order of the two projections inside each offer. A field contributes a single mark from its own offer. Assemble the two marks as the two coordinates of another site. Contact is precisely the native equality of its projections.

These are choices. In particular the boundary does not demand a response. A rule that survives restriction to *every* collection of marks containing its offer cannot use a third mark, by restricting to the offered pair itself (`endpoints` in [Occurrence.lean](Occurrence.lean)). This still presupposes a rule producing one mark. If the two offers were always the same, choosing opposite endpoints would already avoid contact.

Let $G$ be the graph of allowed offers with no loops. All ordered pairs of its edges are feasible. A **local** rule has an answer on every input depending only on that field's offer and its share of the initial resource. The resource is independent of the inputs. A classical resource can include arbitrary private and common randomness. A quantum resource is an arbitrary finite-dimensional bipartite state and local binary measurements. No communication or conditioning on acceptance occurs.

## When is contact possible to avoid?

**Classical.** Deterministic answer sets $L,R$ are vertex covers since an endpoint of each edge is used. If no contact ever occurs, $L\cap R$ is empty, so every edge crosses from $L$ to its complement. Conversely such a bipartition supplies selectors by side. See `local_iff` and `triangle`. Randomness does not improve perfect avoidance on a finite graph. A zero-error mixture has zero error almost surely on each of the finitely many inputs simultaneously.

**Quantum.** The same perfect-avoidance criterion holds. Here is a quantitative obstruction. Restrict to any simple cycle with $k$ edges in cyclic orientation, uniformly sampled independently. Write $D$ for its vertex by edge incidence matrix, with $+1$ at the first and $-1$ at the second endpoint. Use the vectors $a,b$ defined in the next section. The sum of contact probabilities over ordered inputs is $(4k+\langle Da,Db\rangle)/4$, by degree two. The modes $e^{2\pi ijt/k}$ of the cycle Laplacian have eigenvalues $2-2\cos(2\pi j/k)$. For odd $k$ the largest is $4\cos^2(\pi/(2k))$. Since $\sum_e\|a_e\|^2,\sum_e\|b_e\|^2\le k$, the mean is at least

$$\frac{1}{k}\sin^2\!\frac{\pi}{2k}.$$

Equality uses unit vectors turning by $\pi-\pi/k$ along the edges, opposite on the second side. The real and imaginary parts are top modes. Two Pauli directions on a maximally entangled qubit pair implement them by the construction below. The classical minimum is $1/k^2$. At least one input must fail. Alternate a bipartition down the path obtained by removing one edge. That last edge has both endpoints on one side. Let the selector for that side choose the first endpoint and the other selector take the second. Only the adjacent path edge choosing that second endpoint can now produce contact.

A graph with no odd cycle admits a bipartition by parity of path length from a root in each component. Two paths with different parities yield an odd closed walk, which contains an odd cycle by cutting at repeated vertices. Thus quantum resources also achieve perfect separation exactly on bipartite graphs.

**Where must contact be possible?** Let $S$ be the marks that never occur as a contact in any input. The induced graph $G[S]$ has perfect avoidance and must be bipartite. Conversely, use opposite sides on edges within a bipartite $S$. On each remaining edge choose a mark outside $S$ on both sides. No contact at $S$ is possible. Thus the smallest number of exposed marks, classical or quantum, is the fewest vertices whose removal eliminates all odd cycles. On $K_n$ this is $n-2$. The optimum for this count may differ from the optimum for mean probability.

**Two escapes.** General no-signalling correlations can perfectly avoid contact for every pair of strict offers. Match endpoints across the two offers without ever matching a mark to itself, then sample uniformly from that matching. Such a matching always exists and both marginals are fair. By contrast, if a fixed boundary point supplies the singleton $x$, then the answer to $\{x,y\}$ has to be $y$. Supplying $y$ reverses the answer to the very same offer. Even general no-signalling resources cannot do this (`anchor`, `no_nonsignal`). [The single-record proof](Causality.md) removes any need to assume an answer on every input.

With classical silence allowed, a fixed zero-contact strategy on $K_n$ can answer on both sides for at most

$$\left(m-\binom{\lfloor n/2\rfloor}{2}\right)
  \left(m-\binom{\lceil n/2\rceil}{2}\right),\qquad m=\binom n2$$

ordered inputs. Its two images are disjoint. Extend them to a partition of sizes $k,n-k$. Each side may answer exactly on edges meeting its part. The resulting product is maximized by balance, since $(m-\binom k2)(m-\binom{n-k}2)=k(n-k)((2n-1-k)(n+k-1))/4$ and the last two factors multiply to $(2n-1)(n-1)+k(n-k)$. Independent shared seeds cannot improve the uniform mean. At three marks the maximum is six of nine.

With **one-way deterministic classical messages**, full separation instead costs exactly $\chi(G)-1$ message names on any nonempty graph. First-field outputs sharing a name must form an independent set, since an edge between two of them leaves no possible second answer for that name. These sets cover a vertex cover. Assign each covered vertex one of its available names as color, and the remaining vertices one more color. Conversely, given a coloring, choose an endpoint outside the last color class and send its color. The receiver can always choose a different color. The complete graph costs $n-1$ messages (`one_way`). With every first input a singleton and all second offers possible the cost becomes $n$ by injectivity (`signal_injective`). This counts symbols in a fixed message alphabet. It assumes a response protocol.

## Uniform mean on the complete menu

Let $n\ge2$, $m=\binom n2$ and orient each edge $e=ij$ from $i$ to $j$ for $i<j$. Let $D_e=e_i-e_j$ be its incidence column. The normalized vectors $u_e=D_e/\sqrt2$ span the sum-zero subspace of dimension $n-1$. The inner product is introduced to solve the measurement problem. Only the signed columns use the metric-free pair data.

Write $A_e$ for the first field's Hermitian contraction, so the two effects are $(I\pm A_e)/2$ with plus selecting the first endpoint. Define $B_f$ similarly. For a pure state $\psi$ let
$a_e=(A_e\otimes I)\psi,\ b_f=(I\otimes B_f)\psi$,
using real parts of inner products. Mixed states are convex combinations of pure states. Vector norms are at most one.

At vertex $i$ the sum of the first player's effects over all offers is $((n-1)I+\sum_e D_{ie}A_e)/2$. Sum the products of these local sums over marks to count all contacts. Linear terms vanish by the zero column sums. With $C=m^2p$ the sum of contact probabilities,

$$4C=n(n-1)^2+\langle Da,Db\rangle.$$

This expansion also works on a regular graph with its degree in place of $n-1$. Define $(Tx)_{ijk}=x_{ij}+x_{jk}-x_{ik}$ on ordered triples $i<j<k$. Then $D^\top D+T^\top T=nI$. The diagonal entries are $2+n-2$. Two disjoint edges have zero cross terms. Two incident edges meet in exactly one triangle, whose signs cancel their incidence entry. Therefore, for $C_* = n(n-1)(n-2)/8$,

$$
8(C-C_*)=\|D(a+b)\|^2+\|Ta\|^2+\|Tb\|^2
+n\sum_e(2-\|a_e\|^2-\|b_e\|^2).
$$

This is also an exact error budget. At most $8m^2\epsilon$ is available for all the displayed defects at additive mean error $\epsilon$. It does not by itself bound distance to an exact realization in operator norm.

For deterministic classical choices each triangle residual is an odd integer, contributing at least one on each side. Hence $C\ge\binom n3$. An ordering and its reverse attain equality. Equality requires no directed triangle in either tournament of chosen endpoints. This forces transitivity, since any failure of transitivity gives a directed triangle. Opposite divergences then fix reverse rankings by their distinct scores. The same bound holds for mixtures.

For quantum measurements choose $a_e=u_e$ and $b_e=-u_e$ at the level of the real Gram matrix. This makes every defect vanish. The following construction realizes the matrix. Thus

| Resource | Minimum uniform mean contact |
| --- | --- |
| Local classical | $2(n-2)/(3n(n-1))$ |
| Local quantum | $(n-2)/(2n(n-1))$ |
| General no-signalling | $0$ |

The factor $3/4$ applies for $n\ge3$. Positive mean means some inputs have positive contact probability. A particular trial need never have occurred.

## What equality forces

At equality $T(a+b)=0$ and $D(a+b)=0$, hence $a_e=-b_e$ by the same Gram identity. Unit norms imply $A_e^2=I$ and $B_e^2=I$ on the respective Schmidt supports, since the missing positive expectation is zero. The mirror relation makes each support invariant. Indeed with Schmidt matrix $S$ one has $A_e S=-S B_e^\top$, which maps the range of $S$ into itself. Together with its adjoint it gives $[A_e,SS^*]=0$.

A vanishing vector triangle now gives an operator identity on that support because $S$ has that entire range. Set $H_i=A_{in}$ for $i<n$ and $H_n=0$. Then $A_{ij}=H_i-H_j$. Squaring gives $\{H_i,H_j\}=I$ for distinct $i,j<n$. The forms of these anticommutators and squares coincide exactly with twice the Gram matrix of the basis $u_{in}$. Extending linearly and orthogonalizing produces $r=n-1$ Hermitian generators

$$\{\Gamma(v),\Gamma(w)\}=2\langle v,w\rangle I,\qquad A_e=\Gamma(u_e).$$

This is forced on the participating support. Unused dimensions, changes of basis, equivalent copies and the odd-rank choice of central sign are not fixed. Every pure component of an optimal mixed preparation must attain the same minimum.

Write $k=\lfloor r/2\rfloor$. Pair the generators into commuting Hermitian involutions $iG_{2j-1}G_{2j}$. Applying $G_{2j-1}$ flips just eigenvalue $j$, so all $2^k$ joint eigenspaces have equal dimension. They are also isospectral for the reduced density matrix, which commutes with the generators. The support dimension is a multiple of $2^k$. In minimum dimension a pure optimizer is maximally entangled. More generally the pure-state entropy is at least $k$ bits because each eigenvalue occurs in blocks of $2^k$.

Conversely take $G_{2j-1}=X_1\cdots X_{j-1} Z_j$ and $G_{2j}=X_1\cdots X_{j-1}Y_j$ on $k$ qubits, appending $X_1\cdots X_k$ for odd rank. The first differing factor proves anticommutation. Use an orthonormal basis of the sum-zero subspace, $A_e=\Gamma(u_e)$, $B_f=-A_f^\top$ and a maximally entangled pair of local dimension $2^k$. The identity $\langle M\otimes N\rangle=\operatorname{tr}(MN^\top)/2^k$ gives exactly the required Gram products. For $n\ge3$ perpendicular generators flip each question while preserving the reduced state, so the means vanish at every optimum. The entire law is fixed,

$$P(s,t\mid e,f)=\frac{1-st\langle u_e,u_f\rangle}{4},\qquad s,t\in\{-1,+1\}.$$

It gives zero contact for identical or disjoint offers and $1/8$ when exactly one mark is shared. For $n=2$ opposite deterministic answers also attain zero, so the unbiased statement does not apply.

### The join to the signed boundary algebra

For adjacent interval questions $A=A_{i,i+1}$ and $B=A_{i+1,i+2}$, $\{A,B\}=-I$. Hence $ABA=BAB=-A-B$. Disjoint interval questions anticommute. Conjugation by $A_{ij}$ acts on the question space as the negative of the coordinate swap, by the Clifford identity. A remote interchange can therefore leave a minus sign in the signed operators even if the conjugations commute. This is an algebraic obstruction to treating lifted exchanges as unsigned permutations.

At seven levels, choosing a frame of six orthogonal axes yields exactly the signed algebra of [the three-gap construction](../setpoint-flow/Generator.md), including the five adjacent products $iG_jG_{j+1}$. The frame identification is a choice. Seven levels in this experiment and four in the earlier one are different menus. No transfer schedule, associator, SymTFT or fusion 2-category has been deduced from these operators.

## Three marks with fewer input assumptions

Orient the three offers cyclically. Equal offers contribute $(1+\langle a_i,b_i\rangle)/2$. In the sum over all six distinct ordered inputs each single-site bias cancels, giving $\sum_{i\ne j}(1-\langle a_i,b_j\rangle)/4$. Denote the total over equal offers by $S$ and the other total by $F$.

### Exactly seven input pairs suffice

Keep the six distinct pairs and only the equal pair numbered 0. The contact sum is $2-(\sum_{i\ne j}\langle a_i,b_j\rangle-2\langle a_0,b_0\rangle)/4$. The parenthesis splits into two four-term expressions. Their three positive edges run along $a_0,b_1,a_2,b_0$ and $a_0,b_2,a_1,b_0$, and each subtracts the endpoint inner product. Each expression is bounded by 2 for signs and $2\sqrt2$ for unit-ball vectors. Grouping by the two left vectors gives the bound $\|b_j-b_0\|+\|b_j+b_0\|\le2\sqrt2$. The classical sign case has one vanishing bracket. Both vector bounds are attained simultaneously by angles $0,\pi/4,\pi/2,3\pi/4$ down both paths, implemented with two Pauli directions and transposed second observables. Constant cyclic choices attain the classical bound. The respective means are $1/7$ and $(2-\sqrt2)/7$.

These supports are minimal. If any ordered distinct pair is absent, use opposite rankings with the shared label in the middle and the other labels ordered to make that pair the sole collision. If no equal pair is present, identical cyclic choices avoid all remaining contacts. Thus every smaller support admits a deterministic solution.

### Worst input among nine

For signs, $3F+S\ge3$. If $F=0$, the six distinct offers force the same cyclic orientation on both sides. Indeed the expression for $F$ forces $a_i=b_j$ for all $i\ne j$. Otherwise $F\ge1$. Thus the largest individual risk is at least $1/7$. Mix a uniformly random opposite ranking with weight $6/7$ and a shared cyclic choice with weight $1/7$. Every input now costs $1/7$.

For quantum rules $F+S/4=15/8-\langle a,(J-\tfrac32I)b\rangle/4$. The matrix has norm $3/2$, and the two vector lists have norms at most $\sqrt3$. Thus $F+S/4\ge3/4$. Divide by $6+3/4$ to obtain worst risk at least $1/9$. Mix the uniform quantum optimizer with weight $8/9$ and shared cyclic choices with weight $1/9$ for equality. This distinction between average and worst input can be inspected in the [interactive table](index.html#offers).

## Literature and scope

Clifford rigidity for extremal correlations and its use in XOR games have substantial prior art. In particular Slofstra's Theorem 2.7, Proposition 2.8 and section 7.2 address the dimension mechanism and a related rectangular incidence game. [William Slofstra, *Lower bounds on the entanglement needed to play XOR non-local games*](https://arxiv.org/pdf/1007.2248). Here the uniform endpoint question reduces to a square coefficient matrix $D^\top D$, with two offers as inputs. The derivations above give the loss, equality conditions and smaller tests directly. No claim of priority is needed.

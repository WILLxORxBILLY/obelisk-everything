# 28.4 · Exact reversible growth for pure terminal experiments

## Theorem 7 · A rank law on arbitrary finite partial graphs

Let a finite deterministic partial control graph have a known starting vertex, finite commands and arbitrarily long paths. Remove unreachable vertices. A legal edge $e=(i,a)$ ends at $j$. Every nonempty stop demands the **readable current vertex** and the pure state $\psi_e$ (use the same symbol for a unit vector and its ray). The operating model is §28.1 with exact output. No authority to announce undefined commands, refusal or inverse is implied. No old vertex or elapsed time enters the terminal map.

For nonnegative integer multiplicities $r_i$ define $f_j(r)$ as the least dimension of
$$
 \sum_{e=(i,a)\to j} \psi_e\otimes V_e
$$
where the $V_e$ are subspaces of a common auxiliary Hilbert space of dimensions $r_i$. Impose $V_e\perp V_{e'}$ precisely as a requirement when the letter agrees, the origins differ and the output overlap is nonzero. There is no imposed condition across different commands. If the output rays are orthogonal the products are already orthogonal. The space spanned by the $V_e$ suffices, of dimension at most the sum of their prescribed dimensions. Thus at each integer argument this is a finite Gram rank problem, effective for real algebraic complex coordinates (real and imaginary parts algebraic).

Define $F$ on nonnegative reals by
$$
 F_j(x)=\lim_{n\to\infty} f_j(\lceil n x\rceil)/n.
$$
Then the exact persistent dimension has the following exponent:
$$
 \boxed{\lim_{T\to\infty} \frac{\log_2 D_T}{T}=\log_2\lambda,\qquad
 \lambda=\inf_{x>0}\max_j F_j(x)/x_j.}
$$
Each row is optimized in a **common product span** before taking the growth rate. Replacing this by counting output rays, the entropy of a chosen source, or the number of labels in separate optimal implementations loses a constraint. The limit over multiplicity is justified below. No finite cutoff for it is assumed.

### Proof

**Local law.** For any depth, or a union of depths, let $H_i$ span all reached supports ending at $i$. Exclude the root as its response was never specified. These spaces are orthogonal by the common terminal vertex measurement. After one common letter, a terminal isometry sends the image of each $H_i$ into the specified destination and $\psi_e\otimes E$, since a pure marginal forces the entire support into that product subspace. The image has dimension $\dim H_i$. Its tag subspace satisfies every imposed orthogonality. Therefore the next destination spans have dimension at least $f_j(r)$.

Conversely choose the minimizing row configurations. At each destination take an abstract copy of the joint span and use the inclusion as terminal isometry. For a fixed command map each enabled incoming space isometrically onto its prescribed subspace. The images are pairwise orthogonal, so the map is jointly isometric. Different commands can use independent maps into those **same** spaces. At different times use orthogonal clock layers. Command maps out of different layers have different target layers. Hence each prescribed map extends to one unitary on the entire space. The layer decoder is a single direct sum channel with internal layer control included. Starting at the unit multiplicity of the initial vertex and iterating $f$ gives minimum exact-depth spans with simultaneous realization in separate layers. The sum of layer dimensions (including the root) is an upper bound on persistent dimension. No fresh memory is appended during a run.

**Relaxation.** Each row is monotone by taking subspaces and subadditive by direct sums. It is Lipschitz on integer vectors with bound $\sum_{e\to j}|r_{i(e)}-r'_{i(e)}|$ by adding singleton columns. Fekete's lemma applies since ceilings are subadditive. These facts give a continuous, subadditive, monotone and positively homogeneous $F$, first for rational dilations by subsequences and then by continuity. In particular $f(r)\ge F(r)$ and every incoming edge forces $F_j(x)\ge x_i$. The convergence $f(\lceil u x\rceil)/u\to F(x)$ holds for real $u\to\infty$ by rounding $u$ and the same Lipschitz estimate.

**Spectral step.** On each strongly connected component use only internal edges to define $F^C$. For a cyclic component the map $x\mapsto F^C(x)/\sum_j F^C_j(x)$ on the simplex is well-defined by the edge bound. A Brouwer fixed point is positive by propagation along all edges. Its eigenvalue $\lambda_C\ge1$ is the local infimum in the box, by comparing the eigenvector with a least dominating multiple of any positive test vector at a touching coordinate. An acyclic singleton contributes zero. The global infimum is the maximum of these values. The lower direction is restriction. In topological order rescale positive internal vectors until any fixed strict upper factor $\alpha>\max_C\lambda_C$ absorbs all earlier inputs. This is possible by subadditivity and the strict local slack.

**Lower bound.** For every cyclic component the cumulative nonempty history spans through a fixed burn-in have strictly positive dimensions on that component by reachability. Across unequal lengths they are still tested by the same decoder and updated by the same letter. At the next horizon within the same machine these cumulative spans dominate $F^C$ of their preceding sizes. Iterating from a fixed positive multiple of the eigenvector proves the exponential lower bound, uniformly over all machines designed for $T$.

**Upper bound.** Take $x>0$ with $F(x)<\alpha x$ componentwise, $\alpha>\lambda$. With a sufficiently large constant $c$, widths $\lceil c\alpha^t x\rceil$ dominate their image at every next layer by convergence along this ray. Allocate via the local construction, using just the actual smaller spans when reachable. The sum is $O_\alpha(\alpha^T)$. Let $\alpha\downarrow\lambda$.

The same proof works for a request allowing **any** state supported on a specified subspace. Replace each ray product by any required-dimensional subspace of the allowed output support times the common environment, and impose orthogonality between whole subspaces for a common letter. This modification only enforces support. It does not price exact prescribed mixed probabilities. A faithful mixed reset would have full support, yet its exact entropy price can be positive.

## Theorem 8 · A closed form for two competing pairs

Return to the full two-vertex graph, two choices, same rows at both destinations. At each choice the two prescribed pure states are distinct and have nonzero overlap. Their ambient dimension is arbitrary. Let $C_0,C_1$ be the two **closed line segments of density matrices** joining the corresponding projections. For known starting vertex $i_0$ let $h$ count distinct first-step rays at that vertex across the two choices. For every $T\ge1$,
$$
 \boxed{D_T=2h\,r^{T-1},\qquad
 r=\begin{cases}
 2 & C_0=C_1,\\
 3 & C_0\ne C_1,\quad C_0\cap C_1\ne\varnothing,\\
 4 & C_0\cap C_1=\varnothing .
 \end{cases}}
$$
For this identical-row theorem the destination is a separate sharp factor. The formula has no extra clock factor.

**Lower.** Give both origins multiplicity $l$. For each command the product span has dimension $2l$. A unit vector in the intersection of the two spans has a reduced density on both segments, since each pair of tags is orthogonal. Disjoint segments force zero intersection. Distinct intersecting segments share a single point. Indeed a line through two distinct pure states meets the state space in exactly the segment between them by extremality. Thus two distinct such segments cannot have more than one common point. In the singleton case every unit vector in the intersection has the same output density, with the same two barycentric coefficients at each letter. Projection to any component with positive coefficient is injective on the intersection, so its dimension is at most $l$. Coincident segments require at least $2l$ for either letter. Starting from the depth-one lower bound $h$ at each destination and restricting to equal multiplicities at the smaller size proves the claimed lower recurrence.

**Attainment at one copy.** For disjoint segments choose disjoint tags. For equal segments use identical tags for identical rays. For a singleton intersection write the common density as either convex combination. Purify it in two ways with orthogonal qubit tags and align the purifications by a unitary on the tags using the Schmidt decomposition. A zero-weight component still gets an orthogonal tag. In all cases there are vectors $v_{i,a}=\psi_{i,a}\otimes e_{i,a}$ spanning dimension $r$, orthonormal for fixed $a$, with identical vectors on any common endpoint. At the start the two relevant vectors span dimension exactly $h$.

**One fixed unitary, no time input.** In each vertex summand take $H_1$ equal to the starting-ray span inside the $r$-dimensional space $V$ just constructed. For $T\ge2$ take $H_t=V\otimes\mathbb C^{h r^{t-2}}$ for $2\le t\le T$ as nested initial coordinate spaces, with $H_1$ in the first copy. Choose orthonormal bases compatible with this nesting. Start at the first basis vector of the known initial vertex. For command $(j,a)$ send basis position $k\le h r^{T-2}$ at vertex $i$ to $v_{i,a}\otimes |k\rangle$ at $j$. These images are orthonormal over $(i,k)$ and the prescription extends to a unitary. The first update lies in $H_1$ and every $H_t$ maps into $H_{t+1}$ when required. A single terminal map reads the vertex and includes $V$ in output times tags, tracing only at stop. At $T=1$ simply use the starting-ray spans and extend each single prescribed image. The starting state needs no initial answer.

## Corollary · Three operational prices on the historical pure row

At latitude $b=3/5$ the two perpendicular chords meet at the common center. More generally, for any number of azimuths at one latitude $0<b<1$ including a perpendicular pair, the lower bound uses just that pair. The unit product of the output spinor and the equatorial tag spinor at the same signed azimuth has coordinates proportional to
$$
 (\sqrt p,\sqrt p\,z,\sqrt q\,z,\sqrt q\,z^2),\qquad z=s e^{\mathrm i\theta_a}.
$$
Thus three dimensions suffice per copy for **any** such list, and three distinct starting phases require three initial dimensions for this particular construction. For two perpendicular choices the exact result is

| Service | Price in bits |
|---|---|
| Simultaneous ports, width first, then worst joint tolerance to zero | $1$ per port |
| Sequential, worst-prefix error vanishing | $1+\tfrac12h_2(1/5)=1.36096404744368\ldots$ per update |
| Sequential, exact at every prefix | $D_T=4\cdot3^{T-1}$, exponent $\log_2 3=1.58496250072115\ldots$ |

At $b=0$ the tags no longer need to separate the signs. This is a genuine support discontinuity. No one has supplied a readable predecessor, a copy of the letter or an intermediate output in any of these prices.

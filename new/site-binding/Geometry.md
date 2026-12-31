# What can be reconstructed, and at what price?

[Result](README.md) · [Binding theorem](Binding.md) · [Receipt construction](Receipts.md) · [Live comparison](index.html)

## 1. Four observables

Fix an alternating bank, five real ordered pins $P$ and a frame as in [the proof](Binding.md). A challenge mask $m$ denotes the enacted sum $a_m=\sum m_i p_i$. The unknown exterior has columns $c_i=B(P,v_i)$. With trusted coverage and genuine atomic captures the response vector is

$$h(m)=(m\cdot c_i)_{i=1}^3,\quad n=\sum h_i,\quad E=[n=1],\quad L=n\bmod 2.$$

The sum defining $n$ is ordinary integer addition. A trusted anonymous reducer sees each actual exterior once, without substitutions or duplicates. The experimenter can receive $E$ without receiving individual identities. This suffices because $E=h_1+h_2+h_3+h_1h_2h_3$ over the binary field. The implementation uses three scalar captures, three XORs and two ANDs. A parity output can share the XOR calculation if scheduled accordingly.

The **consumer receipt** pertains to a different operation on Blueprint's internal selected lane. With the handle and the same installed service fixed, this receipt is a function of the requested challenge and the service history, independent of the exterior. Restrict even to impeccable service in both worlds. Along any common $E$ transcript it gives the same data and leaves every pricing lower bound for that transcript intact. Checking the launch of a probe cannot substitute for checking its recipients.

An **anonymous aggregate of actual exterior differences** is $\sum_i(T_a v_i-v_i)=La$. A fixed reader hitting $a$ recovers $L$. A linear four-bit detector on the aggregate gives $L\,Y(a)$ and sees nothing when $Y(a)=0$. Either version is at most parity given the actor. Parity alone only sees the column XOR. For instance all 31 parities have a noncube rival in the actual support. Parity combined with $E$ distinguishes a triple from a double or zero. That is a stronger answer than $E$.

A **stable physical tap per exterior** gives $h(m)$ in a persistent order. This requires correctly aligned measurements, not public names. A full set of independent rows of the challenge matrix gives each $c_i$ by linear inversion. Full profile identity at a separated set of probes, plus authorized membership, instead gives the actual $v_i$. It determines every edge. Unique instance names without a link to membership or to comparisons give neither conclusion by themselves.

## 2. Sharp cube certificates

The candidate family is fixed before seeing outcomes. Start from the five authenticated pins only. Each call addresses all three factors and the charge is one per mask, one per captured lane in the specified implementation and one per **released** binary scalar. A candidate may be queried repeatedly in a reset state. The bounds concern the no-error cube decision over the complete pinned support. For an adaptive protocol follow the cube branch. Any rival still agreeing on that path takes the same branch. A successful panel on that branch can be used nonadaptively by testing for its exact cube answers, so the price is sharp even for adaptive certification.

| Permitted actor and release | Masks | Released bits | Example |
|---|---:|---:|---|
| Positive intervals, $E$ | 7 | 7 | 2, 3, 8, 15, 24, 30, 31 |
| Any pin sum, $E$ | 7 | 7 | same |
| Any pin sum, $E$ plus one parity | 6 | 7 | 2, 3, 4, 5, 9, 24 with parity at 24 |
| Any pin sum, $E$ plus two parities | 5 | 7 | 2, 3, 5, 9, 24 with parity at 3 and 24 |
| Full integer count for positive intervals | 7 | 14 fixed | same as first |
| Full integer count for any sum | 5 | 10 fixed | 1, 3, 5, 10, 24 |
| Stable three-lane hit vector, positive intervals | 5 | 15 fixed | 2, 3, 8, 15, 24 |

Full-count and stable-vector widths describe uncompressed answers. The capture ledger is separate. Seven, six and five complete calls take 21, 18 and 15 lane samples respectively. Each active challenge can be restored by three more turns. A fixed-reference differential implementation uses two scalar reads per lane (or a retained baseline), a comparison against the retained old target uses one per lane. Including both forms in the experimental audit is redundancy. On arbitrary triples the standalone $E$ reducer needs all three inputs in the worst case even under sequential inspection. After two zeros the last bit matters. No linear compression to fewer than three bits before nonlinear reduction is sufficient: the three weight-one vectors cannot be invariant under translation by a nonzero kernel vector, whose orbits have size two. Each displayed mask admits all counts on the support, and arbitrary lane permutations realize the whole three-bit alphabet. This is a per-call statement with unrestricted fresh inputs, not a claim about every adaptive circuit exploiting earlier constraints.

**Positive construction.** For 2, 3, 8, 15, 24, 30, 31 the native cube counts are $1,3,1,1,3,1,1$ and the rival's are $1,3,0,2,2,2,2$. For the five-call version the cube counts are $1,3,1,3,3$. At masks 3 and 24 the observed pair $(E,L)=(0,1)$ forces three. The other three tests give $(1,1,0)$ in order 2, 5, 9. Among sorted triples of arbitrary five-bit columns these conditions leave exactly nine triples. For columns $c$ and internal edges $d$, the quadratic refinement on eight formal basis elements with the specified Gram matrix $G$ has formula

$$q_G(u)=\sum_i u_i+\sum_{i<j}G_{ij}u_i u_j.$$

It must have exactly 120 odd values. Among the nine triples and eight ways of adding internal edges only $(10,17,21)$ with edge 12 (first to second) passes. [Binding.shorter](Binding.lean) proves the implication and converse by kernel evaluation. [Operational.cube](Operational.lean) does the same for the seven original answers. Neither sufficiency proof depends on a particular census file.

**Where the shortcut comes from.** Masks 5 and 9 have charge zero. They are sums by `other` and legitimate `turn` actors. They are not positive interval productions. In the calibrated installation the consumer returns a tag differing from the requested actor by $e$ for these two masks. Add the known $e$ back explicitly. The fixed $f$ hits every actor in the abbreviated panels. The four-bit signature of mask 9 vanishes, but the two parity captures needed in the five-call panel occur at 3 and 24, whose signatures are both nonzero. A parity-only monitor on those two contacts is sufficient alongside the independent $E$ device. The restricted menu of original seven actors admits **no** fewer calls even with full counts. Counting internal acknowledgments as extra exterior information would give an incorrect saving.

**Lower bounds and exact search.** [audit.py](audit.py) rebuilds the parent support from all independent actual triples in the 120-element positive orbit. Projection by ordered pin columns and internal edges is legitimate by basis transport. The closure test uses the orbit of the seed axes under the seed turns. This equals positive closure because $T_{T_x y}=T_x T_y T_x$ and a hitting turn produces the sum. Every orbit member's turn thus preserves the orbit. Multiplicities and all 7,632 pinned masks are checked against [the frozen support](source/pins.tsv). There is one cube class with 12 concrete lifts. The quotient by exterior permutations has 3,722 distinct column multisets.

For each rival $F$, form the set of allowed questions differing from the cube on $F$. A panel must intersect all such sets and that condition suffices. Remove supersets, branch on the first chosen member of a shortest remaining set, discard hit constraints and exclude earlier choices in that set. This partitions all solutions and counts optimal panels. There are 128 minimum all-sum $E$ panels, two using only positive intervals. Full output is in [price.json](data/price.json). A weighted version charges the sum of chosen question costs.

As an independent check [sweep.py](sweep.py) reads the Gram masks directly, builds survivor bitsets by scalar truth tables and intersects them for every relevant subset. Even $E,L$ together fail on any four masks and on any six intervals. It exhausts five- and six-mask choices, including the cases in which a mask releases **only** parity, only $E$, or both. At least seven bits are needed in this menu. [The witnesses](data/extra.json) include the optimum panels whose actors all hit $f$. These are acquisition costs for the specified released bits. An informed party could send a single computed verdict if given the entire experiment internally. The paid queries would then be inside that party.

Giving all the cube's five-pin nonlinear locality verdicts as free side information restricts the support to 21 pinned classes. The minimum $E$ price there is four, and even parity takes just four. For the particular two-world comparison one bound call at mask 8 suffices. Neither is the price of acquiring the locality verdicts themselves.

## 3. Finest graph at a specified boundary

**General criterion.** Let $U$ be the span of the allowed challenge vectors in a separated bank. Stable hit records on authenticated factors give exactly their functionals on $U$, or equivalently the cosets $v_i+U^\perp$. Equality on the spanning menu implies equality on $U$ by linearity and conversely. Under permitted site renamings use simultaneous orbits of the tuples, preserving all fixed decorations. Retain all lawful completions of those cosets. The support of possible contact graphs is the set of their Gram tables up to the same renamings. An edge is determined exactly when its bit is constant (with a fixed alignment), and the entire graph exactly when one orbit remains. In particular adding a displacement in $U^\perp$ can leave all path hits unchanged while changing hidden pairings. Such displacements must preserve actual admissibility. The fibre computation below checks this rather than assuming every abstract extension is legal.

If channel names are forgotten **separately** at each call, full counts over all masks still recover the unordered multiset of columns. Let $N$ be the known number of exterior factors and $d$ the pin rank. Then $N-2n(m)=\sum_i(-1)^{m\cdot c_i}$. Multiply by $(-1)^{m\cdot c}$ and sum over masks. Orthogonality gives $2^d$ times the multiplicity of $c$. The zero mask contributes $N$. This recovers neither interior pairings among those factors nor the actual membership of an unbound test bank. A coarser symmetric instrument uses its own answer fibres.

**Stable vectors.** The first five original masks have rank five, so recover every column with a single fixed $f$. Fewer than five masks span a proper subspace. Pick a nonzero annihilating $d$. [31 actual rivals](data/rivals.json) supply, for each such $d$, a noncube class with a consistent lane ordering and corresponding columns differing from the cube only by $0$ or $d$. Every answer on the proposed span agrees, even with aligned lanes. This proves the lower bound for the cube and therefore for universal recovery of columns. If instead billing *individual* lane comparisons against a **specified labelled triple** $(10,17,21)$, thirteen are necessary and sufficient using the five singleton challenges. Read masks $1,2,4,8$ on the first lane, $1,2,8,16$ on the second and all five on the third. The separate search in `sweep.py` enumerates the 374 subspaces of five-bit rows per lane. Dependent tests are redundant, so each costs its dimension. Reject any choice allowing a legal one-lane change and test the remaining products against the actual ordered support. This last price assumes a known candidate alignment, not anonymous channels.

![Four graph completions](plates/graph.png)

**Sharp residual.** Split off the first four pins, a nonsingular path of even length in vertices. Replace the fifth by $z=p_0+p_2+p_4$, the path radical. For each outsider subtract its uniquely determined projection to that four-space, obtained by solving with the known Gram matrix. The remaining alternating block on $z,U,V,W$ has first row $(0,t_U,t_V,t_W)$, with $t_i=B(z,v_i)$. Its other entries $d_{ij}$ equal the unknown original internal edges plus the known projection pairings. Expanding the determinant gives

$$1=(t_U d_{VW}+t_V d_{UW}+t_W d_{UV})^2.$$

The left side is one because the full basis is nonsingular. At least one coefficient is one. Probe the other two edges and solve for the pivot edge. Hence at most four labelled tables survive and two binary tests suffice. This argument applies whenever splitting off the nonsingular pin block leaves a one-dimensional radical and three remaining factors.

For columns $(6,10,16)$ the radical hits U and W. The four actual triples $(63,8,148),(63,8,157),(176,8,27),(185,8,27)$ have internal masks $0,2,5,7$ in low-order UV, UW, VW order. They have 9, 10, 11 and 12 total edges. All four tables occur, so even unlabelled shape needs two further bits on this branch. Measure UV and UW, then VW equals UV here. Over the 3,722 unordered column multisets the numbers with 1, 2, 3, 4 graph completions are respectively 1,362, 1,185, 800, 375. [Full catalogue](data/completions.json) and [labelled counts](data/fibre.json) give all cases. This is a bound **after** recovering the columns. It makes no optimality assertion for arbitrary interleavings of richer oracles.

For a larger nonsingular bank the same splitting produces a residual block
$$\begin{pmatrix}0&T\\T^t&D\end{pmatrix}$$
with the pin radical first. It is nonsingular iff $T$ has full row rank and $D$ restricts nonsingularly to $\ker T$. Indeed a null vector $(u,v)$ needs $Tv=0$ and $Dv=T^tu$. The second equation is solvable exactly when $Dv$ annihilates $\ker T$. If $T$ lacks row rank, a nonzero $(u,0)$ already works. This is a general constraint on hidden edges. Quadratic type, positive generation and actual installation can reduce the support further. The rank-eight list establishes attainability only for the stated bank.

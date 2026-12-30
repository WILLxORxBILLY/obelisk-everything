# 03 · The surface encoded by a minimum preparation

[Interactive triangles](index.html#surface) · [Exact 12 designs and adaptive decision tree](evidence/triangles.json) · [Checker](triangles.py) · [Device contract](REPORT-01.md)

The five-address passive reader at $r=-1/5$ has three distinct sizes. It presents **five** possible addresses, can start from exactly **ten** positive atoms and must have **twenty** reachable states. A minimum preparation, regarded as a collection of incidence triples, triangulates the real projective plane. No topology is imposed on the machine.

The result is about the **preparation**. It does not assert that a particle, space or trajectory has this topology. The projective plane is the familiar six-vertex triangulation. The point here is a way of obtaining it from a cost and a menu of tests, and a way to recover the hidden choice by asking for one more sign.

## 1 · The sixth coordinate is forced

By [Report 01 §2](REPORT-01.md#2--a-law-of-extension-with-exact-cost), each initial atom has a simultaneous table of five signs $Z_0,…,Z_4$. Conversely any such law with fair means and pair correlations $-1/5$ can be prepared in the permutation reader. Its expected squared sum is $5+20(-1/5)=1$. Every individual sum is odd. Equality forces every supported sum to be $±1$.

Append the derived sign $Z_5=-\sum_{i<5}Z_i$. It is fair and $E Z_i Z_5=-(1-4/5)=-1/5$ for $i<5$. Thus all six signs have the same pair data. The original geometry had five star edges about one more vertex. This sixth sign is obtained independently by balance. The controller can move the five original indices and fixes the extra one.

Each extended atom is a positive triple and a negative triple. Ignore their order for a moment. There are ten unordered cuts. For any fixed balanced sign vector $w$, the squared inner product $(w·Z)^2$ equals 36 on its cut and 4 on each other cut, since distinct nonopposite triples meet in one or two indices. But the specified Gram matrix is $(6I-J)/5$ with $J$ all ones, so

$$4+32\Pr(\text{cut of }w)= E(w·Z)^2=36/5.$$

**Every cut has mass $1/10$.** Even an asymmetric initial preparation needs ten atoms. This proof does not introduce a uniform prior. Uniformity of the unsigned cuts is a consequence of the signed pair laws.

## 2 · The full family of allowed preparations

Index a cut by the edge $ij$ of the five original vertices on the same side as 5. Write $x_{ij}$ for the conditional chance that this side is positive. Let $H=Z_5$, and let $I_i$ indicate that the chosen edge contains $i$. Then $Z_i=H(2I_i-1)$. Fairness gives the complete system

$$0≤x_{ij}≤1,\qquad \sum_{j\ne i}x_{ij}=2\quad(0≤i<5).$$

Indeed the five degree equations sum to $2\sum x=10$, giving $E H=0$. Each equation is $E(H I_i)=0$, hence gives $E Z_i=0$. Conversely the means require them. All pair products are independent of orientation, and uniform cuts give the requested products by symmetry and zero sum. Thus these equations describe the entire law on response tables. The unsigned incidence matrix has row rank five. A row dependence would assign opposite weights across every edge and hence zero on a triangle, then zero everywhere. The constant half solution is interior relative to the equations, so exactly five affine degrees of freedom remain.

**The vertices are precisely twelve cycles.** Consider the graph of strictly fractional edges at an extreme point. Each incident vertex has at least two such edges by integrality of the prescribed degrees. Its incidence columns must be independent or a small two-sided perturbation is possible. In each nonempty component, edges therefore number at most vertices. All degrees must equal two. Even cycles admit an alternating perturbation. Each remaining odd cycle has residual degree one at each vertex, so every edge there has value $1/2$. The sum of all residual degrees is even because the total prescribed degree is ten and each fixed edge removes zero or two. Two disjoint odd cycles cannot fit on five vertices. Hence there is no fractional component. Every integral solution is a simple 2-regular graph, necessarily a five-cycle. Each is extreme by the box bounds, and there are $4!/2=12$ labeled cycles. The bounded polytope is their convex hull. Alternatively repeated two-sided perturbation to a new box face gives a finite decomposition.

The ten-atom minimum holds exactly when every cut chooses one orientation. These are precisely the vertices just described, with each atom having weight $1/10$. This counts tables up to merging duplicate responses, with fixed address labels. In a minimum preparation no such duplicate can be present.

## 3 · Why the ten triangles close up

Take the positive triples as faces. If the selected cycle is $C$, the five faces containing 5 are the triangles from 5 to the five edges of $C$. These form a disk. For every diagonal of $C$, take its complementary triple among the original five vertices. These are the other five faces.

Each edge of the complete six-vertex graph belongs to exactly two faces. Equivalently the probability both its ends are positive is $(1-1/5)/4=1/5$. At every vertex the graph of opposite edges in its incident triangles is a simple 2-regular graph on the other five vertices, hence a pentagon. This is a connected closed triangulated surface. Its Euler characteristic is $6-15+10=1$.

There is a direct identification. Each triangle outside the disk has one cycle edge and two diagonals. Gluing along the diagonals strings the five triangles in a single cyclic strip. The adjacency is a simple 2-regular graph on five triangles. Each vertex link in the strip is a path, obtained by deleting the disk sector from its cyclic link. Cutting open along one diagonal makes a chain of five triangles. Joining its ends leaves one boundary component, the original pentagon, so the strip is a Möbius band. Capping its boundary with the disk gives $\mathbb{RP}^2$.

**What survives motion?** The ten prepared triangles include five through the extra vertex and five away from it. The allowed even permutations act transitively on all ten triangles of each kind separately. Closing under motions therefore requires all twenty. Storing the unordered cut takes ten slots. At initialization its orientation is a function of that cut and of the chosen design. Without the history that function cannot be used again unchanged. An equivariant orientation selection would have to choose the side containing 5 always, or never, since the controls fix 5 and act transitively on cuts. Both choices violate fairness. A single extra bit retaining $H$ repairs it, and is necessary given the cut. That bit is conserved through every silent move.

The ten cuts and the ten signed words in the variational study should not be identified by cardinality. Here the cuts are one transitive orbit of pairs, while a permutation of five axes preserving their signs has two five-point orbits. The [six-vertex incidence construction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f883b115/new/open-exploration-20261228/finster/structure/planes/README.md) supplies a useful dictionary for the turns. No variational objective was used to select the surface.

## 4 · The smallest change of experiment that reveals it

Now permit **three passive reads on one preparation**, and access to their exact joint law by the analyst. For the three original positions $a,b,c$ complementary to $ij$, every extended table has sign product $-1$ over all six positions. Thus

$$
 E[Z_a Z_b Z_c]=-E[H Z_i Z_j]=-\tfrac25(2x_{ij}-1).
$$

Expand $H(2I_i-1)(2I_j-1)$ and use the three vanishing first moments and the mass $1/10$ of edge $ij$. Each triple measures exactly one missing orientation bias. Every choice of three positions can be visited on a supplied itinerary. These statements concern exact moments across preparations. One noisy sample does not reveal a bias.

* **Unrestricted preparations.** Five fixed scalar linear readings are necessary by the interior dimension argument. Five triple expectations suffice. Ask for the coordinates outside any five-cycle and solve the remaining incidence equations around that odd cycle. Its homogeneous solution alternates and must be zero. This recovers the complete response distribution and hence every later passive transcript.
* **Promised minimum preparations.** A triple expectation is now one of two values, $±2/5$. Four adaptive questions suffice, and three cannot distinguish twelve cases. No fixed set of four triples suffices. The [exhaustive decision tree](evidence/triangles.json) gives an explicit adaptive procedure. Read its triple and take the child labeled by the sign of the expectation. Leaves are zero-based design numbers. Among the 210 four-question menus none is injective. Of the 252 five-question menus, 162 are injective. This is an exact finite enumeration over coordinate probes. It is not a bound on arbitrary real linear functionals of a finite set.
* **An intervention control.** All twelve minimum preparations have the same original pair tests. Under passive reading, inserting an ignored third read between two dates changes no pair. In the four-dimensional maximally mixed Clifford realization of Report 01, an intermediate nonselective measurement of $Q_j$ sends $Q_k$ to $(Q_k+Q_jQ_kQ_j)/2=r Q_j$ for distinct $j,k$. Hence on three distinct addresses the end correlation becomes $r^2=1/25$ instead of $-1/5$. This is a test of the stated two implementations. Other instruments are not excluded.

## 5 · Evidence and limits

Written derivation with self-review. [triangles.py](triangles.py) enumerates all 1,024 deterministic orientations, reconstructs every face, checks all first, second and third products for the twelve solutions, solves every independent five-column system with every binary complement assignment, tests all menus of size four and five, and follows the synthesized tree on all twelve laws. It uses SymPy rational arithmetic. The five-cycle and surface arguments are independent of that enumeration. There is no Lean certification of the topology or adaptive optimum, and no claim of a new abstract design. The sixth sign is an inferred coordinate, never a new granted probe.

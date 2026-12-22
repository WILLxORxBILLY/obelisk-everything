# What forces otherness to compose?

The previous [recovery theorem](../relation/Count.lean) starts with an algebra and derives an observable balance. Here we reverse the argument. We supply only a finite table and two counting tests. A proof constructs the [existing Obelisk algebra](../identity/Identity.lean#L55) on the very same objects. No new objects are inserted.

A comparison $D(a,b)$ is a bit. Throughout, $D$ is symmetric and $D(a,a)=0$. A probe $t$ reads the entry $D(a,t)$. A positive pair has $D(a,b)=1$. A silent object answers zero everywhere. A proposed composition of $a,b$ is a row whose answers coincide with the disagreements between $a$ and $b$ at **every** probe.

## The Edge Parity Theorem

Suppose every two distinct rows agree on exactly half the probes. For a positive pair $a,b$, choose **any** third row $c$, including either endpoint. Count probes at which the three responses contain an even or an odd number of ones.

$$
\boxed{\text{Every such triple has even count at least odd count}
\quad\Longleftrightarrow\quad
\text{every pair has a unique composition}.}
$$

The forward implication includes pairs that never read one on each other. It derives the silent object. No group, charge labels, signs as physical data, sampling measure or law of evolution enters the hypotheses. The parity bound is an additional, testable condition. Its equivalence to closure is exactly why it cannot be treated as a derivation of closure from bare otherness.

[Lean equivalence](Criterion.lean) · [Construction on the original objects](CellFromParity.lean)

**Proof.** Write $n$ for the number of rows and set $h_a(t)=(-1)^{D(a,t)}$. This merely encodes zero by $+1$ and one by $-1$. Pair balance says $HH^{\mathsf T}=nI$. Symmetry gives the same identity on columns. Let

$$
s_c=\sum_t h_c(t),\qquad T_{abc}=\sum_t h_a(t)h_b(t)h_c(t).
$$

The latter is the even count minus the odd count. Once a silent row exists, orthogonality gives

$$
n h_a(t)h_b(t)=\sum_c T_{abc}h_c(t),\qquad
\sum_c T_{abc}=n.
$$

The second equation evaluates the first at silence. For a positive pair all coefficients are nonnegative. Dividing by $n$ gives a weighted average of signs equal to a sign at every probe. Every row with positive weight must therefore equal the desired product everywhere. Two such rows would violate orthogonality. This proves closure on positive pairs.

Suppose a negative $T_{abc}$ remains. Repeats and silence cannot produce one. By the cube count below there is a probe $w$ reading one on all three. Compose $a$ with $w$ and $b$ with $w$ to get $x,y$. Their product is unchanged because $h_w^2=1$. Yet $D(x,c)=D(a,c)\oplus D(w,c)=1$, since the original triple could contain no positive pair. Now $T_{xyc}=T_{abc}<0$ violates the very test we imposed. This proves the bound everywhere and hence every composition. Conversely, with composition, $T_{abc}$ is the inner product of two rows. It is zero or $n$.

## The Silent Profile Theorem

Under the same tests a nonempty table has a unique silent object, even though no row was marked as the origin. [Lean proof](Fourier.lean)

The repeated triple $a,b,b$ gives $s_a\ge0$ whenever $a$ has a neighbor. A row without neighbors already has sum $n$. For every positive pair,

$$
\sum_c s_c T_{abc}=n\sum_t h_a(t)h_b(t)=0.
$$

All summands are nonnegative. The term $c=b$ gives $s_a s_b=0$. Also $\sum_c s_c h_c(t)=n$ for every $t$, by column orthogonality. Pick $a$ with $s_a>0$. At $t=a$ every negative sign has zero weight, so $\sum_c s_c=n$. For every other $t$ the very same maximum is attained. Thus $h_a(t)=1$ everywhere. Orthogonality guarantees uniqueness.

The repetitions matter. On four names with all distinct pairs positive, pair balance holds and every distinct triple has even surplus two. Repeated triples have deficit two. There is no silence.

## The Two-Tetrahedra Theorem

Once a silent row is present, take any three distinct active rows. For each probe plot the three answers as a point $(i,j,k)$ in the unit cube. The number of probes at each corner is

$$
N_{ijk}=\frac{n+(-1)^{i+j+k} T_{abc}}{8}.
$$

Expand the product of the three single-bit indicator functions. Each linear term sums to zero by orthogonality to silence. Each quadratic term sums to zero by pair balance. Only the constant and triple terms remain. [Lean proof](Cube.lean)

The four even corners form a regular tetrahedron. So do the four odd corners. Each edge within a tetrahedron changes two bits. The squared distance is two. The geometry displays the three recorded bits and the lines join patterns of like parity. It makes no claim about physical space.

The parity bound is exactly $N_{111}\le n/8$ for a distinct active triple. With a silent object already given, it is therefore enough to count common positive witnesses on triples containing a positive pair. The only alternatives after closure are four occupied even corners or eight equally occupied corners.

## The Four-Charge Theorem

Start at any positive pair $a,b$ after the tests pass. Write $0=a+a$ and $c=a+b$. These four profiles are distinct. In probe order $a,b,c$ their readings are

| Object | Readings |
|---|---|
| $0$ | 000 |
| $a$ | 011 |
| $b$ | 101 |
| $c$ | 110 |

The three active objects compare positively in pairs. Every internally separating, composition-closed subsystem containing $a,b$ contains this entire cell. The four form such a subsystem themselves. This is the smallest **subsystem containing that edge**. Larger systems can contain many cells. [Lean proof](CellFromParity.lean) · [Cell identities](../witness/Cells.lean)

## The Two-Probe Theorem

A separate local result dispenses with finiteness, balance, and composition. Suppose there is at most one silent row. Suppose one object $a$ has two different positive neighbors $b,c$ and misses a different object $z\ne a$. Assume that no row differs from $a$ at more than two probes. These hypotheses already supply four names. They force the entire table on those names and rule out every additional name. [Lean proof](First.lean)

Each positive neighbor differs from $a$ at the two endpoints. It therefore agrees everywhere else. In particular $b,c$ see each other, and $z$ misses every neighbor of $a$. Comparing $z$ with $a$ permits at most two neighbors of $a$. Every nonneighbor other than $a$ already differs at $b,c$, so it is silent. There can be just one.

Dropping the negative neighbor allows a complete graph on five names. Dropping the second positive neighbor allows two disjoint edges. Duplicating silence breaks exhaustion. Raising the bound to three permits a complete graph on four names plus a silent object.

## The First Failure Theorem

**With a silent object, 36 is the smallest size at which exact pair balance permits a failure of composition.** The size classification below is a written proof. The division obstruction is [checked in Lean](CellFromParity.lean). The explicit examples are [checked by enumeration](audit.py).

**Construction.** Use the 36 pairs $(i,j)$ modulo six. Join different cells when they share a row, column or symbol $i+j\bmod 6$. Call this bit $A$. Each cell has 15 neighbors. Two adjacent cells have four common neighbors on their shared line and two more by crossing the other two directions. Two nonadjacent cells have six, one for every ordered choice of distinct directions. Hence any two rows differ at $15+15-2\cdot6=18$ probes. For $o=(0,0)$ set

$$
D(x,y)=A(x,y)\oplus A(x,o)\oplus A(o,y).
$$

This makes $o$ silent, preserves symmetry and the zero diagonal, and retains each half-distance because row differences are unchanged or complemented. Every pair therefore passes the previous margin test.

If $a,b$ are distinct active rows and a row $c$ represents their disagreement, choose any fourth active $d$ different from those three. The triple sum $T_{abd}$ equals the inner product of $c,d$, hence zero. The cube formula requires exactly $n/8$ probes at every corner. At 36 this is impossible. All 595 distinct active pairs fail composition. Every positive pair still has nine common positive neighbors, each making a triangle.

**Why no smaller example works.** For $n>1$ balance makes $n$ even. Symmetry gives $H^2=nI$ and the zero diagonal of $D$ gives $\operatorname{tr}(H)=n$. The eigenvalues are $\pm\sqrt n$, so their multiplicity difference equals $\sqrt n$. The only positive even squares below 36 are 4 and 16. A one-object table is closed. At four, each active object has two positive neighbors, giving the active triangle.

At sixteen, connect distinct active objects when their comparison is zero. Call this graph $G$. Each active row has eight ones and every pair of active rows shares four ones. Thus $G$ has degree six. Adjacent vertices have one common neighbor and nonadjacent vertices have three.

Fix $v$. Its six neighbors form three disjoint edges. Each of the eight remaining vertices chooses one endpoint on each edge, since it has three neighbors in this set and cannot choose both ends of an edge. Encode these choices as three bits. Endpoints on different edges have three common neighbors, including $v$. Consequently each prescribed pair of bits occurs twice. Multiplicities on adjacent cube corners sum to two. Either all eight occur once or one parity of four words occurs twice each.

Each outside vertex has three outside neighbors. For each chosen endpoint its edge to that endpoint has one common neighbor, necessarily outside. These three common neighbors must be distinct, as two adjacent outside vertices cannot share two chosen endpoints. Every outside edge therefore changes two bits and has its unique common neighbor among the endpoints. There can be no outside triangle. If all eight words occurred once, the distance-two edges would give two complete graphs on four vertices. This leaves four doublets. Between every two doublets the edges form a perfect matching. Label the three matchings from one doublet by opposite labels. Triangle avoidance forces the other three matchings also to join opposite labels. Thus the graph is unique up to relabeling. The two-plane binary determinant table in the audit has these parameters and is closed under row disagreement. This settles sixteen.

## The Triangle Limit Theorem

Even imposing a power-of-four size and testing every triangle can miss a failure. On 64 pairs of three-bit words let $\pi$ cycle $1,2,3$ and fix the other words. Set $f(u,v)=u\cdot\pi(v)$ over the binary field and $D(x,y)=f(x)\oplus f(y)\oplus f(x\oplus y)$. For rows with different second words, the row difference has a nonzero linear coefficient in the first probe word at every fixed second probe word. If the second words agree, permuting the second probe word gives a balanced nonconstant linear test. Thus all pairs are balanced and zero is silent.

All 5,376 triangles have nonnegative bias. Only 513 of 1,953 distinct active pairs compose. Rows 4, 39 and 1 give a triple with one positive edge and bias $-32$. [Full counts](audit.log)

## Verification and scope

Run **bash check.sh /path/to/obelisk-v6** from this directory using Lean 4.36.0 and a built Mathlib package. The local run used Mathlib revision fc4f59e577feb1a4956671bc04ac18aaaf8cd842. Five earlier Obelisk modules and six modules here compile with warnings as errors. [Lean log](check.log) · [Finite checks](audit.log)

The closest repository precedent for the sign calculation is ObeliskV6/Analysis/Memory/HadamardSylvester.lean, which proves row closure at order eight under normalization. Here the sign calculation gives an edge test at arbitrary finite order for a symmetric table with negative self-comparisons. The names in this note label results for this project. No literature priority claim is intended.

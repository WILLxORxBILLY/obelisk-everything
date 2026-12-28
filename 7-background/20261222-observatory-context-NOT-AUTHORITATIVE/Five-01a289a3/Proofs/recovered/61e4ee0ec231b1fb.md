# Why two different memory problems have the Petersen graph

On four bits there are **12** optimal active covers with arbitrary positive weights. All weights are forced to be 1/2. The covers come in six pairs. Each pair determines exactly one of the **six commuting Petersen menus** of [pair-memory/Menus.md](../../pair-memory/Menus.md) L15–27, L47–52 and L71–79.

The connection includes an invertible linear change of labels, with a dual change of offsets preserving the calibration table. No map preserving the original alternating form takes an active line to a commuting line. In particular, this correspondence does not make two anticommuting physical Paulis jointly measurable.

## Why twelve, even for arbitrary positive weights

Keep the normalization of [Weighted.md](Weighted.md). The total line weight is five. No line can have unit weight. Otherwise its plane U is excluded from the remaining support. With W its orthogonal complement, the nine points having both components nonzero require total incident weight nine. A disjoint active line has at most two such points since three would give pairing 1+1=0. Remaining mass four can supply at most eight.

Every point must therefore be used at least twice. Ten lines have exactly 30 incidences, forcing degree two at all fifteen points. To count the possibilities, represent the symplectic four-space as even subsets of six symbols modulo complements. The dot product is alternating on even vectors and has the all-ones vector as its full radical. On the quotient it is nondegenerate. The fifteen nonzero labels are the edges of the complete graph on six symbols. Addition is symmetric difference modulo complements. Two intersecting edges have pairing one, so active triples are exactly triangles. Inactive triples are perfect matchings.

Choose one symbol. The triangles through it select a graph on the other five symbols. Each vertex has degree two, so this graph is a pentagon. Exactly five triangles remain. They must cover the five pentagon sides once more and the five diagonals twice. Each triangle contains at most two diagonals, since the diagonals themselves form a pentagon. All five triangles must therefore use two diagonals. There are exactly five such choices, one for each pair of consecutive diagonals. Together they meet the requirements. This gives (5−1)!/2=12 covers. Permutations fixing the chosen symbol act transitively on the pentagons and preserve the form.

## Why the six commuting menus

A commuting ten-line family of point degree two leaves five commuting lines partitioning the points, since each point lies on three commuting lines. There are six such spreads. To see this, choose an ordered pair of disjoint commuting lines. There are 15 choices for the first and 8 for the second, since the first meets six others. Use dual bases on their complementary isotropic planes. A further line disjoint from both is the graph of an invertible symmetric two-by-two binary matrix. The four options, shown by rows, are

    01/10     10/01     11/10     01/11.

Only the final three have all pairwise differences invertible. They complete the spread uniquely. Thus there are 15·8/(5·4)=6 spreads. Dual basis changes give transitivity on the spreads.

## Three families of ten in one geometry

Use paired coordinates and the order-three map T with basis images 4,8,5,10, as in the [linear case](README.md). It satisfies T²+T+I=0, is self-adjoint for B and obeys B(x,Tx)=0 for every x. Introduce the forms

    C(x,y)=B(x,Ty),       D(x,y)=B(x,T²y)=B(x,y)+C(x,y).

All three forms are alternating and nondegenerate. A line on which two vanish also makes the third vanish. These common lines are precisely the five orbits of T, denoted S. Indeed the common kernel in y of B(x,y) and C(x,y) for fixed nonzero x has dimension two and contains x and Tx.

Every remaining line makes exactly one of B,C,D vanish. There are ten each. Denote the three families by P,A,A′ in that order. P consists of the commuting lines outside S. The other two are disjoint active covers. Every point lies on two lines of each family. T cycles P→A→A′→P. For a line L in A one has B(Tx,y)=C(x,y)=0 for all x,y in L, so T(L) is **precisely its B-orthogonal complement**. This polarity exchanges A and A′. It fixes each commuting line.

There is no ambiguity in recovering the three forms. A nonzero alternating form annihilating A must be C. At each nonzero x the two lines of A through x span the three-space perpendicular to x under C. The proposed form evaluated at x must therefore be a scalar multiple of C(x,−). For any two distinct nonzero x,y those two C-functionals are independent. Linearity at x+y makes their scalar factors equal. The common scalar is one. This argument also applies to the other two families.

All twelve active covers are equivalent under transformations preserving B by the pentagon argument. Thus the pairing by orthogonal complements gives six pairs. The association with the commuting menu P is equivariant under those transformations and reaches all six commuting complements by transitivity on spreads. It is a bijection on pairs.

## Why the graph is Petersen and the weights are fixed

Regard T as multiplication by a root of u²+u+1 in the four-element field. The space is then two-dimensional over that field and the five lines in S are its five one-dimensional directions. Any other binary line meets three different directions. For each choice of three directions there are exactly three binary lines meeting them. In the first direction choose one of the three nonzero x. There is a unique y in the second direction such that x+y is in the third, by direct decomposition into the second and third directions. Applying T cycles the three choices, so each of P,A,A′ realizes every three-direction set exactly once.

Two lines in the same family sharing a point x cannot share a second direction. Their span is the perpendicular space of x under the family's form. A second direction lying in that span would be a common isotropic plane perpendicular to x. It equals its own perpendicular, so it would contain x, which is impossible. Thus intersecting lines have just one common direction. Their complementary two-element direction sets are disjoint. Each line meets three others in its family, one at each point, and each two-element set has three disjoint partners. Hence adjacency is exactly disjointness of two-subsets of five elements. This is the Petersen graph.

At every edge, the two incident line weights sum to one. The Petersen graph is connected and contains a cycle of length five. Alternating a weight and its complement around that cycle forces weight 1/2, and connectivity propagates it. This proves uniqueness even among arbitrary positive real weights.

## Explicit transfer for the saved witness

The first ten triples of [weighted.json](weighted.json) form A. T² sends A to P. Composing with a symplectic change of basis takes P to the exact representative in [Menus.md](../../pair-memory/Menus.md) L75–79. For integer labels 1,2,4,8 in that order the two maps have basis images

    detector labels L     5  14   1   2
    calibration offsets K 4  12   5  14

The image of A in hexadecimal is

    189  1CD  246  28A  347  3CF  5AF  5BE  6BD  79E.

The relation B(Lx,Kd)=B(x,d) holds for all x,d. Since L preserves XOR and equality, the calibrated sign table and the requested product equations transfer **if** one allows the two different relabelings and imposes the same abstract detector conditions. The earlier menu theorem charges a common local detector dimension with exact calibration at all offsets. The weighted cover theorem counts settings for a uniform error mixture. Their resource costs measure different tasks.

Run **python3 -B petersen.py**. It checks all 184,756 subsets of ten active lines and all 3,003 subsets of ten commuting lines for double coverage, enumerates the 720 symplectic maps, and checks the three forms, polarity, Petersen isomorphism, and offset calibration for all twelve active covers. [petersen.json](petersen.json) records each certificate. Masks encode upper-triangular form entries in order 01,02,03,12,13,23, least significant first. For the displayed witness the masks are 33,44,13 for B,C,D.

# B · The second axis and the real minimum

## Theorem 21.2

On [the six mounted lists](../17/Construction.md), assign an arbitrary real orthogonal matrix of positive common dimension to each directed hit. Use the same matrix in every chart containing that step, with inverse on reversal. Require return $-I$ on every commissioned square as a map on the entire input space. **The least dimension is eight.** The lower bound uses only charge zero. This is a computer-assisted proof. In particular the choices of real angles may be irrational. There is no faithfulness, finite image, chart flag or regularity hypothesis.

[Divisibility](../17/Dimension.md) leaves only four below eight. The eight-dimensional action is explicit on both charges. For actor $x$ at grade $t$ use [the existing table](../17/settings.json) and send basis vector $e_p$ to $(-1)^{y_x\cdot p+f_x\cdot t}e_{p+x_x}$ on the eight three-bit indices. The [upper check](../17/upper.py) verifies inverses and every ordered test. Hence the work below is an impossibility proof in dimension four.

## 1. From actual comparisons to a finite first projection

Use the [algorithm, 32 words and history](../19/Sources.md) and [prior handoff](../20/Handoff.md). At each pair take otherness of the two columns. Keep the turn only on a hit. Its charge change is $1+1=0$ in the binary field. Compare the two legal orders on the same input, keeping the intermediate grade. The endpoints coincide. The commissioned negative square prescribes opposite maps. Composing either result with any common reversible suffix preserves this distinction on nonzero inputs. This is stronger than inequality at a chosen vector. The negative sign is an input to this theorem.

Keep exactly the 1,195 pairs on 70 actors. On charge zero there are 135 nonzero grades, 2,520 undirected edges, seven unused edges and 11,950 squares. Work in path order throughout. [Orientation](../18/Spin.md) permits two unit quaternion lifts per edge, unique as a pair up to simultaneous sign. Individual square products are central and their signs multiply to minus. Nine legal interchanges force linked triangle returns to anticommute as real maps.

By [the product proof](../18/Product.md) and [20.1](../20/Exclusion.md), 5,888 of 6,142 ordered product signatures have already failed. [21.1](Rounding.md) now allows us to use a first projection with tags $k_x$ in the binary plane on **all active edges**, even in the remaining 254. Its positive-direction lifts can be taken to be $i^{k_{x,0}}j^{k_{x,1}}$, transferring signs to the second lift. Write $[a,b]=a_0 b_1+a_1 b_0$ and encode a tag by low bit plus twice high bit.

Fix the two-element side with character length in this projection. Its ten triangle tags are 1. The opposite high bits are the ten periods of a nonzero character $B$. The surface on the fixed side is zero. For ranks one and one, $B$ is nonconstant, the opposite surface in this slot is one, and the second slot has a two-element group there with character $1+B$ on triangles. Thus where $B=1$ a product placement in the second slot is identity in projection. For ranks one and zero, $B$ is all ones and both opposite surface bits must be tried.

Set the two four-edge stars to zero by a grade-linear gauge. On the opposite side let $b_0,\ldots,b_5$ be the other six pair tags in lexicographic order. The surface is
$$[b_0,b_5]+[b_1,b_4]+[b_2,b_3].$$
Indeed orient each pair replacement by smaller letter to larger independently of spectator. Opposite occurrences in a disjoint replacement square are inverse, leaving the commutator. The fifteen squares use each edge twice in total incidence, so changes of lift signs cancel in the total. Only three partitions avoiding the root can contribute. The low bit at the first high-one triangle can be set to zero by a shear fixing 1.

[The sector code](sector.py) uses the two letter permutation groups of [20](../20/geometry.py). All 1,440 actions preserve the actual menu. With fixed core we also sort the five mixed rows. To see the symmetry in this gauge, apply the linear low-bit functional zero at the core root and one at each of the other four letters, zero on the residual span. The assignment respects the unique dependency on either list. It makes all core pair tags 1 and toggles the nonroot mixed rows. Now core permutations simply permute rows. Sort on ten high then ten transformed low bits, and return to star gauge. This is independent of the residual permutation used to fix $B$. A recorded survivor can cover its re-gauged orbit under valid letter permutations and the shear. Such an orbit is removed from the enumeration **for subsequent testing**.

## 2. Necessary tests on the unrestricted slot

For triangle $a$ write $z_a=\sum_{x\in a}k_x$. At a link $a,b$ the second lifts anticommute precisely when $R_{ab}=1+[z_a,z_b]=1$. Anticommuting unit quaternions are pure imaginary with perpendicular lines. Commuting pure units are parallel. A unit commuting with two anticommuting units is scalar. These follow by the scalar and cross product formula.

Carry by rebasing on an edge of the triangle, or by three actual exchanges across an edge commissioned with all its actors. Conjugation, inversion and sign preserve both scalar and pure status. [The component checks](../20/geometry.py) ensure every neighbor and every mutually linked pair of neighbors is present somewhere **in each component**. Thus one incident anticommutation forces pure throughout. The analogous scalar rule uses a linked pair of neighbors. This explains the global forced-pure flag in the sector test, including why it is forbidden at the product identities above. The code also keeps separate visibility and pure flags on the 385 components. On the 1,105 tetrahedral tuples three scalar faces force the fourth scalar, and two scalar faces force equal pure status of the other two. The proof by cancellation is below.

At one grade any subset with $z_a\in\{0,j\}$ for fixed nonzero $j$ must admit real three-dimensional lines perpendicular at its links. Isolated members may choose any line. Each [old](../20/sets.json) and [additional](lines.json) forbidden template and every newly learned one is checked at an actual grade using [the common perpendicular recursion](../18/Local.md) before symmetry expansion. This recursion only certifies contradictions.

**Guarded phase test.** For a forced pure $a$, restrict to the component reachable from its chosen occurrence by external slides. By [the cylinder argument](../20/Cylinder.md), in axis coordinates the second lifts are $\exp(i\pi t_e)j^{d_x}$ with $d_x=1+[z_a,k_x]$. This also works at $z_a=0$. For a signed circuit let $s_x$ mean the two occurrences of $x$ have equal traversal signs. With the signed prefix matrix of [A](Rounding.md) the necessary row is

$$
(A_d t)_f=1+[k_x,k_y]+\sum_{u=x,y}s_u(d_u+[k_u\ne0])\pmod 2 .
$$

The first lift contributes the commutator and each unreversed square. In the second lift the total exponent of $j$ is twice the sum of the equal-direction bits weighted by $d$, up to sign on the individual terms. Choose $q=z_a$ or 1 when zero. Guard on the triangle tag, pure flag and $u_x=[q,k_x]$. Take $l_x$ to be the low bit when $q$ is odd, otherwise the high bit. Then the cross term is $u_x l_y+u_y l_x$ and nonzero status is $u_x+(1+u_x)l_x$. Thus the right side is affine on the guard. Delete tree angles, apply [integer row operations](../20/angles.cpp), and impose the resulting parity requirements at zero rows only. The 32-bit flags allow 31 actors plus constant. Larger tests may be skipped. Omitted necessary tests enlarge the search.

| Fixed side | Opposite pattern | Surface | Case numbers | Recorded for the next test |
|---|---|---:|---|---:|
| Core | Nonconstant | 1 | [0–13](core.log) | 0 |
| Residual | Nonconstant | 1 | [15,16,18,19](residual.log), [17](s17.log) | 8 |
| Core | All ones | 0 or 1 | [14](z14.log), [14](s14.log) | 0 |
| Residual | All ones | 0 or 1 | [20](z20.log), [20](s20.log) | 80 |

Each run ends at UNSAT after the recorded representatives are set aside. The 88 counts are tag assignments modulo the recorded blocking operations. They are not counts of product signatures.

## 3. Tetrahedral transfer of directions and angles

Take an actual grade $t$ and hitting actors $x,y,w$ with pairwise sums also actors. The four grades $t,t+x,t+y,t+w$ are joined by the six hits. Use only tested occurrences. Choose a temporary vertex gauge making the three radial second lifts identity. The three incident face returns, oriented cyclically around the outer edges, are just the chords $U,V,W$. The opposite return based at the first outer vertex is $UVW$. This proves the scalar and pure rules of §2 by cyclic permutation and inversion. In particular, if the opposite and one incident face are scalar, the two remaining pure lines at the center coincide.

[Based merging](finalrays.py) uses exactly those equalities and the actual links at grade 6. In all eight cases of sector 17, [90 or 92 merged vertices](rays.log) give a common-perpendicular contradiction. This disposes of all 248 two-rank-one records.

**Four pure faces.** Now $\operatorname{Re}(UVW)=-\det(U,V,W)=0$, identifying pure quaternions with vectors. Thus the incident lines lie in a plane, possibly degenerately. Also
$$|\operatorname{Re}(UV)|=|\operatorname{Re}((UVW)W^{-1})|.$$
This identifies absolute inner products of the face pairs meeting opposite edges. The right pair must be compared at the common outer vertex. In this radial gauge the incident face has the same line there. Cycling gives all three identifications. Carrying two triangles together along a genuine edge preserves their absolute inner product as well. There is no inferred parallelism between unrelated frames.

[The direction test](planes.py) therefore joins entries of the absolute Gram tables indexed by grade and pair of pure occurrences. The two distinguished class codes 0 and 1 mean **parallel** and **perpendicular**, respectively, corresponding to absolute products 1 and 0. Equal rays have identical comparison rows. Two independent rays have a unique normal line. Within a planar triple two lines perpendicular to the third must coincide. A normal to two lines of the triple is normal to the third or the first two coincide. These rules justify every propagation in the array pass. In particular that last disjunction cannot be shortened at a collapsed span.

For each relevant absolute product keep two Boolean predicates for the two distinguished values. Both may be false. Apply the same implications as clauses, including the disjunction that two common normals coincide or the original pair does. Subsets of indices and lazy additions only weaken this necessary system. The only decisive SAT answer used is UNSAT. No finite list of permitted intermediate angles enters the proof.

[Orbit replay](orbits.py) collapses the 80 assignments to twenty sets of four by triangle tags up to simultaneous permutation of the three nonzero values and a menu symmetry. All tags here are nonzero. The direction argument uses only the induced link tests and incidence geometry. [Coverage](coverage.py) checks each explicit transformation. [Free word cancellation](words.py) independently eliminates forty assignments by central signed relators, free inverses, cyclic rotation, substitution of a uniquely occurring letter and binary sign elimination. Each scalar occurrence gets its own unknown sign. This extra filter supplies convenient representatives. **The proof does not require its exclusions.** The [40 runs](planes.log) include 37 direct failures and three inconclusive entries. The failures cover [19 whole classes](coverage.log), including the class of row 23. The other two inconclusive entries are in class 58.

## 4. The missing line is forced by a failed split

In row 28 of [the representative file](remaining.txt) there are 70 scalar and 200 forced pure triangle names. The latter all have tag 1. Take the [forty listed names](axis40.py), using zero-based lexicographic indices in the 270 actor triangles. Ask for **any grade** at which two present members have different lines. At each grade compare the first present member to every other. After identifications there are 126 parallel predicates including the trivial diagonal. Add a single disjunction of their negations. This is the negation of simultaneous agreement, so a single split anywhere suffices to pass it.

[The run](axis40.log) gives UNSAT after 45 refinements with 99,948 Boolean variables. It uses the rules of §3, including agreement of the two comparison predicates under a parallel identification. These forty names were selected from a provisional direction assignment. The disjunctive refutation removes any dependence on selecting that assignment as a solution.

**Gluing lemma.** If a family of pure returns agrees in line wherever jointly visible, and every active edge carries at least one family member, then the full second transport preserves a line field. Indeed at each endpoint use the common line, and on each edge take the witness transported along that edge. It identifies the two chosen lines. The name need not stay the same at the next step. The [verifier](axis40.py) checks all 2,513 active edges. This is the point where a local equality becomes a global transport restriction.

The argument transfers to all four assignments by their verified maps. Choose an orientation for the line at each vertex. The sign character $d$ is flat and has an actor representative zero on the eight stars. It sums to zero on the 70 scalar names and the forty aligned names. It sums to one on 130 further pure names linked to the family, since a half turn about a perpendicular axis reverses this line. No condition on the other thirty is needed. [Binary elimination](finish.py) checks rank 61 on 62 unknowns and constructs both solutions for each assignment. In particular the core periods are zero and the residual periods are length. Consequently [A's integer criterion](Rounding.md) could also be applied to this factor, since its zero-period loops have commuting lifts. Two signed quaternion-unit factors would give signed permutations, excluded in [17](../17/Four.md).

## 5. A direct finish over the real angles

Retain the actual second angles instead. Use the same signed phase equation from §2 now on the whole graph, with one of the two forced orientation characters. [Eight integer dependencies](relations.json) settle all combinations. For each weighted set of squares, every signed edge coefficient vanishes over the integers while the weighted right side is odd. This gives $0=1$ modulo two. It is essential to cancel before reducing modulo two.

| Representative in sector 20 | First twist, faces / weighted sign | Second twist, faces / weighted sign |
|---|---:|---:|
| 58 | 6 / −1 | 718 / 117 |
| 70 | 6 / −1 | 6 / 1 |
| 72 | 164 / −1 | 6 / 1 |
| 73 | 6 / −3 | 6 / −1 |

[Direct replay](finish.py) checks the full columns including tree edges. [Independent expansion](formal.py) multiplies the first lifts by a quaternion table and counts signed powers of $j$ in the second. [Lean](SignedSums.lean) checks the resulting 1,241 column sums and eight odd residues. The certificates use only these finite data after the line reduction. Their supports are upper bounds. Removing a nonzero row exposes its four edge terms. [Search](find.py) gives one way to recover the weights by integer elimination following the earlier recovery schedule.

This exhausts the last six constant records and proves the theorem. The product admits dimension four in isolation. The obstruction lives in extending the same actions through all the commissioned continuations. No measurement of a spin factor, probability law or physical implementation is supplied by this proof.

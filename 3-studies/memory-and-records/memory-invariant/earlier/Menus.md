# The Six Petersen Exceptions Theorem

[Open the 3D explorer](explorer.html) · [Theorem index](Theorems.md) · [Finite certificates](menus.log) · [Check the enumeration](menus.py)

There are fifteen compatible triples on two Obelisk charge cells. Require exact reuse on any subset. Out of all 32,768 subsets, exactly six require a common budget of three qubits per station. They are precisely the Petersen configurations. Removing **any** one of their ten triples cuts the cost to two qubits. Adding **any** one of the five omitted triples raises it to four.

| Selected triples | Number of selections | Minimum common local dimension | Qubits per station |
|---|---:|---:|---:|
| No grid and no Petersen configuration | 28,626 | 4 | 2 |
| Exactly a Petersen configuration | 6 | 8 | 3 |
| A grid, or a Petersen configuration with anything added | 4,136 | 16 | 4 |

The dimension is the smallest D such that **both** local spaces have dimension at most D. The proof rules out dimensions 5, 6 and 7 for the middle case. It also rules out dimensions 9 through 15 in the last case. It does not claim separate lower bounds of eight if the other station has unbounded capacity.

## Contract and labels

Keep the [one-question contract](Quantum.md) exactly. All sixteen offsets use the same two families of local binary detectors. The sources can be arbitrary mixed states, one per offset. All shared resources count and the stations cannot communicate. For every x,y,d in the four-bit space the expected product of the answer signs is

    [x = y] (−1)^B(x,d).

The neutral label always answers +1. The two bits in each cell give its alternating comparison, summed across cells modulo two. Labels 0 through F in hexadecimal correspond to two Pauli letters in the order I,X,Z,Y in each base-four digit. The letters are coordinates. The lower bounds allow arbitrary quantum detectors.

A line is a triple {x,y,x+y} of distinct nonzero labels with B(x,y)=0. A menu is a set of these lines. At offset zero the left station must give two answers for any selected line, and the right station can challenge either answer or their product, exactly as in [the audit](Audit.md). Each selected line therefore forces

    Aₓ Aᵧ = Aᵧ Aₓ = A_{x+y}

on the left support at offset zero. Conversely these operator equations on that support suffice, using the joint spectral measurement. The argument in [Quantum §D](Quantum.md) works one line at a time. Each A squares to identity there. These operators, including identity, are orthonormal for the state inner product. The right has the same properties, with multiplication transferred in reverse order.

## The Grid Saturation Theorem

Six appropriately placed lines already force the full dimension of sixteen. No five lines suffice.

Arrange the following nine distinct labels in a square. Take the three rows and three columns.

    1  4  5
    8  2  A
    9  6  F

Call the upper left four operators a,b,c,d in reading order. The row and column equations imply cross commutations a with b,c and d with b,c. The two expressions for the lower right give (ab)(cd)=(ac)(bd), so b and c commute by cancellation. Also (ab)(cd)=(cd)(ab) by the last column, forcing a and d to commute as well. Thus all nine operators and identity commute. The four corner generators used here have independent labels.

The ten labels including zero occupy more than half the sixteen-element space, so every nonzero vector is the sum of two distinct labels from this set. Every nonempty product of the four generators therefore has zero expectation by orthogonality. Expanding the joint spectral projector for any of the sixteen simultaneous sign assignments gives probability 1/16. All sixteen mutually orthogonal sectors must exist. This proves the lower bound on each station. Classical profiles attain it.

This argument applies under every comparison-preserving linear change of labels. The enumeration below finds exactly ten images of this six-line grid. It also gives a two-qubit construction for every menu of five or fewer lines.

## The Signed Menu Theorem

Two qubits suffice whenever a fixed assignment of signs to the fifteen two-qubit tensor Paulis makes every selected product positive. Apply those signs at both stations. Equation (1) is unchanged, and the chosen lines permit exact joint readout. The orthogonality of sixteen observables implies local dimension at least four.

To decide sign feasibility, take a binary variable per label. On each selected line their three-bit sum must equal the original sign bit of its Pauli product. A binary linear system is inconsistent exactly when some sum of rows has zero left side and right side one. Thus look for a subset of lines in which every label has even incidence, with an odd number of negative products. In the entire fifteen-line geometry there are exactly sixteen such subsets. Ten are the grids. Six are Petersen configurations. The code checks all subsets and all detector signs independently.

In a Petersen configuration each label belongs to exactly two selected lines. Regard the ten lines as vertices joined by the fifteen labels they share. The resulting graph is the Petersen graph. The other five lines partition the labels into disjoint triples, a spread. A binary contradiction for a particular Pauli representation is insufficient for a quantum dimension bound. The next arguments treat unrestricted devices.

## The Seven-Dimension Exclusion Theorem

Fix a Petersen menu. Suppose both dimensions are at most seven. We prove impossibility even for mixed states.

**1. Match irreducible blocks across the two stations.** Restrict each station to the joint span of the supports of its marginals over all sixteen offsets. The saturation argument of [Quantum §A](Quantum.md) shows each marginal support reduces the corresponding single observables. They are involutions on the total used space. Indeed, each support vector is fixed by the appropriately signed product, so the marginal is invariant under conjugation by the local observable, which squares to identity on the marginal range.

Decompose the two finite-dimensional observable algebras into irreducible blocks. In a pure component at offset d, the coefficient matrix S of the bipartite vector satisfies

    Aₓ S = χₓ(d) S Cₓᵀ    for every x.

On any pair of irreducible summands the restricted matrix is zero or gives unitary equivalence after a scalar rescaling. This follows because S*S and SS* commute with the corresponding families. Thus only equivalent blocks of equal size can pair, with the right operators transposed and twisted by the indicated signs. At every d the participating left blocks of sizes aᵢ must satisfy Σ aᵢ² ≥ 16 by orthogonality. The same holds on the right. Counting repeated blocks separately only weakens this necessary bound.

**2. A large block has to work at all offsets.** If every left block has size ≤3 then some size-three block must participate at every offset, since otherwise Σ aᵢ² ≤ 2·7. There are at most two such blocks per side. A fixed left and right pair of odd size can pair at only one offset. Otherwise the same irreducible family is equivalent to itself with a nonzero sign twist. A label changing sign then contradicts the determinant in odd dimension. Four pairs cannot cover sixteen offsets.

So a block of size a≥4 exists on the left. It is unique and the other sizes sum to at most three. It must participate for every d, and there is exactly one possible right block of its size. In particular it obeys every required line equation at d=0. Its marginal there has full support in that block by the nonzero intertwiner.

**3. The block size must be four.** Comparing its equivalences at d and zero gives unitaries U_d on the block conjugating each Aₓ to χₓ(d)Aₓ. Products U_d U_e agree with U_{d+e} up to a scalar by irreducibility. Each U_d for d nonzero has trace zero because some Aₓ conjugates it to its negative. The U's can be phased to square to identity. Their commutators are signs forming an alternating bilinear form, possibly degenerate. Choose independent d,e with commuting lifts. Such e exists in the kernel of the commutator functional of d, of dimension at least three. The three operators U_d, U_e, U_d U_e are traceless. The four joint eigenspaces therefore have dimension a/4 each. Of 4,5,6,7 only four is possible.

**4. The last block is impossible.** In dimension four the sixteen restricted Aₓ already form a basis, since each has its own character under conjugation by the U's. Products have the character of the sum, so AₓAᵧ is proportional to A_{x+y}. Their commutator signs give an alternating form K. It is nondegenerate since only scalars commute with a full matrix basis. For the ten required lines, K must vanish on their pairs. Of all 64 alternating forms on four bits, only zero and B satisfy those ten equations, as checked in `forms()`. Therefore K=B. By choosing a symplectic basis the Aₓ are the ordinary two-qubit Paulis up to simultaneous unitary conjugacy and individual signs, as proved in [Quantum §C](Quantum.md). That contradicts the Petersen sign obstruction. This rules out every common dimension below eight.

## The Three-Qubit Lift Theorem

Use the representative with zero-based line mask 14174 in [menus.json](menus.json). In hexadecimal its ten triples are

    189  1CD  246  28A  347  3CF  5AF  5BE  6BD  79E

These strings name labels, not operator products evaluated in order. The following table gives an explicit encoding. Entries in the two numeric rows are decimal, read as three base-four digits for tensor Paulis.

    label    0   1   2   3   4   5   6   7   8   9   A   B   C   D   E   F
    F        0  39  41  34  61  16  20  31  46   9   7   6  53  18  22  23
    T        0  24  58  34  21  13  47  55  32  56  26   2  53  45  15  23

Use Sₓ=P_{F(x)} with signs reversed only for labels 1 and 2. The left measures Sₓᵀ and the right Sᵧ. Prepare (I⊗P_{T(d)})Φ₈ on three Bell pairs. The integer checks show F is injective, B₆(F(x),T(d))=B₄(x,d), and SₓSᵧ=S_z on every selected triple. The trace calculation of [Quantum §B](Quantum.md) then proves the entire requested table, including marginals. The code independently checks all 4,096 moments with complex matrices. This encoding preserves the requested products and need not preserve joins outside the menu.

## The Eleventh Line Theorem

Add 145 to the displayed Petersen representative. The resulting eleven lines force dimension sixteen at both stations even though they contain no six-line grid.

Here is a finite certificate. A word means a product of operators. Replace two adjacent letters by the third letter of any selected triple, reverse that step, or swap two letters on such a triple. Each move holds as an operator identity. These ten paths establish pairwise commutation of generators 1,4,8,2,C. The checker validates every step.

    41 14
    81 18
    21 289 287E 2875B A75B A741B A31B A31D6 A3C6 A3C42 AF42 542 12
    C1 1C
    84 826 82DB 82D5E AD5E AD14E AC4E AC479 AC39 AC318 AF18 518 48
    24 42
    C4 C37 C39E C395B F95B F914B F84B F846D F82D F821C FA1C 51C 4C
    28 82
    C8 C2A C64A CDB4A 1B4A 1B45F 1B54F 1E4F 1E43C 1E7C 19C 8C
    C2 C64 C651 CDB51 1B51 1B5DC 15BDC 156C 46C 2C

Closing these five generators under the eleven lines gives all fifteen labels. Thus every observable commutes and the sixteen orthogonal observables require dimension at least sixteen. This argument transfers to the right station by synchronization at offset zero. [Lean certificates](Menus.lean) check the operator swaps for the representative grid, and both generation and complete commutation for the representative eleven lines. The finite relabeling and dimension calculations are separate.

## Exhaustion and scope

[menus.py](menus.py) enumerates all 720 symplectic basis changes. The representative orbits have sizes 10, 6 and 30 for the grid, Petersen and Petersen-plus-one cases. The last orbit is exactly all six Petersen sets with one of five omitted lines added. Every grid has exactly two lines outside each Petersen set. Any forbidden subset is therefore a grid, a Petersen set or contains one of them. The program checks membership on all 32,768 menus, verifies the counts by number of lines, and separately constructs the sign-feasible subsets. [Replay output](menus.log)

The geometry and parity mechanisms have substantial prior art. See [two-qubit contextuality](https://www.nature.com/articles/s41598-022-13079-3), [contextuality degree and spread removal](https://arxiv.org/abs/2305.10225) and [graph incidence groups](https://www.numdam.org/item/10.5802/alco.292.pdf). The question here imposes exact single-question calibration at **every offset**, plus reuse at offset zero. The lower bound excluding dimensions five through seven uses the offset quantifier essentially. The result concerns a common local dimension budget for this contract. Publication priority is unresolved. The all-size arguments are written mathematics supported by finite certificates. The new classification is not fully formalized in Lean.

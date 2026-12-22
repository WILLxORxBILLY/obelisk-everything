# The price of recovering a past

[Grand synthesis](Synthesis.md) · [Interactive witnesses](Atlas.html) · [Audit](Method.md)

The following are deductions and finite calculations from the five-session synthesis. They use the explicit hypotheses below. The new arguments have executable certificates and written proofs. They have not been formalized in Lean. “Exact” refers to the stated finite problem and accounting convention.

## 1. The full fixed-dihedral sector

T082 introduced a uniform update. On a simple, undirected graph on 19 vertices let $F$ connect distinct nonadjacent vertices exactly when their number of common neighbors is positive and even. Let $G$ accept that update if the full permutation groups of the input and proposed output agree, and otherwise keep the input. Equality means precisely the same permutations on the named vertices. This is the guarded rule throughout this section. The comparison with T083 is restricted to simple graphs with zero diagonal.

Fix the 38 permutations $i\mapsto \pm i+b$ on $\mathbb Z/19$. They form $D$. Consider **every graph whose automorphism group equals D**. There are 504. Both the domain and image here concern labelled graphs. The mechanism selecting the sector, computing the update and testing the guard is supplied. The encoder cost below charges only extra information retained about the old graph.

### Why 512 candidates suffice, including for predecessors

A graph fixed by all translations is determined by nine bits. Bit $j-1$ states whether differences $\pm j$ are edges, $1\le j\le9$. All 512 such graphs are fixed by D. Moreover $G$ preserves the exact stabilizer on every input. Hence **any predecessor of a graph in our sector must be one of those 512**, even if the search initially allows arbitrary labelled simple graphs.

Here are checkable upper and lower certificates for the classification. Give ordered vertex pairs one of three colors for equality, edge and nonedge. Refine each color by adjoining the multiset of two colors along all two-step paths through the 19 possible intermediate vertices. Every automorphism preserves each round by induction. Translation and inversion allow us to compute with differences. For 504 masks the procedure distinguishes all ten undirected distance classes including zero. Thus every automorphism preserves the distance-one 19-cycle, so belongs to D. For the remaining eight masks a multiplication $i\mapsto ji$ with $2\le j\le9$ preserves the graph. This is outside D. The two checks agree on every mask. In particular the guard on our 504 inputs accepts precisely when the proposed output lies in the same sector. [Classifier and two implementations of F](sector.py) · [All 512 native rows](receipts/circulants.json)

**A concrete beginning.** The graph with positive spacings $\{6,7,8\}$ is in the sector. Its proposed successor has spacings $\{1,2,4\}$ and is in the sector too. No raw image among all 512 equals $\{6,7,8\}$. The only way that a rejected proposal could produce this graph would be for the graph itself to stay fixed. Its proposal is accepted and different. It has no predecessor under G on the full simple-graph domain. This is stronger than failing to have a predecessor on a selected trajectory. The unguarded F on noncirculant inputs is a separate question.

### Exact losses

| Updates | Labelled images | Shapes | Largest fibre | Minimum arbitrary tag bits | Minimum fixed affine bits | Minimum fixed raw bits |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 504 | 56 | 1 | 0 | 0 | 0 |
| 1 | 180 | 20 | 17 | 5 | 6 | 9 |
| 2 | 144 | 16 | 32 | 5 | 9 | 9 |
| 3 and later | 135 | 15 | 33 | 6 | 9 | 9 |

Here the encoder sees the nine original bits once. The decoder sees the tag and the entire graph at the stated time. The tag is fixed across all graphs at that horizon. A raw tag selects coordinates. An affine tag selects XORs with optional constants. An unrestricted tag may compute any function. A decoder is free unless explicitly charged. The image stabilizes after three updates and G permutes the surviving image, so the fibres stay the same thereafter. The one-step histogram includes 324 absent outputs, 108 singleton fibres, 36 of size two, 18 of size four, nine of size eleven and nine of size seventeen. [Mapping](sector.json) · [Native quotient](receipts/sector.json) · [Horizon calculations](joint.json)

The shape count is exact. An isomorphism between two graphs with automorphism group D normalizes D. Its order-19 translation subgroup is characteristic, so conjugating the translation by one gives translation by a fixed nonzero multiplier. Therefore the isomorphism is $i\mapsto ai+b$. Modulo D this is an action of order nine, free on the sector by the very definition of the stabilizer. The map G commutes with these transformations. Each occupied shape includes exactly nine labelled members. Each source shape maps bijectively to its image shape. The counts and fibre sizes follow. In particular the restricted shape map has 36 predecessor-free shapes, eleven fixed shapes and two cycles of length two on its eventual image.

**Why these bits are necessary.** An unrestricted label must separate the members of each fibre and the same labels may be reused between fibres. For affine tags form the set of nonzero differences $x\oplus y$ of distinct inputs with identical images. The kernel must avoid this set. After one step 429 differences are prohibited. Among the other 82 nonzero vectors there are exactly 82 lines, 210 planes, 12 three-spaces and no four-space. The enumeration starts at zero and adjoins a vector only when the entire new coset is allowed. Taking the new vector larger than every existing vector loses no subspace, since an echelon basis can be ordered by increasing leading bit. A valid six-reading panel has masks $12,23,33,68,135,263$. Each individual coordinate direction is prohibited, so all nine raw bits are needed. After two steps all 511 directions are prohibited. [Subspace enumeration](joint.py) · [One-step receipt](receipts/lost-1.json) · [Two-step receipt](receipts/lost-2.json)

## 2. Exactly two signed crossings close the first gap

With free constants, XOR and fan-out, count each AND as one fixed-axis signed crossing. The encoder receives only the nine old edge bits. It cannot read the new graph as an additional free input. **The minimum cost of a five-bit recovery tag after one update is two ANDs.** Six bits cost zero and four bits are impossible, at any cost.

Write $p_m(x)$ for the parity of the old bits selected by decimal mask $m$, with step one the low bit. Keep

$$
(p_{417},p_{210},p_{308},p_{456},\;
 ((p_{40}p_{264})\oplus p_{288})p_{30}\oplus p_{27}).
$$

The frozen Boolean compiler evaluates these five outputs on all 504 inputs. Each pair consisting of the current graph and tag uniquely identifies the old graph. The finite decoder was compiled and applied on every occupied record. Its outputs index the sorted list of 504 source masks. This is a shared circuit, including the same fifth bit on every fibre. [Actual circuit](receipts/two-crossings.json) · [Actual decoder](receipts/joint-decoder.json)

**Lower bound.** Any one-AND circuit has outputs of the form $Ax+b+v\,q(x)$ with $q$ a product of affine bits. If $v=0$ the affine result above applies. Otherwise an invertible change of output coordinates moves the single nonlinear direction to the fifth coordinate. The first four affine rows must have rank four. A rank of at most three plus one more bit would give at most 16 records on the 17-member fibre. Constants on the four rows play no role.

Enumerate the four-dimensional row spaces in nine bits by reduced echelon form. There are $\prod_{i=0}^3(512-2^i)/(16-2^i)=3,309,747$. Retain a row space only if no fibre of the graph plus those four readings has three members. Exactly **60** pass. For each survivor a certificate lists an odd number of pairs $(x_i,y_i)$ agreeing on G and the four readings. For every square-free monomial $m$ of degree at most two,

$$
\bigoplus_i [m(x_i)\oplus m(y_i)]=0.
$$

Constants cancel automatically. If a quadratic fifth reading separated each pair, the same XOR would be one. This contradiction even permits an arbitrary polynomial of degree at most two on that last coordinate. Two crossings attain the bound with a cubic. The argument does not assume that every five-bit tag must present four affine readings. That normalization follows specifically from the budget of one AND.

[Forward enumeration](capacity.cjs) · [60 row spaces](cap4.json) · [Odd-pair witnesses](duals.json) · [Independent reverse-pivot verifier](verify.cjs) · [Circuit search](degree.py)

This is an instance of P039's shared construction problem. The dual depends on the proposed free subspace. A single fixed pair could never defeat every choice of parity. Across two steps the complete difference set also gives a simple bound. In an encoder with $w$ outputs and $k$ ANDs, at most $w+2k$ free linear input forms are needed, one for each output and each gate operand after separating the earlier gate terms. A common nonzero kernel vector would make every gate and output identical by induction for inputs differing by that vector. Therefore $w+2k\ge9$ from step two on. This bound alone does not give a matching two-step construction.

## 3. A different price for reconstructing the graph

In T080 we fix the known output Q, two five-cycles. The eleven allowed inputs consist of a pair of pentagrams and ten decagons. This time the encoder is free affine wiring on the old 45 edge coordinates, and the **decoder** is charged for reproducing all 45 of them.

| Width | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|
| Encoder ANDs | 0 | 0 | 0 | 0 | 0 | 0 |
| Minimum decoder ANDs | 5 | 4 | 3 | 2 | 1 | 0 |

The affine dimension including the constant is ten. Starting with $w$ stored bits and the constant, each product adds at most one direction. The [construction and proof](Weave-formation.md) attain that bound by storing some of the five product readings in advance as affine expressions in the old edge columns. If relabelings preserving Q must act affinely on the tag, the faithful independent rotations of the two rings require at least eight bits. Eight cross-edge coordinates attain it, with a single AND reconstructing the indicator of the split predecessor. [Native eight-bit circuit](receipts/equivariant.json)

## 4. Reversible time and symmetry

The independent-command theorem in [the dynamics weave](Weave-dynamics.md) counts physical states needed by a permutation executor with fixed readout, initialized for every visible start, correct for every word of length at most $h$. For one map the answer is $|X|+h(|X|-|FX|)$. Thus the guarded dihedral sector needs **$504+324h$** states. T080's twelve-graph closed family needs $12+10h$. For a two-state interface with two possible reset commands, the independent command menu needs $2^{h+1}$ states. [Reproducible checks of 4,476 command menus and horizons](extensions.py)

**Further deduction with symmetry.** Let a finite group act on X, let F be equivariant, and now require initialization and fixed readout to be equivariant and the executor permutation to commute with the action. Let $B$ be the set of labels with no predecessor having exactly their stabilizer. The exact price for one map is
$$
N_h=|X|+h|B|.
$$

To see necessity, initialization is injective and equivariant, so its values have precisely the source stabilizers. These cannot change along a physical permutation commuting with the group. Count the backwards physical iterates of each initialized deficient label $x\in B$, for times one through $h$. They must be disjoint from the initialized set. If $p^{-j}i(x)=i(y)$, then $F^j(y)=x$ with equal stabilizers at both ends. By equivariance the stabilizers are nested along the visible path, so the penultimate stabilizer also equals the final one. The last step contradicts $x\in B$. Two such backward iterates for different times cannot coincide, by cancellation and the same argument. Equal times separate by injectivity. This proves the bound.

For attainment, choose one same-stabilizer predecessor for each orbit of labels outside B and extend the choice equivariantly. This specifies an equivariant partial injection with range $X\setminus B$. It is a union of cycles and paths, including isolated points as paths. Paths begin precisely at B. At each path end append $h$ fresh states labelled by the next $h$ visible iterates of that end. Close each extended path into a cycle. The group transports entire paths and their fresh states by position. This is well defined because the selected arrows preserve stabilizers. The artificial closing edge is never used before the deadline from an original start. This proves equality.

For a concrete difference, let a swap exchange a and b and fix c,d. Send a and b to c, c to d and d to d. The ordinary deficit is two, but c has no same-stabilizer predecessor, so the equivariant deficit is three. The prices are $4+2h$ and $4+3h$. T082's guarded map preserves all stabilizers, hence the ordinary and equivariant prices agree there. Permutation implementation costs here exclude a clock-dependent decoder or an uncounted external record.

## 5. Two different reductions from 56 to 20

R017's 56 likelihood monomials of three draws from six signed letters span a 20-dimensional rational polynomial space. The graph calculation above also gives 56 shapes and 20 image shapes. A coincidence of both numbers still fails to identify the reductions.

Linearize the graph update by sending a basis vector for a shape to the basis vector of its image. Its kernel contains a difference of two basis vectors. Conversely the 56 polynomial columns are pairwise distinct even under the single prime-numerator calibration in R019. More strongly, all 27,720 triples are independent over the rationals, witnessed by rank three modulo 101 on their integer coefficient vectors. Four columns are dependent, for instance $x^2 x+x^2(1-x)=x^2 y+x^2(1-y)$. Thus the smallest nonzero dependence uses two columns on the graph side and four on the likelihood side. No permutation and rescaling of the source columns with invertible output coordinates intertwines these two maps. This leaves abstract changes of basis mixing source objects unconstrained. [Exact rank computation](joint.py) · [Original 56-word and production-rule comparison](R/READ.md)

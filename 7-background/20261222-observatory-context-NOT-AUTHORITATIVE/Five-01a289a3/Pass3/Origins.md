# Which eight generated the 136?

O061 ends with a specific question. Can a completed population recover its generating distinctions from internal relations alone? For its own two eight-site examples we can answer that question exactly. **There are 789,626,880 different original eight-element subsets of one and the same named completed population** under the promise that the original induced relation was one of those two graphs. Each generates the entire population. The original graph type takes one supplementary bit. The old first probe as an actual member takes eight. The original subset takes thirty.

The distinction between *the role of the probe* and *which charge occupied it* is essential. The two original graphs have the same abstract forced first role, so that role costs zero extra bits under this promise. An assertion that every form of orientation requires one bit would already be too strong.

## 1. Build both origins in the same space

Use O061's order of vertices from zero through seven. The two symmetric adjacency matrices have decimal row masks
$$
 A=(30,241,97,33,3,14,6,2),\qquad
 B=(30,241,49,17,111,22,18,2).
$$
For either matrix $M$ over the binary field, let
$$
 b(x,y)=x^{\mathsf T}My,\qquad
 q(x)=\sum_i x_i+\sum_{i<j} M_{ij}x_ix_j.
$$
Polarizing $q$ gives $b$. A basis vector has $q=1$. The sum of two such vectors with pairing one also has $q=1$, since $1+1+1=1$ in the field. Start with the eight coordinate vectors. At each round keep the old population and add the sum of every positive pair. This implements the positive-third reply law, with row addition against every candidate. The form is nonsingular in both cases, so there is no radical ambiguity.

The [exact enumeration](origins.py) on 256 vectors gives

| Seed | Edges | Initial | Round 1 | Round 2 | Round 3 | Round 4 | All $q=1$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 11 | 8 | 19 | 56 | 131 | 136 | 136 |
| B | 13 | 8 | 21 | 60 | 131 | 136 | 136 |

Both close to the entire level set. Every charge there has 72 neighbors. O061's two-round theorem concerns destruction of strict nonempty implication. Saturating a population takes a different number of rounds.

Agreement of counts would be weak evidence of identification. Here is an actual collision. In A coordinates write vectors as binary masks, with the first coordinate the least significant bit. The original A seed consists of the powers of two through 128. For the B seed take the following ordered columns:
$$
 (1,\ 36,\ 34,\ 46,\ 2,\ 70,\ 18,\ 139).
$$
They form a basis, have the same quadratic values as the B basis, and pair according to B. The map carrying the B basis to these columns therefore transports every quadratic value and every pairing. The checker tests every vector and all 65,536 ordered pairs. The two closures in these coordinates are equal point by point. Even a device allowed to inspect **every** present comparison has identical input in the two cases. Their original edge counts differ. The old optimal second probe after a negative reply had role 3 in A and 2 in B.

## 2. Exhaust the possible origins

Take an ordered copy of A inside the completed population. Its Gram matrix is nonsingular, so the eight vectors form a basis. The linear map from the standard seed to that basis preserves all pairings and all eight quadratic values. Expanding the quadratic expression shows it preserves $q$ everywhere. Conversely every linear isometry gives a generating copy. This argument also applies to B after the explicit transport. It places **every** eligible copy in one of two orbits, with no assumption that a general graph automorphism is linear.

Count the isometries by constructing a basis from three mutually orthogonal hyperbolic pairs and one anisotropic plane. In dimension $d$, choose a nonzero vector $a$ of value zero. Exactly $2^{d-1}$ vectors pair to one with $a$, and translation by $a$ flips their quadratic value. Thus $2^{d-2}$ give an eligible value-zero partner. The pair spans a nondegenerate plane, leaving an orthogonal complement. If its number of zeros is $z'$, including zero itself, the original zero count is
$$
 z=3z'+(2^{d-2}-z')=2z'+2^{d-2}.
$$
It starts at $256-136=120$ and successively becomes 28, 6, 1. The last plane has all three nonzero vectors of value one. Any ordered distinct two form its basis. Every such full basis has the same quadratic table and is the image of any fixed one under exactly one isometry. Hence the count is
$$
 119\cdot64\cdot27\cdot16\cdot5\cdot4\cdot6=394{,}813{,}440 .
$$
Each original eight-site graph is rigid, as follows from its implication order or by checking all $8!$ permutations. Thus no two isometries give the same unordered copy of either seed. The two types cannot overlap because they have different edge counts. Doubling gives 789,626,880. The checker computes the factors without enumerating hundreds of millions of sets.

## 3. Restore only what the future actually asks

Every original root can move to every member of the completion. For two value-one vectors with pairing one the transvection along their sum exchanges them and preserves $q$. Indeed $x\mapsto x+b(x,z)z$ changes the value by $b(x,z)(q(z)+1)=0$ for $q(z)=1$. The graph is connected because every component would need at least 73 of the 136 vertices. Composing exchanges along a path gives transitivity. Exactly $789{,}626{,}880/136=5{,}806{,}080$ possible seeds therefore share each specified first probe.

| Demand after completion | Alternatives | Fixed binary bits |
|---|---:|---:|
| Abstract forced first role | 1 | 0 |
| Which of A and B, or the old negative-branch role | 2 | 1 |
| Which completed charge was first | 136 | 8 |
| Type and actual old first charge | 272 | 9 |
| Whole original subset if the actual first charge is free | 5,806,080 | 23 |
| Whole original subset | 789,626,880 | 30 |

The lower bound in each row is the pigeonhole principle on a common present. An unrestricted encoder with access to the initial seed before replacement writes the index of the desired answer. For all possible later membership questions, distinct subsets differ on at least one question, so the last row applies even if only one question will be asked. Exact single-system quantum preparations also need mutually orthogonal supports for those different answer profiles. The [access integration](bridges/Access.md) proves the dimension statement. A physical mechanism that writes or preserves the index needs its own construction.

The bit for A versus B can be obtained from the old pair $(3,4)$ in role coordinates, as checked by the [native two-case repair](receipts/origins.json). It does not locate the actual old probe. The naming convention, the promise on the origins, and access before the overwrite determine which row applies. If only the abstract seed up to relabeling is wanted, the 30-bit conclusion would be wrong.

The unmarked completed relation therefore loses generating information. This answers O061's recovery question within the stated model. It leaves the last question of that session intact. Which interaction physically obliges the system to retain a particular orientation? The construction allows future use of the closed relation alone with no such obligation.

[Calculations](origins.log) · [Otherness audit](audits/O.md) · [Source turns](data/O.txt)

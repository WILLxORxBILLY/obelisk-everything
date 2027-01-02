# B · No orientation twist and no discrete frame solution

## Theorem 3 · Every active edge can be oriented consistently

First gauge the spanning tree to identity. Ignore the seven unused edges. By [the determinant argument in 17](../17/Dimension.md) the determinant signs are flat bits on edges and sum to zero on each triple of pairwise linked loops. Indeed the product of three such maps commutes with them and its negative-one eigenspace is even dimensional. [Binary elimination](arena.py) gives 69 free flat coordinates including the seven unused ones, with rank 61 of these triple sums. Removing unused coordinates leaves only zero or $D$ of support 828. Every linked triangle period vanishes on $D$.

Identify oriented four-space with the quaternions. Use unit quaternions $(l,r)$ acting by $v\mapsto l v r^{-1}$. This covers $SO(4)$ with kernel the simultaneous signs. To see surjectivity, first match the image of 1 by left multiplication, then realize a rotation of the imaginary subspace by conjugation, using the half-angle unit quaternion. Quaternion conjugation on four-space reverses orientation and interchanges the two factors. Thus for general edges use pairs extended by this swap. The two lifts of $-I$ are $(-1,1)$ and $(1,-1)$. Their labels are exchanged by a reversed orientation.

Pick one lift per edge, with inverse on reversal. At the **smallest numerical grade of each square**, record which lift occurs, as a bit $b_f$. Starting at another corner changes the bit by the determinant along a connecting path. Reversing the circuit leaves the bit unchanged. For any triple of pairwise commissioned actors hitting a target there is an eight-vertex cube. Independence follows since the sum of two orthogonal charge-one vectors has charge zero. Transport all six face products to the cube origin. They multiply to identity with the usual boundary orientations. For example gauge a tree of the cube to identity. Every edge is then orientation preserving by flatness, all face products central, and one may cancel internal edges by peeling the six faces of the boundary sphere. Each of the two possible face lifts is self-inverse. Consequently
$$\sum_{f\subset C} b_f=\sum_{f\subset C} D(\text{origin to minimum of }f)\pmod 2$$
in the nonzero branch. Changing the origin adds the same bit six times.

[Elimination](cubes.py) on 17,055 cubes has rank 8,770 before augmentation. In [460 selected cubes](cubes.json) all 1,296 distinct face variables occur evenly, with multiplicities two, four and six on 1,215, 78 and three faces respectively. The right side sums to one. [Independent reconstruction](verifycube.py) checks every cube edge, changes orientation gauge and repeats with all four sorted face-corner conventions. The zero character gives zero each time. Hence $D$ cannot occur as the determinant. This does not prohibit using $D$ to multiply four-dimensional maps by scalar signs, which have positive determinant.

## Theorem 4 · A forbidden exact frame system

Project an oriented map to the two rotations of imaginary three-space by conjugation in the two factors. This forgets only the overall sign. Fix orthonormal coordinate axes in each three-space. Let $O$ be the 24 proper signed axis permutations, and $K$ the four diagonal rotations in $O$. The quotient $O/K$ permutes three axis lines.

On the **ordinary subcomplex** there are 11,935 squares. Keep those linked triangle circuits whose three edges are ordinary, 28,680 based records. There is no oriented controller on this subcomplex with all edge projections in $O$ and all kept triangle projections in $K$, in both factors. No equality of the two frame permutations is required.

### Reducing axis permutations

Gauge the tree to identity inside the allowed group. In each factor the $S_3$ projection is trivial on the squares and kept triangles. Its parity is thus zero or $D$, by the ordinary flat dimension 62 and kept triangle rank 61. For completeness write $S_3=C_3\rtimes C_2$. If reflection parity is $d$, the translation contributed by a forward edge is its ternary variable times $(-1)^{\text{prefix parity}}$. Reverse edges instead subtract after updating parity. Set the sums to zero. [The verifier](frames.py) finds nullity zero at parity zero, one at $D$. In the latter case the three global conjugates of a fixed reflection assignment exhaust the possibilities. Normalize to one fixed transposition raised to $D$.

If the transposition occurs in a factor, represent its coset by a half turn swapping the first two axes, so it squares to identity. On $K$ in binary additive notation it acts by $1+N$, where $N^2=0$ and image and kernel coincide in a line. In coordinates $N(u,v)=(v,0)$. The group law for tags and twist is
$$(w,d)(z,h)=(w+z+dNz,d+h).$$
Use multiplication in path order, taking inverses of the column maps if needed. The lower bit $v$ is flat and vanishes on the tree, so it is $\lambda(V_e)$ using the flat vectors from 17 restricted to ordinary edges. These span the full 62-dimensional space of assignments, as checked by rank.

For each square the upper equation is
$$\sum u_e+\lambda\left(\sum d_e V_e\right)=0,$$
with $d_e$ the running $D$ before a forward edge or after a reverse edge. Eliminating upper bits leaves rank 60. At grade 6, 139 kept triangle vectors reduce to zero by those rows. Their lower bit therefore vanishes, and their projections in this factor are confined to a common two-element subgroup. Its quaternion lifts commute.

The link graph of these 139 loops has no orthogonal line assignment in three-space by the [23-node test](frames.log) of Part A. Yet their linked pairs must now all anticommute in the other quaternion factor. Indeed the lifted commutator is one of the two lifts of $-I$. Anticommuting unit quaternions are pure imaginary with perpendicular axes, as follows by adding their two products and comparing scalar and imaginary parts. This would give the excluded line assignment. Thus neither factor can have a twist.

### Passing back to the prior contradiction

The inverse image of $K\times K$ in $SO(4)$ consists of left and right quaternion units up to signs. In the basis $1,i,j,k$ these are signed permutations. More specifically they are exactly the 32 signed two-bit Pauli maps from [17, Part C](../17/Four.md). Their index changes are translations on the Klein four group, and their sign patterns have even weight, hence are affine. The orders agree.

One must check that deleting ten edges did not remove the prior obstruction. Every ordinary flat tag coordinate extends to the full graph by the rank comparison above. Fix the same 69 flat coordinates as in 17. Treat pair commutators and squares as formal binary variables and eliminate all central edge signs as in [17, section 3](../17/Four.md). The affine row ranks for the full, ordinary and combined systems are all 802, in the same coordinates. Consequently any ordinary Pauli solution would give full tags admitting a full central correction. There is no requirement that its central bits extend the original choices. The [1,240-case exclusion](../17/exclude.py) forbids such tags. This completes the proof.

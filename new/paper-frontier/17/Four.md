# C · Excluding every four-index signed permutation

## Theorem 3

There is no common four-index controller on charge zero. This is a computer-assisted proof. The two delicate points are eliminating noncommuting changes of the index frame, and letting the surviving shifts and characters depend on the **whole transition**, even when many edges have the same actor.

### 1. Reduce the possible frame changes

Label the four indices by two bits. Every permutation is affine since the invertible affine group has order $4\cdot6=24$. Every sign function is a polynomial of degree at most two. Modulo the normal signed Pauli subgroup
$$P(x,y,k):(p,s)\longmapsto(p+x,s+y\cdot p+k)$$
the group is $S_3\times C_2$. The factors record the linear part on the two bits and the quadratic coefficient of the sign. The latter is the parity of the four sign bits and adds under any permutation. The parity of the linear part equals the parity of the index permutation, since translations are even.

Use a separate change of signed coordinates at each vertex to make tree edges identity. Set unused edges to identity as they occur in no square. On any three pairwise anticommuting signed permutations, both parities sum to zero. This small group fact is checked by [enumeration](perm.py) of 192 representatives up to overall sign and all 296 unordered anticommuting triples. Hence both parities vanish on each linked triangle by the binary inference in Part B. A linked loop has trace zero by anticommutation. Its index permutation cannot be a three-cycle since that gives one fixed index and trace $\pm1$. Thus the full quotient is trivial on linked triangles.

After the 61 triple relations, seven unused coordinates and tree gauge, a parity column can only be zero or one specified column $D$ of weight 828. The [rank and flatness checks](lower.py) verify independence of the seven unused directions and exhibit nonzero $D$ with zero periods on all relevant loops. Let the two parity columns be $\alpha D,\beta D$.

To exclude a hidden order-three part, write $S_3=C_3\rtimes C_2$. For a path with accumulated reflection parity $d_0$, a forward edge contributes $(-1)^{d_0}z_e$ to the ternary coordinate, then changes the parity. On reversal change parity first and subtract the corresponding term. Impose zero around squares and all linked triangles, fixing tree and unused coordinates. [Elimination modulo three](lower.py) gives nullities zero for $\alpha=0$ and one for $\alpha=1$. In the second case constant conjugation by the three rotations of a pure reflection solution already gives three distinct solutions. Consequently a common conjugation removes the ternary part. By choosing the reflection basis, the only remaining quotient change is represented on edge $e$ by $R^{D_e}$ with
$$R(p_0,p_1,s)=(p_0,p_1+\alpha p_0,s+\beta p_0p_1).$$

### 2. The sole possible twist is impossible

Forget the central sign temporarily. The Pauli subgroup becomes the four-bit additive space of tags $v=(x,y)$ with commutator
$$[v,w]=x\cdot y_w+x_w\cdot y.$$
Conjugation by $R$ acts on tags as $1+N$. Direct substitution gives the increments
$$Nv=(0,\ \alpha x_0,\ \alpha y_1+\beta x_1+\alpha\beta x_0,\ \beta x_0)$$
in order $x_0,x_1,y_0,y_1$. For each nonzero $(\alpha,\beta)$ this has rank two, $N^2=0$, and image equal to kernel, an isotropic plane. Choose a basis in two pairs so $N(u,v)=(v,0)$ in block notation.

Write projective maps as tag followed in group notation by the corresponding power of the twist. Use traversal order for multiplication, equivalently use the inverses of the usual column maps in a forward product. The semidirect product law is $(w,d)(z,h)=(w+(1+dN)z,d+h)$. In each block coordinate the lower bit $v_e$ is flat. Hence $v_e=\lambda(V_e)$ for a functional $\lambda$. The upper bit $u_e$ must obey on each square
$$\sum_{e\text{ on face}} u_e+\lambda\left(\sum_{e\text{ on face}}d_e V_e\right)=0.$$
Here $d_e$ is the running sum of $D$ before the edge for a forward occurrence, after the edge for a reverse occurrence. This incorporates the inverse. The upper bit on a tree edge is zero. Eliminating upper bits leaves 60 independent rows on $\lambda$.

At grade 6, the triangles $(1,162,163)$ and $(7,32,39)$ are linked. For **both**, the period vector belongs to these 60 rows' span. [The reduction](lower.py) checks both inclusions. Thus their lower bits vanish in both coordinates. Their quotient is trivial and their tags lie in the isotropic plane, so the signed maps commute. They must anticommute. This excludes all three nonzero twists in a single test.

### 3. The remaining central sign problem

We have derived Pauli form from arbitrary signed permutations. Each edge now has a flat four-bit tag, so assign an arbitrary four-bit value $w_i$ to every one of the 69 free coordinates. The edge tag is their sum with coefficients $V_e$. Work in the [supplied basis](basis.json), whose rank and first twelve vectors are checked. A product representing the edge is the ordered product of signed lifts of $w_i$ for set bits of the rebased vector, times an independent central bit $k_e$. This allows every possible sign, including both choices of a zero tag.

For masks $a,b$ of two consecutive products, the extra central bit is
$$L(a,b)=\sum_{i>j}a_i b_j [w_i,w_j]+\sum_i a_i b_i q(w_i),\qquad q(x,y)=x\cdot y.$$
Crossing factors accounts for the first term and squaring for the second. Reversal adds $L(b,b)$. Traverse each square with prefix mask $a$ initially zero. Sum $k_e+L(a,b)$ for each edge, adding the reversal term where needed and updating $a$ by $b$. Set this sum equal to one. The terminal mask is zero. Tree signs may be taken zero. Treat the pairings and squares as formal bits for now. Eliminating signs gives **802 independent binary conditions**. This step is exact for specified tags.

### 4. Two five-letter palettes

For each triple of core letters take its three pair sums as a triangle. Do likewise on the residual letters. All cross pairs of triangles are compatible. For the loop period use a base grade where the triangle is linked to one of the opposite family. The [finite checks](lower.py) give a unique period vector per triangle on these placements, and the four triangles of every tetrahedron sum to zero. The first six triples in each family contain letter zero of that family. Their twelve period vectors begin our basis. Thus one may record the ten triangle tags as sums around a complete five-vertex graph with root edges zero and the six other edges carrying these six basis tags.

Each core tag pairs to one with each residual tag. In each family, writing the six root-triangle tags in lexicographic order as $b_0,\ldots,b_5$, one also has
$$[b_0,b_5]+[b_1,b_4]+[b_2,b_3]=1.$$
These equations are verified directly by reducing the affine rows against the 802 conditions. In particular no assumption that different spectators have identical transition settings enters this step.

Let the spans have dimensions $u,v$. Each is at least two by the last identity. The differences within the first palette span dimension $u-1$ since every member evaluates to one against a fixed opposite tag. They annihilate the opposite span, hence $u+v\le5$. One span is a nondegenerate plane. Its palette has exactly two possible values, since it lies on an affine line excluding zero. By a symplectic change of coordinates choose these values as 1 and 4, with the low two bits the shift. The other palette lies in $\{5,7,13,15\}$.

Swapping 1 and 4 and arbitrarily permuting the three values other than 5 on the other side are independent symplectic moves on the plane and its orthogonal complement. Also any permutation of the core and any permutation of the residual letters preserving the early three-set act on the panels. Thus [the generator](palettes.py) enumerates both choices of plane, assigns all six root tags, filters by the displayed identity, reconstructs all ten triangles and removes equivalent patterns. These permutations preserve the distinguished placement rule for triangle periods. They need not preserve a particular tree gauge. The resulting 124 representatives suffice.

A symplectic change need not preserve the quadratic square. Its transported refinement is $q(w)+\ell\cdot w$. Exactly ten candidate masks remain since the original has ten zeros and translating $q$ by the symplectic dual of $\ell$ either preserves that count or exchanges it with six. Retain all $\ell$ for which the dot product of their two halves is zero. Dropping this adjustment would invalidate the exclusion.

### 5. Finite contradiction

For each of the 1,240 cases substitute the twelve fixed tags in the 802 equations. [The verifier](exclude.py) represents each remaining coordinate by four independent bits. Expand over the binary field with $x^2=x$. Temporarily regard distinct quadratic monomials as separate unknowns and eliminate them first. A row $1=0$ excludes the case. Substitute all resulting affine relations into the **original** polynomials and repeat. If progress stops, choose one bit by trial elimination, then recurse on both values. This is an exhaustive disjunction. The score affects only the order. The program accepts no undecided leaf.

[The transcript](lower.log) shows a maximum depth of two binary splits. Every case ends in a contradiction. Together with Part B this excludes every smaller positive index count than eight. The real orthogonal result in Part B alone leaves dimension four open for unrestricted orthogonal actions. This last exclusion uses the discrete group.

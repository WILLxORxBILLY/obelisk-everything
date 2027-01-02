# Three charged wires cannot share a Hilbert Gram matrix

**Source implication, conditional on an instance of Charges.** One may give up linear gates, equivariance of the embedding, finite dimension, even all unspecified cross-context pairings. The remaining specified pairings already have no common Hilbert realization. This is a consequence of the gln signature, consistent with its use of lattice flags. It is not a flaw in gln. We also solve the associated best approximation problem for the precise relaxation below.

## Extraction

Use [ChargedBits/Defs, 10–32](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/Foundations/ChargedBits/Defs.lean#L10-L32) and the [source ledger](Audit.md). Choose three wires. Other labels are zero and other wires untouched. Write T for the flag of their indicator, and start with three flags of individual indicators. Their pairing matrix is the identity, each pairs to 1 with T and T pairs to 3 with itself. Every reversible binary linear change g on those wires fixes T by gate_q. It acts on the flag levels by a rank- and meet-preserving automorphism (gate_one, gate_mul, inverse gate, Emb.rk_eq and Hom.map_inf). Thus simultaneous transport preserves pairings. Indeed the joint law is specified by ranks of intersections of levels. See Flag/Defs and Flag/Map. Only this simultaneous invariance is used.

Let $V=\mathbb F_2^3$. Index labels by pairs
$$P=\{(x,f):x\in V,\ f\in V^*,\ f(x)=1\}.$$
Transport the first individual flag by any g taking the first vector and dual vector to $(x,f)$, acting on functionals contragrediently. This gives a well-defined flag $Q_{x,f}$. Two choices differ on the right by a map fixing the first coordinate and acting only on the other two. Such a gate fixes the first flag by gate_q on the complementary pair. Wire permutations carry the first flag to the other two by move_q. Hence each unordered basis B yields three labels $(x,x_B^*)$ for $x\in B$ with the same local pairings as the original three and the *same* T. Distinct labels need not be assumed distinct flags. There are $7\cdot4=28$ labels and $7\cdot6\cdot4/6=28$ bases.

## Exact obstruction

Suppose one can assign a vector $v_p$ to each label and t to T, preserving just these local pairings. In each basis the vectors are orthonormal and
$$\left\|\sum_{p\in B}v_p-t\right\|^2=3+3-6=0.$$
Here and below membership uses the three dual-labeled columns of B. Complex vectors can be realified. In matrix form $Mv=\mathbf1 t$, with M the basis-by-label incidence.

**Inverse certificate.** Set $A_{(x,f),B}=1$ if both the coordinates of x in B and the values of f on B have odd weight, zero otherwise. Then
$$AM=J+2I,\qquad M^{-1}=\tfrac12 A-\tfrac16 J,$$
where J is all ones. For a direct count fix column $(w,g)$. The three bases containing that column consist of w and two of the three nonzero vectors of $\ker g$. Their other vectors sum to the omitted nonzero d. Their duals on the plane sum to the unique nonzero functional $d^*$ killing d. Write $x=aw+u,\ f=bg+h$ with $h(w)=0$ and $g(u)=0$. Then $ab+h(u)=1$. The parity tests are $h(d)=1+b$ and $d^*(u)=1+a$. If $a=b=1$, then $h(u)=0$. All three d work if $u=h=0$, otherwise exactly one works, the nonzero vector on the line specified by u or by the kernel of h. Otherwise $h(u)=1$, so u and the nonzero kernel vector of h are distinct. The three d give the three patterns $(1,0),(0,1),(1,1)$ once each. This proves the first identity. Each column of M sums to three, yielding the inverse.

Consequently all $v_p=t/3$, contradicting even one orthonormal triple. Every symmetric completion of the local Gram data has a negative eigenvalue. This includes the actual matrix of flag pairings on these labels whenever the source structure is supplied. A learning system that exactly preserves local Euclidean dot products cannot identify these repeated tokens across all frames in one ordinary Euclidean feature table.

**Sharp linear certificate size.** To force equality of the first and second original charges by the basis-sum equations alone, exactly 18 of the 28 equations are necessary and sufficient. The difference of those two inverse rows has nine positive halves, nine negative halves and ten zeros. This can be checked from the two parity tests or [Incidence.lean](Incidence.lean) and [incidence.py](incidence.py). The coefficients are unique since M is invertible. Omitting any required equation allows a scalar counterassignment by applying the inverse to its unit residual with t zero. This minimality concerns the linear equations alone. It places no lower bound on other proofs using positivity. Lean checks the resulting 18-equation implication over commutative rings up to multiplication by two. It does not formalize the extraction from gln.

**Threshold.** With two wires there is even an ordinary equivariant realization of the charge *pairing and symmetry* fragment. Take the two coordinate vectors, extend labels linearly, and let even permutations of the four strings act trivially and odd ones swap the vectors. Single flips are even, the wire swap is odd, and every gate fixes the uniform sum. One wire is immediate. This makes the three-wire obstruction sharp for that fragment. It says nothing about constructing the entire World.

## Sharp distortion under a specified relaxation

Retain orthonormality on every triple and $\|t\|=\sqrt3$. Allow the 28 cross-pairings with t to vary, with no other constraints. The largest achievable minimum real overlap is exactly
$$c_*=\sqrt{\frac{3(3-\lambda)}{9-\lambda}}=0.9803732570\ldots,\qquad\lambda=3-2\sqrt2.$$
Thus the optimal maximum absolute error from the target 1 is $1-c_*$. The relaxation does not require a representation of all Boolean gates.

Here is the finite spectral step, reproducible by integer multiplication in [incidence.py](incidence.py). For $H=M^\top M$, $D=(H-9I)(H-4I)(H-I)$,
$$ D\ne0,\qquad D((H-3I)^2-8I)=0.$$
To reproduce, enumerate nonzero three-bit integers, use parity of bitwise intersection for evaluation, take increasing triples with nonzero XOR and fill a column if x belongs and f evaluates to one exactly once. The symmetric integer matrix is diagonalizable. Both irrational roots occur by rational conjugacy. Thus its minimum eigenvalue is $\lambda$.

Let m be the squared norm of the mean of the 28 vectors. Average squared triple-sum norms equal 3. Centering the vectors and using the least eigenvalue gives
$$3-9m\ \ge\ \lambda(1-m).$$
Cauchy–Schwarz bounds even the average overlap by $\sqrt{3m}$. This proves the upper bound.

For equality let $z_p$ be the normalized projections of the standard basis onto the least eigenspace. The orthogonal projector commutes with the transitive action of $\mathrm{GL}(3,2)$, so the projected norms are equal and nonzero. Their mean is zero since the constants have eigenvalue 9. Every ordered pair of distinct labels from one basis is equivalent under the same group. Thus its common inner product r satisfies $3+6r=\lambda$ by averaging squared triple sums. With e a fresh unit vector set
$$m=(3-\lambda)/(9-\lambda),\qquad v_p=\sqrt m\, e+\sqrt{1-m}\,z_p,\qquad t=\sqrt3\,e.$$
Then $m+(1-m)r=0$ and all overlaps equal the upper bound. This also constructs an optimal seven-dimensional table if the least eigenspace has dimension six. To check the dimension, the 9 eigenspace is simple by connectivity (or row reduction), and the traces of H and its square are 84 and 420 respectively (distinct columns occur together at most once). With equal multiplicities for the irrational roots these give multiplicities 1,8,7,6,6 for $9,4,1,3\pm2\sqrt2$. No minimum embedding dimension is claimed.

The earlier [dimension obstruction](Charges.md) still applies after dropping the uniform-sum rule. It cannot detect this stronger impossibility. For Obelisk, keeping the frame as part of the record permits separate exact triples. Dropping the frame while retaining shared charge identities and every local dot product fails already on these three wires.

## Prior art and exact identification

**The core barycentric obstruction is established mathematics.** [Hendrik Van Maldeghem, *Ten Exceptional Geometries from Trivalent Distance Regular Graphs*, Annals of Combinatorics 6 (2002), §4.3 and Lemma 3.1](https://cage.ugent.be/~hvm/artikels/116.pdf) explicitly identifies the Coxeter neighborhood geometry, its full incidence rank 28 and its lack of a real barycentric embedding. Subtracting t/3 from each vector is exactly the barycentric problem.

Here is a dictionary. Each label is a Fano point and the nonincident line ker f. Associate each basis with the sum of its three vectors and the sum of their duals. These sums evaluate to 1 against each other. The map is equivariant and onto by transitivity, hence bijective by the counts. Its three basis labels are precisely its Coxeter neighbors. Both cross-evaluations are 1 and both point and line differ. Conversely there are only three such neighbors, since there are three other points off the line and for each, exactly one other functional evaluating to 1 on both points. Thus M up to row order is the classical adjacency matrix. See also [Brouwer’s graph table](https://aeb.win.tue.nl/graphs/Coxeter.html). The contribution claimed here is the deduction from the specific gln gate and pairing fragment, an explicit sparse control and the quantitative relaxed optimization. The spectral projection method itself is standard. No global priority claim.

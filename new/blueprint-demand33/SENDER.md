# The cost of a missing bit

Let $K$ be the live ten-pin set generated in the main report. A product is one scalar Boolean AND. Affine operations are free only in the product **lower bounds**. Pin numbers are little endian, $\ell_a(x)$ means parity against mask $a$. We require recovery of the *key*, including distinctions invisible in a coincident reply.

## Theorem 1 · One product buys the entire nonlinear saving

Eight bits are necessary by $231>128$. Among eight-bit encoders on $K$, the exact minimum number of products is **one**. Among all such one-product encoders, the exact minimum possible algebraic degree of the inverse, allowing any completion off the image, is **four**. Thus the minimum inverse product depth is two in this class. The encoder result persists when $h$ independent payload bits are appended and the budget rises to $8+h$.

**Lower bound for sending.** Generate differences by collision. The complement $G$ of $K+K$ has 104 elements and contains no $a,b,a+b$. An injective affine map on the domain would need its entire punctured kernel in $G$. Two lost dimensions are impossible. With extra payload the complement is $G\times\mathbb F_2^h$ and the same argument applies.

**Synthesis without guessing a labelling.** This is an algorithm for any explicit $K\subseteq\mathbb F_2^n$ of size greater than $2^{k-1}$ and at most $2^k$ for which the affine alternative has failed. With one product the nonlinear output term is a vector times a scalar. By an invertible affine output change it affects only the last bit. Subtract affine terms coming from constants in its inputs. The first $k-1$ linear rows must have rank $k-1$, or even a free last bit cannot distinguish the population. Hence the map has the form

$$x\longmapsto (Lx,\lambda(x)+u(x)v(x)),\qquad W=\ker L,\quad \dim W=n-k+1.$$

* First enumerate $W$ whose every coset meets the population at most twice. For different nonzero $a,b\in W$ reject a triple $x,x+a,x+b\in K$. This is necessary and sufficient by taking differences from a common point.
* Fix $i=u|_W$ and $j=v|_W$. Changing the two forms by an invertible binary two by two matrix only adds a linear term to the product, since $u^2=u$ and the determinant is one. Thus rank one needs only $(0,j)$, rank two the canonical pair $0<i<j<i\oplus j$ in the plane, using coordinates on $W$. Rank zero would leave only an affine separator within every fibre, already ruled out.
* For every collision $x,x+d$ in a coset impose
$$\lambda(d)+i(d)v(x)+j(d)u(x)=1+i(d)j(d).$$
These are **linear** in the unknown extensions $u,v$ and the restriction of $\lambda$. Include the restriction equations. Solve by elimination. This is also sufficient because all other pairs differ on $L$. The choice of a basis for $W^\perp$ and of extension of $\lambda$ only changes the output by an invertible linear map.

For fixed loss $n-k$, $2^n=O(|K|)$ with a loss-dependent constant. At most $2^{n(n-k+1)}$ ordered bases, $2^{2(n-k+1)}$ restriction pairs and systems with $O(|K|^2+n)$ rows and $O(n)$ columns suffice. A basis test and linear consistency per system are polynomial in the explicit input length. Even enumerating all solutions costs at most $2^{2n+n-k+1}$ per system. The same argument allows testing affine alternatives first by their kernels. This is a uniform polynomial test for **one-product feasibility at fixed loss**. A succinct demand or growing loss changes this bound.

**Finite certificate.** [Rust](rust/sender.rs) starts with the generated relation only. For the three-dimensional $W$, it picks the least two positive independent members $a,b$ and the least member $c$ of the other coset of their plane. The inequalities in the program are exactly this ordering. Every qualifying plane appears, and then every qualifying $W$. There are 66,124 compatible planes, 1,024 triples of basis vectors that survive, 2,048 consistent systems and 132,608 solution charts with possible repetitions. Each chart is tested on all live keys.

The selected masks for $L$ are $(2,16,32,65,257,516,133)$. Its final bit is
$$\ell_9+\ell_{516}\ell_{128}.$$
The shared circuit costs one product and seven XORs. The search minimizes a degree tuple first, then mask weight within this normalization. No global XOR optimum is inferred.

## Inverting every candidate

For each chart $c$, form $F$ on all 256 outputs. At $c(x)$ place the linear expression $b\cdot x$ in ten formal variables $b$. At each of the 25 missing words place its own new variable. Apply the subset Möbius transform, i.e. for bit $j$ add every coefficient without $j$ into the corresponding one with $j$. The result lists the multilinear coefficients. A degree-$d$ extension exists for a given $b$ exactly if all rows of degree **above** $d$ can simultaneously vanish. This is a projection of a linear system. Eliminate in descending degree, with the hole variables as higher pivots. A new pivot in the original ten columns is precisely one new independent constraint on $b$ after existentially eliminating the holes. Record the degree at which each such pivot arises. The largest is the least degree for simultaneous recovery of every raw coordinate. Coordinates may choose their own hole completions. An affine output relabelling preserves these tests by substitution in both directions.

| Degrees recorded in descending order | Solution charts |
|---|---:|
| 4, 4, 3 | 8,192 |
| 4, 4, 4 | 25,600 |
| 5, 4, 4 | 98,816 |

The [certificate](logs/sender.log) is finite exhaustive computation, with the completeness argument above. The three constraints also make sense directly. Seven output coordinates are shared affine forms. The eighth cannot be affine on the population, and the ten pins together with a constant have rank eleven there. Thus exactly three input directions lie beyond affine recovery. [Independent interpolation](compiler/kit.py) on the chosen chart gives intersection dimensions 9, 9, 10, 12 for degrees one to four, counting the constant and all eight output coordinates in the joint target span. Balanced monomials attain depth two. Since product depth one permits degree at most two, this is sharp. The concrete inverse uses 33 products and 102 XORs. Its product count is an upper bound.

The mask chart does **not** check admission. Raw 1 and legal 645 collide. On arbitrary pins, require a separate membership check or keep all ten. For a uniform check sum the disjoint point indicators for the generated keys. This costs at most $231\cdot9$ products, plus affine wiring, before optimization. [Pack](native/Pack.obl) and [Recover](native/Recover.obl) test the promised contract. The grade-word realizations into a buffer cost 232 E or 328 U turns with 28 mutable roles for packing and 2,540 E or 3,660 U turns with 155 roles for recovery. The latter is optional when the consumer operates on the encoded key. These are circuit costs, with neither measurement nor authentication included.

## Three different nonlinear obligations

The [reducibility result](sources/BOUNDARY.md) distinguishes a nonlinear index from a linear one. Counting current response functions can merge two different keys. Here recovery splits them again. The [OBL bound](sources/OBL50.md) concerns products before a linear recovery of a much richer requested feature family. Our one product passes a key to a **nonlinear** decoder. Even the isolated inverse is only a key decoder. Neither circuit supplies all 47 features by affine postprocessing. The complete packet receiver pays for its output functions explicitly.

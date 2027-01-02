# 32.4 · A sharp multiplicity bound from the actual products

[Contract](../price25/EXACT.md) · [Diagonal comparison](../price25/CODES.md) · [Broader free-factor theorem](polar/POLAR.md) · [Checks](minors.py)

## 1. What is allowed

Retain the unit, taps, pure contrast span P at its cost, and the common-context bank. A **bilinear stage** uses n products. Each left factor is a sum of arbitrary a taps and each right factor a sum of arbitrary d taps. Constants can be discarded. All outputs are recombined affinely with P to obtain the r baseline directions. The factors need not agree on their site sets. Overlaps inside a type are legal. Write U for the length-n list of r-bit output labels and $t=n-r$. Independent pure tensors allow cancellation of every cross-type coefficient. Within one type of size k and target h the exact requirement on the site masks $l_j,r_j$ is
$$
\sum_j U_j\otimes M_j=h\otimes I_k,\qquad M_j=l_j r_j^T.
$$
Indeed off-diagonal products have independent two-site coefficients and the same-type pair never occurs in P. Each on-site $a_i d_i$ equals the local sign modulo V, outside the local free space. Conversely these equations give the baseline rows after the paid pure tensors and free contrast correction. One product per slot suffices across **all** types by summing the left factors, summing the right factors and removing the cross terms. Thus for fixed labels the individual matrix tests are jointly necessary and sufficient. A dependent slot modulo P can be dropped after redistributing its label, so the minimum slot excess here is also the minimum dimension excess of this stage.

## 2. The theorem

Let g be the rank of all types with at least three sites. Choose **any** type of multiplicity $k\ge3$ and put $q=\dim\langle M_j\rangle$ for that type. Then $k\le q\le t+1$ and
$$
\boxed{g\le {t\choose 2}-{k-1\choose2}+1-(k-3)(q-k).}
$$
In particular at saturation of the bound without the last term, **every tested class with k greater than three that attains that saturation must itself be diagonal up to changes of its two factor bases**. This singles out the triples. At k=3 there is no dimension penalty for a nondiagonal factor space. The loop in [the witness](fraction/README.md) actually has $q=5$ while all fifteen ordinary types have $q=3$.

## 3. Proof

Let $C=\ker U$. The labels span by the coefficient test, hence $\dim C=t$. Define $\Phi:\Lambda^2 C\to\mathbb F_2^r$ by $\Phi(p\wedge s)=U(p\odot s)$, using pointwise product. This factors through the exterior square since $U(p^2)=0$.

**Every triple direction belongs to the image.** Restrict the matrix equation to any three sites of that type. Pick a word d with $Ud=h$ and write the nine entry words as $M_{ij}=R_{ij}+\delta_{ij}d$, with $R_{ij}$ in C. Sum the three principal two-by-two minors. The mixed terms containing d occur twice. The remaining square is $d^2=d$. Each slot matrix has rank at most one, so
$$
h=\Phi\left(\sum_{i<j\le3} R_{ii}\wedge R_{jj}+R_{ij}\wedge R_{ji}\right)
$$
where the sum includes both terms for each pair, numbering sites from one. This proves the basic rank constraint even without diagonal supports.

**Inspect the largest obstruction inside C.** Let A be the span in the slot space of the $k^2$ entry words for the chosen class. Its dimension equals q by transposition. U maps A onto the line of h. Consequently $D=A\cap C$ has dimension $q-1$. Also $I_k$ lies in the span of the slot matrices, by applying a functional taking h to one. Expand that identity as a sum of the rank-one matrices. The determinant expansion (Cauchy–Binet) gives k selected slots with independent left vectors and simultaneously independent right vectors. Change the two matrix bases independently to make these k matrices the diagonal units. This preserves A and q. The image of the required identity need no longer be the identity for this count.

Let $A^2$ denote the span of all pointwise products of two words of A. These are evaluations of homogeneous quadratics in q coordinates on the slot matrices, including squares. Its dimension is at most
$$
{q+1\choose2}-{k\choose2}-(k-2)(q-k).
$$
To see this, on the q-space of matrices take the k diagonal and $q-k$ independent off-diagonal entry coordinates. These form coordinates since the diagonal units are in the space. All other off-diagonal entries depend only on the chosen off-diagonal entries. Every two-by-two minor vanishes on every slot. Principal minors have distinct pivot monomials given by pairs of diagonal variables. For each selected off-diagonal entry $M_{ab}$ and each $i\notin\{a,b\}$ use also
$$ M_{ii}M_{ab}+M_{ib}M_{ai}.$$
The first monomials are all distinct and the second terms are purely off-diagonal. Thus all these homogeneous polynomials are independent before evaluation. This yields the bound even when some slots are zero, repeated or only partially used. Counting just one minor for each off-diagonal coordinate misses the rigidity for $k>3$.

Since $A\subseteq A^2$ by idempotence, $D\subseteq A^2\cap C$. Hence the image of $\Lambda^2D$ under $\Phi$ has dimension at most $\dim A^2-(q-1)$. Its kernel has dimension at least
$$
{q-1\choose2} -\dim A^2+(q-1)
\ \ge\ {k-1\choose2}-1+(k-3)(q-k).
$$
That kernel remains inside the full kernel on $\Lambda^2 C$. Subtracting gives the theorem. The inequality uses one class at a time. Summing those losses without proving independence would be invalid.

If $k>3$ and equality holds in the weaker inequality, $q=k$. Every transformed slot is diagonal of rank at most one. The transform of the required identity is diagonal, invertible and therefore the identity over this field. The nonzero positions of each diagonal coordinate give k disjoint recoveries of h. This is a statement about the existence of masks for this type, with no change to the other types.

## 4. Arbitrarily large k, sharp attainment

Suppose the distinct types are independent, with one of size k, any number of triples, and arbitrary additional singletons and pairs. Count the k-type in g. The **minimum bilinear stage excess**, also the diagonal excess on this family, is the least $t\ge k-1$ such that
$$ {t\choose2}-{k-1\choose2}\ \ge\ g-1.$$
Necessity follows above. For sufficiency use one primary position per row and t extra color positions. Assign the k-type the first $k-1$ colors. Assign each triple a different pair not wholly in that first set. Use one color per double and none per singleton. Any two rows share at most one color. In unit row coordinates use labels $[I\mid P]$ with P the row-color incidence. For each type take its own primary and, for each assigned color, that color position together with the primaries of all other rows using it. These are disjoint for that type and each XOR is its unit. This generalizes [25.6](../price25/MANY.md) for this stage. A star with each spoke repeated the specified number of times is a literal source with independent columns. Computing t and these masks requires no minimum-program oracle.

At $g=1$ and $2\le g\le k$, [24.8](../bank24/FOUR.md) and [25.3](../price25/SLICE.md) already give the corresponding full unrestricted lower bounds $k-1$ and k. Outside those cases, this section is a sharp **stage** result. A product of earlier nonlinear terms, an arbitrary pair of P operands or even same-side tap products can escape the matrix hypothesis. The strict improvement elsewhere in this report already occurs inside the stated bilinear model.

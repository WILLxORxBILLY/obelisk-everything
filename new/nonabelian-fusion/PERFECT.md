# A path with exponential overlap and no invertible charges

**Theorem G.** There is a **fixed** unitary modular category with only the tensor unit invertible, and a fixed self-dual simple X of dimension 27, such that for every $k≥1$ a path of $2k+1$ identical singleton cells has free-output complete overlap index
$$I_c=729^k.$$
This attains the largest index possible with these partition algebras. The relative braid is pure, positive and can be chosen with exactly **4k** crossings, optimal even against signed words. With identity relative braid the index on the very same path is 1.

This answers the forest question in the [v6 ledger](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/research/categorical-overlap/README.md) **if the extra hypothesis is absence of nontrivial invertibles in the ambient modular category**. It does not assume X tensor-generates that category. The example need not satisfy that stronger hypothesis. It uses full local morphism algebras, arbitrary block-cabled pure corrections and all output charges with their positive categorical trace weights. It is a categorical construction, with no native command creating a modular category.

## 1. A braid that works at every size

Suppose X is a self-dual simple with $c_{X,X}^m$ scalar for odd m. On $n=2k+1$ copies take

```text
P      [ 1   2 ] [ 3   4 ] ... [ 2k-1  2k ] [ 2k+1 ]
Q      [ 1 ] [ 2   3 ] [ 4   5 ] ... [ 2k   2k+1 ]
graph   P₁ —¹ Q₁  and  P₁ —² Q₂ —³ P₂ —⁴ Q₃ ... —ⁿ Pₖ₊₁
```

Each edge is one cell and the refinement N is scalar. Use $g=σ_1^{m+1}σ_2^{m+1}⋯σ_{2k}^{m+1}$. The permutation is the identity, yet its operator is a scalar times that of $δ=σ_1⋯σ_{2k}$. Read rightmost first. This slides the last X over the whole preceding object to the first position. Braiding naturality transports **every** endomorphism of each odd pair to the corresponding even pair. Thus $g A_P g^{-1}=A_Q$ even if pair braid eigenvalues do not distinguish all fusion channels. The common algebra after pullback is all of $A_P$. No identification based just on an exchange spectrum is needed.

Write $X⊗X=\bigoplus_y m_y y$, with categorical dimensions $d_y$. The local algebra is $\bigoplus_y M_{m_y}$ with unnormalized trace weights $d_y$. The categorical trace on the tensor product of these k algebras factors, with the spectator contributing a common $d_X$. For the expectation onto scalars the complete index of one pair is
$$\left(\sum_y m_y d_y\right)\max_y(m_y/d_y)=d_X^2.$$
Indeed Frobenius reciprocity makes $m_y$ the multiplicity of X in $y⊗X^*$, hence $m_y≤d_y$. The unit has $m_1=d_1=1$. Alternatively for a positive operator on a block of size m with a reference, $T≤m(I⊗\operatorname{Tr}_{block}T)$ by Cauchy–Schwarz on the block components of rank-one summands. Weight the partial trace by $d_y/d_X^2$ and add the other positive blocks. Equality follows already on the vacuum projection. Tensor products multiply the displayed block ratios, proving $d_X^{2k}$. Restricting to a subalgebra cannot increase the scalar-expectation bound at any amplification, proving the maximum. The all-pairs vacuum projector is a common test of normalized categorical mass $d_X^{-2k}$.

With identity braid the intersection is scalar. Trace out the first simple singleton of Q. On Q the map is injective up to the nonzero scalar $d_X$ because that cell carries only identity. On P the adjacent pair becomes a singleton with scalar algebra. Strip this edge and repeat with the roles interchanged. No nonplanar slide is present.

### The complete crossing budget

For m=3 the displayed positive braid uses $8k$ letters. Use $σ_1^2⋯σ_{2k}^2$ instead. Since each square is proportional to its inverse crossing, the result is the **mirror** of the natural slide up to phase. Reverse braiding is natural too. This word is pure and costs $4k$.

**Theorem H.** Fix the path, the two matchings P,Q and the positive categorical trace. Among pure words of at most l signed nearest-neighbor letters, the maximum index is exactly
$$d_X^{2\min(k,\lfloor l/4\rfloor)}$$
for a self-dual simple with cubic scalar self-exchange. The upper bound holds for every self-dual simple in a unitary braided fusion category, without the scalar condition. For the positional comparison to scalars with unrestricted permutations the denominator is 2 (the physical incidence graph can then change). These are word costs, excluding parallel scheduling, state supply and measurement. Both sides of the optimum use the same full local endomorphisms, fixed ordered strands and free outputs. No arbitrary unitary is allowed to implement the relative motion.

*Cut lemma.* If the word omits generator j it is a product on the two sides of the cut $j|j+1$. Let $D_j=\operatorname{End}(X^{⊗j})⊗\operatorname{End}(X^{⊗(2k+1-j)})$ inside the full morphisms. This is an actual tensor product: decomposition into simples shows that tensoring local endomorphisms is injective because each pair of nonzero objects has nonzero product. One matching is contained in $D_j$, and the other has exactly the crossing pair j. The relative braid lies in $D_j$, so common operators in **both** presentations belong to $D_j$.

Intersecting the crossing matching with $D_j$ forces its j-th pair factor to be scalar. Expand in bases on the other left and right factors. Multiply by trace-dual elements there, then trace away everything except the crossing pair. These operations select each coefficient on the pair. Applied to $D_j$, they land in $\operatorname{End}(X)⊗\operatorname{End}(X)=\mathbb C$. This proves the assertion including linear combinations. Imposing all missing cuts simply deletes all missing pair factors in those tensor bases.

If o odd and e even bonds occur, the intersection in its two presentations embeds trace-preservingly (normalized traces) into products on o and e pairs respectively. Its index is at most $d_X^{2\min(o,e)}$. A pure word must use each occurring generator at least twice: exactly one occurrence moves a strand across its cut that cannot return. Therefore $l≥2(o+e)≥4\min(o,e)$. Without purity the same argument gives $l≥2\min(o,e)$. Conversely set r to the claimed exponent divided by two and perform the slide on the first $2r+1$ strands, leaving the tail untouched. All first r odd pairs now give common factors and the simultaneous vacuum test has mass $d_X^{-2r}$. The pure positive squares cost $4r$, and ordinary crossings with no endpoint requirement cost $2r$.

**Sharper fixed support version.** For a prescribed set of occurring bonds, break it into maximal consecutive runs of lengths $s_i$. After the cuts above, both reduced matching algebras and the braid factor over the runs. Intersections tensor too, by taking bases adapted to the two subspaces per run. The sum of $\lfloor s_i/2\rfloor$ replaces $\min(o,e)$ in the upper bound. With cubic scalar exchange it is attained at cost twice the size of the support. On each run starting on an odd bond slide its last strand to the first. On runs starting on an even bond interchange P and Q and take the inverse motion. If the run has even length this identifies the two matchings. If odd, the matching with more pairs maps its first $\lfloor s_i/2\rfloor$ pairs onto all pairs of the smaller one. The inverse slide is realized by positive squares in reverse order up to the appropriate choice of braiding. Thus the same common factors exist. This includes runs of length one. The upper bound follows also by tensoring the rank-one block bounds on each run.

## 2. Removing every invertible while keeping the odd relation

Start from the standard positive unitary $SU(2)_4$ category U, doubled labels $0,1,2,3,4$, unit 0, dimensions $1,√3,2,√3,1$. The label $J=4$ is a boson of order two, $Jj=4-j$, with monodromy $(-1)^j$ against j. These follow from the truncated Clebsch–Gordan rule and twists $\exp(2πi j(j+2)/24)$. For $s=1$, $s^2=0⊕2$ and the exchange eigenvalues $-e^{-iπ/4},e^{iπ/12}$ have ratio of order three. Changing chirality inverts them without affecting the argument.

Fix **any even n≥6**. The use of n here counts category factors, independently of path length. Form
$$D=U^{\boxtimes n},\quad g_0=J^{\boxtimes n},\quad A=\mathbf1⊕g_0,\quad B=D_A^0,\quad G=\mathfrak A_n,\quad C=B^G,\quad M=Z(C).$$

Here A is the regular algebra of the diagonal Tannakian order-two subcategory. Use the tensor product of the same multiplication on each copy of $J^2$. B denotes local A-modules. Even permutations of the factors preserve **the algebra**, with its canonical compatible action given by reindexing external products. They act by braided autoequivalences of B. C is ordinary equivariantization, followed by the Drinfeld center M. This route needs no permutation gauging obstruction to vanish. We use the positive unitary constructions (the regular algebra has its normalized special Frobenius structure, actions permute identical unitary factors and one can take the unitary center).

The standard category facts used here are recorded in §4. In particular B is nondegenerate, and induction $F(Y)=Y⊗A$ on objects centralizing A is braided tensor into B. This follows also by sliding the intervening A past Y in the balanced product and using commutativity and trivial double braiding with A. Dimensions are preserved by this tensor functor.

**Count invertibles in B.** For a simple tuple y,
$$\operatorname{End}_A(F(y))≅\operatorname{Hom}_D(y,y⊗A).$$
This has dimension one unless $g_0 y=y$, which requires the unique tuple $(2,\ldots,2)$. In the exceptional case the endomorphism algebra is two-dimensional semisimple, so the free module splits into two distinct simples. They have equal dimension because twisting the action by the sign automorphism of A exchanges the two primitive idempotents. Indeed it fixes the identity and negates the second adjunction summand, hence acts nontrivially on $\mathbb C⊕\mathbb C$. Each dimension is $2^{n-1}>1$. Every local simple is covered: locality implies that every simple constituent y of the underlying object centralizes $g_0$, since its module action by $g_0$ is invertible. Adjunction then exhibits the simple in $F(y)$. Thus the only invertibles are induced from the 0/4 tuples, identified precisely in complementary pairs by the same adjunction. In particular
$$\operatorname{Inv}(B)=\mathbb F_2^n/\langle\mathbf1\rangle.$$
There are **no nonzero G-fixed classes**. For a fixed class represented by v, the differences $hv-v$ define a homomorphism from G to the constant bits. It is zero since G is generated by 3-cycles. Transitivity makes v constant.

**Count invertibles in C.** An invertible forgets to a G-fixed invertible in B, hence to the unit. Its equivariant structure is a character of the perfect group G and must be trivial.

**Count central structures on the unit.** This extra step is indispensable. A monoidal natural automorphism η of the identity of C restricts on $\operatorname{Rep}(G)$ to a central group element. For example on the regular representation naturality against right multiplications makes it left multiplication by an element of the group algebra, equivariance makes that element central, and tensor compatibility makes it group-like. Since G is centerless it is identity there. In particular it fixes the function algebra $R=\operatorname{Fun}(G)$. It therefore descends to a monoidal natural automorphism on R-modules in C. The underlying maps are R-linear by naturality with the action. They respect balanced products by passage through the defining coequalizer. Right translations of R commute with this descent, so the resulting automorphism of $C_R≃B$ is G-invariant. Descent is injective here: on the free module of any V it acts by $η_V⊗I_R$, which detects $η_V$. For nondegenerate B the double-braiding identification $\operatorname{Inv}(B)≅\operatorname{Aut}_⊗(\mathrm{Id}_B)$ is natural under braided actions. The invariant group is trivial as just proved. Thus $\operatorname{Aut}_⊗(\mathrm{Id}_C)=1$.

An invertible of M must now underlie the unit of C, whose half-braidings are exactly these automorphisms. Hence M is modular with **no nontrivial invertible objects**.

**Transport the strand.** $Y=s^{\boxtimes n}$ centralizes $g_0$ since n is even. It is not fixed by tensoring with $g_0$, so $F(Y)$ is simple. Take its canonical permutation equivariance obtained from the constant tuple Y and A. The resulting object in C is still simple and self-dual, since the componentwise evaluation is invariant under reindexing. Embed C fully faithfully and braidedly in M by the given braiding. Call the resulting simple X. Its dimension is $(√3)^n$ and its self-braiding cubed is scalar: this holds componentwise for Y, passes through braided induction, holds after the faithful equivariant forgetful functor and is preserved in M. At n=6 its dimension is 27, giving §1 with m=3. At larger even n even the **three-edge** index $3^n$ is unbounded across categories.

## 3. What causes the failure

The hidden operation is the same permutation of **morphism algebras** with two different strand routings. At a fixed endpoint permutation the identity braid gives index 1 and the pure braid gives $729^k$. Giving the graph, the exact category, the strand label and the permutation therefore does not suffice. Within the family obtained by either activating or omitting the slide independently on paired bonds, joining adjacent selections into a single longer slide, a common yes/no vacuum comparison on each component distinguishes the overlap algebras. For the actual native finite routing test see [the replay](ROUTING.md). The categorical trace here is an added resource convention, not a probability law derived from primitive comparison.

## 4. Sources and dependency boundary

* The three-edge $SU(2)_4$ precedent is [v6 overlap, Theorem 2](https://github.com/WILLxORxBILLY/obelisk-v6/blob/5ef91bb9c3c6b99046c3fd0d788605ac82b76e89/research/categorical-overlap/overlap.md). The power trick belongs to that precedent. The extension uses the full natural slide, a perfect ambient category and a sharp all-path index.
* [Davydov, Müger, Nikshych and Ostrik](https://arxiv.org/abs/1009.2117), §§3.3–3.5, Lemma 3.15 and Corollaries 3.30, 3.32 for local modules, nondegeneracy and dimension. [Drinfeld, Gelaki, Nikshych and Ostrik](https://arxiv.org/abs/0906.0620), Corollary 3.9, Lemma 3.31 and §4 including Theorem 4.18 for centers, invertibles and equivariantization. [Müger](https://arxiv.org/abs/math/0111205) on the modularity of the center. [Xu and Dong](https://doi.org/10.4153/S0008439525101197) for context on perfect modular categories. Our dimension $((12^6/4)·360)^2$ greatly exceeds their small-dimension range.
* The abstract categorical argument is a paper proof using these standard theorems. The separate code checks the concrete fusion census, actions, slide, and index data. It does not formalize the center or manufacture the physical charges.

# Recovering a binary associator without a vacuum slot

## Precise transfer from Xu

[Xu, arXiv:2612.35998v1](https://arxiv.org/abs/2612.35998v1), Theorem B.1 and proof, pp. 64–66, assumes a simultaneous tensor presentation with an object containing every simple. His corner search locates an effective empty slot, corrects it by a central invertible and a phase convention, and takes relative matrix entries of left and right fusion trees. In the additive binary pointed case we can remove the complete-stock assumption. The replacement uses two short closed comparisons. There need be **no unit summand at all**. The common tensor presentation remains essential.

Work with $V=\mathbb F_2^n$, $S\ne\varnothing$ a marked subset, $X=\bigoplus_{x\in S} x$ in $\mathrm{Vec}_V^\omega$ with normalized unitary cocycle. The supplied record consists of the three complex star algebras $I_j=\operatorname{End}(X^{\otimes j})$, $1\le j\le3$, both ordered embeddings of the **same** two-slot algebra and all their one-slot restrictions. Atom labels are known unless indicated. Comparing products in a common corner is allowed. Separate spectra of two algebras or independently gauged copies without identification are insufficient data.

Write $D=\mathrm{span}(S+S)$, $L=\mathrm{span}(S)$, $r=\dim D$, $l=\dim L$ and $h(n)=n+\binom n2+\binom n3$. The hidden class is exactly a Boolean polynomial $f$ of degree at most three without constant term. The tower determines exactly
$$
  f|_D,\qquad (\partial^3 f)|_{L^3}.
$$
Here the third polarization sums over all eight subset sums of three arguments. The number of independent binary answers is
$$r+\binom r2+\binom l3.$$
Thus the tower determines every marked class **iff the stock affinely spans**. For an affine basis, even if the atoms are unnamed and only the dimension and affine-basis promise are known, one recovers the category up to unitary monoidal equivalence. Two slots alone are independent of the class.

## Why these are all the unknowns

A representative is $(-1)^{t(x,y,z)}$ for a binary trilinear $t$. It satisfies the pentagon by expansion. Its diagonal $t(x,x,x)=f(x)$ survives a normalized coboundary since each $x$ has order two. The terms $x_i y_i z_i$, $x_i y_j z_j$ for $i<j$ and $x_i y_j z_k$ for $i<j<k$ give the full multilinear basis of diagonals. For completeness, the integral homology of a cyclic two-group in positive degrees is $\mathbb Z/2$ in odd degrees and zero otherwise by the periodic resolution. The split Künneth sequence gives $H_1$ rank $n$, $H_2$ rank $\binom n2$ over the binary field and adds $1+(n-1)+\binom{n-1}2$ order-two summands in degree three on adjoining the last factor. The three contributions are the new $H_3$, tensor with the previous $H_2$, and Tor with the previous $H_1$. Divisibility of $U(1)$ identifies degree-three cohomology with the characters of this homology. Thus the $2^{h(n)}$ distinct diagonals exhaust the classes. These cohomology facts are standard. See also [Goff, Mason and Ng](https://arxiv.org/abs/math/0603191) and [Davydov and Simmons](https://archive.intlpress.com/site/pub/files/_fulltext/journals/hha/2018/0020/0001/HHA-2018-0020-0001-a017.pdf) on related classifications.

Fix left brackets. A two-slot matrix unit taking $(x,y)$ to $(u,v)$ exists iff $x+y=u+v$. Choose it up to phase, using its adjoint for reverse. Acting on the left has no associator coefficient. Acting on the right with spectator $a$ contributes the ratio $\omega(a,x,y)/\omega(a,u,v)$. This follows by changing brackets, applying the map and changing back. Arbitrary two-cochain changes of presentation induce isomorphic towers by their tensorators. Thus one may compute gauge-independent loops on the trilinear representative.

## Two closed comparisons

For distinct $a,b$ take the four-step path
$$
 aaa\longrightarrow bba\longrightarrow bab\longrightarrow abb\longrightarrow aaa .
$$
Apply maps on the left pair, right pair, left pair and right pair, successively. Repeat with $a,b$ exchanged and multiply the two corner scalars. The pair replacements cancel their phases. Both uses of the swap in the first path cancel with their adjoints in the other path. The right contributions to the first sign are
$$t(b,b,a)+t(b,a,b)+t(a,b,b)+t(a,a,a).$$
Exchanging the names supplies the four remaining terms. The answer is $(-1)^{f(a+b)}$, including when $a+b$ is absent from $S$. This measurement needs two comparable scalar loops. Either individual loop may have a continuous phase.

For three different atoms take $abc$ to $cba$ by adjacent swaps in the two orders left-right-left and right-left-right. Take the relative scalar. Both paths use the same three ordered swaps. The right embeddings together give all six permutations of $t(a,b,c)$, hence precisely $(-1)^{\partial^3 f(a,b,c)}$. Equal arguments give zero polarization. These are chosen matrix units inside a common algebra. No physical exchange statistics, braiding or controlled phase gate was assumed.

Take a basis of $L$ from the atoms. Its triples suffice by trilinearity. For an affine basis $a_0,\ldots,a_r$ of the stock span, $d_i=a_i+a_0$ form a basis of $D$. The first loops supply $f(d_i)$ and $f(d_i+d_j)$. These recover the linear and quadratic coefficients in the $d$ coordinates. The third coefficients follow by evaluating the known polarization on the $d$'s. This uses exactly the displayed number of binary answers. Their independence follows by extending a basis of $D$ to $L$ and then $V$ and setting the corresponding coefficients freely.

## Complete invisibility in the converse

Subtract classes with identical answers. On $L$ the difference is quadratic or lower and vanishes on $D$. If $L=D$ this restricts trivially. Otherwise choose the linear $u$ on $L$ with kernel $D$ and $u(S)=1$. The residual is exactly $u(x)b(x)$ with $b$ linear on $L$, including a possible $u^2$ term. Choose the representative $u(x)u(y)b(z)$ there. Its restricted exponent on any triple of atoms depends only on the last atom. A diagonal change of three-slot basis by $(-1)^{b(z)}$ therefore cancels the entire change in the right embedding, commutes with the left embedding and leaves the one-slot markings intact. This proves sufficiency for isomorphism of the *whole* record, beyond agreement of the chosen tests. Higher invisible terms vanishing on $L$ can be dropped by the cohomology classification restricted to $L$.

For any proper affine span choose a nonzero linear functional constant on $S$. Its cubic representative $u(x)u(y)u(z)$ is constant on the triple stock. The trivial and this nontrivial class cannot be identified by any group automorphism. Conversely for unnamed affine-basis atoms, put the first at an arbitrary origin and their differences along independent coordinate directions. Compute the third polarization on differences by multilinearity in actual atom measurements. Changing that arbitrary chart only relabels the recovered polynomial by a linear basis change on differences. The unknown translation of the atoms is never used as an associator gauge.

## Obelisk repair and limits

On the original 8 grades as unit masks, $r=7,l=8$. The tower delivers 84 of 92 bits. The eight-dimensional obstruction consists of $u b$ where $u$ is parity. Positive production of $3=1+2$ is legal since $B(1,2)=1$. The nine atoms now affinely span with no vacuum. The eight new pair loops evaluate $b(3+e_i)$. These masks form a basis since $u(3)=0$. Thus one new retained atom and eight extra binary comparisons suffice and are minimal for this stock under binary answers. An unpriced analogue value is outside that lower bound. A concrete full inversion uses 36 paired loops and 56 swap ratios, 624 pair-map occurrences before sharing, and 206 XORs for the inverse without common-subexpression optimization (298 ones across 92 rows). [Generator and inverses](tower.json) use lexicographic pairs on the nine labelled atoms then triples on the original eight.

[Replay](sew.py) verifies all 255 nonempty stocks in dimension three, ranks through dimension 13, the inverse on all 92 basis cases and 3,400 loop comparisons across five independently varied coboundaries. [Native](Repair.obl) uses the nondegenerate polar chart $b(x)=B(w,x)$ and occupied witnesses for every missing read. It enacts the Boolean repair logic. The tower itself is a conditional complex-algebra input. The cocycle of a pointed category is an extra degree-three datum. It is not implied by the grade product's bilinear sign cocycle.

In [Magán, Theorem 3.5, Eq. (3.3)](https://arxiv.org/abs/2612.27344v1) a multiplicity-one full subgroup with all scalar products nonzero has a bootstrap equation reducing to a coboundary equation. Dividing by the coefficients and taking phases proves $f$ vanishes on that subgroup. Conversely vanishing provides a scalar solution there by a two-cochain. This is a sharp algebraic test for that scalar equation. It gives neither a DHR realization nor a local net. In particular equal interval dimensions and even identical dephasing entropies do not decide the test. In any fixed tuple-sum block a uniform pure superposition has relative entropy $\log k$ from its diagonal pinching for block size $k$, independent of $\omega$. The loops can distinguish all $2^{92}$ classes with the same block sizes. One must retain the relative embeddings.

# How the 85 triples fit inside the 17 lines

## The Nested Lines Theorem

There is a single choice of binary coordinates in which the 85 triples from the earlier common-setting construction refine the 17 commuting classes that realize the optimal separable floor. Every class contains exactly five whole triples. In these coordinates,
$$
\boxed{255=17\cdot15=17\cdot5\cdot3,\qquad 85=17\cdot5.}
$$
More generally, in binary dimension $2^a$ the repeated quadratic subfield construction gives successive branching counts
$$
2^{2^{a-1}}+1,\quad 2^{2^{a-2}}+1,\quad\ldots,\quad 5,\quad3.
$$
The reciprocal of each count is the sharp common separable strength for the corresponding residual problem with half as many qubits per arm as binary coordinates at that level. This is a family of separate optimal experiments. The composed tree is a compatible partition of labels. It does not require physically applying all the experiments to one record.

**Eight coordinates.** Regard the 256 labels as the additive group of the field $\mathbf F_{256}$. Its subfields of 16 and 4 elements are the solutions to $x^{16}=x$ and $x^4=x$. Their nonzero multiplicative groups are nested. To see the inclusions and counts without a classification theorem, $X^{2^s}-X$ has distinct roots, the roots form a field, and each is a root of $X^{2^{2s}}-X$ by squaring the Frobenius map. Iterate this observation.

Every nonzero vector generates a line over the 16-element subfield. Such a line has 15 nonzero elements, so there are 17 lines. Each line splits into five lines over the four-element field, whose three nonzero elements sum to zero. These are exactly the 85 triples obtained by multiplication by an element of order three. Choosing a basis of the large field over the 16-element field identifies the outer classes with the commuting lines of the [Residual Lines Theorem](Spread.md). The alternating form can also be taken directly as
$$
[x,y]=\operatorname{Tr}_{16/2}(x y^{16}+x^{16}y).
$$
Indeed for $x\ne0$ substitute $y=xt$. The quantity inside the trace is $x^{17}(t^{16}+t)$ which ranges over the full subfield by the kernel count. The form vanishes inside a common line. Thus the pairing identifies primal vectors with dual masks. Under this identification the earlier errors and the present questions admit the same nested indexing. The tasks use different source and coordination costs. Rotating the two geometries independently need not preserve the nesting.

The actual labels in the earlier [field replay](Ladder.py) use a primitive element $\alpha$ with binary polynomial $X^8+X^4+X^3+X^2+1$. Every one of its 255 powers occurs exactly once in the array
$$
\alpha^{\,i+17j+85k},\qquad 0\le i<17,\quad0\le j<5,\quad0\le k<3 .
$$
Fixing $i,j$ gives the earlier triple with index $i+17j$. Fixing $i$ gives one commuting class. The interactive plot uses these exact labels and [Check.py](Check.py) verifies all the incidences, including the alternating form.

**General dimension.** For a field with $q^2$ elements, its nonzero elements split into $(q^2-1)/(q-1)=q+1$ lines over its $q$-element subfield. Repeating in the coordinate of each line gives the indicated counts. The underlying arithmetic is the factorization
$$
2^{2^a}-1=\prod_{i=0}^{a-1}(2^{2^i}+1).
$$
For the matching operational dimension $2s$ with $q=2^s$, the separable budget is $q-1$ on $q^2-1$ nonzero masks. The fixed Pauli line construction attains $(q-1)/(q^2-1)=1/(q+1)$ on every mask. Thus the branching counts have a direct interpretation in the sharp guarantee. ∎

The counts $3,5,17,257,65537,\ldots$ are the [Fermat numbers](https://mathworld.wolfram.com/FermatNumber.html), with no primality assumption. The additional denominator 9 in the eight-generator storage table comes from a six-dimensional residual space after two perfect coordinates are set aside. That space splits into nine lines over the eight-element field. It lies outside the repeated halving of binary dimension eight.

The earlier 85-setting count applies to recovering a particular lower entanglement-of-formation price at fixed hybrid width. The present result explains how the witnessing triples can be grouped. It does not assign that price to the new 17-line reader.

# 23.3 · Four simultaneous returns can miss the obstruction

Here is a sharp limit on extending the period argument to general linear maps. The test uses actual hit triangles and the actual nine interchanges for an edge of their link graph. It imposes **all** link equations among the selected returns at the same grade. It does not impose triangle factorization into common step maps. It is already possible to fail reuse at this level.

Consider returns with a first tensor factor of prescribed projective type $X^d Z^b$ and a second factor $V$ in $GL_2(\mathbb R)$ with determinant sign $(-1)^e$. Here $X$ exchanges two coordinates and $Z$ negates the second. Such tags arise for example from signed monomial index actions. More generally real monomials have these tags by replacing entries by their signs. For a tensor anticommutation the two factor commutators have to be reciprocal up to minus, hence scalar, necessarily signs by determinant. Entry signs preserve the commutator of the monomial factor. Thus linked names $a,h$ must satisfy
$$V_a V_h=(-1)^{p(a,h)}V_h V_a,\qquad
p(a,h)=1+d_a b_h+b_a d_h\pmod 2.$$
This is a conditional test, with no assumption that every unrestricted solution has that tensor structure.

**Sharp counterexample.** There are three flat actor characters $d,b,e$ for which every set of at most **four** triangle returns at any active charge-zero grade has real tensor representatives satisfying all its link equations. The same three characters admit a set of **five** at every such grade for which even unrestricted second blocks fail. The tags are fixed across all tests. The representatives can vary between tests in the first assertion.

[Data](colors.json) are three 70-bit arrays in the actor order of [arena.py](../18/arena.py). XOR on a triangle gives its tag. Each actor occurs twice on every square where used. These are genuinely flat characters. The core has $d=1,e=0$, with scalar second factor allowed, and the residual has $d=0,b=1$. These restrictions fit the pure index types. We make no assertion that the product face signs or any of the full controller equations can be realized by this data.

For a constructive local test, take $V=I$ for $e=0$ except where some incident link has $p=1$, in which case take $V=XZ$. For $e=1$ allow $X$ or $Z$. The [checker](reuse.py) verifies the 4,170 linked pairs and 1,300 linked triples independently. A pair involving $e=0$ works regardless of which reflection its neighbor uses since interchanging the two reflections changes no commutation with $I,XZ$. Among negative blocks choose the reflections by a binary variable. The equations say that neighboring variables differ by $p$. They are consistent exactly when every cycle has even sum, by propagating along a tree.

At each grade, breadth-first search on (name, running sum) finds the shortest odd cycle. Equivalently choose its closing edge with $p=1$ and find a shortest even-sum path to the other endpoint. A shortest odd closed walk is simple since splitting at a repeat yields a shorter odd walk. A second search allows only zero on the path. [Both minima are five at all 135 grades](reuse.log). Thus all the four-name tests pass. The restricted search also provides an obstruction independent of the reflection alphabet.

For example at grade 6 take the following consecutive triangle names.

| Name | Actors | $d,b,e$ |
|---|---|---|
| A | 124,185,197 | 0,1,1 |
| B | 84,176,228 | 1,0,1 |
| C | 91,134,221 | 0,1,1 |
| D | 84,177,229 | 1,0,1 |
| E | 62,157,163 | 0,1,1 |

The first four consecutive pairs must commute on the second block, and E,A must anticommute. A negative determinant forbids a real scalar block. Commutation on nonscalar two-by-two matrices is transitive, since the centralizer of such a matrix $M$ is the commutative span of $I,M$ (choose a cyclic vector and its image as basis). Hence the last pair commute too, impossible for invertible real matrices. [Lean](Pentagon.lean) checks the transitivity implication, assuming the relation is transitive. [Plate](Pentagon.svg) and [interactive test](Lab.html) show the exact actors and allow all 32 reflection choices.

This is an exclusion of an explicit assignment and a reusable test on others. It does not restrict the search to that assignment. In particular a general odd cycle of anticommutations is not ruled out by the binary reflection test when real blocks are free. The four commuting links in this witness matter.

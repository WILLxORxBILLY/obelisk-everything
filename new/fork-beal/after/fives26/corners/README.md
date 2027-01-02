# A single gate with earlier products in its operands cannot save the eighth slot

[Projection](../../price25/PAIR.md) · [Divisibility](../../bank24/FOUR.md) · [Affine slices and saturation](../saturated/README.md) · [Kernel check](Corner.lean) · [Python](check.py)

Use the compressed union of axes and the six labels per site throughout. All masks are binary. Correct every operand to vanish at the common origin, passing changes forward by XOR.

## 1. An all-size test

Suppose each product in the residual program has at least one free operand. This includes programs transformable to this form by triangular substitutions. For a combination of products with mask x, impose the zero tests of one free operand per selected gate. The combination vanishes and the origin remains. The [inhabited-slice theorem](../saturated/README.md) gives weight at least k for a combination giving the first class sign on A, and at least ℓ for one giving the second on B. Let the two separate output masks be x and y. For $k\ge\ell$ apply this to x, y and $x+y$. Each coordinate contributes at most two to their total weight, giving
$$2n\ge 2k+\ell.$$
Thus the diagonal price is optimal here even with arbitrary depth. In particular a saving requires a gate with two independent masks of earlier products, since dependent masks can be reduced by swapping operands or XORing them and correcting the result by a linear term.

## 2. Allow one entirely unrestricted product

For two fives suppose seven gates suffice. By saturation the projected ranks must be six on both axes and the seven wires are independent modulo free functions on the union. Suppose six gates G have free operands. Move them first. If all outputs are obtained from G the preceding bound applies. Otherwise the two-dimensional output space has exactly one nonzero vector using only G. Its mask x has weight five or six, so permute the six gates to make it 31 or 63.

Up to exchanging axes, the earlier answer is either the first separate answer (single case) or the sum of both (mixed case). In particular $xG=Q_A$ on A modulo free readings. In either case express the second separate answer by $g+\delta G$ modulo free functions, where the last product is $g=uv$, with earlier masks $\alpha,\beta$ in u,v. The four indicators
$$uv,\quad u(v+1),\quad (u+1)v,\quad (u+1)(v+1)$$
are disjoint. Their masks $t_i$ are $\delta,\delta+\alpha,\delta+\beta,\delta+\alpha+\beta$. Thus the fourth mask is the XOR of the first three. Up to individual free corrections each indicator $C_i$ equals $t_iG$ on A and $Q_B+t_iG$ on B.

## 3. Two simultaneous conditions per pair

**Signed test.** For two different indicators and any H, writing $\chi(H)=(-1)^H$ gives
$$\chi(H)=\chi(H+C_i)+\chi(H+C_j)-\chi(H+C_i+C_j).$$
On A use $H=Q_A$. Its integer score is 32 modulo 64. A sum of four or fewer of G with any affine correction has score divisible by 64. Hence one of $x+t_i,x+t_j,x+t_i+t_j$ has weight at least five. This is `hit` in Lean. In the mixed case use the same argument on B with $t_i+x,t_j+x$ in place of $t_i,t_j$.

**Slice test.** On B suppose $C_i=C_j$ at some input. Make every G in the union of the two supports affine by fixing one free operand to its value at that input. Then $C_i+C_j$ is affine, since the two copies of Q cancel. Impose its zero test. Both indicators are then zero by disjointness, so $Q_B$ is affine there. This takes at most one plus the union size in equations. Therefore the union has size at least four (`cover`). In the single case $xG$ is free on B, so we may toggle x in either or both masks before this test. In the mixed case on A apply the same test with both masks shifted by x.

For pairs among the first three indicators the common origin works. For a fourth-indicator pair in the single case on B, the projection kernel on all seven gates is exactly the line x. Unless $t_i+t_j$ is zero or x, the difference cannot be constant, so the zero slice is inhabited. Lean exempts these two exceptions entirely and needs no fourth pair in the mixed case.

## 4. Finite conclusion

[Lean](Corner.lean) proves `contradiction` for every ordered triple of six-bit masks, both possible x and both cases by kernel reduction of the necessary tests. [Dependencies](Corner.log) use only propext and Quot.sound. The argument producing the tests is written mathematics. [Python](check.py) additionally uses the signed test on every pair and the occupied-slice test on the fourth pairs in both cases whenever the difference is outside $\{0,x\}$. In the mixed case each axis kernel involves the last gate, so no nonzero difference on G alone lies in it.

Of 45,760 unordered triples with repetitions per case, 60 survive the first three pairs in the single case with x = 31. They all give fourth mask zero. For example 3,36,39 give zero and the pair 3,0 has union size two. All 60 fail. The other three cases are empty before the fourth test. This excludes a single unrestricted gate anywhere among six gates with free operands.

The [log](check.log) also screens the indicated larger sizes **conditional on both ranks being one below the number of residual gates**, taking one gate below the diagonal bill. Tested counts denote the full multiset domain, pruned by adjacency. A passing tuple only satisfies necessary conditions. For instance the 5,6 case leaves such tuples. Neither their realizability nor the general seven-gate question follows from this screen. Run `bash replay.sh` here.

# 35.3 · A sharp proof barrier across all retained ranks

## What is forced

**Theorem 2.** Use the real and imaginary scalar entries of the normalized rank factor $x$ of §35.1 as variables. Use exactly (1) with normalization. A degree-six refutation is a polynomial identity
$$
                -1=\sum_\alpha |p_\alpha|^2+\sum_j h_j g_j ,
$$
where $g_j=0$ are the scalar equations, $\deg p_\alpha\le3$ and each $\deg(h_jg_j)\le6$. Complex squares mean squared moduli. Equivalently one can use real polynomials. At $Q=32$ **no such refutation exists at any $8\le r\le32$**, even if one also requires $\rho_E=I_r/r$. This is a statement about every polynomial of the indicated form, regardless of symmetry. It includes any family of cubic vector tests followed by constant positive quadratic combinations. It does not cover additional variables with independent higher-degree consequences, arbitrary denominators, or other hypotheses.

The exact threshold of a combined necessary test is as follows. First impose volume $Q\ge r$, $Qr\ge256$ and the topological divisibility conditions (2). Then ask if the stated degree-six system refutes (1). Define $L(r)$ as the first message dimension passing all three tests. For $8\le r\le32$,
$$
 L(r)=\min\{Q\ge\max(20,r,\lceil256/r\rceil):
   256\mid {Q\choose a}2^{Q-a}\text{ for all }0\le a<r\}.
$$
At every threshold, the degree-six witness can even impose $\rho_E=I_r/r$ in the formal equations. This last condition is used for positive tables only. Neither exclusion which proves the lower bound assumes a flat retained spectrum.

| Retained rank | First passing dimension $L$ |
|---|---:|
| 8, 9, 10, 11, 12 | 32, 29, 26, 24, 22 |
| 13–16 | 20 |
| 17–20 | 24 |
| 21 | 27 |
| 22–24 | 28 |
| 25–28 | 32 |
| 29, 30, 31, 32 | 33, 34, 35, 36 |

This is a sharp threshold for the combined test. It is a lower bound on the true operational price. The true threshold at each rank need not be attained by any table here.

## What is supplied

A table in [certificates](certificates) is an integer list in the 112-coordinate order of §35.2, divided by its positive entry at index 81. Each prescribes a linear functional on invariant diagrams of three copies. There are 46 different positive tables. The signs in the two negative certificates are separate. For a solution with a flat spectrum one could replace the right hand side of the second equation in (1) by a known scalar matrix. We verify this stronger equation on formal tables by also imposing $\rho_E=I_r/r$ against every allowed multiplier.

We use the standard first fundamental theorem for the real orthogonal and complex unitary groups at order six. Orthogonal invariants are spanned by metric pairings. Unitary invariants are spanned by pairings of unbarred with barred indices. In our dimensions the listed diagrams are independent. For instance assign a distinct index to each of three pairs, which isolates that diagram among matchings. Haar projection below is on a finite-dimensional vector space in a proof. There is no random control in the experiment.

## Minimum repair and proof

### A functional on all polynomial tests

Put $\mathcal H=\mathbb C^{16}\otimes\mathbb C^{16}\otimes\mathbb C^r\otimes\mathbb C^Q$. For the three-copy representation of $O(16)^2\times U(r)\times U(Q)$ the commutant on $\mathcal H^{\otimes3}$ has the diagram basis of §35.2. Let $\ell$ take the listed value on each diagram. Extend to arbitrary operators by first averaging under conjugation by the group. The table is real and adjoint invariant, so this is Hermitian. Equivalently let $Z$ be its unique trace-dual operator, $\ell(T)=\operatorname{Tr}(ZT)$. It is invariant and has trace one. The diagram values are unchanged under independent permutations of the three kets and of the three bras. These permutations commute with the group. Thus $Z$ is supported on the symmetric cube on both sides. This makes its entries consistent moments of commuting scalar variables.

The tensors of the four local matrix families are a basis by the product and full-span checks of §35.2. In each block the matrix of values $(\ell(F_{ij}))$ is real symmetric. Positive semidefiniteness of all such value matrices suffices for positivity on the full algebra. Indeed for $X=\sum c_{ij} F_{ij}$ the value of $X^* X$ is a sum of quadratic forms with positive metric $G^F$ on one index and the tested value matrix on the other. Different blocks multiply to zero. Every positive element has its square root in the algebra. Averaging preserves positivity, so $\ell$ is positive on arbitrary positive operators and $Z\ge0$.

The same calculation with the first complete copy transposed gives $Z^{\Gamma_1}\ge0$. Its group action conjugates the first copy. On each complex leg this changes the permissible matchings to the six obtained by interchanging ends 0 and 3. On a real leg all fifteen matchings are still present. The w families in §35.2 span exactly that commutant. Their values on this partial transpose are read off by undoing the same end swaps. The proof is independent of whether a polynomial being tested is itself invariant.

Read the coefficients of $Z$ as moments of bidegree $(3,3)$ in $x,\bar x$. Reduce the lower equal bidegrees by partial trace, and set moments with unequal bidegrees to zero. This enforces unit normalization times every multiplier of degree at most four. For squared moduli of homogeneous cubics of bidegree $(3,0)$ use $Z$, and for $(2,1)$ use $Z^{\Gamma_1}$. Complex conjugation covers the other two. For polynomials of lower or mixed degrees, different phase weights do not interact. Within each weight homogenize to the largest degree in that weight by multiplying lower terms by powers of $\|x\|^2$. Where the common degree is below three, sum the squares obtained by adjoining all coordinates of $x$ as factors as many times as needed. This preserves the value by partial trace. Thus every square of degree at most six has nonnegative value.

### Why every equation multiplier vanishes

Write the scalar constants in the quadratic equations homogeneously using $\|x\|^2$. By the moment rules it suffices to test the equations against bidegree $(2,2)$ multipliers. The moment tensor is invariant. The tensor equalities being tested are equivariant under the product group because the input groups are real and the partial traces respect the unitary groups. Consequently it suffices to test the average of each scalar linear combination of matrix equations with polynomial multipliers. The invariant index contractions are exactly the matching diagrams, with the tested factor marked. The message must be traced in that factor. For the isometry equation $E$ must also be traced there. Send the marked message edge to a straight link by the two copy permutations. Every remaining comparison is now one of the endpoint operations of §35.2. If the marked $E$ edge is straight, the symmetrized test is already implied by the isometry rows. Relabelling, adjoint and input exchange preserve the family of comparisons. Checking all three links of every canonical representative suffices.

For the additional flat marginal equation the marked $A,B,Q$ links are straight, and the $E$ link is closed with a factor $1/r$ if it was not straight already. The added rows of [equations](diagrams.py) impose exactly this. This proves vanishing for arbitrary multipliers through degree four, including the scalar normalizations removed by homogenization. Applying the functional to a proposed refutation would give $-1\ge0$.

### Exact replay and sharpness of the method

[verify.py](verify.py) evaluates all 144 tensor blocks in each orientation for every table. All global operations use arbitrary integers. The semidefinite test takes a positive diagonal pivot and replaces the remaining block by its Schur complement times that pivot, dividing out a positive common divisor. Negative diagonal entries or nonzero rows with zero diagonal fail immediately. This handles zero eigenspaces exactly. There are 13,248 checked blocks. Both changing the sign of the normalization and increasing the message swap by ten normalization units are rejected on every table. At $(32,8)$ the table also satisfies the onto equations on $E,Q$ against the same multipliers. At $(32,32)$ it is invariant under swapping $E,Q$.

The two negative certificates exclude the boxes $Q,r\le18$ and $Q\le19,r\le14$ by setting surplus coordinates to zero. The table at $(19,15)$ passes the square test but fails (2), while $(19,14)$ passes (2) but fails the square test. Both pass volume. The two comparisons are genuinely independent. For each $r$ the table at the displayed $L(r)$ proves the upper side for the test, and embedding into more message levels preserves the positive functional. Divisibility persists by multiplying by $1+z$. This proves the threshold formula.

In fact **volume plus degree six alone** first passes at 19 over the physical dimension range $r\le Q$. For fixed $r$ in the displayed range its threshold is the larger of $r,\lceil256/r\rceil$ and 19, increased to 20 at ranks 13 and 14. For this last statement allow an ambient retained space of size $r$ and no separate positive-definiteness equation. Pad the table at $(19,15)$ for $r\ge15$, or use the tables at ranks 8 through 14. Padding is substitution in polynomial identities, with no ability to consume a flag. The stronger flat test at the displayed combined thresholds needs no retained padding.

## Next irreducible reduction

A polynomial contradiction for the original equations at 32 must go beyond this degree or change the argument. The zero-mean monomials from global phase imply that averaging a degree-seven refutation would also give one through degree six. A degree-eight search may use four copies. The open issue is joint realizability of the moment data by an actual vector, not its positivity under the finite list of comparisons. No rank relaxation or decoder with extra information is an upper construction.

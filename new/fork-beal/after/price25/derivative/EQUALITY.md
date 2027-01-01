# Rigidity at equality

This continues [the probe-rank theorem](PROBES.md) under its assumptions and notation.

At rank exactly $2k$, the reading kernel on that test splits into local two-dimensional kernels and pairs coupled by invertible four-dimensional maps. The reachable quotient is a full cube. If there are b coupled pairs, computing the answer from those probe bits alone costs at least $k+b$ binary products.
**Every k-product straight-line computation** of Q from the free bank has all k gate coefficients one at the output, no earlier gate with a nonzero coefficient in a later operand, and $2k$ jointly independent operand directions on the test. After restriction, their span is a direct sum of two-dimensional local probe spaces. Individual factors may mix sites.

## 4. Classify equality

Suppose $\dim K=2k$. In the first step L has dimension $2|I|$. After restricting the rank-four sites to zero, no rank-three sites can remain by strictness. The residual subspace is the full direct sum of two-dimensional local spaces $Z_j$ on all sites $j\notin I$, since its dimension is the sum of those upper bounds.

Even before restriction, a site $j\notin I$ cannot have rank three. Its summand $\delta_j$ is constant on every coset of $Z_j$ in $P_j K$ by (1), because we can add any vector of $Z_j$ on j alone. The XOR over a three-dimensional image would be zero by grouping those cosets, whereas $[h\ne0]$ has odd weight and every quadratic-plus-linear function has even weight there. Thus its original rank is two. We can split off all the $Z_j$ by subtraction. It remains to describe L on the rank-four sites.

Identify the sites i and j in I as one group precisely when the maps from L to their blocks have equal kernels. On each such group all coordinates are invertible linear images of any one of them. We claim L is the **direct sum over those groups**. Work again over the extension field. With $B_0=B(T_0)$ as above, L equals its own perpendicular space for $B_0$, since it is isotropic of half dimension. Thus L is invariant under every block map
$$ A(T)=B_0^{-1} B(T) $$
where alternating forms are maps into the dual. Indeed $B_0(A(T)x,y)=B(T)(x,y)=0$ for $x,y\in L$.

Fix i and require some collection of other blocks to be zero. The new subspace of L remains invariant, and its projection at i is either zero or everything. For any nonzero projected x, the images $A_i(T)x$ comprise its three-dimensional perpendicular hyperplane for $B_{0,i}$ since $B_i(T)$ ranges over all alternating forms. Two nonproportional vectors in that hyperplane give distinct hyperplanes whose sum is the whole block.

Starting with full projection at i, add one zero requirement at a time, always on j outside its group. For each new j the original maps $P_j,P_i$ on K have distinct kernels of equal dimension. Choose $u\in\ker P_j$ with $P_i u\ne0$ and v with $P_i v$ independent of $P_i u$. Put $T=u\wedge v$. Then $A_j(T)=0$ but $A_i(T)\ne0$. Apply this operator to a vector satisfying the previous zero requirements whose i-th component is not killed. The projection after the new requirement is still nonzero, hence full by invariance. At the end L contains the whole four-dimensional space supported on that group with the prescribed invertible identifications. This proves the claim. All dimensions and kernel equalities descend to the binary field by rank invariance.

No such group can be a singleton because L is isotropic for the nonsingular block form $B_0$. With four dimensions per group and $\dim L=2|I|$, all groups must have size two.

## 5. The quotient support and the additional charge

Each remaining single site has a two-dimensional quotient $F/Z_j$. All four words occur. Otherwise every function on the image of at most three points in a binary plane would have an affine extension, contradicting odd weight of $f_j$ on the six labels. Its induced answer is nonaffine on the plane, hence has odd weight there.

For a pair the kernel is the graph $(h,Ah)$ of a binary invertible map A between blocks. Equation (1) says $\delta_i(h)=\delta_j(Ah)$, so $D(Ah)+D(h)$ is linear. By nonsingularity of the polar of D there is s such that $D(Ah)=D(h+s)+D(s)$. The number of zeros of $D(Ah)$ is six, so $D(s)=0$ since the complementary count would be ten. It follows that $A^{-1}\Gamma=\Gamma+s$.

For $x,y\in\Gamma$ the quotient word is $z=x+A^{-1}y$. The point $y'=A^{-1}y+s$ varies over $\Gamma$, so z ranges over the full four-bit space. The function $u\mapsto f_j(A(u+s))$ on $\Gamma$ has the same pair differences as $f_i$. They differ by a constant. Therefore $f_i(x)+f_j(y)=\delta_i(z+s)+\text{constant}$. This has odd weight on the sixteen quotient words by the formula in section 2.

There are $k-2b$ singles and b pairs. Their quotient words run independently over the full $2k$-bit cube. Any rank-$2k$ probe list and this quotient encode the same linear quotient up to affine changes. A sign on n bits with odd answer weight has normalized mean with denominator exactly $2^{n-1}$ when $n\ge2$. Multiplying the independent signed means gives denominator
$$2^{(k-2b)+3b}=2^{k+b}.$$
Each binary product can cost at most one power of two in this denominator by the [backwards signed expansion](../../bank24/BODY.md). This proves the additional charge.

## 6. From arbitrary shared products back to free operands

In a k-gate computation, collect the inputs of each gate into two free forms plus two combinations of earlier products. Collect its final answer into a free correction plus a combination of product wires. After absorbing the final correction, the $2k$ free forms used as gate operands admit a decoder for the corrected answer. Consequently they have rank $2k$, and no matched pair can occur by the preceding charge. Their bits fill the whole cube, and the output is quadratic there because it is a sum of functions of the independent two-dimensional quotient words after an invertible affine change.

Use those $2k$ operand bits themselves as coordinates $(x_j,y_j)$. Gate j has form
$$g_j=(x_j+U_j)(y_j+W_j)$$
where $U_j,W_j$ are linear combinations of earlier gates. No nonempty combination of gates can be affine. Its highest-index gate has the private monomial $x_jy_j$. The last gate must be used, as fewer than k products are impossible. The terms involving only one of its two new variables force $U_k,W_k$ to be affine since the result is quadratic on the full cube. Hence both vanish. Subtract that gate and descend. At each earlier step the gate must be used since no later gate needs it and discarding it would violate the lower bound. This proves the rigidity assertion.

The argument concerns optimal local projections. [The two-axis proof](../PAIR.md) uses it to charge repeated classes. No assertion about historical selection follows.

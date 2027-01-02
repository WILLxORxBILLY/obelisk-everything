# 35.4 · A rank obstruction with a spectral margin

## What is forced

**Theorem 3.** In any exact product solution let $t_M(q)$ and $t_E(a)$ be the sums of eigenvalues after the first $q$ and $a$ of the normalized message and retained marginals respectively, ordered decreasingly. The message spectrum equals the nonzero spectrum of $J/256$ by purity. For $1\le k\le16$ define
$$
 a(q,k)=\min\{j\in\{0,\ldots,q\}:
       2^{1+\lfloor(k-1)/2\rfloor}\nmid {q\choose j} 2^{q-j}\}.
$$
Then, in arbitrary dimensions,
$$
 t_E(a(q,k))\le k\,t_M(q),\qquad
 t_M(q)\ge\frac{(256-q\,a(q,k))_+}{256(1+k)} .                          \tag{4}
$$
The first inequality uses the product test. The second also uses full isometry. At 18 the second gives $t_M(18)\ge1/896$. At 19 its numerator is zero, but combining the first inequality with the 21 squared norms gives the strictly positive bound
$$
 t_M(19)\ \ge\ \frac{b}{48\|\sum_i w_i C_i\|_1}
                    \ >\ 4.370584\cdot10^{-9}.                         \tag{5}
$$
This is a bound on the normalized spectral tail of **every** exact solution, including encoders with unequal retained eigenvalues and no readable labels. It rules out an arbitrarily small total mass above the nineteenth Choi eigenvalue. It is not a finite accuracy theorem for the path decoder. No sharp constant in (5) is claimed.

## What is supplied

Marginals are defined by the normalized isometry tensor. These spectra are invariant under the change into the real chart. They use a trace, without supplying any distribution of commands to the device. As in the parent, the product property must hold on the full real product test by exact polarization. The topological input is the order $2^{\lfloor(k-1)/2\rfloor}$ of the reduced complex tautological class on real projective $(k-1)$-space.

## Minimum repair and proof

Fix the leading $q$ message projection $P$, padding by zero if needed. Choose a real basis vector in slot $B$ and $k$ distinct real coordinate directions in slot $A$. Write $W_i$ for the $Q$ by $r$ output amplitude matrix of each corresponding input in a convention with common column Gram $T$ of spectrum $\rho_E$. Then $W(y)=\sum_i y_i W_i$ satisfies $W(y)^*W(y)=T$ for every real unit $y$. Let
$$
                     G=\sum_i W_i^*(I-P)W_i.
$$
Cauchy–Schwarz on the sum gives $W(y)^*P W(y)\ge T-G$. On the positive spectral subspace of $T-G$, the map $PW(y)$ is injective for **every** real unit $y$. Because it depends linearly on $y$, it embeds that many complexified tautological lines in a trivial $q$-bundle. The argument of §35.1 bounds the number by $a(q,k)$. Hence $\operatorname{Tr}G\ge t_E(a(q,k))$ by tracing the complementary subspace and using the minimum-trace principle.

Average this inequality over all $k$-subsets of the first basis and all sixteen values of the second. Each coordinate pair occurs with relative weight $k/256$, yielding $k\,t_M(q)$. The same proof works for rectangular real product alphabets of dimensions $n,m$ with $k\le n$ and volume $nm$. The second bound follows because the projection onto the two leading subspaces has rank $qa$, so its overlap with the joint output on the normalized input identity is at most $qa/256$. Its missing mass is at most $t_M(q)+t_E(a)$.

**Transporting the signed comparison.** Let $x'$ be $x$ clipped to the leading 19 message and 14 retained levels. Keep it unnormalized. In eigenbases of both marginals each raw contraction $z_j$ differs by at most
$$
                   |z_j(x)-z_j(x')|\le3(t_M(19)+t_E(14)).
$$
There are three equality links per output leg. Telescope the removal of disallowed indices one link at a time. Each term has the two endpoint tensors restricted to a tail of that leg. Their Frobenius norms are each at most the square root of the corresponding tail mass. The other four tensors have norm at most one. The absolute value of the complete contraction is bounded by the product of these norms. Indeed group any two adjacent vertices, contracting all shared indices by matrix multiplication and using Frobenius submultiplicativity. Repeat until no edges remain. No edge joins a vertex to itself, even when it joins two ket vertices. Real parts and exchange averages preserve the bound.

Let $c=\sum w_i C_i$ from the 19 by 14 certificate. The equation rows vanish on $z(x)$ regardless of the **actual** output dimensions. They only use trace links and the fixed input size. Thus $c z(x)=-b$. By contrast $c z(x')\ge0$ because all the comparison operators are positive in the clipped dimensions, even for unnormalized vectors violating the equations. The triangle inequality now gives $b\le3\|c\|_1(t_M(19)+t_E(14))$. Since $a(19,15)=14$, (4) gives (5). The [exact calculation](spectrum.py) uses the integer certificate and rational comparison only.

## Next irreducible reduction

The spectral bounds combine a constraint on actual vector bundles with an algebraic inequality that survives clipping. They do not force any mass beyond 32. To do so by this route would require an additional obstruction that can see a property absent from the third moments, or a stronger transport theorem for the joint spectrum.

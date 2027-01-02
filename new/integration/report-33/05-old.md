# 33.5 · A single question about the old register

## What is forced

**Theorem 4.** In the original two-write problem, if even one nontrivial sharp binary question about the **old factor alone** is readable exactly on the retained system, then $Q\ge36$. No Pauli hypothesis. No restriction on the old rotations. It follows that any five-qubit solution must lose every such sharp question. By spectral calculus the same holds for any nonconstant old Hermitian observable represented by an exact intertwiner.

## What is supplied

In the common tensor chart assume that $P=I_{16}\otimes P_0$ is a nontrivial projection and $V^*(I\otimes H)V=P$ with $0\le H\le I$. This is a property on the logical space. Binary test statistics on the path list alone do not give it. In particular $P$ is not a history-address register, and the language does not supply it.

## Minimum repair and proof

By saturation on both eigenspaces, $(I\otimes H)V=VP$. By restriction to the minimal support $E$, $H$ is a projection. Split into answer sectors $b=0,1$. On any latest line $y$ the old projection in the coordinates of the available $x$ has the form $cI+$ transpose-skew by the real pair tests, where $c=\operatorname{rank}P_0/16$. Transposition gives the complementary spectrum about $c$. Both zero and one occur, hence $c=1/2$. Thus the old sectors have size eight each. The retained sectors have sizes $r_0,r_1$ summing to $r$.

Fix $b$ and a retained observable supported in that sector. Its logical pullback is supported on the matching input sector by intertwining. Compress at $y$ to the old space in the real coordinates for $x$. The resulting matrix $M$ satisfies
$$
 M=P_b M P_b,\qquad M+M^t=2\alpha I,\qquad P_b^t=I-P_b ,
$$
where $P_b$ now denotes the rotated old projection and $\alpha$ is the same normalized global trace at every $y$. Multiplying by $P_b$ on both sides gives $M=2\alpha P_b$. Undo the rotation. Consequently, within either **fixed physical old sector**, for each latest $y$, the entire old input is replaced on the retained side by the **same** state $\tau_b$ of rank $r_b$. This extends from the real histories to arbitrary complex old states in that sector. It follows by linearity of the operator identity just proved. Unlike the earlier line test, it includes off-diagonal old matrix units.

For precision, diagonalize $\tau_b$ with positive eigenvalues $\lambda_l$. On a basis $a=1,\ldots,8$ in that old sector, write
$$
 V(y\otimes e_a)=\sum_{l=1}^{r_b}\sqrt{\lambda_l}\,B_{a,l}(y)\otimes e_l .
$$
The replacement identity on matrix units gives $\langle B_{a,l}(y),B_{a',l'}(y)\rangle=\delta_{aa'}\delta_{ll'}$. These are columns in the **same** $Q$-space. Each is linear in $y$ because the rotation has already been removed. Thus the sixteen coordinates and their pair sums force a rectangular isometry pencil on all real unit $y$ with $8r_b$ columns.

For $Q<36$ one has $r\ge\lceil256/Q\rceil\ge8$. One sector therefore has at least 32 columns. Discard extras in the proof. For $Q<32$ this is impossible by dimension. At 32 the square pencil would require divisibility by 128. For the remaining cases apply the exterior test of §33.4 with $m=32$ and $k=Q$. Here are the exact final four residues $\binom{Q}{a}2^{Q-a}\bmod256$.

| $Q$ | 28 | 29 | 30 | 31 |
|---:|---:|---:|---:|---:|
|32|128|0|192|64|
|33|0|128|128|64|
|34|0|0|128|0|
|35|0|0|0|128|
|36|0|0|0|0|

The [independent recurrence](contrast.py) checks both expansions. Passing at 36 only ends this test. A question about a pure front factor obeys the same result on the product writer by exchanging slots. The symmetry argument would not be valid for arbitrary writer twists.

### Adversary against assuming Pauli readability

At $Q=64$ the quaternionic upper bound can work while **no** nonzero Pauli label is readable in a given tensor frame. Use the product writer. On each slot before extraction insert the real reflection
$$
 R=I-2uu^t/1496,\qquad u=(1,2,\ldots,16)^t .
$$
All real vectors remain real. The inverse column alignment changes accordingly. This is a genuinely non-Clifford terminal isometry. With the retained index first the single-slot unscaled matrix is
$$
 \begin{pmatrix}I&iI\\J&-iJ\end{pmatrix},
$$
with the usual $1/\sqrt2$ normalization. The three retained traceless generators pull back, divided by $i$ and up to sign, to real skew matrices $H_j$. Before reflection their span contains exactly three nonidentity phase-free words. After reflection no such word is in the span. Indeed the maximum over the 255 nonidentity real signed representatives $P$ of the squared normalized projection
$$
 \sum_j \big|\operatorname{Tr}(P^t R H_j R^t)/16\big|^2
$$
is $721255048740864/1282231197761536<1$, by [integer replay](contrast.py). Multiplying by a Hermitian phase does not affect the squared projection. A simple tensor lying in the tensor product of two subspaces has each nonzero factor in its matching space, by partial contraction. The two-slot sender is unitary onto its outputs. Therefore its readable algebra contains no nonidentity Pauli in these coordinates. Even allowing an arbitrary change of old basis only the two old generating bits could then be recovered as Paulis with the front fixed.

## Next irreducible reduction

The reflection example refutes an automatic three-label premise at the known upper endpoint. It has old-only questions, so it passes the second test at a price above 35. To rule out five qubits by the new results one would still need to force at least one of the excluded structures at that price. The obstruction does not derive such a premise from pure incidence.

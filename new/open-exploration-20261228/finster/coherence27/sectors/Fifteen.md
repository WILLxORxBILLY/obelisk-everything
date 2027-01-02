# 178 · All fifteen charged axes with internal matrix variation

[Five arbitrary planes and the aggregate bound](README.md) · [Six stars, 175](../balanced/README.md) · [Earlier balanced result, 24](../../joint/mark/README.md) · [Actual 30-site failure, 173](../../resolve26/sharp/README.md) · [Certificates](check.py)

## 1. New scope

Use the fifteen unsigned two-qubit Pauli directions, equivalently the edges of the six-center frame of 175. A common unitary conjugation is allowed. Distinct directions anticommute on incident edges and commute on disjoint edges. Choose a fixed Hermitian sign representative P on each. Allow **all** laws of matrices
$$
 X=I+rP+Z
$$
on each occupied edge as in 177. Thus Z is traceless on each block, commutes with P and has within-block eigenvalues $\pm|v_\pm|$. Use expectations conditional on the unsigned edge and the trace-square law. Assume on each occupied edge
$$
 E Z=0,\quad a=E r^2,\qquad V=E\tau(Z^2)\le a/4,\qquad
 \|E(rZ)\|_\tau\le a/256. \tag{1}
$$
There is no fairness requirement on the sign of r. Neither a pointwise splitting bound nor independence of spectral and orientation data within a draw is used. For instance, on each block choose any split direction and average over both signs of that direction, conditional on the remaining data. This removes both first moments without fixing the split magnitudes. Such averaging is a sufficient construction only. It is not asserted to lower an arbitrary law's price.

**Theorem.** The crossing inequality holds, with equality only at W on one of the six stars. This includes populations spanning the full fifteen real traceless coordinates. In particular the 30-site false saving in 173 is excluded. There is a more general sufficient test in §3 for any partition into these fifteen slots, with no Pauli or sign-plane constraint.

## 2. The invariant that pays for disjointness

Use $u=a-1$ and $v=b-1$ where b denotes $E r'^2$ on a second edge. For disjoint edges with matrices $X=I+A,Y=I+B$, write
$$
 P_2=E\tau(XYXY),\qquad D=E\sqrt{\det X\det Y}.
$$
The elementary four-root inequality of [19](../../support/rank/README.md) and $\tau(XYXY)\le\langle|\lambda|^2\rangle$ give
$$
 C_{ij}\ge\max\{.14P_2,\ .32P_2-.18D\}.
$$
Indeed $3\operatorname{Var}(|\lambda|)\ge M^2-\sqrt{\det X\det Y}$ and $C=.14\langle|\lambda|^2\rangle+.72\operatorname{Var}(|\lambda|)$ pointwise. Here $D\le uv$ by the two block determinants. Further
$$
 \begin{split}
 P_2&\ge(1+a)(1+b)-uV_j-vV_i-V_i V_j-ab/24\\
 &\ge p=4-1/16-1/24+(2-1/4-1/16-1/24)(u+v)+(1-1/2-1/16-1/24)uv.
 \end{split} \tag{2}
$$

To prove the first line, the mean traceless parts are orthogonal, so $E\tau(AB)=0$. In the terms $2E\tau(A^2B+AB^2)$ use $A^2=r^2I+2rPZ+Z^2$. The square of Z is scalar in each block and thus orthogonal to the other Pauli direction. The remaining cost in absolute value is at most $4(\sqrt b\|E(rZ)\|_\tau+\sqrt a\|E(r'Z')\|_\tau)$. In $E\tau(ABAB)$ the two pure directions give $ab$ by commutation. A single Z or Z' vanishes by orthogonality to its own direction and commutation of the two directions. Two from the same site cost at most $bV_i+aV_j$ by trace Cauchy. One from each costs at most $4\|E(rZ)\|_\tau\|E(r'Z')\|_\tau$. For three factors from the remainders, one site contributes $Z$ twice, and the other contributes one direction and one Z'. The relevant two terms are
$$
 2 E\tau(ZP' Z\,E(r'Z'))\quad\text{and the term with sites exchanged}.
$$
Their combined absolute value is at most $4(V_i\|E(r'Z')\|_\tau+V_j\|E(rZ)\|_\tau)$ by $\|M\|_{\rm op}\le2\|M\|_\tau$. Finally the four-remainder term costs at most $V_i V_j$. Indeed $|\tau(ZZ'ZZ')|\le\tau(Z^2 Z'^2)$, and the two block-scalar squares pair exactly by their traces since the directions are orthogonal. The error coefficient is at most $10/256+4/256^2$. This is less than $1/24$, as required in (2).

### Scalar comparison

The mark $x_i=E z_X$ in 177 satisfies $x_i\le u+V_i\le(5u+1)/4$. Put $F(u)=B((5u+1)/4)$. On the entire quadrant,
$$
 \max(.14p,.32p-.18uv)>.94+\sqrt{F(u)F(v)}/6 . \tag{3}
$$
Write $t=\sqrt{uv},\ z=u+v-2t\ge0$. For $t\le6$ use the second term, otherwise the first. If the selected term is E, both $E-.94$ and $36(E-.94)^2-F(u)F(v)$ have strictly positive constant and nonnegative other coefficients after substitution of $t=6s/(1+s)$ with the denominator cleared, or $t=6+s$ respectively. Check $t=6$ directly or by the second chart. For $F(u)=l+bu+du^2$ use
$$
 F(u)F(v)=l^2+lb(2t+z)+ld((2t+z)^2-2t^2)+b^2t^2+bdt^2(2t+z)+d^2t^4.
$$
[Replay](check.py) uses exact coefficients and [an independent reader](audit.py) uses rational interpolation, including the closed endpoints.

## 3. The whole support

With the notation of 177 use normalized entries 1 on the diagonal, $-1/4$ on incident edges and $1/6$ on disjoint ones. This matrix G is positive semidefinite. The unoriented incidence matrix N (six rows) satisfies $NN^t=4I+{\bf1}{\bf1}^t$ and
$$
 G=(5/3)I-(5/12)N^tN+(1/6){\bf1}{\bf1}^t .
$$
It is $5/3$ times orthogonal projection onto $\ker N$. The disjoint coefficient is forced among constant choices by the all-ones and centered incidence tests, giving opposite constraints. This explains why the same five-direction price can hold on the larger system.

The diagonal bound of 177 gives $C_{ii}\ge c+B(x_i)$, the incident one gives $C_{ij}\ge c-\sqrt{B(x_i)B(x_j)}/4$ because $\tau(U_iU_j)=0$, and (3) gives a **strict** disjoint payment. Hence $L\ge c+a^tGa$ using the weighted vector of 177 §3. At equality no two occupied edges can be disjoint. The only way to occupy five pairwise meeting edges is one full star. Apply 177 for equality.

For arbitrary laws, even without the hypotheses (1), this is a sufficient certificate whenever the diagonal J and incident lower bound (2) in 177 and the disjoint two-trace lower bound above dominate their respective target entries. More generally retain their **weighted differences** from these entries, including negative differences, and add $a^tGa$. The resulting number lower-bounds $L-c$ for *every* measurable fifteen-way assignment. All entries are contractions of conditional moments through order two in shape coordinates or in the matrix absolute value plus scalar spectral readings. No eigenvalue of a product is needed. For n supplied atoms with the readouts this takes linear arithmetic work at fixed dimension and number of slots. No global algorithm selecting a sufficient assignment has been proved.

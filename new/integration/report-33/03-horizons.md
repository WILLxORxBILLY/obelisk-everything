# 33.3 · A global redesign has to cancel exponentially many coefficients

## What is forced

**Theorem 2.** For the real product writer at every $T$, any sender with at least $2T-1$ independent exactly readable Pauli labels has $Q\ge8^T$. The minimum within this class is $8^T$. This includes the Clifford extraction problem for the product writer. In fact Clifford extraction still costs $8^T$ with arbitrary local changes of basis before the Clifford.

For a sender built from arbitrary Clifford gates, pure stabilizer blanks and $t$ individual Pauli rotations, let $s$ be the number of qubits sent. On the product writer, for $s<3T$, necessarily
$$
 t\ge 4(3T-s)+2.
$$
In particular $s=2T$ requires at least $4T+2$ such rotations and at least $4^T-1$ precisely vanishing coefficients that receive a nonzero direct contribution. They can share gates. This does **not** price the number of gates exponentially. For the two-write product writer at five qubits the strengthened bound is six rotations. Even with arbitrary legal writer twists at two writes, at least four rotations are necessary.

## What is supplied

Here product means that all products of the historical lines occur in fixed real tensor coordinates. The rotating product tape is admissible. The theorem does not suppose that every minimum writer has this property. The circuit bounds count terminal operations relative to this chart. Each rotation is the exponential of a single Hermitian Pauli times a purely imaginary scalar, of any weight or angle. Clifford angles can be absorbed. Nonstabilizer resources must be prepared inside this accounting for the circuit statement. The preceding channel theorem has no such preparation restriction.

## Minimum repair and proof

**The zero test.** Let $D=16^T$ and $v$ be an $8T$-bit Pauli label. Put
$$
 F(v)=\prod_{i=1}^T(1+q_i(v)),\qquad q_i(a_i,b_i)=a_i\cdot b_i
$$
over the binary field. Value one means every local factor is transpose-symmetric. Coordinate and pair tests span all real symmetric matrices. By taking products, $N(P_v)=0$ whenever $F(v)=1$ and $v\ne0$. This uses equality of the whole retained marginal on histories. It is independent of the coefficient basis on the output.

For a subspace $W$ of $m$ readable labels no nonzero member can have $F=1$. The restriction of $F$ to that subspace is the point indicator of zero. Its Boolean degree is $m$, by the coefficient of the full monomial, hence $m\le2T$. More generally **any** linear $m$-space with $m\ge 2T$ contains at least $2^{m-2T}$ values with $F=1$. Indeed a nonzero Boolean polynomial of degree at most $d$ has support of size at least $2^{m-d}$. Split at the last variable. Equal restrictions double the inductive count. Otherwise their sum has degree at most $d-1$ and each point of that sum contributes at least once. This is the usual Reed–Muller minimum distance argument, with $F(0)=1$.

**The extra label saved in the hypothesis.** If any $N(P_v)$ is nonzero then every translate by $W$ survives. This follows by the exact intertwining of §33.1, testing against a retained observable and its products. Outside $W$ every such coset therefore has zero values of $F$ throughout. But the Boolean function
$$
 G(v)=\bigoplus_{w\in W} F(v+w)
$$
has degree at most $2T-m$, since summing along each independent direction takes a finite difference. Also $G(0)=1$. For $m=2T$ it is constant, so no external coefficient survives. For $m=2T-1$ it is constant or one plus a linear form. In the latter case a single Pauli conjugation average, as in §33.1, kills all external survivors. If $p$ is the number of averages, $p+m\le2T$. By the rank lemma and $Qr\ge D$,
$$
 2^p Q\ge Dr/2^m,\qquad Q^2\ge D^2/2^{m+p}\ge64^T .
$$
The quaternionic tensor product meets the bound. The averaging argument applies to any terminal isometry with these readable labels.

**Arbitrary local basis changes.** Suppose the local lines have first been changed by arbitrary unitaries $U_i$. If a nonidentity product Pauli is readable, its mean on paths must be zero. Since choices are independent as a set, at least one factor $P$ has zero expectation on every local line. Equivalently $U_i^* P U_i$ is transpose-skew. With $J_i=U_i U_i^t$ this requires $J_i P^t=-P J_i$. Fix one nonzero Pauli coefficient of $J_i$, with label $a_i$. Multiplication by $P$ permutes the coefficient addresses up to phase, so
$$
 q_i(v)+B(a_i,v_i)=1
$$
is necessary on that factor. The same choice of $a_i$ works for all labels. The modified product polynomial still has degree at most $2T$ and constant term one. Thus a readable space has dimension at most $2T$ in these changed coordinates as well. A Clifford split sending $s$ qubits leaves at least $8T-2s$ readable labels in binary dimension, by restricting the sent Pauli coordinates. Hence $s\ge3T$. This paragraph proves the dimension cutoff, without assuming the stronger coset test after complex local basis changes.

### A circuit needs both independent directions and dependencies

Move the Clifford part to the end by conjugating the rotation axes. Write $K$ for the linear space of logical labels whose images **under the Clifford part alone** have identity on all sent coordinates. Start with operators tensored with identity on blank qubits. Then $m=\dim K\ge8T-2s$. Let $Z$ be the blank stabilizer label space, after initial Clifford preparation. Let $R$ be the rank of the $t$ rotation axes modulo $Z$. Both counts below concern the very same sender.

1. **Directions.** For each fixed input representative $P_u\otimes I$ with $u\in K$, the commutator sign against an axis depends only on the axis modulo $Z$, since this representative commutes with every blank stabilizer. Commuting with all axes thus imposes at most $R$ linear equations. At least $m-R$ independent labels in $K$ pass the rotations unchanged and are readable on the remainder. No adjustment of the input representative is needed.
2. **Dependencies.** In propagating the unsent Clifford observable backwards, the unbranched term keeps its original label with coefficient the product of the corresponding nonzero cosines. Every branch that switches axes adds exactly those axis labels. On compression to the blanks it can return to the original logical Pauli only when their sum belongs to $Z$. An axis dependent on later axes modulo $Z$ in this backward order may be the *first switch*. Force the original label to commute with every such axis. These are at most $t-R$ linear equations on $K$. On the remaining space of dimension at least $m-(t-R)$ there is no returning switch, so the original coefficient is nonzero. The zero test then gives $t-R\ge m-2T$.

If $s<3T$, the extra-label result forces $m-R\le2T-2$. Thus $R\ge m-2T+2$, proving the rotation count when added to the dependency bound. At $T=2$ Theorem 1 strengthens the direction bound to $m-R\le2$ for every $Q<64$ even with twists. At $s=5$ this demands $R\ge4$ unconditionally and $t\ge6$ with the product zero test.

Moreover the direct term is present for every $u\in K$. At least $2^{m-2T}-1$ distinct nonidentity coefficients from this family must vanish by exact cancellation with switched terms, whether or not the implementation was discovered by a perturbative method. In particular arbitrary circuits with no returning switches cannot beat $3T$ qubits. This includes genuinely non-Clifford families with any number of independent rotation axes modulo the blanks. These bounds allow interference in all other cases.

## Next irreducible reduction

There is no general license to replace hidden rotations by a product writer. Even on that writer, the angle-dependent cancellations in a circuit with dependent axes can occur. The next section gives a separate restriction for the original twisted problem. The gap between $2T$ and $2T+1$ qubits is still a question about global isometries.

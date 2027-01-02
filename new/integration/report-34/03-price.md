# 34.3 · The rank problem and a two-label obstruction

## What is forced

**Theorem 2.** In the common real chart of §34.1, at $Q\le32$ there is at most **one** independent readable logical Pauli label. If there is one, $Q=32$, the sender is unitary onto $32\otimes8$, and the label is skew in precisely one slot, nonconstant and symmetric in the other. Any two independent labels exclude every five-qubit sender, including those using nonstabilizer operations. This holds in each chart allowed by Theorem 1, including any real orthogonal changes of the two bases. No nonconstant sharp question on either factor alone can be readable at this price.

Moreover a single product of two transpose-skew Hermitian involutions already forces $Q\ge40$. This conclusion does not depend on either involution belonging to a chosen Pauli basis.

## What is supplied

Call the two slots $A,B$. The message dimension is $Q$, the retained support dimension $r$. In an aligned real chart the exact unrestricted decision is the following finite rank test. Use the unnormalized input-first Choi matrix of the retained channel, so its partial trace over $E$ is the identity. Partial transposes act in the real bases. Seek
$$
  J\ge0,\quad \operatorname{rank}J\le Q,\qquad
  \operatorname{Tr}_E J=I_{256},\quad
  J+J^{\Gamma_A}+J^{\Gamma_B}+J^{\Gamma_{AB}}=4I_{256}\otimes\tau ,
$$
$$
  \tau=\operatorname{Tr}_{AB}J/256>0,\qquad
  \lceil256/Q\rceil\le r=\dim E\le Q .
$$
The last equality in the first line fixes the projection onto symmetric by symmetric input matrices. It removes exactly $136^2-1=18495$ nonidentity coefficient blocks. The first inequality on $r$ follows from isometry, the second from Schmidt rank on one real product. For sufficiency factor $J$ into at most $Q$ Kraus columns and keep their index coherently as the entire message. The trace equation gives the isometry, the other equality gives the constant marginal by real polarization. The real product tape and phase-correct controlled recovery in §34.1 suffice at every stop. Conversely §34.1 gives precisely these equations for any successful minimal writer. In particular one can pad the **message** to 32 without increasing $r$. Deleting the rank bound gives a replacement channel even at $r=8$ with rank 2048. Feasibility of that relaxation would decide nothing.

For logical Hermitian Paulis $P_v$ write $q_A(v),q_B(v)$ for their local transpose signs in bit form and $q=q_A+q_B$ over the binary field. A label is readable when $V^*(I\otimes H)V=P_v$ for a retained Hermitian contraction. Saturation on both eigenspaces implies $(I\otimes H)V=VP_v$. Products are then represented exactly, since the partial contractions of $V$ span $E$. This also forces every algebra identity on these representatives. In particular these labels form a binary space. For any such label, retained answer sectors are orthogonal and count towards $r$. No joint measurement of noncommuting labels is needed.

## Minimum repair and proof

### One label skew in both slots

Split each slot into conjugate eigenspaces of size eight. Identify each negative basis with the conjugate of the positive basis. The plus answer of the product involution has input sectors $++$ and $--$. A real product with coordinates $(z,\bar z)/\sqrt2$ and $(w,\bar w)/\sqrt2$, for arbitrary complex unit $z,w$, projects to that answer with probability one half. Here the factors of one half are exact vector norms. The conditioned retained state is always $\tau_+=2\Pi_+\tau\Pi_+$, with $\Pi_+$ the retained answer projection. Also $256\tau=\operatorname{Tr}_{Q}VV^*\le Q I$.

Restrict $V$ to each of these 64-dimensional sectors, obtaining trace-preserving channels $N_0,N_1$ into the same retained sector. Average the two identities for $z$ and $iz$. This cancels the cross terms between $++$ and $--$. Complex product projectors span every matrix by polarization, so
$$
             N_0(Z)+N_1(Z^t)=2\operatorname{Tr}(Z)\tau_+ .
$$
Thus $J_0+J_1^{\Gamma_{\mathrm{in}}}=2I_{64}\otimes\tau_+$. The partial transpose here has operator norm at most one. In fact $J_1^{\Gamma_{\mathrm{in}}}=(N_1^*\otimes{\mathrm{id}})(\mathrm{swap}_{r_+})$ by matrix units, and the other partial transpose is its full transpose. The adjoint is unital completely positive and the swap is a Hermitian contraction. Consequently
$$
 64=\operatorname{Tr}J_0\le Q\|J_0\|\le Q(1+Q/64).
$$
At 39 the integer comparison is $4017<4096$. This proves the bound. There is no optimization over the sign of a complex conjugation at runtime.

### A mixed label leaves no spare space

A nonzero symmetric by symmetric word contradicts the product tests. A purely local sharp projection would require $Q\ge36$ by [§33.5](../report-33/05-old.md), now applicable to either factor by Theorem 1. For the remaining possibility take the skew involution on $A$ and symmetric involution on $B$. Fix a real eigenvector of the latter and vary the real first input $(z,\bar z)/\sqrt2$. In each answer sector the conditional input now runs over every pure state on a complex eight-space. The retained channel there is exact replacement by a state of rank $r_\pm$ on the corresponding sector. Its Choi rank is $8r_\pm$. Hence
$$
   8r_+\le Q,\quad 8r_-\le Q,\qquad 256\le Q(r_++r_-).
$$
At $Q\le32$ equality holds throughout. The isometry is onto, $\tau=I_8/8$, and both sectors have size four.

### Two labels force a forbidden square pencil

Suppose that $W$ is a two-dimensional readable space. On all three nonzero words $q=1$. Thus its polar is nondegenerate and precisely one of the two local polars is zero on $W$. Rename that factor $A$. The two generators anticommute, so their retained algebra acts on a qubit with multiplicity four. Explicitly diagonalize the first involution and use the second to identify its opposite eigenspaces. Write $E=\mathbb C^2\otimes F$ with $\dim F=4$.

Take any traceless observable $H$ of $F$. The operator
$$
             M=V^*(I_Q\otimes I_2\otimes H)V
$$
commutes with $W$. Its coefficients on $W$ vanish by the tensor trace since $V$ is onto. If a coefficient at $v$ survives, $v$ commutes with $W$ and every $v+w$ must avoid symmetric by symmetric. Indeed $P_w M$ is itself a retained pullback. Multiplication translates coefficient addresses bijectively, so cancellation at that translated address is impossible.

If $q(v)=0$, both local bits must equal one. If $q(v)=1$, then $q(v+w)=0$ for all three nonzero $w$, so $q_A(v+w)=1$ at those three addresses. But $w\mapsto q_A(v+w)$ is affine on the plane since its local polar is zero. The other of the three bits equals the fourth, so $q_A(v)=1$ again. This is the crucial forced extension from three comparisons. Every coefficient of $M$ is therefore skew on $A$.

For each real unit $y$ on $A$, the channel to $F$ with input $y$ on the first slot replaces the **entire complex** second slot by $I_4/4$. This follows by compressing $M$ against $y$ for every traceless $H$. Group the retained qubit with the message for this lower bound, explicitly paying its factor of two. The matrix with columns
$$
    2(I_{64}\otimes\langle l|)V(y\otimes |b\rangle),\qquad
                1\le b\le16,\quad 1\le l\le4
$$
is square of order 64 and unitary by replacement on matrix units. Its entries are real-linear in the sixteen coordinates of $y$. Normalize the first coordinate matrix to identity by left multiplication. Polarization gives fifteen skew-adjoint anticommuting unitaries. Pair fourteen of them, multiplying each pair product by $i$. The resulting seven commuting involutions have joint sectors of equal dimension since a generator in each pair flips just its own sign. This requires $128\mid64$, impossible. The proof is independent of how many unused ancillary levels were initially proposed.

**Circuit consequence.** In aligned coordinates, on the Clifford plus individual Pauli rotation cost model of [§33.3](../report-33/03-horizons.md), a five-qubit solution needs at least **seven** rotations. For the Clifford part alone the unsent logical dimension $m$ is at least six, the axis rank modulo the blank stabilizer satisfies $R\ge m-1$, and absence of a surviving symmetric product coefficient requires $t-R\ge m-4$. This counts rotations after specifying the chart. An arbitrary complex change into that chart cannot be dropped from an implementation cost.

## Next irreducible reduction

A five-qubit solution could have no readable product Pauli at all. Even if $r=8$ forces an entire copy of $M_8$ to be readable, its operators can be entangled across both logical slots. At $r>8$ the pullback need not be an algebra. The rank test makes neither assumption. Section 34.4 constructs a sender in which even the local sharp questions all disappear.

# The entire memory curve

## The Order Rank Theorem

Take the [translation family](space.md) with \(k\ge2\), \(m=2^{d-k}\). Choose any two independent displacements \(u_1,u_2\). Make a list of \(2m\) elementary commands, one per displacement per fiber. We require correct execution on encoded addresses and native probes. A lift may have arbitrary order on the rest of the register.

Choose two probes \(p_i=\pi^\dagger q_i\) such that \(B(u_j,q_i)=\delta_{ij}\). Build a binary table by applying each pair of commands in both orders to \(p_2\) and comparing with \(p_1\):
\[
 M_{gh}=\omega(p_1,T_gT_hp_2)+\omega(p_1,T_hT_gp_2).
\]
The table is alternating. A one detects a difference invisible to every encoded address. A zero for one entry only certifies agreement on that particular bit.

With \(m/2+k+j\) total cells, the sharp bound for every integer \(j\ge0\) is
\[
 \boxed{\min\operatorname{rank}_{2}M=\max(0,\,2m-4j).}
\]
The same construction attains the bound simultaneously for every independent pair of displacements and matching probes. Each extra cell removes exactly four units of unavoidable rank until the table vanishes. Rank counts independent binary rows. The number of independent residual *group elements* is a different quantity.

### Proof of necessity

Let \(N=\dim E=m+2k+2j\). Only \(2j<m\) needs proof. In this range \(l=\dim V_0\ge k\). Indeed, the common lower bound and the missing-cell contradiction in the Composition Gap Theorem excluded every \(l<k\) using only the code action and native probes. Neither step used commutation.

Write \(D_g=T_g-I\). Its symplectic adjoint is \(D_g^*=T_g^{-1}-I\). In the doubled space with the cross pairing from that proof put
\[
  w_g=(D_g^*p_1,D_gp_2).
\]
The use of the **inverse** in the first component is essential to this argument. On the code the command is an involution, so both the forward and inverse maps translate precisely the same addresses. Off the code they may differ. Their cross pairing is
\[
 [w_g,w_h]=\omega(p_1,(D_gD_h+D_hD_g)p_2)=M_{gh}.
\]
Independence modulo \(V_0\oplus V_0\) again follows by testing against the fiber representatives in each component. The two adjoints give the same unit rows there. Both components annihilate \(V\), since both forward and inverse increments of a same-fiber difference project to zero. Adjoin a basis of this subspace. Its rows and columns are zero in the enlarged Gram matrix, whose rank remains \(\operatorname{rank}M\). The resulting span has dimension \(a=2m+2l\) in a nondegenerate space of dimension \(2N\). Its radical has dimension at most \(2N-a\), the dimension of its perpendicular. Hence
\[
 \operatorname{rank}M\ge 2a-2N\ge 2m-4j .
\]

### Construction at every size

For \(0\le2j\le m\) start with the calibrated compact space of the Composition Gap Theorem. Split \(Y=Y_c\perp Y_h\) along symplectic pairs with \(\dim Y_h=2j\). Denote the two inverse forms by \(J_c,J_h\). Replace the \(Y_h\) summand by a paired copy \(Y_h\oplus Y_h^*\) with both halves isotropic. Each label keeps its original \(Y\) coordinates and has new coordinate \(r=0\).

For the readout only, substitute \(y_h+Ar\) wherever the old decoder used \(y_h\), choosing \(A+A^T=J_h\). This restores exactly the original covector pairing because the matrix of the readout on this block is \([I\ A]\) against the cross pairing. Thus the native probes survive and encoded outputs are unchanged.

Write \(F=(F_c,F_h)\). In coordinates \((a,t,y_c,y_h,r)\), add the following increments simultaneously:
\[
 (F_c y_c+F_hy_h+Ct,\quad 0,\quad J_cF_c^Tt,\quad 0,\quad F_h^Tt),
 \qquad C+C^T=F_cJ_cF_c^T .
\]
This is the sum of the compact and doubled constructions on their respective blocks. Each elementary command has rank-one \(F\), so \(C=0\) works and its square is the identity. Two products in opposite orders differ only in the first coordinate, by \((F_cJ_cG_c^T+G_cJ_cF_c^T)t\).

Let \(P\) have as rows the restrictions of the fiber coordinate functionals to \(Y_c\). Since the original functionals form a basis, \(P\) has full column rank. Grouping the commands by displacement gives
\[
 M=\begin{pmatrix}0&PJ_cP^T\\ PJ_cP^T&0\end{pmatrix}.
\]
The off-diagonal block has rank \(m-2j\), proving the formula. When \(2j=m\), the maps obey the entire group law. Any further cells can be left fixed.

### The smallest separating case

For \(d=4,k=2\), order the rows and columns by the two directions and four fibers. The first four cells force an invertible eight-by-eight table. A fifth cell can reduce its rank to four. The sixth erases it. The [interactive calculation](trace.html) lets you select each entry and follow the two commands on an extra probe. The [checker](curve.py) constructs the tables over the binary field. In the displayed construction a four-command loop reads exactly this order bit, because the discrepancy is a central shear. For arbitrary lifts the theorem concerns the two orders read separately.


## The Twelve Squares Theorem

Count the **unordered pairs of commands** detected by the same fixed order test. The sharp minimum at \(j\) extra cells is
\[
 \boxed{\begin{cases}
 6 & d=4,\ k=2,\ j=0,\\
 \max(0,m-2j) & \text{otherwise}.
 \end{cases}}
\]
Each pair gives two lit squares. Thus on the sixteen-address grid the successive minima are **12, 4, 0 squares**, even though the ranks are 8, 4, 0. The exception comes from requiring the original probes to retain their pairings.

**Proof.** An unordered pair contributes at most two to the binary rank, giving the ordinary lower bound. At the smallest register size the equality analysis in the Residual Register Theorem forces the block form
\[
 M=\begin{pmatrix}0&J\\ J&0\end{pmatrix}
\]
in the two command families, with \(J\) nonsingular alternating in the fiber basis. The native readout necessarily satisfies \(LJL^T=0_k\oplus B_{\rm rest}^{-1}\). Indeed the covectors reading quotient coordinates vanish on \(V\). Their representing vectors therefore lie in \(V^\perp=S\), and modulo \(V\) their pairings are exactly those of the rows of \(L\) under \(J\). This necessity holds for arbitrary optimal encoders.

For \(d=4,k=2\), four detected pairs would require four ones in \(J\), giving a perfect matching of the four quotient points. Each matched pair \(b,c\) contributes \(bc^T+cb^T\) to \(LJL^T\). The pair through zero contributes zero. The other contributes the nonzero alternating plane matrix, violating the required zero. The weight of \(J\) is even, so at least six pairs are detected. The path of edges \(01,12,23\), with point labels written as integers, gives six and is exactly the four-cell construction in the [viewer](trace.html). At five cells only the edge \(01\) survives in the off-diagonal block. This realizes two pairs. At six cells none survives.

**All larger cases.** Write \(s=d-k\ge3\). Make \(J\) the adjacency matrix of a perfect matching on the quotient \(\mathbb F_2^s\). Start with pairs along a fixed basis vector \(t\) in the first \(k\) coordinates. The total contribution to \(LJL^T\) is \(\sum_b b(b+t)^T=0\), since linear and quadratic monomials have even weight in this range.

For each of the \((s-k)/2\) desired remaining coordinate pairs \(p,q\), take unused parallel pairs based at \(a,b=a+p,c=a+q\). Cycle their partners to form
\[
 (a,b+t),\quad (b,c+t),\quad (c,a+t).
\]
Expanding the three changed contributions adds exactly \(pq^T+qp^T\). The choices always fit. In the quotient by \(t\) the three bases are distinct. After \(i\) cycles at most \(9i\) choices of the next base hit a previously used pair. When another cycle is required, \(i\le(s-k)/2-1\) and \(9i<2^{s-1}\) for \(s\ge4, k\ge2\), directly for \(s=4,5,6\) and then by doubling. At \(s=3\) no cycles are needed. The resulting matching has precisely the required covector pairing.

Double any \(j\) matched planes as in the Order Rank Theorem. Their entries disappear and every other matched edge remains. This gives exactly \(m-2j\) detected unordered pairs until zero. The [matching checker](matching.py) constructs these matrices and verifies both the probe pairing and the optimum. The [3D stack](stack.html) shows every lit entry as the memory budget changes.

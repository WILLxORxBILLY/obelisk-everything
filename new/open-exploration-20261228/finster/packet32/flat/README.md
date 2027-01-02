# 216 · A single fixed ten-word test suffices for every adjustment

[Predecessor 215](../../demi31/fiber/README.md) · [Projection 211](../../demi31/adverse/README.md) · [Insertion 34](../../boundary/probe/README.md) · [Ten-site theorem 23](../../joint/rank/README.md) · [Inverse 103](../../matching/inverse/README.md)

**Reduction.** All copositivity tests of 215, over every shared signed vector on sixteen-site packets, are equivalent to one kernel on a single class of packets on at most **ten** sites. Fix W once in any orientation. Require each packet to charge each of those ten words at least $.94$ in mean. Use the actual independent cross price minus $.94$ between packets. Every individual packet passes by 23. A strict failure must involve several packets. All shapes, splitting, radius dependence and probabilities are allowed throughout.

This is an equivalence for the sign. The number of packets is unbounded in the test. The sharp sizes required to reproduce a prescribed adjustment in 215 stand.

## 1. Exact completion inside a fixed frame

Use trace-four shapes and the independent price C of 211. Set $c=.94,\ K=C-c,\ L(P)=E_{P\otimes P} C$. Use either reference A. The matrices below follow from the Clifford quadratic.

| A | n | a | d | $C_{AA}$ |
|---|---:|---:|---:|---|
| W | 10 | .14 | 8 | $aJ+dI$ |
| D | 16 | .315 | 10 | $aJ+dI$ |

In each case $c=a+d/n$. For a finite probability P put $u_i=(C(A_i,P)-a)/d$. By 34, $\sum u_i\ge1$, strictly unless P is carried by the frame. Take
$$
 v_i=\min(u_i,\lambda),\qquad \sum v_i=1,\qquad\lambda=\max v_i.
$$
Allow negative entries in v. Use nonnegative **added** masses $w_i=\lambda-v_i$ at the reference sites. With $M=P+\sum w_i\delta_{A_i}$ and $s=|M|=n\lambda$ we obtain simultaneously
$$
 K(A_i,M)=d(u_i-v_i)\ge0,\qquad w_i K(A_i,M)=0,
 \qquad K(M,M)=L(P)-a-d\|v\|^2. \tag{1}
$$
Indeed $C(A_i,M)=as+d(u_i+w_i)$. Use $K(M,M)=K(P,M)$ and expand $w\cdot(u-\mathbf1/n)=1/n-\|v\|^2$ by complementarity. For any other nonnegative addition z the extra cost over (1) is
$$
 d\|(I-J/n)(z-w)\|^2+2d z\cdot(u-v).
$$
This proves exact optimality on the unnormalized cone. Divide M by s. If $L(P)<c$ the probability deficit is at least $(c-L(P))/s^2$ by Cauchy. Its adjustment is now the flat vector $\mathbf1/n$, even if v was signed and nonuniform before completion.

Since $u_i\ge-a/d$, $s\le n(1+(n-1)a/d)$. For W, $s\le463/40$. Given a packet violation of 215 of size $\delta>0$, first apply (1) for D to get an actual population of cost at most $c-\delta/(16(1+15a_D/d_D))^2$. Then apply W. The resulting W-flat law has a strictly positive saving with both explicit divisors. These operations are additions of atoms followed by probability normalization.

## 2. Small flat packets

For the fixed W, call a probability flat if $K(W_i,P)\ge0$ for all ten i. Intersect the simplex on its support with these ten half-spaces. At a vertex with r tight rows, the support has at most $r+1$ points by a two-sided null variation of the weights. If all ten rows are tight, 34 forces support on W itself and the frame equations give uniform W. Thus every vertex has support size at most ten. Every such packet Q has $K(Q,Q)\ge0$ by 23, with equality only at a unitary W.

Decompose a flat P over these vertices. At most the support size of P packets suffice by affine elimination. If $P=\sum b_iQ_i$, then
$$
 L(P)-c=\sum_{ij} b_i b_j K(Q_i,Q_j).
$$
This proves the reduction since every strict violation on arbitrary physical measures has a finite witness by [19](../../support/rank/README.md), and conversely any negative packet combination is a physical witness by taking trace-one representatives. Compact flat laws themselves have the same decomposition as a barycenter by the argument of 215 §1. This uses independent packet indices.

The ten is sharp even for a disjoint support. Rotate the W axes successively in output planes $(1,2),(3,4),(4,5)$ with cosine $112/113$ and sine $15/113$. Every axis moves. The uniform rotated W is flat by 34. For an old word and any new word other than its matching image the unit dot x is at most $15/113$. Their price $.14+[(1+2x)^2-1]_+$ is strictly below $.94$. A packet missing the matching image fails that row, so every flat component uses all ten sites. For a less constrained cover one could simply disintegrate into points. This sharpness refers to reproducing the flat probe condition.

## 3. A linear obstruction with no free adjustment parameters

It suffices to test vertices. Given a finite selection of distinct such vertices form the exact packet table $H_{ij}=K(Q_i,Q_j)$. The sign is equivalent to ruling out
$$
 H R=-I,\qquad R=R^\top\ge0\quad\text{entrywise}
$$
on all such lists, including faces. Indeed if R exists, normalize $R\mathbf1$ to be the probabilities of two independent packet choices. The price gap is $-1/(\mathbf1^\top R\mathbf1)$. Conversely take an inclusion-minimal failing vertex list with minimizing weights p. It has $Hp=-s\mathbf1$, $s>0$, and H positive definite on the zero-sum space (slide to a face if a zero mode exists). For $x=-H^{-1}e_i$ we have $\mathbf1^\top x=p_i/s>0$. To see $x\ge0$, if not, go from p towards the normalized x up to the first zero coordinate. On the entire segment up to that point, the H row vector of the current law is nonpositive with strictly negative scalar cost in the interior. At the first zero, the coefficient of p in that combination is still positive, so the face also has negative cost. This contradicts minimality. This is [103](../../matching/inverse/README.md) on the new finite set.

## 4. Strict margins and cost

In the sign reduction all ten flat inequalities for the **mixture** can be made strict. After (1) add a sufficiently small fraction of any disjoint rotated W. Every probe row of that law is strictly above c by 34. Continuity preserves the strict saving. This argument does not require strictness separately on every packet.

The clipping step uses n mean rows, one sort and one scalar normalization. On N sites the vertex enumeration uses at most $\sum_{j=1}^{10}\binom Nj\binom{10}{j-1}$ linear systems, verifying the remaining inequalities. Each entry between two packets uses at most 100 actual prices. These counts assume exact spectral data. Face enumeration on a long list of packets can still require exponential work. [check.py](check.py) exercises clipping and normalization with rational stress rows (no assertion of matrix realizability) plus a separate disjoint example using actual W. [Flat.lean](Flat.lean) checks the scalar complementarity and completion.

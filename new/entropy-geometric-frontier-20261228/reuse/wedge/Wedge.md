# A signed wedge measures leakage and obstructs joint reuse

[Papers 03, §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/265ac7c05647dfdaae099f3392d61e5b526359ca/new/correspondences/03/Bridge.md) · [Noisy receipt](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Receipt.md) · [Checks](verify.py) · [The five-read application](Soft.md)

## 1. The exact intertwining on each record cell

Write $p_h$ for the positive normalized weights on one occupied cell, $a_h=\sqrt{p_h}$, $v_Y=T_Ya$ for multiplication by a binary sign $Y$, and $m_Y=a^Tv_Y$. The square-root coordinates identify the conditional projection with $P=aa^T$ on this cell. Its departure is $z_Y=v_Y-m_Ya$. For arbitrary signs $X,Y$,
$$
 PT_X(I-P)T_YP=\langle z_X,z_Y\rangle P
 =\langle a\wedge v_X,a\wedge v_Y\rangle P
 =\operatorname{Cov}(X,Y)P .
$$
Indeed $z\mapsto a\wedge z$ is an isometry on $a^\perp$ and the oriented $hk$ coordinate is $\sqrt{p_hp_k}(Y_k-Y_h)$. On the entire record take the orthogonal direct sum. This identifies the signed Gram matrices, even for different later questions.

Papers uses anticommuting Hermitian involutions, $A=G(a)$, $B=G(v_Y)$ and $Q=(I+A)/2$. The displayed Clifford identities there follow by anticommutation, with $[A,B]/2=G(a)G(z_Y)$ and $QBQ=m_YQ$. For $|m_Y|<1$, put $Z=G(z_Y/\|z_Y\|)$. It exchanges the two eigenspaces of $A$. Thus on $\xi,Z\xi$, for any unit $\xi\in\operatorname{ran}Q$, the pair $Q,B$ has matrices
$$
 \begin{pmatrix}1&0\\0&0\end{pmatrix},\qquad
 \begin{pmatrix}m_Y&\sqrt{1-m_Y^2}\\\sqrt{1-m_Y^2}&-m_Y\end{pmatrix}.
$$
The same matrices act for $P,T_Y$ on $a,z_Y/\|z_Y\|$, since $T_Y^2=I$. At an endpoint the visible line suffices. This proves equality of **every single-sign return word** on the cyclic subspace up to the Clifford multiplicity. A single homogeneous dot cannot match cells with unequal means. Their direct sum can. The match supplies no execution of the Clifford matrices by binary turns.

For the optimal soft response with apparatus states $s_+,s_-$ of overlap $\alpha=2\sqrt{\epsilon(1-\epsilon)}$, set $b=(s_+-s_-)/2$ and $c=(s_++s_-)/2$. The copy isometry is $W=I\otimes c+T_Y\otimes b$. Its residual on the old space is **exactly** $(I-P)T_YP\otimes b$. Since $\|b\|^2=(1-\alpha)/2$, the same wedge, rescaled, realizes the noisy bound. No sampling law follows from this identification.

## 2. A joint comparison exposes the cost of a later question

Put $B_X=G(v_X)$, $B_Y=G(v_Y)$ and $K=Q[B_X,B_Y]Q/2$. Write $d_X=1-m_X^2$, $d_Y=1-m_Y^2$ and $s=\operatorname{Cov}(X,Y)$. The skew part discarded by taking just a real dot obeys
$$
 K^*K=(d_X d_Y-s^2)Q
      = d_X\, E[\operatorname{Var}(Y\mid X)] Q .
$$
Indeed the components parallel to $a$ drop out of the compressed commutator, and products of two perpendicular generators commute with $A$. On $Q$ the surviving part is $G(z_X)G(z_Y)-sI$. Squaring with the adjoint proves the first equality. Regression on a nonconstant binary $X$ is exact since $1,X$ span all functions of $X$. If $X$ is constant both sides vanish, and one must use $d_Y$ directly for the remaining variance.

Thus for $d_X>0$ the minimum mean leakage of a protected $Y$ receipt **relative to the record already refined by $X$** is $(1-\alpha)\|K\|^2/(2d_X)$. This is an exact operational meaning for the obstruction to a simultaneous Clifford representation. For several already known binary signs take a maximal independent list of all their products including 1, with Gram matrix $H$ under the actual law. Appending $Y$ gives $H'$. The ratio $\det H'/\det H$ is the residual variance by the Schur complement, since products span every cell indicator. Simply using the original signs can fail. Two independent fair signs have product orthogonal to both, yet its residual variance after both readings is zero.

The original multipliers commute. The Clifford pair instead satisfies
$$
 [B_X,B_Y]^*[B_X,B_Y]/4=(1-(E[XY])^2)I .
$$
Hence a common vector-generator realization preserving all signed return words works precisely for signs equal up to a fixed sign in each cell. Necessity follows by applying this identity to any proposed old vector. Sufficiency follows from §1 with the appropriate signs. Even a scalar check detects the difference. For $t=E[XY]$, the real normalized trace on $Q$ of $B_X B_Y B_X B_Y$ is $2t^2-1$, by $B_XB_Y+(B_XB_Y)^*=2tI$. The original fourfold product is always identity. For two balanced signs the scalar readings agree through length three, since the Clifford generators then exchange the sectors of $A$, odd words vanish on compression and the real two-letter reading is the dot. Two independent balanced signs on four equiprobable labels are a smallest balanced obstruction. Three or fewer positive labels cannot support two distinct half-mass cuts up to complement. Full compressed matrices can separate sooner through $K$.

On the installed [four-slide sign and site](../../capture/Rig.md), $t=55/64$, so $K^*K=(1071/4096)Q$. The four-letter scalar is $977/2048$ instead of one. Its shortfall $1071/2048$ equals four times the sharp leakage $1071/8192$ on an active name. Reverse $X,Y$ to ask for the four-slide sign after retaining the site. The same number survives the reversal here by balance. With all original counts the optimal noisy mean leakage is $(1-\alpha)51/14336$. Neither the noncommuting product nor the optimal apparatus is asserted to be a native operation.

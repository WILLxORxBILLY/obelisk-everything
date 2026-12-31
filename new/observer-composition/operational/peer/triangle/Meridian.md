# Two compressions on the same meridian

[Report 26](README.md) · [Arithmetic](meridian.py) · [Checks](meridian.log) · [Formal scope](lean/Lean.md) · [Native packet](native/Native.md)

## 1. What actually folds

Use the [December chart](../Geometry.md) and [F09–11 evidence](../history/README.md). Height $h=1-d$ and radius $r$ put the two feet at $(d,h)$ and $(r,1-r)$. The positive cell is $0<d\le r\le1$. Depth zero denotes a limit. For a signed mean $d$ use $|d|$ in the height, retaining its sign for odd tests. Write
$$
 s^2=r^2-d^2=U,\quad V=1-r^2,\quad
 (x,y,z)=(s\cos\theta,s\sin\theta,d).
$$
At fixed depth $s\,ds=r\,dr$. The annulus from the cone to the point has area $\pi U$, exactly the disk area after folding. At $r=1$ the tangent lengths on the sphere in azimuth and depth are $\sqrt{1-d^2}$ and its reciprocal. This identifies the cylinder and sphere area elements by a limit also at the pole. Neither element defines how often a word is visited. A meridian lost on the axis can matter at the very next admissibility test, as [the counted rim pair](../action/Extrema.md#5-the-counted-crossing-as-a-direct-test-of-the-fold) demonstrates.

Fix a strictly positive finite law, record $R$, conditional expectation $P$, sign $X$, multiplication $T$, and $m=E[X\mid R]$. On the record space the signed compression and defect are
$$
 A=PTP=M_m,\quad L=(I-P)TP,\quad D=L^*L=I-A^2,\quad
 b_j=E[(1-m^2)m^j].
$$
Here $d=EX,\ U=b_0,\ V=\operatorname{Var}m$. With a finer record $P'\ge P$,
$$
 U-U'=\|(P'-P)X\|^2=E(m'-m)^2.
$$
Thus the variance drop, swept area divided by $\pi$ and squared newly accessible component coincide. At fixed depth the residual $64U-3(d^2+U)^2$ increases strictly in $U$ on the cell. An initially counted crossing survives iff every child keeps its parent mean. A joint law of several probes is preserved iff the same holds for every product of their signs, by Walsh inversion.

## 2. Pull back the action, then compare

Let $G$ be an involution preserving the stated law, $Jf=f\circ G$, $B=PJP$ on the record, $D_G=I-B^2$. Choose a displayed sign $c=c(R)$ and ask whether it changes,
$$
 X=c\,Jc,\qquad m=c\,Bc .
$$
Products are pointwise. A known sign on a fixed component can be applied at readout separately.

**The same point.** Give each eigenvalue of $B$ the squared length of the projection of $c$ on its eigenspace, giving a probability law $\nu$. Let $\mu$ be the law of $m$. Then
$$
 \langle c,Bc\rangle=E_\mu m,\qquad
 \|Bc\|^2=E_\mu m^2,\qquad
 \langle c,D_Gc\rangle=b_0 .
$$
Thus $\nu,\mu$ have the same signed depth, unresolved variance, conditional-mean variance, radius and both setpoint entropies. The residual vectors agree up to multiplication by $c$. Other directions can behave differently. In particular $D_G1=0$ for every uncalibrated action.

**The first missing information.** Let $F_{ij}=\Pr(R=i,R\circ G=j)=F_{ji}$ and $w_i=\sum_jF_{ij}$. Suppose the graph of moves between distinct labels is bipartite and $c$ changes sign across every edge. Write $b_j^G=\langle c,(I-B^2)B^j c\rangle$. Then
$$
 \boxed{b_1-b_1^G=\sum_{i<j} F_{ij}(m_i-m_j)^2.}
$$
Indeed $M_c B M_c=M_m+\mathcal L$ where $(\mathcal L f)_i=\sum_{j\ne i}F_{ij}(f_i-f_j)/w_i$. The first power on $1$ gives $m$ and the third moment difference is $\langle m,\mathcal Lm\rangle$. Thus **one extra scalar suffices to test agreement at every order**. Vanishing is equivalent to constant $m$ on every moving component. Each such component has the restricted $c$ as an eigenvector with that mean. This proves sufficiency even for all spectral functions. Necessity follows at the third moment. On a generated mixed plane a zero mean gives a quarter turn for the product of the record reflection and the corresponding involution. This imposes no itinerary on a word.

Without the coloring hypothesis insert $-c_i c_j$ in the sum. The terms can have opposite signs. An exact unrestricted test of equality uses the monic polynomial $p$ with the distinct conditional means as simple roots. Require $p(B)c=0$ and match moments through degree $\deg p-1$. Necessity follows by integrating $p^2$, sufficiency by interpolation. For arbitrary total maps the defect still uses $(I-P)JP$ and its squared norm. Writing it as $I-B^2$ uses the self-adjoint isometry hypotheses here.

## 3. The paired section and its inverse

For a total binary turn $x\mapsto x+B_0(x,a)a$ with alternating incidence $B_0$, the vector of comparisons $y$ changes to $y+h B_0(x,a)$, with $h$ the comparison vector of $a$. If $h=0$ the display is stable even when the hit is hidden. Otherwise labels pair by translation by $h$. This also applies to a translation controlled by a bit constant along the move. Let $S_X$ multiply by its sign. For a record function $f$ let $Kf(y)=(f(y)-f(y+h))/2$. Then
$$
 Jf=(I-K)f+S_X Kf,\quad (I-P)JP=(I-P)S_XPK,\quad D_G=K^* D K .
$$
Here $D$ belongs to the controlling sign. Put $K=0$ on unmatched fixed labels. $K$ is an orthogonal projection for equal masses. Unequal masses require its actual adjoint. A comparison character reversing across $h$ gives a $c$ as above. When $h=0$, a supplied hit or refusal read can impose disclosure of the bit directly.

On an occupied pair of masses $u,v>0$ with transfer $t$ each way put $\rho=(u-v)/(u+v)$. The constant and centered eigenvalues are $1$ and $\lambda=1-t/u-t/v$. The action defect has one possible nonzero eigenvalue $1-\lambda^2$. The sign means are $1-2t/u,1-2t/v$, or $\lambda\pm\rho(1-\lambda)$. Normalizing on the pair,
$$
\begin{aligned}
 \nu&=\rho^2\delta_1+(1-\rho^2)\delta_\lambda,\\
 d&=1-4t/(u+v)=\rho^2+(1-\rho^2)\lambda,\\
 U&=(1-\rho^2)(1-\lambda^2)=(1-d)(1+\lambda),\\
 V&=\rho^2(1-\rho^2)(1-\lambda)^2 .
\end{aligned}
$$
For $d<1$, **the oriented meridian inverts the entire normalized pair up to exchange**,
$$
 \lambda=U/(1-d)-1,\qquad \rho^2=(d-\lambda)/(1-\lambda).
$$
It determines the mass ratio, relative flux, conditional biases and action spectrum. At $d=1$ no transfer occurs and the ratio is lost. The sign of $d$ matters. Taking $d=1/5$ or $-1/5$ and $U=4/5$ gives the same unsigned point and $\lambda=0$ or $-1/3$.

**Exact image.** The flux bound $0\le t\le\min(u,v)$ gives $|\rho|\le(1+d)/2$. Varying its square decreases $U$ continuously. The range is
$$
 \boxed{\frac{2(1-d^2)}{3+d}\le U\le 1-d^2.}
$$
Conversely take masses $(1\pm\rho)/2$ and $t=(1-d)/4$, exchanging equal atoms of mass $t$ and fixing the rest. This is a weighted mathematical realization. At $-1<d<1$ the image lies **strictly above equal variance** $U=(1-d^2)/2$. At $d=6/7$ its floor is $26/189$, well above $4/147$. Neither the equilibrium circle nor the counted point can be the local meridian of one such pair. Mixing components changes that conclusion.

## 4. Where the entropy maximum can occur

Write $g(x)=h_2((1-x)/2)$, $f(t)=g(\sqrt t)$. The axial reading $g(d)$ peaks on the entire top disk, the spectral reading $S=f(r^2)$ at its center, the conditional sign reading $C=E_\mu g(m)$ and gain $g(d)-S$ at the rim. The joint entropy is $H(R)+C$. The separate spectral average $C_G=E_\nu g(z)$ refers to the response spectrum at $c$. It need not be $C$ or an entropy of a sampled path.

Both $S+C$ and $S+C_G$ are bounded by $2 f((1+d^2)/2)$ by strict concavity of $f$ and $U+V=1-d^2$. For $|d|<1$ write $a=\sqrt{(1+d^2)/2}$. Equality requires $U=V$ and respectively $m^2=a^2$ everywhere or $B^2 c=a^2 c$. At depth zero the radius is $1/\sqrt2$ and each optimized reading is $0.60087603669\ldots$ bits. On the bipartite interface both equalities hold together exactly when the signed maximum holds and the edge sum of section 2 vanishes, by applying $M_m+\mathcal L$ to $m$.

**Complete paired classification.** A fixed single label would be pure and is impossible at a nondegenerate maximum. Constant absolute bias on a transferring pair forces $\lambda\rho=0$ by subtracting the two squared biases. Thus a signed maximizer consists of balanced-mass pairs with eigenvalue $+a$ or $-a$, and pairs with $\lambda=0,|\rho|=a$. Write $p_+,p_-,w$ for their total masses. The only further conditions are
$$
 p_++p_-+w=1,\qquad d=a(p_+-p_-)+a^2w .
$$
All are realized with the pair construction. The action spectral average is
$$
 C_G=(1-w)g(a)+w(1-a^2).
$$
Its exact shortfall is $w[g(a)-(1-a^2)]$. The simultaneous maximizers are precisely $w=0$. In fact the spectral maximum alone forces this, because any unbalanced pair contributes mass at eigenvalue one. At $d=0$ take $w=0$ or $w=1/(1+a)$, solving the two equations for the balanced types. Both laws of $m$ are the same fair pair at $\pm a$. Their action spectra and third moments differ. These continuous extrema do not bypass the [whole-word bounds](../action/Extrema.md).

## 5. The original packet and the punctured bank

For an actual address slide use $c=(-1)^{A_0}$ on active labels, $c=1$ on inactive names. With the original sign control, each of four equal address pairs transfers half. The 286 flats stay fixed. The action defect has rank four, the original signed defect rank eight. On antisymmetric functions of each address pair they agree. The symmetric sector is untouched. To read the original mean, multiply the test value by the known sign $\epsilon$ of each inactive flat, with $\epsilon=1$ elsewhere. Thus $X=\epsilon c Jc$ and $d=\langle\epsilon c,Bc\rangle=6/7$. Without this correction the move sign has mean $143/147$. Inactive labels contribute nothing to any $b_j$, so $b_j^G=b_j$ for the original question too. Equivalently use $M_\epsilon J$ for a signed calculation only. The actual inactive action remains identity.

No literal hidden-plane repair is used. In the basis $1,L1/\sqrt U$ the signed compression has second diagonal $-b_1/U=0$ instead of $-d$. The [deterministic H=1 repair](../signed/README.md#36-attaining-the-minimum-with-and-without-an-auxiliary) changes the observation, affected bins and $b_1$ to obtain that diagonal. The original mixed rows are still quarter turns. The cycle alone stays on its address. See [the packet calculation](Packet.md) for repeated controls.

Finally take the uniform law on nonzero profiles in separated dimension $N$ and a comparison span of dimension $d_0\ge1$. A nonstable actor is outside the span and has $h\ne0$. Each pair has masses $2m,2m$ in counts with exchange $m=2^{N-d_0-1}$, except the zero-label pair where one mass is $2m-1$ and the transfer is unchanged. Thus there are $2^{d_0-1}$ constant directions with zero defect, $2^{d_0-1}-1$ contrasts with unit defect, and one defect
$$
 1-\frac1{4(2m-1)^2}.
$$
The corresponding signed hit defect is instead one on every ordinary label and $1-1/(2m-1)^2$ on the punctured label. The smallest difference is the plane with $m=1$. In the exceptional pair the signed means are $-1,0$ while the action contrast has eigenvalue $-1/2$. This discrepancy is the effect of one missing origin.

# 116 · A sharp charge for breaking reciprocal spectra

[Product data, 89](../../population/lift/README.md) · [Exterior cube, 63](../../bridge/adj/README.md) · [Minimality, 91](../../population/correspondence/README.md) · [Partner test, 110](../../oneside/determinant/README.md)

There is a low-dimensional **signed** constraint on all the contacts simultaneously. It detects unequal *relative* splitting, even when signed second moments of ordinary matrix coordinates alone leave the product moduli undetermined. This gives a necessary test for any minimal defeat, an exact compression of contact cliques and a quantitative cost for violating reciprocal pairing. Both constants in the scalar estimate are optimal on physical pairs. The restriction vanishes identically for balanced spectra, so leaves the global crossing open.

## 1. Two exact sharp constants

Work in [trace-four units](../../support/mixed/README.md) at $\kappa=7/172$. Shapes X are Hermitian four by four of trace four with at most two eigenvalues of each strict sign. Set $\tau=\operatorname{tr}/4$, $g_X=\sqrt{\det X}$, $g=g_Xg_Y$ and $r_i=|\lambda_i(XY)|$ including multiplicities. Write
$$
 C=.215\sum r_i^2-.045(\sum r_i)^2,
 \qquad F=C-.14g\ge0.
$$
Indeed $C=.86\operatorname{Var}(r)+.14\bar r^2$ and $\bar r\ge\sqrt g$. We call $F=0$ a floor contact. Introduce
$$
 A_X=g_X X,\quad D_X=\operatorname{adj}X,\quad
 B_{XY}=\tau(A_XA_Y-D_XD_Y)=\tfrac14(g\operatorname{tr}XY-e_3(XY)).
$$
The last identity uses cyclicity and the adjugate product formula, valid on singular matrices by continuity. With $c=125/(24\sqrt6)$,
$$
 \boxed{|B_{XY}|\le(2g+cF)\sqrt F.} \tag{1}
$$

**Proof.** The polynomial of XY is real by the reverse-product identity. Group each conjugate pair together and pair real roots of the same sign. With nonzero product there are even numbers of each sign. With zeros, use a zero to pad each odd group and pair the remaining zeros. Order the two blocks by products $P^2\ge Q^2$ with $P,Q\ge0$, so $g=PQ$. For their traces $t_1,t_2$ and mean moduli $u,v$, we have $u\ge P,v\ge Q$, $|t_1|\le2u, |t_2|\le2v$. Then
$$
 4B=(P-Q)(Qt_1-Pt_2),\qquad
 2|B|\le(P-Q)(uQ+vP).
$$
Equal P,Q finish immediately. By homogeneity divide the roots by $P-Q$. Put $Q=q,P=q+1,u=P+x,v=q+y$ with $q,x,y\ge0$. The sum of squared moduli equals $4(u^2+v^2)-2(P^2+q^2)$. Hence
$$
 d=4F=1+4q(x+y)+(68x^2-36xy+68y^2+136x-36y)/25.
$$
It suffices to show $(2Pq+cd/4)^2d\ge(uq+vP)^2$. Since $c>2$, lower the mixed coefficient to obtain the polynomial
$$
 f=(4P^2q^2+2Pqd+15625d^2/55296)d-(uq+vP)^2.
$$
Here is the finite rational certificate. Substitute the following charts with $q,s,t\ge0$. On the first two multiply by $(1+t)^6$. Every resulting coefficient is nonnegative.

| x | y | positive coefficient count | least positive |
|---|---|---:|---:|
| $s$ | $t/(2+2t)$ | 184 | $15625/55296$ |
| $s$ | $(1/2+2t)/(1+t)$ | 187 | $9057/10000$ |
| $s$ | $2+s+t$ | 83 | $4913/864$ |
| $s+t$ | $2+t$ | 83 | $4913/864$ |

The first two cover $0\le y<2$, the others split $y\ge2$ by $x\le y-2$ or $x\ge y-2$. Total degree before substitution is six, individual degree afterwards at most six. [Expansion](replay.py) and [independent rational interpolation](check.py) check every coefficient, including zeros. The latter starts from the raw price and evaluates a seven-cubed grid in each chart. [Ledger](charts.csv).

**Sharpness.** Take diagonal $X=(2,6,-1,-3)$ and $Y$ proportional to $(a/2,-1/6,1,-a/3)$, $a>1$, rescaled to trace four. Before rescaling, roots are $a,-1,-1,a$, so $g=a$, $F=(a-1)^2/4$ and $|B|=2g\sqrt F$. Sending a down to one forces the leading constant two with any fixed finite second constant. For $X=Y=(4,4,-4,0)$ we have $g=0$, $F=1536/25$, $|B|=1024$, forcing c. These are separate sharpness statements. [Controls](controls.csv).

## 2. Mixed sites meeting balanced anchors

Let $S=(A+D)/2$, $T=(A-D)/2$. Balanced shapes $Y_j=I+V_j$, $V_j^2=R_j^2 I$, $\tau V_j=0$, $R_j>1$, have $D_j=g_j(V_j-I)$ and $g_j=R_j^2-1$. Thus
$$
 B_{Xj}=2g_j(\tau S_X+\tau(T_X V_j)).
$$
Choose any real $b_j$ with $\sum b_j=1$, $\sum b_j V_j=0$ and any $w_j>0$. Cauchy and (1) yield the **row price**
$$
 \boxed{\left(\sum_j w_j F_{Xj}\right)
 \left(\sum_j\frac{b_j^2(2g_Xg_j+cF_{Xj})^2}{w_j g_j^2}\right)
 \ge4(\tau S_X)^2.} \tag{2}
$$
The anchors may be as few as two opposite directions with different radii. Their mutual price is unrestricted.

For invertible X write the eigenvalues as $a\pm e,-b\pm z$ with $a=1+R,b=R-1>0$, $0\le e<a,0\le z<b$. With $P=a^2-e^2,N=b^2-z^2$, direct expansion gives
$$
 4\tau S_X=2\sqrt{PN}+aN-bP
 =(\sqrt P+\sqrt N)(a\sqrt N-b\sqrt P),
 \quad B_{XX}=(P-N)(a^2N-b^2P).
$$
Consequently if X meets all these anchors at the floor then $e/a=z/b=h$. This rules out even an arbitrarily small unilateral split. When $h>0$, write $X=(I+RU)(I+hL)$ in the same eigenbasis, with commuting sign matrices U for the two sign blocks and L for larger versus smaller absolute eigenvalue inside each block. The three involutions U,L,UL are traceless. Using $D_X=g_X^2X^{-1}$ gives $T_X=g_X(I+hRUL)$. Thus all anchors satisfy $\tau(V_j UL)=0$. If their orthogonal complement among traceless Hermitians contains no involution, only the balanced case survives. These are necessary conditions. A vanishing B alone does not certify a floor product.

## 3. Simultaneous rank and price tests

Equip pairs $(A,D)$ of Hermitians with the difference of their two $\tau$ inner products, of signature $(16,16)$. The matrix B is their signed Gram. In any clique of distinct pairwise floor contacts write $\delta_i=B_{ii}$. If the zero-$\delta$ lifts span dimension k then
$$
 \#\{\delta_i>0\}\le16-k,\qquad \#\{\delta_i<0\}\le16-k. \tag{3}
$$
Indeed the k-dimensional subspace is totally isotropic by (1), and the other lifts are mutually orthogonal non-null vectors in its orthogonal complement. Project the isotropic subspace into each of the two summands. Both projections are injective and identify isometric subspaces, so orthonormal coordinates make it the diagonal on k slots. Quotienting its complement by that diagonal leaves signature $(16-k,16-k)$. Balanced anchors of affine dimension d in V contribute $d+1$ independent null lifts by their displayed formula. For a rank-three subclique one has the stronger cap four since $A=0$ and D is a nonzero multiple of the kernel projector, so the kernel lines in dimension four must be mutually orthogonal.

**The rank-three cap is attained.** On labels $0,1,2,3$ direct $0$ to the other three and orient the remaining triangle cyclically $1\to2\to3\to1$. Let $s_{ij}=-1$ along arrows, $+1$ against. Start matrix i with zero row and column i and ones on the remaining diagonal. On the off-diagonal positions k,l of its three by three block put $s_{ij}$ where j is the fourth index. Scale the entire matrix by $4/3$. Each vertex has odd outdegree, so the sign product on its block is negative. Conjugation by diagonal signs thus makes all three edges negative, with unscaled block spectrum $2,2,-1$. For distinct i,j the compressions to the two common coordinates have opposite off-diagonals and product zero. The nonzero product spectrum is preserved on these compressions by cycling the rectangular inclusions and projections of each coordinate support, using the reverse-product identity. Hence every distinct pair has only zero eigenvalues. This gives a physical floor clique. Its diagonal cost alone exceeds the target even at uniform masses.

**Sharp weighted version.** On any rank-three sublist let $n_i$ be unit kernel vectors, $d_i$ the product of the three nonzero absolute eigenvalues, $m_i=p_i d_i^{2/3}$. Here (1) with $g=0$ gives
$$
 C_{ij}\ge (6/25)(d_id_j)^{2/3}|\langle n_i,n_j\rangle|^{4/3}.
$$
In particular
$$
 \sum_{ij}p_i p_j C_{ij}\ge
 \sum_i p_i^2(C_{ii}-(6/25)d_i^{4/3})+(6/100)(\sum_i m_i)^2 .
$$
Keep the diagonal exact. For the rest use $t^{4/3}\ge t^2$ on $[0,1]$, then $\operatorname{tr}(\sum_i m_i n_i n_i^*)^2\ge(\sum_i m_i)^2/4$ with the square inside the trace. Equality for positive masses requires the kernel lines to be equal or orthogonal in pairs, with equal total m on each of four orthogonal lines, and every distinct pair to saturate the displayed scalar charge. These conditions suffice as well. The four-site construction attains this enhanced bound at uniform masses. The contribution on a rank-three sublist uses the original masses without any conditioning and can coexist with arbitrary other spectral strata.

Here is a stable version without any floor assumption. For any symmetric nonnegative weights $W_{ij}$ on distinct pairs take $l_i\ge0$ with
$$
 l_i l_j(2g_i g_j+cF_{ij})^2\le W_{ij}\quad(i\ne j).
$$
Set $r_i=l_i\delta_i$. For a nonnegative list b sorted decreasingly and padded with zeros, start by averaging its total over sixteen slots. Whenever the next entry exceeds the current average, keep it and average the remaining total over the remaining slots. This stops by the last slot. Write $\Psi(b)$ for the sum of the sixteen resulting squares. Then
$$
 \boxed{\sum_{i\ne j}W_{ij}F_{ij}\ge
 \Psi(r_+)+\Psi(r_-)-\sum_i r_i^2.} \tag{4}
$$
To prove this scale B on both sides by $\operatorname{diag}(\sqrt l)$. Its positive eigenvalues padded to sixteen have prefix sums at least those of $r_+$, by the variational principle on the corresponding coordinate subspaces. Let v be the sixteen-slot construction for $r_+$. At every strict drop of v and at the last slot the eigenvalue prefix sum dominates the v prefix sum, using the full positive trace bound at the last slot. Thus $v\cdot(\lambda-v)\ge0$ by summation by parts, yielding $\sum\lambda^2\ge\Psi(r_+)$. Apply the same argument to the negative and subtract the actual diagonal squares from the Frobenius norm. Bound each remaining entry by (1). The gain is strictly positive whenever either signed list has over sixteen positive entries, since the averaged tail then has each entry at most its assigned level and more positive entries than slots.

## 4. Two distinct uses at the crossing

For independent masses $p_i$ the price is
$$
 L=.14(\sum p_i g_i)^2+\sum p_i^2 F_{ii}+\sum_{i\ne j}p_ip_j F_{ij}.
$$
Use (4) with $W_{ij}=p_i p_j$ for the last term. For the determinant-selected minimal test in [110](../../oneside/determinant/README.md), let $H_i=C_{ii}-.94$, $k_{ij}=(C_{ij}-.94)/\sqrt{H_iH_j}$ and $R=-k^{-1}$. An alternative selection is $W_{ij}=R_{ij}/\sqrt{H_iH_j}$ for distinct indices. In this case the left side in (4) is **exactly**
$$
 \sum_{i\ne j} W_{ij}(.94-.14g_i g_j)-\sum_i(1+R_{ii})
$$
by $Rk=-I$. The corresponding per-row expression also supplies the first factor in (2) as an upper bound when restricted to a subset of anchors and using the matching row weights. In either test one can replace every off-diagonal F in the scaling constraint or the second factor of (2) by $.94+\sqrt{H_iH_j}-.14g_i g_j$, since every two-site principal block of a minimal defeat is PSD by [91](../../population/correspondence/README.md) and its size exceeds ten. This version requires only spectra and the proposed weights. The matching weights provide a consistency test on the selected support. The witness must still pay the independent price. No identity of source histories follows from any of these geometric readings.

Replay with `python3 replay.py && python3 check.py` in this directory. [Expansion log](replay.log) · [independent log](check.log). The matrix, signature and population arguments are written proofs.

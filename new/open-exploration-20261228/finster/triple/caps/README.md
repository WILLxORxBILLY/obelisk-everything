# 42 · A sharp cap theorem from actual neighbor costs

[Finite alternative](../../support/rank/README.md) · [Symmetric square](../../structure/planes/README.md) · [Pairing](../../joint/tube/README.md) · [Earlier rooted identity](../../joint/conditional/README.md) · [Exact checks](check.py) · [Independent tests](replay.py) · [Lean](Caps.lean)

## 1. A support test on arbitrary spectra

Use trace-four shapes as in [Report 41 §6](../rooted/README.md). Write $C=.86Q-.72M^2$, $F_{xy}=C_{xy}-.14g_xg_y\ge0$, $z_x=\mathbb E_y F_{xy}$ for product mean squared modulus Q and mean modulus M. Letters x,y now stand for complete matrices X,Y. Let
$$
 P_x=\operatorname{Sym}^2 X/\sqrt{12},\qquad
 N_x=(\sqrt{52/75}\,d_x,\sqrt{52/75}\,\delta_x,\sqrt{.14}\,g_x).
$$
Here $g=\sqrt{\det X}$, $d=R^2-1+pq$, $\delta=(R-1)p+(R+1)q$. The symmetric square acts on the ten-dimensional symmetric tensors. Use the real Hilbert–Schmidt product for its Hermitian operators. Define the diagonal payment
$$
 e_x=\tfrac{104}{75}((R+1)p+(R-1)q)^2,\qquad b_x=z_x-\mu(\{x\})e_x .
$$
For every bounded nonnegative f on a compact law
$$
 \boxed{\|\mathbb E f P\|^2 \le \mathbb E b f^2+\|\mathbb E f N\|^2.} \tag{1}
$$
Weights can depend on a fixed query matrix or any fixed list of anchors. In a stationary candidate of normalized price $c\le47/50$ we may set $z_x=c-.14g_x G$ on the support, $G=\mathbb E g$. Thus the entire unknown joint table of leaf costs drops out. This applies simultaneously to every split, rank defect and correlated radius. By Report 19 any strict improvement has a finite stationary witness, so no tail or discretization hypothesis restricts this necessary test.

**Proof.** Put $K_{xy}=\langle P_x,P_y\rangle-N_x\cdot N_y$. Triangularizing the product gives $\operatorname{tr}\operatorname{Sym}^2(XY)\le2Q+8M^2$. Subtracting this upper bound divided by 12 from C gives $-(52/75)(2M^2-Q)$. The [pairing theorem](../../joint/tube/README.md) bounds $2M^2-Q$ above by $d_x d_y+\delta_x\delta_y$. Thus $F\ge K$. At self contact use the two pairs $((R+1\pm p)^2,(R-1\pm q)^2)$ with matching signs. The mean of the two pair products is $d^2+\delta^2$. Subtract from it one eighth the squared difference of the pair sums to get $2M^2-Q$. All roots are nonnegative, so the trace estimate is exact. This gives **exactly** $F_{xx}-K_{xx}=e_x$. Finally
$$
 \mathbb E z f^2-\mathbb E f_xf_y K_{xy}
 =\tfrac12\mathbb E F_{xy}(f_x-f_y)^2
   +\mathbb E f_x f_y(F_{xy}-K_{xy}).
$$
Keep the diagonal of the second term. This is a rooted constraint when f is evaluated at the two leaves of an iid triple. It is invalid to draw separate laws on the two occurrences of a leaf.

## 2. Eliminate every leaf weight

For finite supports, (1) for all $f\ge0$ has the following equivalent form **when all $b_x>0$**. For each Hermitian probe A on the symmetric square there is a unique minimizing $u\in\mathbb R^3$, and
$$
 \boxed{\min_u \left\{|u|^2+\mathbb E
    \frac{(\langle A,P\rangle-u\cdot N)_+^2}{b}\right\}\le\|A\|^2 .} \tag{2}
$$
Indeed the minimum exists by coercivity and is unique by strict convexity. Differentiation gives $u=\mathbb E fN$ for $f=(\langle A,P\rangle-u\cdot N)_+/b$. Completing the two squares gives the value as the supremum over $f\ge0$ of
$$
 2\langle A,\mathbb E fP\rangle-\mathbb E b f^2-\|\mathbb E fN\|^2 ,
$$
attained at that same f. Maximizing the difference from $\|A\|^2$ over A recovers (1). If b vanishes or is negative at some atoms, the following fully general version avoids any division by b. Move the negative part to the left of (1), appending orthogonal coordinates $\sqrt{b_x^-/\mu_x}$ at the corresponding atoms to each $P_x$ (nonzero only on its own coordinate). Use $b^++\epsilon$ in (2) and require every $\epsilon>0$. Passing to zero for each fixed f proves equivalence. The three negative coordinates still suffice. This is equivalence to the rooted relaxation only. A law passing the relaxation need not minimize C.

## 3. Mixed-radius caps and rigidity

Restrict f to the balanced part of any such stationary witness. Other shapes still enter c and G. For unit oriented bivectors X,Y put $m=X\cdot Y,\ z=|X\wedge Y|^2$. Now $x=I+\sqrt{a_x}H(X)$, $g_x=a_x-1$. Direct expansion using the two product cosines in [Report 11](../../support/codes/README.md) gives
$$
 K_{xy}=a_x+a_y-a_xa_y+2\sqrt{a_xa_y}\,m+a_xa_y(m^2+z/3).
$$
The last term uses $m^2+z/3-.2$, a Gram kernel with diagonal $.8$. Take an arbitrary anchor plane U, $m_x=X\cdot U$, $z_x^*=|X\wedge U|^2$. Project the linear and centered quadratic features onto their respective anchor lines. For $s=\mathbb E f,\ B=\mathbb E af$,
$$
 \mathbb E (c-.14 g G) f^2\ge
 2sB-.8B^2 +2(\mathbb E\sqrt a\,m_x f)^2+
 \tfrac54(\mathbb E a(m_x^2+z_x^*/3-.2)f)^2. \tag{3}
$$
Thus on **any** negative cap $m_x\le-v$ with $v\ge1/\sqrt5$ one may use $2v^2(\mathbb E\sqrt a f)^2$ and $\tfrac54(v^2-.2)^2B^2$ for the last terms. No independence between mark and angle was used. The same inequality holds for arbitrary laws with actual F rows replacing the stationary rows. It never needs an orientation assignment for a split atom.

For the subcap on a single squared radius a with mass h in the full law, set $i=1-2/a$ and take f its indicator. Then
$$
 \boxed{h a^2 \left[.2-i+(1-i)v^2+(v^2-.2)^2/.8\right]
 \le c-.14(a-1)G.} \tag{4}
$$
For W at $v=1$ this reads $h\le1/10$; for D at $v=3/5$ it gives $h\le5/16$. Both are attained at every support anchor. If $G\ge3/2$ then a strictly improving stationary witness has **less than** $5/16$ in every such D cap, even if the rest of the law is split. The strict W version holds when $G\ge1$.

**Rigidity of the subcap.** Let $0\le i<1$, $v^2=(1+4i)/5$. If equality holds in (4) with $h>0$, then the subcap consists of five equally weighted points, in one Clifford star containing U, of the form
$$
 -vU+\sqrt{1-v^2}\,E_j,\qquad E_j\cdot E_k=-1/4\ (j\ne k).
$$
Every edge from that subcap to its exterior has F zero almost surely. Conversely such a simplex with zero exterior F saturates the bound for constant rows.

To prove this, all discarded terms for the indicator must vanish. The graph square gives the assertion about the exterior. Within the cap $F=K$ almost surely. On balanced equal radii, $F/a^2=J$ and $K/a^2=m^2+(1-i)m-i+z/3$. The unclipped branch bound gives a difference of at least $2z/3$, and with zero wedge the only possibilities are $m\ge i$ or $m=-1$. Equality in the linear projection and threshold give $m_x=-v$ and conditional mean $-vU$. These facts extend to the conditional support by continuity. The antipodal case is impossible. Write $X=-vU+\sqrt{1-v^2}\,E$ with E now a unit vector of mean zero. Any pair in the cap has $E\cdot E'\ge-1/4$. Equality in the last bound of (3) forces
$$
 \mathbb E_{\rm cap} m^2=.2+(v^2-.2)^2/.8
 =v^4+(1-v^2)^2/4,
$$
so $\mathbb E_{\rm cap}(E\cdot E')^2=1/4$. The nonnegative product $(1-E\cdot E')(E\cdot E'+1/4)$ has mean zero. All distinct pairs therefore have inner product $-1/4$. Taking the product with the zero mean forces each mass to be $1/5$. The five original planes are linearly independent since their mutual Gram matrix has diagonal one and off-diagonal i. Pairwise incident planes of span five form a star by [Report 14](../../support/triples/README.md), and the anchor belongs to the span by the mean equation. For the converse only self pairs in the cap have nonzero F, of value $4a$. Substituting $v^2=(1+4i)/5$ gives the bracket in (4) equal to $4/(5a)$. This also proves sharpness directly.

## 4. Exact test on the false two-point statistics

Use the [pair relaxation of Report 14](../../support/triples/README.md). At a common mark $0<i<.2$ its contact row on a star has cosines $1,i,-v$, $v=(1+i)/(1+5i)$, and moments $0,.2,0$. The mass at $-v$ is $h=(.2+i)/[(v+i)(1+v)]$. At 1 it is $(.2-iv)/[(1-i)(1+v)]$. The actual mean J of such a row would be $2P(i)=(1-5i^2)/(5+15i)$. If every anchor had these statistics, the right hand side of (4) divided by $a^2$ would therefore be $2P(i)$. The left hand side after the same division exceeds it by
$$
 \frac{8i^2(1-5i)(5i^2+4i+1)}
 {5(3i+1)(5i+1)(5i^2+2i+1)}>0 .
$$
This single cost test rules out the full open interval of false rows. The deficit vanishes at the two genuine contacts. At $i=1/10$ the row needs mass $27/130$ on the far side, while the cap permits only $38475/191282$. The discrepancy in normalized cost is $116/24375$. These are numbers for a proposed table, not a measured action of an admissible law. [Exact data](rows.csv) and [independent interpolation](replay.log) include both endpoints.

The [native comparison](Caps.obl) recovers five rows with four ones each. Applied to the **supplied sign encoding** of D, these give exactly the five masks sending an anchor to its cap. The [native checker](check.log) reverses every judgment separately. [Pauli replay](replay.py) verifies each Clifford cap, while [Lean](lean.log) checks the graph identity, scalar dual bound, saturation arithmetic and positive sign. Extracting continuous inner products or spectral prices requires the declared matrix realization. The comparison operation alone supplies neither a probability nor a cost. No new rule is added.

The proof classifies the extremal cap. A strict competitor may have all caps subextremal. To infer the unrestricted crossing one would need further information forcing enough mass into a restricted cap or several interacting caps.

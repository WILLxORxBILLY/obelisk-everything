# Which region is actually feasible?

[December coordinates](../Geometry.md) · [Original crossing](../reuse/Geometry.md) · [Common suffix](lean/Lean.md) · [Executable experiment](Service.md)

## 1. Fix the experiment before projecting it

Keep the 286 flat raw words with 512 counting units each and 4,096 active words with one each, forming eight 512-phase addresses. This is a supplied calibration of 4,382 words at 294 names. Neither incidence nor the firing algorithm sets it. At active phase $i$ the four-slide bit is the XOR of installed bits at $i,i+4,i+6,i+10$ modulo 512. Denote its sign by $X$. At a record $Y$ let $P$ condition on $Y$, $T$ multiply by $X$, $L=(I-P)TP$. With $m_y=E[X\mid Y=y]$,
$$
 D=PT(I-P)TP=L^*L,\quad D_y=1-m_y^2,\quad U=E D_y.
$$
$$
 r^2=d^2+U,\quad d=6/7,\quad h=1/7.
$$
On each occupied record the signed mixed rotation has cosine $m_y$. Thus exact order dividing 512 means $m_y=\cos(2\pi j/512)$, including endpoints. Impose this also on the other installed linear signs whenever stated. The *operator* $D$ has a separate value on every cell. Only its mean fixes the fold radius.

The cone feet $(d,h),(r,1-r)$ have equal arm length $r-d$. The annulus becomes a disk of radius $\sqrt U$ by $s\,ds=r\,dr$ at fixed depth. Sphere and cylinder have matching area element $|dd|\,d\theta$. Initially $U=w=4/147$, $r^2=16/21$, $4k^2U=r^4$ at $k=4/\sqrt3$. At fixed $d$ the crossing equation $3(d^2+U)^2=64U$ has just this solution on the physical interval by strict monotonicity of the difference. Equality requires a balanced four-slide sign in every active cell, by total variance. No sign-informative release retains it.

Write $g(z)=h_2((1+z)/2)$. Spectral $S=g(r)$ peaks at the limiting apex, axial $g(d)$ on the entire limiting top disk, conditional $C=E g(m_y)$ on its rim. The equal-variance circle has $d=0,r^2=1/2$. These are maxima on the corresponding full domains. On the packet the axial quantity is invariant. $S+C$ is a score. Classical joint entropy is $H(Y)+C$, which changes under independent tags even if the sign geometry does not. Neither is the information in an unmeasured quantum state.

## 2. One genuine later sign gives a three-dimensional hull

Suppose a record $Y$ is issued, stored in orthogonal sectors, and the only future letter is the actual four-slide sign $X$ at this phase. Sharp final phase and payload recovery are required. The first phase letter, controlled isometries and late contact are assumed available. Work on a single active address with uniform prior and repeat the design across addresses. For each record let $t_y=\sqrt{D_y}$. By the [issued-sector theorem](lean/Lean.md), the maximum matched survival for **this fixed channel**, simultaneously at minimum cut dimension, satisfies
$$
  512F_{\rm issue}-1=E t_y,\qquad
  d_{\rm cut}=b\sum_y\max(n_{+,y},n_{-,y})
$$
where $n_{\pm,y}$ count the contributing phases of each sign. Indeed the two squared norms in that theorem are $\Pr(y)(1\pm m_y)/1024$. Square the sum of roots and sum over $y$. Here all expectations over $y$ are conditional on the active address. Minimum width concerns the apparatus including charged sectors at that cut. If $Y$ must still be present at the sharp terminal cut, charge one $b$-space per attained pair $(i,y)$ there.

Define $J(t)=g(\sqrt{1-t^2})$. The exact region of the three *simultaneously optimized per-channel* coordinates is
$$
 \boxed{(512F_{\rm issue}-1,U/w,C/w)
 =\sum_{j=0}^{128}\lambda_j(t_j,t_j^2,J(t_j)),\qquad
 t_j=\sin(\pi j/256)}
$$
with $\lambda$ any probability vector. To require an estimate serving every fixed linear sign at worst error $e$, add just
$$
 \sum_j\lambda_j x_j\le e,\qquad x_j=(1-\cos(\pi j/256))/2.
$$
Necessity follows by occurrence averaging and Bayes error for $X$ itself. For sufficiency pair the 256 positives bijectively with the negatives. Release a node, pair and guessed endpoint with symmetric error $x_j$. Every phase gets this law. Every comparison is constant or the pair split and hence recurs. Every member query can use the same estimate, so an additional singleton error cap at least $e$ is free in this construction. Symmetrization is an available channel here, with no covariance demand. No sign-flipping cyclic translation exists for this installed $X$. This proof therefore cannot supply an advancing pairing.

The upper facets for $C$ at fixed first and second moments, before the error cut, are exactly $(0,j,j+1)$ and lower facets $(j,j+1,128)$ for distinct indices. Indeed
$$
 J''(t)=\frac{\operatorname{atanh} z-z}{z^3\ln2}
 =\frac1{\ln2}\sum_{n\ge0}\frac{z^{2n}}{2n+3},\qquad z=\sqrt{1-t^2}.
$$
Hence $J'''<0$ in the open interval. The sign of the error in quadratic interpolation at three nodes is the negative of the product of the three signed distances, by three applications of Rolle's theorem. Endpoints are allowed by continuity. This proves both facet lists and excludes other supporting triples. With the error cut retain the displayed linear inequality in the mixture representation. Rational recurrence collapses this hull to $512F_{\rm issue}-1=U/w=C/w$ because only $0,1$ remain for $t$.

At $e=1/5$ strict concavity of $2\sqrt{x(1-x)}$ between distinct grid chords forces the two adjacent nodes 75 and 76 for maximum survival. Their probabilities are fixed by the mean error. They are the same interpolation weights as in Report 34 because its four-phase errors are $3x_j/2$. Now **every** optimum has the same folded coordinates. The [integer bounds](joint.log) give $512F_{\rm issue}\simeq1.7999768271$, $U/w\simeq0.6399762987$, $C/w\simeq0.7219013602$. The rational optimum gives $1.4,0.4,0.4$. The two-gap reversal disappears here. The [permanent-record study](width/Width.md) adds the exact label cost when the sector itself must be sufficient without other memory.

## 3. A necessary and sufficient finite test with joint budgets

For arbitrary menus, the same quantities have a common finite feasibility description. Fix the actual delivery tree, legal commands, horizon, public outcomes and payload dimension. No command may depend on a protected label unless another charged observation supplies it. The following formulation concerns a pure, clean, basis-controlled implementation with terminal measurements as alternatives. The [issued variant](lean/Lean.md) imposes orthogonal sector retention on continuing runs.

1. For histories at each depth use a positive block Gram $K=(V_i^*V_l)$ with identity diagonal on the $b$-payload. Equal delivered next letters preserve the corresponding blocks at the next depth. Require zero between histories needing distinct sharp acts or outputs at that cut. Require final orthogonality for distinct answers and scalar identity blocks within the same answer to restore the payload. Minimize the sum of layer ranks for closed memory with a common loss. These are [Integration's exact prefix constraints](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4a01c260/new/integration/report-18/02-borrow.md).
2. At the tested cut require $\sum_{i,l}K_{il}/512^2\ge F I_b$. For the phase release write $K=\sum_y K^y$ with $K^y\ge0$ and $(K^y)_{ii}=p_{iy}I_b$. This specifies a payload-independent channel. For every phase and test bound the sum of $p_{iy}$ over symbols with a wrong predicted comparison by $e$. For each occupied column and test sign $T$ select a grid cosine $m$ and require $\sum_i p_{iy}(T_i-m)=0$. Impose the given covariance permutation only when requested. Weight the resulting $D_y,C_y$ by the column masses $\sum_i p_{iy}/512$, then include the flat records.
3. For each alternative late target $i$, choose $0\le B^i\le K$ with diagonal block at $i$ at least $(1-\delta)I_b$ and every other diagonal block at most $\delta I_b$. For a recurring late result also impose its column equations on $B^i,K-B^i$ with the required payload convention. For a public-only decoder require $B^i=\sum_y h_{iy}K^y$ with $0\le h_{iy}\le1$. These tests cannot be substituted for each other.
4. Factor the Grams. A positive summand below $K$ defines a bounded effect on the column span since it kills the kernel of $K$. The summands give one POVM per alternative. Same-letter maps preserve the required Gram exactly and extend to unitaries by layer completion. Conversely actual encodings and effects supply every constraint. Rank caps can be checked by minors. For fixed finite sizes and algebraic input bounds the constraints before applying the entropy functions are a finite real algebraic test. The entropy image is evaluated on those feasible points. An arbitrary transcendental entropy threshold is not claimed decidable by that test.

No such numerical constraint tests identity of an external token. The [paired return audit](../reuse/Binding.md) detects wrong fixed profiles under trusted taps and stable routing. Replace the resident by a distinct equal-profile token at an unobserved visit. Every allowed value-dependent operation gives the same output in both runs by induction. A demand for rejection on this substitution makes the entire feasible region empty unless an available separation, trusted link or singleton preimage excludes it. Similarly a lost attempt silently replaced by success cannot support the common detected loss argument. This is a condition on the actual experiment, independent of the entropy score.

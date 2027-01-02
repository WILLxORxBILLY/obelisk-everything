# What an unobserved amplitude costs at the terminal test

## The operational distinction

[Integration 29.1b](https://github.com/WILLxORxBILLY/obelisk-everything/blob/00ca83bf602561e19aabee09a855c6e2c0f41fb0/new/integration/report-29/01b-calibration.md) selects the equal 120-reader panel by worst squared contrast. [Its terminal measurement](https://github.com/WILLxORxBILLY/obelisk-everything/blob/00ca83bf602561e19aabee09a855c6e2c0f41fb0/new/integration/report-29/02-prices.md) uses a specified signed unit vector. Suppose the amplitudes themselves vary and the decoder has no side information about them. Exactly how much false return must be tolerated?

Keep the original [eight comparisons](../gate/native/Nine.obl), their binary form $B$, quadratic charge $q$, and the 120 charged grades $M$. Put $A_{ij}=B(i,j)$ in ordinary integers on $M$ and $\chi_d(i)=(-1)^{B(i,d)}$. Now separately grant the peer's real or complex 120-dimensional carrier and binary effects. Input grade $x$ is represented by $Z_x h$, where $Z_x=\operatorname{diag}(\chi_x)$ and $h$ is a positive real unit vector in an admitted family. The same family is possible at every grade. The nominal vector is $u=\mathbf1/\sqrt{120}$. After conjugating the effect by $Z_z$ at target $z$, the experiment is to accept $h$ and reject $Z_d h$ for every $d=x+z\ne0$. No other copy or record of $h$ reaches this test. These hypotheses specify a mathematical interface. No transduction of a six-ray radius to a coherent amplitude follows from otherness. The price below is for this input carrier only.

## Native closure forces four blind subspaces

[Integer replay](orbit.py) starts at eight and closes by hit productions to 20, 68 and 120. Applying each original turn to **both** members of each ordered pair gives three orbits, equality, hit and distinct silence, of sizes 120, 6720 and 7560. The commutant of these permutation matrices is precisely the span of $I,A,J$ with $J$ all ones, since entries must be constant on each orbit. Its three orthogonal projections onto the adjacency eigenspaces are
$$
 P_0=J/120,\qquad P_+=(A+4I-J/2)/12,\qquad P_-=I-P_0-P_+ .
$$
Their ranks are $1,35,84$, with eigenvalues $56,8,-4$. Matrix multiplication checks these identities. Thus the span of any family of positive amplitudes closed under the eight turns has projector $P_0$ plus any subset of $P_+,P_-$. Indeed the span reduces the permutations, and the average of one positive vector has nonzero constant component.

Require return with certainty on target. A positive contraction with expectation one on each admitted $h$ fixes their entire span. The projector onto that span is therefore the least accepting effect. On nominal false inputs its probabilities follow from
$$
 \|P_0 Z_d u\|^2=1/225,\qquad
 \|P_+ Z_d u\|^2=28q(d)/45\qquad(d\ne0).
$$
The first is the [signed character sum](../floor48/Charge.md). For the second use $\chi_d^\top A\chi_d=56\sum_{i\in M}\chi_d(i)$ since each charged difference occurs on 56 directed edges. For ranks $1,36,85,120$ respectively, the nominal worst false returns are exactly $1/225,47/75,1,1$. Any nonconstant variation closed under those turns and admitting the nominal input costs at least $47/75$ at zero miss. Arbitrarily small independent coordinate variation already gives the full span, by varying each single coordinate and renormalizing. Common scaling leaves the unit vector unchanged.

## Sharp tradeoff for the least enlargement

Take the entire angular ball
$$
 h=u\cos\theta+v\sin\theta,\qquad v\in\operatorname{ran}P_+,\quad
 \|v\|=1,\qquad 0\le\tan\theta\le\tau<1/\sqrt{35}.
$$
These vectors are positive since $|v_i|\le\sqrt{35/120}$. Let $\tau>0$, and require worst true miss at most $\epsilon\in[0,1]$. Put $L=(1-\epsilon)(1+\tau^2)$,
$$
 a=\min(1,L),\quad b=(L-a)/\tau^2,\qquad
 p=\frac{(1+2\sqrt{35}\tau)^2}{225(1+\tau^2)},\quad
 r=\frac{(2\sqrt{35}+5\tau)^2}{225(1+\tau^2)} .
$$
**The smallest achievable worst false return is $ap+br$**, attained by $aP_0+bP_+$. At zero miss this equals $1-(\sqrt{28}-\sqrt{20}\,\tau)^2/[75(1+\tau^2)]$. At exactly $\tau=0$ the optimum is instead $(1-\epsilon)/225$ by the constant projection.

For the converse average any effect over the finite turn group. This proof operation preserves the inequalities because permutations preserve the ball and transport $Z_d$ to $Z_{Td}$. The averaged effect has coefficients $\alpha,\beta,\gamma$ in $[0,1]$ on the three projections. The true constraints include $\alpha\ge1-\epsilon$ and $\alpha+\beta\tau^2\ge L$. For charged $d$ put $w=-P_+e_d/\sqrt{35/120}$. On the plane $(u,w)$ the compression of $Z_d$ to $P=P_0+P_+$ has matrix
$$
 \frac1{15}\begin{pmatrix}1&2\sqrt{35}\\2\sqrt{35}&5\end{pmatrix}.
$$
This plane is invariant for $PZ_dP$. Directly, $\chi_d=\mathbf1-2Ae_d$, and $\sqrt{120\cdot35}\,w$ equals $-35$ at $d$, $-5$ on its neighbors and $5$ elsewhere. Substitution gives both columns. Thus $v=w,\tan\theta=\tau$ forces false at least $\alpha p+\beta r$. As $p\tau^2<r$, spending the entire possible constant coefficient first is optimal, giving $a,b$.

For attainment $0\le b\le a\le1$. Write the effect as $(a-b)P_0+bP$. On charged differences the constant probability is at most $(\cos\theta+2\sqrt{35}\sin\theta)^2/225$. Squaring the plane matrix and bounding the orthogonal complement by contraction gives
$$
 \|P Z_d h\|^2\le
 1-(\sqrt{28}\cos\theta-\sqrt{20}\langle v,w\rangle\sin\theta)^2/75 .
$$
Both bounds maximize at the same witness. On nonzero singular differences $PZ_d u=-u/15$, so the bounds are $\cos^2\theta/225$ and $\cos^2\theta/225+\sin^2\theta$, each below its charged maximum. This proves sharpness without assuming that the optimal detector was symmetric.

## The joint agreement obstruction

Further demand an agreement outcome with probability $(1+u^\top Z_d u)/2$ on every **nominal** input, with return implying agreement on all inputs. After averaging both effects, the agreement coefficients are forced to be $(1,4/7,13/28)$. The on-target test fixes the first, the singular tests then fix the third and charged tests fix the second by the two projection identities above. This is precisely $(I+A/56)/2$. Domination therefore requires $\beta\le4/7$. The necessary and sufficient condition is
$$
 L\le1+4\tau^2/7,\qquad\text{equivalently}\qquad
 \epsilon\ge\frac{3\tau^2}{7(1+\tau^2)} .
$$
When feasible the same optimal return effect works. Use the remaining agreement effect and its complement to complete the three outcomes. At $\sqrt{35}\tau=1/2$, the minimum miss is $1/329$ and the optimal false return there is $652/1645$. With no joint constraint and zero miss it is $1439/2115$. [Exact controls](orbit.log) include both endpoints. Neither a calibrated terminal instrument nor a particular gain law is generated by the counting experiment. Extending the task to arbitrary sequential encoders would require a separate converse.

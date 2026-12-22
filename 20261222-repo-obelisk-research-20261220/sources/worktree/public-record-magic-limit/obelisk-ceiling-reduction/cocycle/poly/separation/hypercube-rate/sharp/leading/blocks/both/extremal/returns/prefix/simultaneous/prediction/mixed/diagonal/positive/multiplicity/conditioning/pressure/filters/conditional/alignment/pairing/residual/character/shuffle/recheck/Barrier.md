# What a real cross Gram can and cannot certify

The [earlier control](../../../../../Proof.md) gave scaled amplitude 1 for unit-vector lists with the right zero pattern. For the **all-positive linear objective** on that relaxation there is an exact optimum. It exceeds 1 for every odd $r\ge3$. The physical optimum for the all-positive signing is strictly smaller at every such finite dimension.

## Exact relaxed value

Write $S_0$ for ordinary symmetric cube adjacency divided by $\sqrt r$, with $2M$ vertices. Let $m=\tau|S_0|$ and $O=\operatorname{sgn}S_0$. For odd $r$, $S_0$ is invertible and $O$ has orthogonal off-diagonal block $U$ and zero diagonal blocks. By symmetry $O$ has the same entry on every edge. Taking $\tau OS_0=m$ identifies that entry as $m/\sqrt r$.

Take any two lists of real unit vectors $v_i,w_j$ whose cross inner products vanish off the cube edges. Write $\beta=\sum_{i\sim j}\langle v_i,w_j\rangle/(M\sqrt r)$. Orthogonality yields the exact defect identity
$$
 1-m\beta=\frac1{2M}\sum_j\left\|w_j-\sum_i U_{ij}v_i\right\|^2.
$$
In the relaxed problem equality is attained. The matrix $(|S_0|+S_0)/m$ is positive semidefinite, has diagonal one by transitivity and has off-diagonal block equal to the incidence block divided by $m\sqrt r$. Its two diagonal blocks are even separately realizable as classical pair correlations. Sample a binary cube character with probability proportional to the absolute eigenvalue of $S_0$ on it and restrict it to the respective side. The Walsh spectral expansion gives exactly those correlations.

Thus
$$
 \sup\beta=1/m,\qquad
 m=2^{-r}\sum_{\ell=0}^r\binom r\ell\frac{|r-2\ell|}{\sqrt r}
 =\sqrt r\,2^{1-r}\binom{r-1}{(r-1)/2}.
$$
The binomial identity follows by telescoping $(r-2\ell)\binom r\ell=r(\binom{r-1}{\ell}-\binom{r-1}{\ell-1})$. Stirling's formula gives $1/m\to\sqrt{\pi/2}=1.253314\ldots$. The corresponding squared obstruction tends to $\pi/2$. This is a lower bound on any universal upper bound that only uses these relaxed data. It is not a lower bound on the physical norm.

## Why physical equality fails

Take $v_i=Y_i\psi$ and $w_j=-\mathrm i Q_j\psi$. Equality requires simultaneously $-\mathrm i Q_j\psi=L_j\psi$, $L_j=\sum_i U_{ij}Y_i$. In the product $Y$ eigenbasis choose phases so $Z$ exchanges the two basis vectors. A character of the computational labels here means an ordinary simultaneous eigenvalue configuration $y\in\{\pm1\}^M$. Let $y^j$ flip its signs on the star of center $j$. At equality
$$
 -\mathrm i\psi(y^j)=L_j(y)\psi(y).
$$
Applying the equation at $y^j$ shows that nonzero amplitudes propagate under every star flip. The star vectors span the entire binary space since $A^\mathsf TA=I$ modulo two for odd $r$. Therefore every configuration is live. Applying the equation twice forces $L_j(y)L_j(y^j)=-1$ for every $j,y$.

Write $L_j(y)=u_j(y)+v_j(y)$ for its on-star and off-star parts, with $u_j(y)=(m/\sqrt r)\sum_{i\sim j}y_i$. The forced equality says $u_j^2=1+v_j^2$. But an assignment with star sum one exists, and has $u_j^2=m^2/r<1$. This proves strictness by compactness. The spectrum of the flat physical operator is symmetric by conjugation with all $Z_i$, so the argument applies to the norm. It provides no dimension-independent strict gap.

## Quantitative physical test

The same equation yields a bound without a support assumption. On the two configurations $y,y^j$, the residual $L_j+\mathrm i Q_j$ is the matrix $v I+\mathrm i X+u Z$. The first two terms together have both singular values $\sqrt{1+v^2}$. The triangle inequality therefore bounds its smallest singular value below by $(\sqrt{1+v^2}-|u|)_+$. Squaring and averaging in the defect identity gives, for every state with $Y$ outcome distribution $p$,
$$
 2(1-m\beta)\ \ge\
 \mathbb E_{j,y\sim p}\left(\sqrt{1+v_j(y)^2}-|u_j(y)|\right)_+^2
 \ \ge\ \mathbb E_{j,y\sim p}(1-|u_j(y)|)_+^2 .
$$
Centers are uniform. A near-optimum of this relaxation has to avoid small signed star sums for most centers in one common physical law. This test is specific to the all-positive signing. Extending its force to all signings would require new information.

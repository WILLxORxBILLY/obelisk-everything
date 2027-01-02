# The false return discontinuity at every even rank above four

Consider any plus-type nondegenerate binary quadratic space of dimension $2m\ge6$. Use all charged coordinates, following the [terminal test](Blind.md). Put $s=2^m$, $N=s(s-1)/2$. This assumes an accessible frame. No construction of every such frame from $2m$ particular gates is implied. The full quadratic isometry group preserves the uncertainty ball and the objective, so it is available for mathematical averaging. The quadratic version of Witt's extension lemma for a nonsingular polar form gives the same three ordered-pair orbits. Indeed distinct nonzero vectors over the binary field are independent, and the quadratic restriction to their ordered span is determined by the two charges and their comparison. The lemma extends the isometry even on a degenerate restricted span. At rank eight [direct enumeration](orbit.py) uses just the actual eight generators.

## Projection coefficients by counting

Write $A_{ij}=B(i,j)$ in ordinary integers on the charged bank M. Summing $(-1)^{q(x)}$ in hyperbolic pairs gives $s$, whence $|M|=N$. Translating this sum by $d\ne0$ yields $\sum_{x\in M}\chi_d(x)=\pm s/2$, positive at charged differences. Halving the difference from $N$ gives degree $k=s(s-2)/4$. Expanding $\sum_M(1-\chi_i)(1-\chi_j)/4$ on distinct $i,j$ gives adjacent common count $k/2$ and nonadjacent count $s(s-4)/8$, since $q(i+j)=B(i,j)$. Thus
$$
 A^2=(s^2/8) I+(s/4)A+[s(s-4)/8]J .
$$
On the orthogonal complement of the constants, the two roots are $s/2$ and $-s/4$. The equation $0=k+(s/2)D-(s/4)(N-1-D)$ gives the multiplicity $D=(s-2)(s-1)/6$ of the positive nonconstant root. Subtracting the constant component gives
$$
 P_+=\frac{4}{3s}\left(A+\frac{s}{4}I-\left(k+\frac{s}{4}\right)\frac{J}{N}\right),\qquad
 NP_+=\frac{2(s-1)}3 A+\frac{N}3 I-\frac{s-1}3 J .
$$
In particular the diagonal of $NP_+$ is $D$.

Set $\alpha=1/(s-1)$, $\beta=2\sqrt D/(s-1)$, $u=\mathbf1/\sqrt N$ and $P=uu^\top+P_+$. For charged d put $w=-P_+ e_d/\sqrt{D/N}$. Here $e_d$ denotes the coordinate axis. The formula above gives
$$
 \sqrt{ND}\,w=\frac{s-1}{3}\chi_d-\frac{N}{3} e_d .
$$
Since $\chi_d=\mathbf1-2Ae_d$, one has $PZ_d u=\alpha u+\beta w$. Multiplying the displayed identity by $Z_d$ replaces $\chi_d$ by $\mathbf1$ and leaves $e_d$ unchanged. Hence $PZ_d w=\beta u+w/3$. The compression on this plane is
$$
 H=\begin{pmatrix}\alpha&\beta\\\beta&1/3\end{pmatrix}.
$$
For nonzero singular d the mean is $-\alpha$. Also $\chi_d^\top A\chi_d=-ks/2$ since each charged difference occurs on k directed edges. Substitution gives
$$
 N\chi_d^\top P_+\chi_d=-(s-1)ks/3+N^2/3-(s-1)s^2/12=0 ,
$$
so $PZ_d u=-\alpha u$.

## Exact joint frontier

For $0<\tau<1/\sqrt D$ allow every $h=u\cos\theta+v\sin\theta$ with unit $v$ in the range of $P_+$ and $0\le\tan\theta\le\tau$. These amplitudes are positive by the diagonal formula. For worst miss allowance $\epsilon$ use
$$
 L=(1-\epsilon)(1+\tau^2),\qquad a=\min(1,L),\qquad b=(L-a)/\tau^2 ,
$$
$$
 p=(\alpha+\beta\tau)^2/(1+\tau^2),\qquad
 r=(\beta+\tau/3)^2/(1+\tau^2).
$$
Then **$ap+br$ remains the exact lowest worst false return**. For the converse use the same averaging and charged witness as in [the eight-actor proof](Blind.md). Here $p\tau^2<r$, since $\alpha\le1/7$, $\beta^2\ge4/7$, $\tau^2<1/7$ and $p\le1$. Thus the optimal coefficients again fund the constant component first.

For attainment the two bounds concern the constant projection and P. At charged d the constant term is bounded by $(\alpha\cos\theta+\beta\sin\theta)^2$. The matrix H has eigenvalues $1,\alpha-2/3$. Hence $I-H^2$ has rank one with negative off-diagonal. Its kernel has positive slope $(1-\alpha)/\beta$. Writing $c=\langle v,w\rangle$, the loss from unit squared norm under P is at least the quadratic form of $I-H^2$ on $(\cos\theta,c\sin\theta)$. This follows by contraction on the orthogonal complement. The largest allowed tangent is below both $\beta/\alpha=2\sqrt D$ and $(1-\alpha)/\beta=(s-2)/(2\sqrt D)$. Therefore the constant bound increases and the smallest possible loss decreases up to the same witness $v=w,\tan\theta=\tau$. For singular d, $PZ_d u=-\alpha u$ gives constant probability at most $\alpha^2$ and P probability at most $\alpha^2+\tau^2<\alpha^2+\beta^2$. Thus $a uu^\top+bP_+$ attains the optimum.

The nominal agreement effect $(I+A/k)/2$ has the required agreement probabilities by the edge sum. Averaging forces its three coefficients uniquely, since the on-target, singular and charged probabilities successively determine the constant, negative and positive eigenspace coefficients. Its positive nonconstant coefficient is $s/[2(s-2)]$. Consequently the same frontier is attainable jointly with nominal agreement and return implying agreement exactly when
$$
 \epsilon\ge\frac{(s-4)\tau^2}{2(s-2)(1+\tau^2)} .
$$
At large s the zero-miss false return for any such positive ball radii tends to $2/3$, while the zero-uncertainty value $1/(s-1)^2$ tends to zero. [Exact checks](general.py) use hyperbolic binary coordinates and integer identities, with [results](general.log) recording the ranks checked. These dimension-dependent probabilities concern one supplied terminal experiment.

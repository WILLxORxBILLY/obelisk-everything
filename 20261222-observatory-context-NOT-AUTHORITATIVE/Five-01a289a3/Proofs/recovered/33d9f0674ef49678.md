# Two Schmidt coordinates control the error

## The Two-Coordinate Theorem

Let $p_1\ge p_2\ge\cdots$ be the Schmidt probabilities of one pure source component. Pad with zeros to at least two coordinates. Write $v_j=\sqrt{p_j}$, $t=\sum_{j\ge3}p_j$ and let $H_{\rm Sh}(p)$ denote Shannon entropy in bits. Let $T$ be real symmetric with nonnegative entries at most $1/2$ and row sums at most one. Define
$$
u=v^{\mathsf T}Tv,\qquad e=1-\tfrac12\sum_{i,j\le2}T_{ij}.
$$
Here $e$ measures how much of the first two rows is missing from their largest possible two-by-two block. For $1/2\le f\le1$ write
$$
G_2(f)=h_2\left(\tfrac12+\sqrt{f(1-f)}\right),
$$
where $h_2$ denotes binary entropy in bits. Choose $0.9999\le F_*\le1$ and let $m=G_2'(F_*)$, using the left derivative at one. Measure the entropy above the tangent by
$$
J=H_{\rm Sh}(p)-G_2(F_*)-m(u-F_*).
$$
Then $J\ge0$, $t\le(\ln2)J$, and
$$
J<0.001\quad\Longrightarrow\quad
p_1<0.683,\qquad p_2>0.316,\qquad e\le\tfrac23 J .
$$
In particular, when $T_{ij}=D^{-1}\sum_a |\langle j|L_a|i\rangle|^2$ for $D$ Hermitian contractions $L_a$ including the identity, the two-dimensional compressions $K_a$ obey
$$
\frac1{2D}\sum_a\operatorname{Tr}(I_2-K_a^2)=e.
$$
Thus the entropy excess controls the average squared-norm defect on those two coordinates linearly.

### Entropy in the tail

Put $q_1=\max(p_1,1/2)$, $q_2=1-q_1$ and
$$
g=\frac{(\sqrt{q_1}+\sqrt{q_2})^2}{2}.
$$
Then $G_2(g)=H_{\rm Sh}(q)$. We claim
$$
H_{\rm Sh}(p)-H_{\rm Sh}(q)\ge t/\ln2.
$$
For $p_1\ge1/2$ the difference is the mass $1-p_1$ times the entropy of the normalized remainder. If that mass is zero the claim is immediate. Otherwise every probability of the remainder is at most $p_2/(1-p_1)$. Applying $-\ln x\ge1-x$ to the nonzero probabilities gives the bound. For $p_1\le1/2$ we have
$$
(H_{\rm Sh}(p)-1)\ln2
=\sum_{p_i>0}p_i(-\ln(2p_i))
\ge1-2\sum_i p_i^2\ge1-p_1-p_2=t.
$$
The last step follows from $\sum_i p_i^2\le p_1^2+(1-p_1)p_2$ and $(2p_1-1)(p_1-p_2)\le0$.

### The quadratic form

We first show $u\le g$ for every component. The matrix $I-T$ is positive semidefinite since $2x_ix_j\le x_i^2+x_j^2$ and the row sums are at most one. For $p_1\le1/2$ this gives $u\le1=g$. Otherwise write $v=w+z$ with $z=(\sqrt{p_1}-\sqrt{1-p_1})$ in the first coordinate and zero elsewhere. All entries of $w$ are at most $w_1=\sqrt{1-p_1}$, so $w^{\mathsf T}(I-T)z\ge0$. It follows that
$$
1-u\ge z^{\mathsf T}(I-T)z\ge z_1^2/2=1-g.
$$

A sharper estimate uses the sum of the four entry deficits $1/2-T_{ij}$ for $i,j\le2$, which equals $2e$. The contribution of the first two coordinates to $u$ is at most $(\sqrt{p_1}+\sqrt{p_2})^2/2-2p_2e$. The total weight $\sum_{i\le2,j\ge3}T_{ij}$ is at most $2e$ by the row bounds. Hence both cross terms together contribute at most $4\sqrt{p_1t}\,e$. The tail contributes at most $t$ by positive semidefiniteness of $I-T$. Also
$$
\frac{(\sqrt{p_1}+\sqrt{p_2})^2}{2}+t\le g .
$$
For $p_1\le1/2$ this is arithmetic–geometric mean. Otherwise it follows from
$\sqrt{p_1}(\sqrt{p_2+t}-\sqrt{p_2})\ge t/2$ because $p_2+t\le p_1$. Together the estimates yield
$$
g-u\ge 2(p_2-2\sqrt{p_1t})e.
$$

### Curvature and constants

Set $x=2f-1$ and $y=\sqrt{1-x^2}$ on $1/2<f<1$. Direct differentiation gives
$$
G_2'(f)=\frac{2x}{\ln2}\frac{\operatorname{arctanh}y}{y},
\qquad
G_2''(f)=\frac4{\ln2}\frac{\operatorname{arctanh}y-y}{y^3}
\ge\frac4{3\ln2}.
$$
The last inequality follows by integrating $1/(1-y^2)\ge1+y^2$. Thus $m>2.8$ since $\ln2<0.7$ and $2F_*-1\ge0.9998$. The formulas extend at one by limits. The preceding estimates and the tangent inequality with this curvature give
$$
J\ge\frac{t}{\ln2}+\frac{2}{3\ln2}(g-F_*)^2+m(g-u).
$$
All three summands are nonnegative. When $J<0.001$, we have $t<0.0007$. If $p_1\ge0.683$, then $g\le1/2+\sqrt{0.683\cdot0.317}<0.966$, making the middle term greater than $0.001$. Thus $p_1<0.683$ and $p_2=1-p_1-t>0.316$. In particular $2\sqrt{p_1t}<0.044$. The sharper quadratic estimate now gives $J\ge 2.8\cdot2(0.316-0.044)e\ge3e/2$. The compression formula for $e$ follows by summing the squared entries of $K_a$. ∎

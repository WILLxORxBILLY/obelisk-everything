# 62b · Independent spectral types still leave a detectable defect

[Exact matrix pairs and proof](Trees.md) · [Positive blocks](README.md) · [New weights](rankone.json) · [Checker](rankone.py) · [Replay](rankone.log)

**Theorem.** The six-block obstruction of 62a persists up to $\kappa=77/1000$ with **exactly independent spectral types**. There is a symmetric probability law of actual pairs, with identical one-point marginals and independent spectral labels of probabilities $(2/3,1/3)$, defeating the eight-column certificate. A quadratic test on a single conditional product trace separates it strictly from every independently sampled population.

The new weights change none of the six spectra or nine rotation boxes of 62a. Both orientation readers verify the new signed brackets with margins exceeding $1/5000$. Take the mixtures of 62a and symmetrize each pair, counting both mixed positions. The resulting total mass is one. Its level-zero matrix is exactly
$$
 \frac19\begin{pmatrix}4&2\\2&1\end{pmatrix}=\pi\pi^T,\qquad\pi=(2/3,1/3)^T.
$$
The five remaining dual levels are positive definite by the exact characteristic-coefficient tests. The weighted excess price has positive slope and root in $(.0773071424,.0773071425)$. It is below $-3/10000$ at $77/1000$ and below $-364/10000$ at $7/172$, in trace-two units. The same contraction proves the obstruction. The scalar test also applies if the primal level-zero matrix is merely copositive.

## A conditional correction at degree two

For independent copies $U,V$ of any fixed-length vector in real dimension d, with squared norm a and $z=U\cdot V$, every $0\le c\le a$ satisfies
$$
 \mathbb E(z-c)^2\ \ge\ (a-c)^2/d .
$$
For a direct proof set $m=\mathbb E U$, $x=\|m\|^2$, $C=\operatorname{Cov}(U)$. Independence gives
$$
 \mathbb E(z-c)^2=\|C\|_F^2+2m^TCm+(x-c)^2.
$$
Choose a unit vector along m, arbitrary if m vanishes, and let h be the variance in this direction. For $d>1$ the expression is at least
$$
 h^2+(a-x-h)^2/(d-1)+2xh+(x-c)^2
 =(a-y)^2/(d-1)+(y-c)^2+2ch,\qquad y=x+h .
$$
Minimizing in y proves the claim. In dimension one it follows from $\mathbb E z^2=a^2$ and $\mathbb E z\le a$. For $d>1$ the bound is sharp on the ambient sphere by taking the first coordinate constant $\sqrt{(a+(d-1)c)/d}$ and the remaining coordinates uniform on the sphere of the remaining radius. No sharpness on a prescribed spectral orbit is needed.

Apply this after conditioning both draws to spectral type 1, the second type in the file. Center the trace-two matrices by subtracting $I/2$, so $d=15$, $a=93/20$, $z=\operatorname{tr}(XY)-1$. Under independent sampling the conditional draws remain independent. In the witness there is just one product row of this type, with
$$
 z=c=5292983/2000000
$$
identically. Its squared deviation is zero, whereas independence requires at least $(a-c)^2/15>0$. At prescribed mean $c$ the stronger variance bound is $(a-c)^2/14>2/7$, obtained by substituting $x=c$ above and using $15c>a$ to minimize at $h=0$.

Hence the kernel supported on the type-1 square and equal there to $(z-c)^2-(a-c)^2/15$ integrates nonnegatively under every independent common law in these coordinates. It gives a strict negative value on the pair witness. This degree-two correction is available to a proof using conditional sampling beyond the six positive blocks. It excludes this obstruction while leaving the global transition open.

Run `python3 -B rankone.py` in this directory with Python 3.10+ and SymPy. The first lines also replay the earlier certificates.

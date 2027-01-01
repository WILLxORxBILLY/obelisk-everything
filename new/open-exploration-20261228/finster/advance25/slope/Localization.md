# 156a · Linear localization at all insertion contacts

[Main theorem](README.md) · [Direct Gram test](contacts.py) · [All sites](contacts.csv) · [Earlier compression argument](../../support/split/README.md)

Use trace-four coordinates and $\Phi=E_W C$ with $C=(9R-8M^2)/10$ as in the main proof. Here the four spectral moduli have mean M and mean square R. Perturb a word or cube contact $Y=I+\Gamma(y)$ by $hU$ with $h\downarrow0$, $U=\Gamma(r)+Z$ Hermitian traceless, $\|U\|^2=|r|^2+s$. Use the same K, s, D as in the main proof for the bivector Z of U. All norms on matrices are normalized by $\tau=\operatorname{tr}/4$ unless explicitly indicated.

## 1. Compressed perturbations at one pair

Set $q=1$ at a word and $q=3$ at a cube site. Let $X_i=I+\Gamma(v_i)$ range over the matching words with $1+v_i\cdot y=q$. These are eight orthogonal neighbors for W or the five axes matching the cube signs. Put
$$
 \ell=q+1,\qquad n_i=(y-qv_i)/\ell,\qquad
 P_i=(I-\Gamma(n_i))/2,\qquad G_i=X_i^{-1}=\Gamma(v_i)-I.
$$
Then $|n_i|=1,\ v_i\cdot n_i=-1$, and $P_i$ has rank two. Clifford multiplication gives, suppressing i,
$$
 Y-qG=2\ell(I-P),\qquad PGP=0,\qquad PG(I-P)GP=P .
$$
For the last two identities use $P\Gamma(v_i)P=-(v_i\cdot n_i)P$ and $G^2=3I-2\Gamma(v_i)$.

Allow a simultaneous perturbation $X_i+hU_i$. For roots $q+\sqrt h\,z$ the determinant pencil is
$$
 Y+hU-(q+\sqrt h\,z)(X_i+hU_i)^{-1}.
$$
The block on $I-P$ tends to $2\ell I$. Its Schur complement on P divided by h tends to
$$
 A_i-\frac{z^2}{2\ell}P,\qquad A_i=P(U+qG U_i G)P.
$$
The convergence is uniform on bounded sets of z and perturbations. The determinant divided by $h^2$ therefore converges to $(2\ell)^2$ times the two-dimensional determinant of this limit. This is a degree-four polynomial with nonzero leading coefficient. Convergence on bounded sets gives coefficient convergence, so the four scaled roots converge as multisets, including at repeated or zero roots. Their limits are the pairs $\pm\sqrt{2\ell\alpha}$ for the two compression eigenvalues $\alpha$. Since $q>0$, first-order changes of the moduli on this scale are the real parts, of mean zero. Consequently
$$
 \operatorname{Var}(\text{moduli})=h\ell\,\operatorname{tr}(A_i)_++o(h).
$$
Here $\operatorname{tr}(A_i)_+$ denotes the ordinary trace of the positive part. These remainders are uniform for bounded perturbations, by taking a convergent subsequence of any sequence of directions violating uniformity.

Let $g(A)=\sqrt{\det A}$ for either factor nearby. The geometric mean of the four moduli squared is $g(X)g(Y)$. Expanding the logarithm of each modulus around their mean shows
$$
 M^2-g(X)g(Y)=\operatorname{Var}(\text{moduli})+o(h)
$$
when the shifts are $O(\sqrt h)$ about a common positive modulus. The omitted term is bounded by a constant times the maximum centered displacement cubed. Thus on a matching pair
$$
 C(X_i+hU_i,Y+hU)=\tfrac1{10}g(X_i+hU_i)g(Y+hU)
       +h\ell\,\operatorname{tr}(A_i)_++o(h). \tag{1}
$$
For a cube mismatch the base product satisfies $z^2+2z+9=0$ by Clifford multiplication and is diagonalizable. At an opposite word the base product equals $-I$. In both cases root shifts are $O(h)$ by diagonalization and the resolvent bound. The cost is the same determinant term plus $O(h^2)$.

## 2. No invisible splitting direction

For fixed words set $U_i=0$. Ordinary traces satisfy
$$
 \operatorname{tr} A_i=-2r\cdot n_i,\qquad
 \operatorname{tr}(A_i^2)=2\big((r\cdot n_i)^2+s-|Kn_i|^2-D\cdot n_i\big). \tag{2}
$$
To verify the second identity, on P the compressed vector is $-(r\cdot n_i)P$ and the compressed bivector has trace zero. Expanding $\operatorname{tr}(PZPZ)$ uses $\tau(\Gamma(n_i)Z^2)=D\cdot n_i$ and $\tau(\Gamma(n_i)Z\Gamma(n_i)Z)=s-2|Kn_i|^2$.

For the cube,
$$
 \sum_i n_i=y/2,\qquad \sum_i n_i n_i^t=(18I-yy^t)/16.
$$
The smallest and largest eigenvalues of this sum are $1/2$ and $9/8$. Because $\operatorname{tr}K^tK=2s$ and $|D|\le s$, (2) implies
$$
 \sum_i\operatorname{tr}(A_i^2)
 \ \ge\ |r|^2+2(5-9/4-\sqrt{10}/2)s\ \ge\ \|U\|^2.
$$
For a word,
$$
 \sum_i n_i=4y,\qquad \sum_i n_i n_i^t=I+(3/2)yy^t .
$$
Now $D\cdot y\le\sqrt2(s-|Ky|^2/2)$ by the commuting projection inequality in the main proof. Thus
$$
 \sum_i\operatorname{tr}(A_i^2)\ge
 2|r|^2+2(6-4\sqrt2)s+2(2\sqrt2-3/2)|Ky|^2\ge(2/3)\|U\|^2 .
$$
Hence the joint compression kernel is zero at every site. The [independent exact check](contacts.py) constructs all 42 stacked Gram matrices in a realified Pauli basis. It encloses $\sqrt2$ between $141421/100000$ and $141422/100000$ after exact expansion of the quadratic expression with $(\sqrt2)^2=2$. At both rational endpoints the coefficients of $\det(xI+M)$ for the symmetric Gram matrix minus the stated floor are nonnegative, excluding any positive root. Convexity extends the lower bound to the true coefficient.

## 3. First derivatives and global growth

For both types $g'(Y)[U]=2y\cdot r$, by determinant differentiation using $Y^{-1}=(\Gamma(y)-I)/(|y|^2-1)$. At a cube site (1) and the mismatch calculation give
$$
 \partial_+\Phi(Y)[U]=\tfrac15 y\cdot r+\tfrac25\sum_i\operatorname{tr}(A_i)_+
 =\tfrac15\sum_i\operatorname{tr}|A_i|\ \ge\ \tfrac15\|U\|.
$$
The identity follows from $\sum_i\operatorname{tr} A_i=-y\cdot r$. In particular no unobserved bivector can turn this linear increase into a purely quadratic one.

At a word the single self pair must also be included. Its roots stay real positive near the base product $Y^2$. Indeed a nonreal root would give an eigenvector null in the form $Y^{-1}$ for $Y(Y+hU)$. A convergent subsequence of unit vectors would give a null vector in one of the definite eigenspaces of $Y^2$, impossible. Thus the self price is $.9\tau((Y(Y+hU))^2)-.8\tau(Y(Y+hU))^2$. Its derivative is $(21/5)y\cdot r$ since $Y^3=7I+5\Gamma(y)$ and $\tau(Y^2)=3$. Subtracting the determinant derivative leaves $4y\cdot r$ before averaging. Now $\sum_i\operatorname{tr} A_i=-8y\cdot r$, so
$$
 \partial_+\Phi(Y)[U]=\tfrac15 \sum_i
 \big(\operatorname{tr}(A_i)_+-\tfrac38\operatorname{tr}A_i\big)
 \ \ge\ \tfrac3{40}\sqrt{2/3}\,\|U\|.
$$
By the uniform expansions the cube and word gaps dominate $1/6$ and $3/50$ times distance, respectively, on sufficiently small neighborhoods. For the remaining domain, $\Phi\ge E(L_e+4H_e^2)/50=(42+7A)/250$ gives quadratic growth at infinity. On a compact annulus excluding those neighborhoods the gap has a positive minimum by continuity and the [exact contact classification](README.md). Together these prove the stated global bound. The constants on the small neighborhoods are explicit, the radii and the combined global constant are existential.

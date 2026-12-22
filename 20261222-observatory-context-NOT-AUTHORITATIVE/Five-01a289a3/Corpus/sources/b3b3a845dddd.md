# Three columns and the full image of every finite scalar test

**Supplement to the 14b1973 Fibonacci analysis · 11 December 2026**

For the six-strand, vacuum-output, label-consistent cable model, put $O=\mathbb Z[\zeta_5]$, $\epsilon=\zeta_5-1$. In the scaled coordinates of [the source proof](/Users/will/.codex/worktrees/categorical-overlap/obelisk-v6/research/categorical-overlap/three-columns.md) let $\alpha(B)=\ell\rho(B)e_0$, using normalized exchanges. Its vanishing is the index-11 alternative. An exact nonzero gives index 6.

**Theorem.** Fix any matched permutation and any nonzero ideal $\mathfrak j$ of $O$. The set of possible scalar residues, even when restricted to known index-six lifts, is
$$
\boxed{\{\alpha(B)\bmod\mathfrak j\}=(\epsilon O+\mathfrak j)/\mathfrak j.}
$$
In particular every finite scalar congruence consistent with the mandatory first digit occurs on a nonzero. The words may depend on the modulus. This leaves unrestricted exact vanishing open.

## 1. A two-row family with strict nonvanishing

Use $\zeta=\zeta_5$, $a=\zeta+\zeta^{-1}=\varphi^{-1}$, $r=-\zeta^{-1}$, $D=a^2(r-1)=\zeta+\zeta^3$, $H=\operatorname{diag}(a,1)$ and
$$
 X=\begin{pmatrix}1+D&\zeta^2\\D&1+\zeta^2\end{pmatrix},\qquad
 S=\sigma_4\sigma_2\sigma_3 .
$$
Here $D$ is a unit since $a$ and $1+\zeta$ are units. On the scaled row qubit $X$ is $H$-unitary of determinant $r$. Both row-internal groups fix the row-vacuum line pointwise in this normalization. Let $W_1,W_2$ be qubit actions of pure row corrections on the left of $S$. Write $\lambda_j=(W_jX)_{22}$. Directly applying the middle exchange and the two row actions gives
$$
\alpha=1+D-D\lambda_1\lambda_2=D(-\zeta-\lambda_1\lambda_2).
$$
The reduction modulo $\epsilon$ of a normalized generator is an involution, so pure words reduce to identity. For each $V=W_j X$, the upper-right entry reduces to 1 and the lower-right to 2. Both are nonzero in $O$. By $H$-unitarity, $0<|\lambda_j|<1$ at the physical embedding. Thus $\alpha$ never vanishes in this family.

Input row permutations on the right and internal output-pair flips on the left supply any desired matched permutation. They fix $e_0$ and $\ell$ respectively in this normalization. Every matched lift of a given permutation has the same first digit. From the formula above this digit is zero.

## 2. Local targets for every permitted residue

Fix $\alpha_0\in\epsilon O$ and put $t=-\zeta-\alpha_0/D$. At each required finite place of $F=\mathbb Q(\sqrt5)$ we construct two matrices $V_j$ of determinant $r$ preserving $H$ with $\lambda_1\lambda_2=t$. Work in the completed quadratic algebra $K=\mathbb Q(\zeta)$ over $F$, including both factors at split places. A bar denotes its involution and $N(z)=z\bar z$. The required form is
$$
 V(\lambda,z)=
 \begin{pmatrix}r\bar\lambda&-r\bar z\\az&\lambda\end{pmatrix},
 \qquad N(\lambda)+aN(z)=1.
$$
Then $W_j=V_j X^{-1}$ lies in $\operatorname{SU}(H)$.

**Above 5.** Take $\lambda_1=2$ and $\lambda_2=t/2$. Both reduce to 2 since $t\equiv-1$. Each $(1-N(\lambda_j))/a$ is a base-field unit reducing to 1. Lift its square root $z_j\equiv1$ by the invertible derivative 2. This gives the required norm, and $V_j$ reduces to $\left(\begin{smallmatrix}3&1\\2&2\end{smallmatrix}\right)=X\bmod\epsilon$. Therefore $W_j$ is identity modulo $\epsilon$. Include this place even when $\mathfrak j$ is prime to 5.

**Elsewhere.** The norm of $x+y\zeta$ is $x^2+a xy+y^2$. Its discriminant has absolute field norm 5. Away from 5 the residue norm is a split product or a quadratic finite-field norm. Both attain all nonzero residues. At every nonzero solution the gradient has a unit coordinate since its matrix has determinant $4-a^2$, also in residue characteristic two. Lifting one digit at a time gives every local base unit as a norm. The base residue field has size at least four, because $x^2-x-1$ is irreducible modulo 2 and 3. Choose a nonzero residue different from 1 and from the residue of $N(t)$. Lift it to a unit norm $N(\lambda_1)$ and put $\lambda_2=t/\lambda_1$. Now both $(1-N(\lambda_j))/a$ are units, so choose $z_j$ with those norms. This works even if $t$ is not a unit.

## 3. From local targets to actual braids

The two external inputs and the phase correction are detailed in [the earlier all-ideal argument](../overlap/TransferAndBraids.html). The group $\operatorname{SU}(H)$ is a simply connected absolutely almost simple form of $\mathrm{SL}_2$ and is noncompact at the real place sending $a$ to $-\varphi$. By [Rapinchuk, Theorem 2.3](https://arxiv.org/pdf/1207.4425v1#page=12), strong approximation off that single real place gives integral global $W_j$ simultaneously matching the local targets to the precisions required by $\mathfrak j$ and reducing to identity at $\epsilon$. Integrality at every other finite place is imposed by compact open subgroups. One can simultaneously prescribe arbitrary open neighborhoods of the desired physical real matrices.

Conjugation by $\operatorname{diag}(\sqrt a,1)$ turns such an integral special unitary into the exact form of [Kliuchnikov, Bocharov and Svore, equations (2),(4) and Lemma 3](https://arxiv.org/pdf/1310.4150v1#page=3). Synthesis gives a normalized row braid up to a tenth root. The residue generators $\operatorname{diag}(4,1)$ and $X\bmod\epsilon$ generate a faithful $S_3$ with no nonidentity scalar, so the word is pure and the phase a fifth root. The normalized pure full twist acts by $\zeta^2$ on the qubit and by 1 on the vacuum. Remove the phase by its powers. This yields the desired two actual pure row words. Section 1 gives strict nonvanishing independently of any finite exclusion.

The physical lower-right entry of an $H$-unitary matrix of determinant $r$ ranges over the closed unit disk as a continuous matrix target. Thus within each allowed scalar residue the two-row family is dense in the disk $|\alpha-(1+D)|\le a$. Its center and boundary are excluded from the exact image of this family. Amplitudes for normalized physical input and test have magnitude $\sqrt a\,|\alpha|$. The unnormalized exchange convention adds a writhe-dependent phase.

## 4. What even complete finite braid data cannot certify

A stronger density property holds for unrestricted matched lifts. For any one realizable finite group quotient value of the braid group, including joint permutation and congruence data, the physical overlap magnitudes of index-six words with that value are dense in $[0,1]$, provided the permutation is fixed and matched.

Indeed the pure row result with the physical place retained shows that the compact closure of the normalized six-strand group contains $1\oplus(\mathrm{SU}(2)\otimes\mathrm{SU}(2))$ in the orthonormal row gauge. The computational subspace has four dimensions and the remaining line is $e$. Choose an infinitesimal diagonal row rotation $H_0$ zero on $e$ and nonzero on the computational basis vector $h=|\tau\tau\rangle$. The middle exchange mixes just $e,h$ across that decomposition, with both coefficients nonzero. Conjugating $H_0$ by it gives a nonzero off-diagonal block between $e,h$. Conjugation by the first row full twist, minus the identity on the Lie algebra, removes all block-diagonal entries. Its further action rotates the remaining block by a nonreal fifth root. The two real directions of that off-diagonal skew-Hermitian block are therefore in the Lie algebra. Row rotations send $h$ to each computational basis vector. Commutators give all other off-diagonal generators and traceless diagonal generators. The closure contains $\mathrm{SU}(5)$.

The kernel of any finite joint quotient has finite index. Its compact closure contains the identity component of the full closure, since finitely many closed cosets make it open as well. Include permutation in the quotient. Multiplying a fixed representative by kernel elements therefore gives a dense orbit on the complex unit sphere, by the transitive $\mathrm{SU}(5)$ action. Retaining only points of nonzero overlap preserves the claimed density. This says nothing about whether any exact zero lies in the orbit. The scalar theorem in §§1–3 is stronger in a different direction. It proves **existence** of the zero-residue fiber for each finite modulus.

The [finite orbit check](check_residues.py) realizes all 16 scalar residues modulo 2, all 81 modulo 3, and all 125 allowed residues out of 625 modulo 5 directly by pure row words. The result for arbitrary ideals is mathematical, outside Lean. The earlier exact checks verify the generator conventions, phase, shuffle, all matched residues at the first digit and specific false zeros. They do not prove approximation or solve the unrestricted three-column problem.


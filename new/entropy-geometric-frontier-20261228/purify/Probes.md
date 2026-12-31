# Which comparisons suffice without assuming a joint pool?

[Integer checks](audit.py) · [Native test](probes/Audit.obl) · [Threshold data](audit.json)

## 1. A falsifiable distinction

Treat a real symmetric four-by-four array $W$ of trace one as a **candidate** report. Its joint response in direction $z$ is $z^*Wz$. Normalizing the probe divides by $z^*z$. For a genuine pool, $W$ is the sum of outer products of normalized batch columns with their weights. Here we ask which restricted nonnegativity tests would already force the return inequality. This is distinct from deciding the whole array is a pool.

Let $X$ exchange two coordinates, $Z$ reverse the second sign, $J=XZ$ and $K=J\otimes J$. In row order $A,B,C,D=00,01,10,11$, $K$ adds to the $AD$ entry and subtracts from $BC$. Its form vanishes on **every real product vector**. The [two-side calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1928fbca/obl-20261223/checks/TwoSides.lean) shows this is the entire missing direction. Indeed the real product form reads the four squares, four edge products and $AD+BC$. The nine products of the three settings $(1,0),(0,1),(1,1)$ recover them by subtraction. The tenth reading is $2(AD-BC)$. For an old vector $(\sqrt p,0,0,\sqrt q)$ the variation in the return per unit $K$ is $2\sqrt{pq}$. Unless the parent is pure, one extra independent scalar is necessary on any fibre containing an interval. Full-rank pools have such an interval by openness. With a trace convention fixed, one measurement with nonzero $K$ coefficient always suffices to read the answer.

**A stronger failure of positivity tests.** Set
$$
 R=(17,0,0,10),\qquad z_\pm=(15,\pm8,\pm8,6),\qquad
 W_\pm(m)=(z_\pm z_\pm^T+mK)/389 .
$$
Use $R/\sqrt{389}$ as old vector. The equally weighted alternatives give the same old and final system and reference marginals on averaging. Their conditional sign and transverse means are $189/389,\ \pm336/389$ on the system. Every real product response at either outcome agrees with its value at $m=0$. The latter is the exact transverse optimizer since $15\cdot6>8^2$ and the matrix of $z_+$ is positive definite.

Also test all fifteen maximal silent Pauli contexts with four answers each, including $Y=iJ$. Following [Framework 67](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a05eecef/framework-20261223/CHAIN.md), enumerate all pairs of distinct commuting nonidentity two-wire Pauli words $P,Q$ and deduplicate $(I\pm P)(I\pm Q)/4$. The [exhaustion](audit.py) produces exactly 60 matrices. Their minimal upper cutoff on nonnegative $m$ is $49/4$, obtained by taking the least intercept divided by the negative slope over descending lines. All outcomes sum to one in each context.

Nevertheless at $m=12$, with common denominator $389^2=151321$, the transverse ceiling, free ceiling and reported return have numerators
$$
                        99225 < 102361 < 103305.
$$
The missing sign is visible already at one complex product. For the plus child use
$w=(1,i)\otimes(8+6i,-15-8i)$. Then $z_+^T w=0$ and $w^*Kw=-104$. The minus probe is $(Z\otimes Z)w$. Thus the extra test detects **every** $m>0$. The negative value explicitly disqualifies these records as pools. They are countermodels to the proposed tests only. The [native program](probes/checked.log) tests descent on twelve supplied cases. Its pass bit asks whether every menu outcome is nonnegative. Knowing the sixty **values** would identify $K$ and hence the score. Passing all sixty inequalities cannot certify the ceiling.

## 2. One phase-sensitive setting completes a sharp certificate

We give an elementary proof under weaker assumptions than joint positivity. Work with real symmetric reports and averaged sign intensities $p,q$ on each side, $p+q=1$, $p,q>0$. The older pure table is $\psi=(\sqrt p,0,0,\sqrt q)$. The transverse responses are $\pm c$ with $0<c<2\sqrt{pq}$. Conjugate negative branches by $Z\otimes Z$ before averaging, aligning $X$ and preserving both sign populations and the return. Write $W$ for this average. Only the aligned mean $c$ is needed. Suppose all real product forms and **one specified complex product form** are nonnegative on $W$. The latter depends on $p,c$, and is constructed below. Separate testing on branches with the indicated sign relabeling also works.

Put $g=\sqrt{pq}$, $t=\sqrt{x_*}$, $u=\sqrt{p-t^2}$, $z=\sqrt{q-t^2}$ as in the [sharp boundary](Drift.md). Thus $c=2t(u+z)$, $uz>t^2$. Define
$$
 \lambda=\frac{t[uz+g(u^2+z^2)]}{(u+z)(uz-t^2)},\qquad
 \begin{aligned}
 a&=p+(\lambda t+gz)/u,& d&=q+(\lambda t+gu)/z,\\
 b&=\lambda z/t,& e&=\lambda u/t .
 \end{aligned}
$$
Use the witness
$$
 H=\operatorname{diag}(a,b,e,d)-\lambda X\otimes I-\psi\psi^T .
$$
Multiplication gives $H(u,t,t,z)^T=0$ and $a+d=b+e$. Thus the diagonal expectation is fixed by the two marginal signs, regardless of their correlation. This makes
$$
                 \operatorname{tr}(HW)= f_\perp-\psi^T W\psi ,
$$
by evaluation on the optimum. The matrix $H$ is positive of rank three. Indeed scaling its rows and columns by $(u,t,t,z)$ yields a graph Laplacian with positive edge weights on the tree $CA,AD,DB$. In particular the three corresponding real two-coordinate contrast tests suffice if joint probes are permitted.

For the product-only claim, transpose each two-by-two block. This moves the off-diagonal $-g$ from $AD$ to $BC$, giving $H+gK$. Eliminate the two positive outer diagonal entries by completing squares. The new inner block has off-diagonal $-g$ and diagonal entries
$$
       \frac{\lambda zgu}{t(\lambda t+gu)},\qquad
       \frac{\lambda ugz}{t(\lambda t+gz)} .
$$
Both are at least $g$, since $\lambda(uz-t^2)/t\ge g(u+z)$ by $1-2g\ge0$. Hence $H+gK$ is positive too.

## 3. Constructing the extra probe

Let $S=H^{1/2} K H^{1/2}$. Its trace is $-2g$. Its inertia on the three-dimensional support is two negative and one positive. Indeed $K$ has two of each, $K^{-1}=K$ and the omitted direction $\xi=(u,t,t,z)$ has $\xi^TK^{-1}\xi=2(uz-t^2)>0$. The restriction of $K$ to $\xi^\perp$ removes one positive direction by taking the $K$-orthogonal complement of $K\xi$.

For a unit eigenvector $v$ with negative eigenvalue $-l$, test $H+gK$ on $K H^{1/2}v$. The result $l^2-gl\ge0$ implies $l\ge g$. From the two negative eigenvectors take $h_i=\sqrt{g/l_i}\,H^{1/2}v_i$. Then
$$
 h_i^T K h_j=-g\delta_{ij},\qquad
 T=H-h_1h_1^T-h_2h_2^T\ \succeq 0,\qquad \operatorname{tr}(KT)=0.
$$
The vector $h_1+i h_2$ is a complex product since its **bilinear** form with $K$ vanishes, which is twice its reshaped determinant. Against a real report this one setting supplies both subtracted terms.

Finally write $T=LL^T$ with as many columns as its rank. The real symmetric matrix $L^T K L$ has trace zero. It admits an orthonormal basis of zero diagonal, by choosing a zero direction between the extreme eigenvectors and inducting on the orthogonal complement. The corresponding columns of $L$ therefore reshape to real product vectors. This gives at most three real product settings and one complex product setting. The proof invokes neither a physical channel nor a separability theorem. Nonreal access is necessary in general by Section 1. Rational versions of dense directions suffice by continuity if the entire family is admitted. The precise settings may involve radicals. A shared $i$ in the word dictionary alone does not generate arbitrary calibrated probes.

For the endpoint cases, positivity on all complex products suffices by taking a mixture with the old table to approach maximal $c$ from below. At zero gain the bound is one. It follows from the free argument below. The setting count above is for interior parameters with $p,q,c$ fixed.

## 4. The free ceiling also survives product positivity

In any finite dimension let $\psi$ be an old unit amplitude on system and reference. A candidate report $W$ of trace one is nonnegative on every complex product. For one binary system question let the old probabilities be $p_i$ and the reported probabilities $q_i$. Let $B=\sum_i\sqrt{p_i q_i}$, and $D$ act on each answer space by $B\sqrt{p_i/q_i}$. At strictly positive probabilities
$$
 D\otimes I-\psi\psi^*
  =(D^{1/2}\otimes I)(I-\phi\phi^*)(D^{1/2}\otimes I),
 \qquad \phi=(D^{-1/2}\otimes I)\psi
$$
with $\|\phi\|=1$. The middle matrix is a sum of positive product forms. In Schmidt coordinates $\phi=\sum_i s_i |ii\rangle$, the diagonal sector of its complement is the sum over $i<j$ of projectors on $s_j|ii\rangle-s_i|jj\rangle$ (unnormalized). Add $s_i s_j$ times the projectors on $|ij\rangle,|ji\rangle$ to each pair. Each resulting block is the phase average of the outer product of
$$
 (\sqrt{s_j}|i\rangle+e^{i\theta}\sqrt{s_i}|j\rangle)
 \otimes(\sqrt{s_j}|i\rangle-e^{-i\theta}\sqrt{s_i}|j\rangle)
$$
over the four quarter phases. All leftover off-diagonal or unused coordinates have nonnegative diagonal coefficients. Local filtering preserves products. Therefore $\psi^* W\psi\le B^2$. For vanishing probabilities approximate the report by mixing in a positive identity and the old vector by unit vectors with both components nonzero. A trivial question uses $I-\psi\psi^*$ directly. Apply the single exposed direction of the [Lean proof](lean/Lean.md) and average to get the free ceiling.

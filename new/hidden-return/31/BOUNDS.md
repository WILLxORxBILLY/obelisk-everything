# 31.12 · A rational certificate for the inverse

There are no floating-point rank or positivity decisions in the proof. This page details the small-norm claim in 31.7. Use [solver.py](solver.py) and [the two vectors](data/rays.json). Set $Q=2^{28}$ and $W=2^{21}$. Round $M$ to $M_0$ on mesh $1/Q$ and round $M_0M_0^\top$ to $G_0$ on that mesh. Integer tests accept an approximate inverse $B$ and approximate columns $y$ of $G^{-1}T$ on mesh $1/W$ when
$$
 \begin{aligned}
 \|B\|_{\infty,\text{row}}&<120,&
 \|BG_0-I\|_{\infty,\text{row}}&<1/1000,\\
 \|y\|_2&<160,&\|G_0y-T_x\|_{\max}&<1/40000,&
 y^\top T_x&<1850.
 \end{aligned}
$$
Here $T_x$ is a column. The first norms are maximum absolute row sums. Proposals from a numerical solve can be replaced by any witnesses passing these integer tests.

Each row error in $M$ has norm at most $\sqrt{2450}/(2Q)$. Since row norms are at most one, $\|G-G_0\|_{\infty,\text{row}}<1/12000$ by bounding all 396 entries per row. This also bounds spectral norm by symmetry. The inverse criterion by geometric series gives invertibility and $\|G^{-1}\|_{\mathrm{op}}<150$. In detail the row residual for $BG$ is below $.011$, so the inverse row bound is $120/(1-.011)$.

Now $\|Gy-T_x\|_2<.02$, so $\|G^{-1}T_x\|_2<163$. Hence $\|Z_x\|_2^2=T_x^\top G^{-1}T_x<1850+.02\cdot163<45^2$. The matrix formed by $M_0^\top y$ differs from $Z_x$ by less than $.26$ in Frobenius norm, using $\|M^\top G^{-1}\|_{\mathrm{op}}\le\sqrt{150}$ and $\|M-M_0\|_2\le\sqrt{396\cdot2450}/(2Q)$.

<!-- page -->

## 31.13 · Two probes of preparation positivity

We now allow the mixing parameters to vary over $0\le p\le1$ and **either sign** of $e$ in
$$
          \rho_x=(1-p)I/35+pD_x/7+e Z_x.
$$
The pre-release unitaries remain those of 31.4. We no longer prescribe how the apparatus releases either outcome, nor how it processes turns after the first answer.

At positions 90 and 54 take the two complex integer vectors in the ray file. Project each onto the kernel of its $D_x$ and normalize. The squared norms before normalization are positive. The trace pairings against the respective matrices $M_0^\top y$ obey
$$
          \langle v_{90},\widetilde Z_{90}v_{90}\rangle<-12,\qquad
          \langle v_{54},\widetilde Z_{54}v_{54}\rangle>12 .
$$
The script multiplies through by the squared norm and both mesh denominators. It separately verifies that the seven-dimensional frame projection kills each vector. The error bound in 31.12 gives true pairings below $-11$ and above $11$. Thus density positivity forces
$$
                        385 |e|\le 1-p .
$$
The zero-padding limit $p=1$ eliminates the hidden component independently of any subsequent apparatus.

The proof used the particular interpolation $Z$. It would be invalid to infer this bound for every correction to a diagonal write. The next two pages show that once this preparation family is fixed, optimizing the instruments cannot rescue the original contrast.

<!-- page -->

## 31.14 · The 23-prefix experiment fixes a whole measurement component

Take the first question at the end of a prelude, then turn by 4 and 2 and ask again. The pulled-back terminal grade is 7. The product sign has grade $1\mathbin{\mathrm{xor}}7=6$. Every prelude of at most four turns is legal for this test.

Consider the product of the two public scores $+1,+1,-1$. Any physical implementation gives a single Hermitian contraction $K$ for this signed statistic on the pre-release memory. Indeed the fixed suffix and instrument give a joint POVM. Grouping its events into two signs gives the difference of complementary effects. Even an arbitrary joint release measurement for this fixed suffix would satisfy this constraint.

Let $g$ be a permitted prelude, $V_g$ its physical unitary and $g x$ the new position. Project the 135 columns of
$$
       \operatorname{tr}(K V_g\rho_x V_g^*)=tu\,\chi_6(g x)
$$
by $R$ on the original input index. The constant and diagonal terms vanish by 31.4. The $Z$ terms are unchanged since $RZ=Z$. Also $R$ commutes with position permutations. By 31.7 we get
$$
         \langle eK-tu M_1, V_g Z_x V_g^*\rangle=0
$$
for every $x$, where $M_1$ denotes the **first row in one-based order**, the untransported seed for 6.

The 23 [specific positive words](data/words.json) produce a span of dimension 1,105, exactly $N$. Each prelude supplies at most 50 dimensions, so 23 is the sharp minimum number to span this space **by this projected test**. This is a count of command settings for a family of equalities across inputs, without finite-sample certification from noisy outcomes. It is not a lower bound on the number of settings of every possible obstruction.

<!-- page -->

## 31.15 · What the norm bound costs

[The finite-field audit](tomography.py) computes the Gram inverse modulo 1009 and checks the inverse product. No denominator vanishes. The pivot columns of $108R$ select 50 independent rows. For each prelude apply the exact ordered conjugation to these rows. Store real symmetric plus real skew components in one real square array, an invertible change of coordinates by taking symmetric and antisymmetric parts. Clearing a common scalar per prelude preserves the rank. The resulting $1150$ by $1225$ table has a nonzero minor of order 1,105 modulo 1009. This lower bound lifts to the rationals. The upper bound is containment in $N$.

Consequently $\operatorname{proj}_N(eK)=tu M_1$. Every matrix in $S$ is real. In zero-based tensor coordinates, the imaginary entry of $M_1$ at $(13,11)$ is $-2976/16220$. An entry of a Hermitian contraction has modulus at most one. Therefore
$$
                    |e|\ \ge\ (2976/16220)tu .
$$
This step permits other unobserved components of the effective measurement. It uses no numerical continuation and no assumption that the implementer chose the linear decoder in 31.9.

The same obstruction is applicable in other dimensions as a test. If a hidden correction has rows in an invariant real operator complement, and its conjugates at the allowed prepended words span that complement, a single prescribed score fixes the corresponding projection of every possible effect. One can then minimize operator norm over the unforced part. The imaginary entry is a particularly simple separating functional here. Merely verifying rank of the input–output table would miss this obstruction.

<!-- page -->

## 31.16 · The requested point fails for every instrument in this family

Let $E$ be the event for other agreement at cut zero. Its trace divided by 35 is $1/2-c-t/30$ by the mean of the charged sign and the uniform average of the writes. Also $0\le E\le I$. We **cannot** assume $E\le(224/225)I$ for an arbitrary reader since the return probability is specified only on the writes.

Average separately over the 63 silent and 72 hitting positions. The $Z$ part cancels in both averages. The averaged $D_x/7$ weights, in the root, minus and remaining spaces of dimensions $1,7,27$, are $(3/49,1/7,39/49)$ and $(0,1/4,3/4)$. Each is scalar on the three spaces by direct summation. With $a,b,d$ the respective normalized diagonal traces of $E$,
$$
   a+7b+27d=35(1/2-c-t/30),\qquad
   t=p(3a/49-3b/28+9d/196).
$$
Eliminate $d$. Using $a\le1$, $b\ge0$, $1/2-c-t/30\le1/2$ gives $t\le p(3/49+ (35/2-1)/588)<9p/100$ for $p>0$. For $p=0$ the contrast vanishes. Combined with 31.13 and 31.15 this yields the following necessary condition for positive contrasts
$$
          \frac{100}{9}t+385\frac{2976}{16220}tu\le1 .
$$
At $t=u=1/15$ the left side exceeds one. Thus **no quantum instruments whatsoever** complete this family at the specified law, despite exact linear fitting, positive preparations for small correction and valid separate measurements. If the apparatus receives the prelude for free the common contraction need no longer exist. If the write or the pre-release unitaries change, the rank and two-ray certificates must be proved anew.

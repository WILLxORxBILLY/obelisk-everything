# 199 · A collision theorem for arbitrary split populations

[Input inequalities and notation, 177 §§1–4](../../coherence27/sectors/README.md) at [2cba0d3140](https://github.com/WILLxORxBILLY/obelisk-everything/tree/2cba0d3140/new/open-exploration-20261228/finster/coherence27/sectors) · [Integer certificate](verify.cpp) · [Scalar Lean lemmas](Payment.lean) · [Controls](controls.py) · [Replay](verify.sh)

At $\kappa=7/172$ the unrestricted lower crossing remains open. We remove **both** moment hypotheses of Report 177 and extend the conclusion to some populations with even continuously many sign planes. The obstruction to the old diagonal proof was a negative signed covariance in either spectral block. The two losses have to be paid on the same sample space as the split-product contact. A two-vector Schur complement and a rank-one spectral estimate enforce precisely this requirement in the proof below.

## 1. Two statements

Use Report 177's mean trace and trace-square convention, reweighting by squared positive trace and passing to trace-four shapes. Use its $\tau=\operatorname{tr}/4$, normalized price $C=.86V+.14M^2$, $L=E C$ under the independent product, $c=.94$ and $B(t)=1.06+2t+.14t^2$. All decimals below are exact. The admissibility condition is at most two positive and two negative eigenvalues. For finite price the second shape moments are finite by [72](../../consistency/charge/README.md).

Choose a sign-plane label $i$ for each draw. It gives a two-dimensional subspace and its orthogonal complement, without an order. The matrix is semidefinite on each, with opposite signs. Null spaces can be padded and choices can be randomized independently. Use measurable choices and regular conditional laws on these finite-dimensional standard Borel spaces. In each conditional law choose an order and bases, and write the two blocks as

$$
 X_\pm=(1\pm r)I_2+v_\pm\cdot\sigma,\quad |r|\ge1,\quad |v_\pm|\le |1\pm r|.
$$

With conditional expectations set $m=Er$, $T=1+Er^2$, $S_\pm=E|v_\pm|^2$, $d=E |v_+||v_-|$, $x_i=T-2+d$, $U_i=E(X-I)$, and $\|U\|^2=\tau(U^2)$. Here T is a conditional second-moment scale, distinct from Finster's global size functional. Write $C_{ij}$ for the independent conditional product cost. Our **diagonal theorem** is

$$
\boxed{C_{ii}\ \ge\ c+B(x_i)+.93\|U_i\|^2+R_i,\qquad
 R_i=\frac{T(S_++S_-)}{25}+\frac{m^2}{10}.} \tag{1}
$$

It needs no conditions on the internal directions, sign bias or dependence between splitting, radius and orientation. Off-diagonal planes can be arbitrarily close or nonorthogonal. The diagonal proof is computer-assisted.

**Collision theorem.** Let $\rho$ be the law of the label, $b_i=\sqrt{B(x_i)+.08\|U_i\|^2}$, $A=\int b_i\,d\rho$, and tilt **only in the test** by $d\pi=b_i\,d\rho/A$. Write $w_i=\rho\{i\}$. All sums over atoms below are countable. Then

$$
\boxed{L-c\ge \frac{A^2}{4}\Big(5\Pr_{\pi\otimes\pi}[i=j]-1\Big)
 +.85\left\|\int U_i\,d\rho\right\|^2+\sum_{i:w_i>0}w_i^2R_i.} \tag{2}
$$

Thus **tilted label collision at least $1/5$ forces the crossing**, with equality only at W up to common unitary. In particular this works on *all* five-plane populations, and also e.g. with one tilt atom of mass $9/16$ and a completely arbitrary remainder. A strict counterpopulation must fail (2)'s nonnegative test for every allowed label choice. The threshold is sufficient. D itself has collision $1/16$. Here the normalized price test gives $S+(7/172)T_{\rm Finster}\ge47/2752$ for the original population whenever the right side is nonnegative, using the trace reduction of [170](../../resolve26/rays/README.md).

**Proof assuming (1).** $b$ is integrable since $x_i\le2(T-2)$ and the first moment of T under $\rho$ is finite. On distinct labels Report 177 (2) gives

$$
C_{ij}\ge c-\tfrac14\sqrt{B(x_i)B(x_j)}+.85\tau(U_iU_j)-.02\|U_i\|\|U_j\|
\ge c-\tfrac14 b_i b_j+.85\tau(U_iU_j).
$$

The second step is Cauchy on $(\sqrt{B},\sqrt{.08}\|U\|)$. Replacing the latter bound by (1) on the diagonal adds $5b_i^2/4+R_i$. Integrating gives (2), since only atoms contribute to diagonal collision. All off-diagonal integrations here are against the actual product. A sharper version can retain the surplus $[b_i b_j-B(\sqrt{x_ix_j})]/4+.02\,1_{\sqrt{x_ix_j}<1/40}\tau(U_iU_j)$ on distinct labels by the proof in 177 §2. It is nonnegative and for finite data its sum takes $O(n\log n)$ operations by sorting and prefix sums of the weights, $\sqrt x$, $x$, $b$ and $U$ with weights. Computing (2) itself takes linear arithmetic time on grouped data of fixed matrix size. Neither estimate charges the construction of spectral data, exact algebraic arithmetic or the acquisition of a population law to the comparison algorithm.

**Equality when collision is at least $1/5$.** Every atom has $R_i=0$, and almost every pair of distinct labels realizes equality in the pointwise bound of 177 §2, hence $M=H=1$ and $V=0$ for almost every such pair of draws, where $H=\tau(XY)$. A nonatomic component of the label law is impossible. Indeed two independent draws restricted to it almost surely have distinct labels, so $H=1$ almost surely. By continuity the equality holds on the product of the supports of their shape law, in particular $\tau(X^2)=1$ there. Trace four would force $X=I$, violating inertia. There must be at least five atoms by collision. On atoms $S_\pm=m=0$ and equality in 177 §2 gives $z_Xz_Y=1$ a.s. across any two distinct labels, with $z_X=r_X^2-1$. Comparison across triples forces every $z_X=1$ a.s., hence equal sign weights. The two principal cosines of each pair are zero by 177 §4, giving pairwise anticommuting traceless involutions. At most five exist on $\mathbb C^4$ by [Clifford rigidity](../../geometry/README.md), and five give W up to basis and signs. The tilt is constant, so the five weights are equal. The original trace-square reduction is strict unless trace one a.s. Conversely W realizes equality.

## 2. Joint diagonal reduction

Orient the blocks so $m\ge0$. In the rest of the proof **x is a scaled split**, distinct from $x_i$ above. Compact coordinates are

$$
 h=(T-2)/T,\quad p=2m/T,\quad x=S_+/T,\quad z=S_-/T,\quad e=d/T.
$$

They satisfy
$$
 h,p\ge0,\quad h^2+p^2\le1,\quad 0\le x\le1+p,\quad 0\le z\le1-p,\quad 0\le e\le\min(h,\sqrt{xz}).
$$
These follow from $m^2\le Er^2$, the block size bounds and Cauchy. Put $s_+=x$, $s_-=z$, $g=.5-.36h+.07e$, $C_\pm=.86(1\pm p)-.04-.26334s_\pm$. For each block let $V_\pm$ denote the largest eigenvalue of $E(v_\pm v_\pm^t)/T$ and put
$$
 q_\pm=\left(.535|Ev_\pm|^2+|E(rv_\pm)|^2\pm3.44Ev_\pm\cdot E(rv_\pm)\right)/T^2.
$$

Subtract the right side of (1) from the exact block formula of 177 §4, divide by $T^2$, and apply the cross-block Cauchy estimate there. The retained square-matrix term in each block is at least $\frac12[V^2+(s-V)^2/2]$. Subtracting $.43s^2$ gives $-(79/300)s^2+\tfrac34(V-s/3)^2$. Since $.26334>79/300$, it suffices to prove

$$
 .2425p^2+C_+x+C_-z-2ge+\sum_{\pm}
 \left(q_\pm+\tfrac34(V_\pm-s_\pm/3)^2\right)\ \ge0. \tag{3}
$$

The signed-mean coefficient is $(2-.93-.10)/4$. The contact cost is exactly $(2+.28(T-2)+.14d)d/T^2=2ge$.

**Two simultaneous lower bounds.** In the same real $L^2$ space set $X_\pm=|v_\pm|/\sqrt T$, $A_\pm=|1\mp r|/\sqrt T$, $\ell_\pm=\langle X_\pm,A_\pm\rangle$. Then
$$
 \|X_\pm\|^2=s_\pm,\quad\langle X_+,X_-\rangle=e,\quad
 \|A_\pm\|^2=1\mp p,\quad \langle A_+,A_-\rangle=h,\quad 0\le\ell_\pm\le h .
$$
The absolute value is important since $|r|\ge1$. Completing the square in $u=Ev_\pm$ and $b=\pm E(rv_\pm)$ (Lean lemma `rankOne`) and using the triangle inequality gives
$$
 q_\pm\ge-\beta\ell_\pm^2,\qquad \beta=.4872.
$$
Also
$$
 q_\pm\ge-k_\pm V_\pm,\quad
 k_\pm=\frac{\sqrt{t_\pm^2+2.4234(1-h^2-p^2)}-t_\pm}{2},\quad
 t_\pm=1-.2325(1-h)\pm1.72p .
$$
Indeed the scalar quadratic on $f=v_{\pm,j}/\sqrt T$ is the pullback of the matrix with diagonal $.535,1$ and off-diagonal $1.72$ by inner products with $1/\sqrt T,\pm r/\sqrt T$. Its two possible nonzero eigenvalues, padding with zero, have sum $t_\pm$ and product $-2.4234(1-h^2-p^2)/4$ by the two-vector Gram determinant. It has at most one negative direction. For a unit vector in that direction, the sum of the three squared component projections is at most $V_\pm$ by the operator norm of the three-column map. This proves the bound also at rank drops.

## 3. Four exact acceptance tests

For one block and any $\nu\ge0$, the maximum over $0\le V\le s$ of $\nu V-\tfrac34(V-s/3)^2$ is the concave function

$$
 F_\nu(s)=\begin{cases}\nu s-s^2/3&s\le\nu,\\
 (\nu s+\nu^2)/3&s\ge\nu.\end{cases}
$$

The maximizing V is $\min(s,(s+2\nu)/3)$. Let $P_\nu(s)$ be its upper tangent at the midpoint of the current s interval. For midpoint $w\le\nu$ the slope and intercept are $\nu-2w/3,w^2/3$, otherwise $\nu/3,\nu^2/3$. Both tangent inequalities are in Lean.

**Schur test.** Replace $g$ by a common upper bound $G$ and seek a lower bound for (3) of the form
$$
 Cx+Dz-2Ge-\beta\ell_+^2-b\ell_-^2. \tag{4}
$$
Given $C,D>0$ and $\Delta=CD-G^2>0$, this is positive semidefinite on $L^2\oplus L^2$ if
$$
 l=\Delta-\beta D(1-p)>0,\qquad r=\Delta-b C(1+p)>0,\qquad lr>\beta b G^2h^2 .
$$
Indeed invert the matrix with diagonal $C,D$ and off-diagonal $-G$ on the two slots. The two rank-one columns are $(\sqrt\beta A_+,0)$ and $(0,\sqrt b A_-)$. Subtract their Gram in this inverse metric from the identity and multiply by $\Delta$. This gives precisely the displayed two-by-two test. Thus it enforces the joint angle between both signed loss bounds, even where the individual lengths would allow a false saving.

The integer verifier uses these rules, where symbols for bounds can always be weakened outwards. $X,Z,H,P$ in the code are upper endpoints for $x,z,h,p$.

* **1, Schur with a cap.** Set $b=\beta-j$ and use $\ell_-^2\le h^2$ to spend $jh^2$. Use any lower bound C for $C_+$, and D equal to a lower bound for $C_-$ plus a number $a$ with $az\le .2425p^2-jh^2$ throughout the box. For a nonnegative lower reserve divide by the upper endpoint of z, capping the result at two. For negative reserve divide by the strictly positive lower endpoint if the ratio is at least $-1$, otherwise skip this attempt. The zero-width case $z=0$ only needs nonnegative reserve. Try $j=0,.15,.30,\beta$.
* **2, direct caps.** Subtract $2\beta h^2$ in place of the entire sum in (3), and test the remaining lower bound directly.
* **3, tangent.** For each block let $K$ bound k above, $a$ bound $\beta h^2$ above. For any $0\le\nu\le K$, $K>0$, the total loss of that block including its retained square is at most
$$
 (1-\nu/K)a+P_\nu(s).
$$
This follows from interpolating $-q\le\min(a,KV)$ and subtracting the square. Use zero if $K=0$. After subtracting this affine bound from $C_\pm s$, minimize the remaining concave quadratic at its endpoints. The code chooses a clipped $\nu$ by the cap crossing at the midpoint. The choice only affects efficiency.
* **4, mixed.** Keep $\beta$ on the plus slot. In the minus slot use $b=(1-j)\beta$ and pay $P_{\nu}(z)$ with $\nu\ge j k_-$. This is valid by interpolating $\beta\ell_-^2$ and $k_-V_-$ **before** subtracting the retained square. Subtract the tangent slope from D and its intercept from the signed-mean reserve. Apply the same Schur test with $j=1/8,1/4,3/8,1/2$.

For all four, bound $e$ above by $\min(H,\sqrt{XZ})$ and use $G=.5-.36h_{\rm low}+.07e_{\rm high}$. In the Schur tests keep the actual $e=\langle X_+,X_-\rangle$ multiplying G. To bound k use the lower endpoint of $t$ and the upper endpoint of $2.4234(1-h^2-p^2)$ by monotonicity. The verifier tests the Schur determinant on the *chosen constants* C and D. It uses lower bounds on $\Delta,l,r$ and upper bounds on the right side. Rounding the tangent slope and intercept upwards is safe since $s\ge0$.

## 4. Coverage, adversaries and scope

[verify.cpp](verify.cpp) starts on $[0,1]^2\times[0,2]\times[0,1]$ with scale $F=6553600000$. Bounds are scaled integers including the input decimals. Multiplication uses signed 128-bit products divided by F with floor or ceiling. Integer Newton iteration starts above the root and returns a ceiling by exact squaring. Division checks the denominator and quotient range. Saturations in the trial parameters simply select weaker valid tests. The replay enables nonrecovering undefined-behavior checks. A closed box is removed as infeasible only by $h^2+p^2>1$, $x>1+p$, or $z>1-p$ throughout it. Otherwise a successful test covers it or the longest edge is bisected with shared endpoint. There are no uncovered boundary, rank-drop or unbounded-radius cases. Unresolved leaves, exhausted precision and the depth cap all fail the run.

| Leaf reason | Count |
|---|---:|
| Infeasible | 27,772 |
| Schur with a cap | 14,075 |
| Direct caps | 926 |
| Tangents | 1,193,159 |
| Mixed Schur | 92,286 |
| **Total** | **1,328,218** |

Maximum depth 41. The certificate is generated by the deterministic verifier in linear time in the tree size, logarithmic stack here. Any argument requests the full preorder ledger. Parentheses delimit each bisected box, left then right. Digits 0–4 identify leaf reasons in table order. [tree.py](tree.py) independently reconstructs the closed-box traversal, checks the infeasible leaves, counts and pinned bytes, and rejects truncation. It does not re-prove the other leaf inequalities. Run [verify.sh](verify.sh) with C++20, Python 3 and Lean 4.36 with Mathlib on the search path. [Verification log](verification.log) records the replay. The eight [Lean lemmas](Payment.lean) address the named scalar identities and inequalities. The Hilbert-space and measure arguments are written proofs, and the compact-domain step is an integer computer-assisted proof.

[Controls](controls.py) include two actual equiprobable diagonal shapes with signed radii $\pm3/2$ for which both signs fail both alternatives of 177. Their product price is $10072373/2000000$ and their diagonal slack *after* (1)'s reserve is $11439/80000$. A different control takes $h=.1,p=0,x=z=e=.004$, realizable lengths by equal signs at $r^2=11/9$ with equal split lengths $\sqrt{2/225}$. Taking $V=s$ and fictitious $q=-.45s$ passes the separate cap and k estimates but loses $27/62500$ even before the new reserve, using the exact rank-one quartic. The joint Schur test excludes these simultaneous losses. Finally the W and D row controls attain $47/50$ and the six-equal-label balanced surrogate gives only $121/150$ if all distinct interactions are charged at the floor. This last number is a failure of the relaxed test, **not** a cheaper iid population.

The collision is that of independent *labels under the displayed tilt*. It does not measure source identity, frame retention, an execution schedule or a primitive comparison rank. The imported spectral price and population are supplied. For a candidate with low collision the remaining obligation is to pay the negative simplex term using interactions across distinct planes, or exhibit a cheaper law with those actual interactions. [Neighboring work](../graph/) addresses angular spread.

## 5. How far can heterogeneity move the collision threshold?

The loss in (2) from taking scalar norms has an exact correction. Set

$$
 v_i=\big(\sqrt{1.06},\sqrt{2x_i},\sqrt{.14}\,x_i,\sqrt{.08}\|U_i\|\big),\qquad n_i=v_i/b_i .
$$

Thus $\|n_i\|=1$. Since $v_i\cdot v_j=B(\sqrt{x_ix_j})+.08\|U_i\|\|U_j\|$, the off-diagonal proof before final Cauchy gives the **stronger bound**

$$
 L-c\ \ge\ \frac{A^2}{4}\left(5\Pr_{\pi\otimes\pi}[i=j]-\|E_\pi n_i\|^2\right)
 +.85\left\|\int U_i\,d\rho\right\|^2+\sum_{i:w_i>0}w_i^2R_i. \tag{5}
$$

Only four weighted means are needed beyond the collision. The guarantee is strict if its bracket is strictly positive. This bound is for every admissible law. The next sharp statements concern only the first bracket.

**Ten versus eleven.** Among centered conditionals and equally weighted *tilted* labels, ten is the largest number of distinct labels for which the bracket of (5) alone can certify the crossing. More precisely put

$$
 a^2=\frac{2}{\sqrt{1.06\cdot.14}},\qquad
 r=\frac{\sqrt{2+a^2}-2}{a}, \qquad a>0 .
$$

Then $\inf\|E_\pi n_i\|^2=1/(2+r^2)$ for arbitrary tilt weights with $U_i=0$. Indeed after dropping the zero coordinate $n_i$ is the normalization of $(1,at,t^2)$ with $t=(.14/1.06)^{1/4}\sqrt{x_i}$. The vector $(1,r,1)$ has scalar product at least one with every such unit vector, because

$$
 (1+t^2+rat)^2-(1+a^2t^2+t^4)=2rat(t-1)^2\ge0.
$$

Cauchy gives the lower bound. At $t=0,1,\infty$ the limiting convex combination with weights

$$
 \frac{1-r/a}{2+r^2},\quad
 \frac{r\sqrt{2+a^2}/a}{2+r^2},\quad
 \frac{1-r/a}{2+r^2}
$$

has mean $(1,r,1)/(2+r^2)$. It can be approached using three centered balanced radii with $Er_{\rm block}^2=1+x_i$ on distinct planes, replacing infinity by finite increasing values and undoing the tilt to choose the probabilities. As $5<a^2<21/4$ we have $0<r<.4$, hence $5(2+r^2)<11$. This excludes eleven from this particular sufficient test even with arbitrary centered internal splitting. It says nothing negative about the actual price at eleven.

For sharpness at ten, take **any** ten different sign planes. Allocate four, two and four to the marks $x_i=1/10000,3,4000$, respectively. In every conditional draw take both split lengths $\varepsilon=10^{-5}$, with mean-zero block vectors and balanced signed block radius of magnitude $\sqrt{1+x_i-\varepsilon^2}$. The smaller block has magnitude $>\varepsilon$, so all shapes are nonsingular. The directions can vary continuously inside the blocks. Assign masses proportional to $1/\sqrt{B(x_i)}$ to give uniform tilted weights. The pairwise scalar products between the three unit vectors in increasing adjacent order and across extremes are below $.37,.45,.002$, respectively, by the exact squares in [controls.py](controls.py). Thus

$$
 100\|E_\pi n_i\|^2 <36+16(.37+.45)+32(.002)=49.184<50.
$$

This is a strict certificate with ten distinct nonorthogonal planes allowed, both signs, both splits and three widely separated radii. The extra room comes from the same common-law inequality, without changing the price distribution.

### Sharp extension without centering

In fact **the ten-versus-eleven cutoff survives every possible sign bias, split and internal mean** for this bracket alone. The exact unrestricted infimum of $\|E_\pi n_i\|^2$ is

$$
 \boxed{\frac{1}{2+r^2+s^2}},\qquad
 t_*=\sqrt{12/65},\quad c_*=\sqrt{53/65},\quad s=\frac{t_*}{1+c_*}.
$$

Indeed $\|U_i\|^2\le E r_{\rm block}^2+(S_++S_-)/2\le 2T-1\le3+2x_i$. Since $(3+2x)/B(x)\le3/1.06$, the fourth coordinate $u$ of $n_i$ is at most $t_*$. For $0\le u\le t_*$, $\sqrt{1-u^2}+su\ge1$ by concavity and the endpoint values. Applying the three-coordinate proof to the normalized first three entries shows $(1,r,1,s)\cdot n_i\ge1$. This proves the lower bound. As $r<1/3$ by $5<a^2<21/4$ and $s<1/4$, its denominator is less than $11/5$.

For sharpness, use the preceding three limiting centered vectors and add the fourth $(c_*,0,0,t_*)$. It is realized in the supplied matrix model by taking a single rank-one positive trace-four matrix and a fixed padded sign label, so $x_i=0,\ \|U_i\|^2=3$. Let $D_0=2+r^2+s^2$. In that order take tilted masses proportional to

$$
 1-r/a-s c_*/t_*,\qquad r\sqrt{2+a^2}/a,\qquad 1-r/a,\qquad s/t_* .
$$

They sum before normalization to $D_0$ and are positive since $s c_*/t_*=c_* /(1+c_*)<1/2$ and $r/a<1/2$. The normalized mean is exactly $(1,r,1,s)/D_0$. As before choose distinct labels, approximate the infinite endpoint and untilt for actual laws. This proves sharpness of the center bound. The ten-label example already proves attainable strict positivity of the bracket. Neither the bias reserve nor the actual cross-price surplus was used for this cutoff.

### Second arithmetic proof of every leaf

[Independent reader](independent.cpp) uses GMP rationals on the generator's preorder string. It recomputes **all** leaf tests using exact endpoints and tangents, a normalized Schur determinant, and separate radical majorants. Floating square roots propose rational majorants only. Exact comparison of each nonnegative rational square to the radicand is mandatory before use. A bad proposal aborts. For rule 2 the reader can use the stronger rule 3 tangent as well. It checks the prescribed bisections and also rejects the entire domain presented as one successful tangent leaf. The verification log gives the exact minimum tested margin for each family (rule 0 has sentinel 1, rules 1 and 4 report normalized Schur gaps, rules 2 and 3 report price slacks in (3)). The two arithmetic checks share the analytic reduction and subdivision, so their agreement does not substitute for that derivation. Install the GMP C++ headers and libraries for this step.

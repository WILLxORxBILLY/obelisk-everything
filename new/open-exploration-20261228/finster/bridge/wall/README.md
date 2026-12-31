# 62 · Six positive slices defeat the cubic method

[THIRTEEN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md) · [Free coefficients](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/wall/free.py) · [Slice formula](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/wall/sizes.c) · [Positive levels](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/forcedcheck.py) · [All-degree balanced barrier](../../support/triples/README.md)

## 1. The obstruction

Consider the continuous relaxation behind the numerical wall test in THIRTEEN. Give the eight kernel coefficients arbitrary independent values on each unordered pair of spectral types. Require the six positive blocks used in that test and the scalar inequalities in §2 on every allowed slice. We do **not** require the three word-contact identities, the linear zero-row conditions, any smoothness or a bound on coefficients.

**Theorem.** This system cannot certify the W value for any $0\le\kappa\le79/1000$ or $\kappa\ge323/2000$. The following finite rational dual obstructions even use only **nonsingular** spectra with unequal cells. Every input type has one cell at radius one.

| Dual | Types | Slices | Strict failure on at least one slice, in trace-two units |
|---|---:|---:|---:|
| [Lower](low.json) | 2 | 6 | More than $91/2500$ at $7/172$ |
| [Upper](high.json) | 3 | 20 | More than $17/10000$ at $1/6$ |

All six lower tests are positive poles. Neither a better mixed-sign inequality nor more accurate interpolation in the trace can remove the obstruction. More strongly, **even imposing joint attainability of the two signed traces** $\operatorname{tr}(XY)$ and $\operatorname{tr}(\wedge^3(XY))$ on these six poles leaves the obstruction intact. Section 4 certifies both numbers at once, using actual real relative rotations.

The thresholds of these particular linear dual tests are sharp in the elementary sense that each changes sign exactly once. Their roots lie respectively in $(.0792028500,.0792028501)$ and $(.1614997296,.1614997297)$. We do not claim optimal dual thresholds for the entire relaxation. For example the first dual does not decide the numerical row at .08 in THIRTEEN. The theorem concerns a particular relaxation. The six formal product spectra have not been realized together with the orientations, the other invariants, or a common sampling law. No cheaper population follows.

## 2. Conventions and slices

Divide the source point by its w. It has trace two. Denote by a its squared traceless Hilbert–Schmidt norm, and put $f=\xi/w^2$. Use only $\delta=0$, so $w=1/\sqrt a$. The two within-cell absolute products are
$$
 m=(a-1+2f)/4,\qquad n=(a-1-2f)/4,\qquad m>n>0 .
$$
Take the two roots of $z^2-z-m$ and of $z^2-z-n$. This gives four admissible eigenvalues with the stated marks. The lower types $(a,f)$ are $(63/25,.75999999)$ and $(93/20,.08)$. The upper types have $a=501/500,8/5,9/5$ with $f=(a-1)/2-10^{-14}$. All decimals here represent exact rationals. The normalization is a positive rescaling of each type. Multiplying each degree-d coefficient by $(w_iw_j)^{d-2}$ and rescaling each feature by the inverse power of w for its own degree gives an equivalent system by congruence. The R term has degree two. The trace-two target is $16(S_W+\kappa T_W)=1/5+9\kappa/5$. Divide the numerical deficits by sixteen to return to the trace-one physical price.

For types $(a,f),(b,g)$ use primes for the second eigenvalue data. Write $P=mm',Q=nn'$. A slice row in the tables is $[i,j,\omega,s,r,x,t,J,l]$, with zero-based indices, positive dual weight $\omega$, sum of moduli s, and trace t. Set $p=r^2,\ q=PQ/p,\ u=s/2+x,\ v=s/2-x$. Both readers check
$$
 P\ge p\ge q>0,\quad u\ge2\sqrt p,\quad v\ge2\sqrt q,\quad
 |t|\le s\le\sqrt{(1+a)(1+b)},\quad (t-1)^2\le ab .
$$
The four formal sizes are the roots of $(y^2-uy+p)(y^2-vy+q)$. Their second and third elementary functions are $E_2=p+q+uv,\ E_3=pv+qu$. The signed exterior-cube bounds used in the source imply the two slice conditions
$$
 E_3\le c_\pm+p(s\mp t),\qquad
 2c_\pm=P\big(\sqrt{(1+4n)(1+4n')}\pm1\big)
       +Q\big(\sqrt{(1+4m)(1+4m')}\pm1\big).
$$
Both are imposed. In particular the test uses the actual larger pair product p within each slice, not a larger box ceiling. These conditions relax the signed third trace through the away-from-pole identity. They are not an assertion that the four formal sizes are realized by matrices of those types.

Use coefficient order $A,B,C,D,E,F,G,R$ from the source. At a positive or negative pole $z=\pm s$ the seven columns before R are
$$
 M(z)=(z^3-2zE_2+\operatorname{sgn}(z)E_3,\ zE_2-\operatorname{sgn}(z)E_3,\
 \operatorname{sgn}(z)E_3,\ z^2-E_2,\ E_2,\ z-1,\ 1).
$$
Form the row
$$
 M=\frac{(s+t)M(s)+(s-t)M(-s)}{2s}-(s^2-t^2)H,
$$
where $J=0$ selects $H=(t,0,0,1,0,0,0)$ and $J=1$ selects
$H=(-h,t+h,-h,1,1,0,0)/2,\ h=l(p-q)/s,\ l=\pm1$.
These are the two branches of the minimum in the source, expanding the absolute value in the second branch. Every slice must obey
$$
 M\cdot(A,B,C,D,E,F,G)+|R|fg\le(.75+\kappa)s^2-2E_2 .
$$
Here the four eigenvalues need not occur in the same order as the two factors defining the formal sizes. The use of the worst R sign, allowed independently of the other columns, is part of this method. Subtract the W target from G and from the right side, calling the new right side $U+\kappa V$. The constant-level condition now uses that shifted G.

## 3. A rational dual

For each pair i,j sum the rows M weighted by $\omega$, writing the resulting seven numbers $A',B',C',D',E',F',G'$. Put them at **both** matrix positions ij and ji if distinct. The same convention applies to U,V. For readability denote by $[u,v]_Y$ the bilinear product on the ij block of a dual matrix Y. The primal coefficient pairing is the sum over all ordered positions. The following formulas use the original positive-level expansion, with an invertible triangular coordinate change on level 15. Hence positive dual matrices contracting against the respective positive primal blocks give a nonnegative sum.

On level 15 take coordinates $(X,E,T)$ in terms of the source traceless features rescaled as in §2, where $T=(1-a)X/4-E/2+E_3^{\rm feat}$ is the adjoint column of the exterior cube. Put
$$
 H_a=(a+5,4,1),\qquad
 J_a=\begin{pmatrix}(a+5)/2&0&0\\6&2&0\\(a+5)/2&4&1\end{pmatrix},\qquad
 M_0=\frac1{1344}\begin{pmatrix}428&-126&8\\-126&147&-84\\8&-84&176\end{pmatrix}.
$$
Use the following successive rules, which also specify precisely how to read the two certificates. The files supply the undetermined entries of Y (level 15) and Z (level 84). Z uses coordinates $(XX,EX)$. Overwrite the corresponding zero placeholders as follows.

1. $Y_0=G'$. Set $Y_{XX}=F'$ and $Y_{TT}=C'-G'(1-a)(1-b)/16$ on each ij block. Check $|Y_{EE}|\le fgG'$ so the absolute R term always pays its contraction.
2. Set $Z_{XX,XX}=D'-G'(a+5)(b+5)/40-[(3,1,0),(3,1,0)]_Y/6$.
3. Set $Y_{20}=E'-G'(3-a)(3-b)/24-[(1,-1,0),(1,-1,0)]_Y/2$.
4. With $h_*=[H_a,H_b]_Y/21$ and $j_*=\sum_{uv}(M_0)_{uv}[(J_a)_u,(J_b)_v]_Y$, set
$$
\begin{aligned}
 Y_{300}&=A'-G'(3a+5)(3b+5)/80-h_*-[(2,1),(2,1)]_Z/2,\\
 Y_{265}&=B'-G'(5-a)(5-b)/80-j_*+h_*-[(1,-1),(1,-1)]_Z/2-3Y_{20}/2 .
\end{aligned}
$$

These subtractions are triangular coefficient matching. For instance, the $e_3$ column uses just its scalar projection and T on level 15. The $s_{21}$ column gives the last line through its scalar projection, the three adjoint columns with metric $M_0$, the subtraction of the symmetric cube adjoint, the level 84 contribution, and the level 20 term. [The second reader](replay.py) explicitly undoes the coordinate change and checks all seven columns in the source basis.

**Contradiction.** All six constructed dual matrices $Y_0,Y,Y_{20},Z,Y_{265},Y_{300}$ are positive definite. Thus the weighted sum of left sides is at least zero by the positive block conditions and $\operatorname{tr}(AB)\ge0$ on positive semidefinite A,B. Divide by the total positive weight, counting off-diagonal pairs twice. The weighted mean right side is strictly negative on the stated intervals, with positive slope for the lower test and negative slope for the upper one. Therefore some slice strictly fails. No data from an optimization solver are needed in this argument beyond the rational witness itself.

## 4. Why the two traces together still miss the lower obstruction

All six lower rows have $t=s$ so their proposed signed third trace is exactly $E_3$. For each row, take X diagonal and Y diagonal in a chosen permutation. Permute Y further within two disjoint coordinate pairs by independent real plane rotations. With squared sines $\alpha,\beta$, the pair of traces is affine in them. Indeed the ordinary trace is a sum of transition weights, and in the exterior cube the squared matrix entries are those same weights on complementary indices by the cofactor identity. On either pair the four entries have weights $1-\alpha,\alpha,\alpha,1-\alpha$, or their $\beta$ counterparts. Thus the traces have form $b_0+\alpha b_1+\beta b_2$, where each direction is the difference from swapping that pair alone.

[Rotation proof](rotation.py) computes the three vectors from diagonal products by direct summation of entries and of triples, then uses Cramer's rule with rational endpoint arithmetic. Each square root is enclosed by integer square roots on a mesh of $10^{-25}$. The determinant avoids zero and both solutions are strictly between zero and one in every case. [All twelve squared sines](rotation.log) are enclosed. This retains **exact simultaneous feasibility of the two traces in isolation**. The exhibited rotations need not give the proposed total modulus s, individual product roots, second elementary function or R column. A method coupling those data to the traces, or enforcing higher-order support consistency, remains outside the obstruction.

## 5. Replay

Run from this directory with Python 3, SymPy and the repository's Lean/Mathlib environment. Assertions must remain enabled.

~~~sh
python3 -B check.py
python3 -B replay.py
python3 -B rotation.py
lean -j1 Wall.lean
~~~

[Primary](check.log) uses integer square-root underestimates for the cap signs and exact rational elimination for positive pivots. [Independent](replay.log) clears both radicals by exact sign tests and checks alternating characteristic coefficients, sufficient for symmetric matrices by reality of their spectra. [Lean](lean.log) checks seven scalar and finite-sum steps. The full block contraction, certificate evaluations and rotations are separate mathematical and rational arguments.

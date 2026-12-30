# 47 · A two-sided interval from one cap operator

[Rooted method](../../joint/conditional/README.md) · [Harmonic lift](../../support/codes/README.md#3-harmonic-lift-in-every-degree) · [Sharp simplex](../../triple/caps/README.md) · [Second-order transfer](../../triple/upper/README.md#5-split-spectra-throughout-the-unbounded-upper-interval) · [Proof](check.py) · [Ledger](ledger.csv) · [Reserve](transfer.py) · [Independent reader](replay.py) · [Lean](Wide.lean) · [Native comparison](Modes.obl)

## 1. Result

Use the [normalization](../../support/mixed/README.md) with $\kappa=7/172$. Write $L=64(S+\kappa T)/(1+4\kappa)$ on the normalized probability $\mu$ of trace-four shapes. Their padded spectra are $1+R\pm p_0,1-R\pm q_0$, $e=\max(p_0,q_0)$. In this report use **group separation** $a=R^2$, $A=\mathbb E_\mu a$, $d\nu=a\,d\mu/A$ and orient the plane X by the two sign groups, choosing any measurable completion on ties. Put $i=1-2/a,\ x=i-1/5$. For an independent leaf use $j,y,Y$. Let
$$
 m=X\cdot Y,\quad d=|X\wedge Y|,\quad
 K_3=m^3+md^2-3m/7,\qquad
 V=\mathbb E_\nu x^2,\quad B_3=\mathbb E_{\nu^2}xy K_3 .
$$
$B_3$ is the squared norm of **one** signed third harmonic moment, $\mathbb E_\nu x\Phi_3(X)=(4/5A)\mathbb E_\mu(a-5/2)\Phi_3(X)$. All three kernels $m,m^2+d^2/3-1/5,K_3$ are positive semidefinite by [Report 16](../../support/codes/README.md). The wedge term in the cubic is essential.

**Theorem.** For the whole closed interval
$$
 1250135003645/518107029458\le a\le1250135003645/482108973458
$$
with arbitrary dependence of masses, orientations and spectra,
$$
 \boxed{L\ \ge\ .94+\frac{9A^2}{25}\left(\frac{V}{50}-26 B_3\right)-70664\,\mathbb E_\mu e^2.} \tag{1}
$$
The bound is strict if $V>0$. Thus a balanced competitor in this band, whose endpoints are approximately 2.413 and 2.593, must have $B_3>V/1300$. When $V=0$ and there is no split, equality at .94 forces the demicube D by [Report 14](../../support/triples/README.md). No other angular moments are imposed. The theorem also excludes split mixtures when the positive premium covers the last term. For physical laws of mean trace one use squared positive trace weights, multiply the entire bound by the square of their total mass, and drop nonnegative costs involving the remaining points. Equality at a positive target in this reduction forces constant trace one.

There is no fixed-orientation assumption. For example take any common law of planes with conditional mean $a=5/2$ given X, with the size of its fluctuations varying with X. The signed moment vanishes, including when the angular mean and cubic moment on each individual shell are large. More generally the test allows nonzero $B_3$. Section 6 shows a real limitation with the native sign rows.

## 2. A nonlinear cap comparison without a row error

Here allow arbitrary balanced marks, arbitrary unit vectors in a common real Hilbert space and **one** probability for all draws. Define
$$
 t_i=\sqrt{(1-i)/2},\quad q_i=\sqrt{(1+i)/2},\quad
 l=q_iq_j-t_it_j,\quad b=q_iq_j+t_it_j,\qquad p_{ij}=(m-l)_+.
$$
Subscripts here include the orientation. Choose bounded real $b_i^*$ freely, even depending on the whole root. Define
$$
 h_{ij}=\frac{-m+b_i^*t_j}{\sqrt{1+(b_i^*)^2}},
 \qquad L_{ij}=\big[(h_{ij})_+^2-q_j^2\big]_+ .
$$
For every bounded nonnegative function r,
$$
 \boxed{\mathbb E r_i r_j\sqrt{L_{ij} L_{ji}}\ \le\ \mathbb E r_i r_j p_{ij}.} \tag{2}
$$

First take r bounded below by a positive constant. Write $w_j=\mathbb E_k p_{jk}r_k/r_j$ using a **third independent point**. For any nonnegative bounded leaf weight f, possibly selected by the root, the Gram expansion and weighted arithmetic-geometric mean give
$$
 \|\mathbb E f_jY\|^2+(\mathbb E f_jt_j)^2-(\mathbb E f_jq_j)^2
 \le \mathbb E p_{jk}f_j f_k\le\mathbb E w_j f_j^2.
$$
Project the first two terms on $(-X,b_i^*)$ normalized to length one. Choose $f_j=\sqrt{L_{ij}}/(w_j+\epsilon)$. Wherever f is positive the vector $(q_j,\sqrt{L_{ij}})$ has norm $h_{ij}$. The triangle inequality therefore gives
$$
 (\mathbb E f q)^2+(\mathbb E f\sqrt{L_{ij}})^2
 \le(\mathbb E f h_{ij})^2\le(\mathbb E f q)^2+\mathbb E (w+\epsilon)f^2.
$$
Consequently $\mathbb E_j L_{ij}/(w_j+\epsilon)\le1$. Multiply by $r_i^2(w_i+\epsilon)$, average, symmetrize and take the geometric mean of the two summands as a lower bound. Send $\epsilon$ to zero and then approximate a general r by $r+\epsilon$. This proves (2) without a stationarity condition. In particular $p-\sqrt{L_{ij}L_{ji}}$ is copositive on every finite actual support.

At D take $b_i^*=5t_i/3$ and $r=1$. The hinge row has mass $1/16$ at height $4/5$, while the new cap has mass $5/16$ at height $4/25$. Both row sums are $1/20$. At the ten words use $b_i^*=t_i$ instead. Both row sums are $1/10$. This is a nonlinear consequence of the same independent-neighbor constraint behind [Report 42](../../triple/caps/README.md), with the actual row denominator retained until symmetrization. Exchangeable pair data by themselves need not support that argument.

## 3. The comparison on the band

Use $b_i^*=t_i(5/3+1.3x)$, $r_i=(1-4x)/\sqrt5$, $R_0=r_i r_j$, $k=25/9$, $G=.2+.2ij-.27(i+j)$ and $g(m)=(m+b)(m-l)_+$. The price on projected planes is at least $.14(a-1)(a'-1)+aa'J_d$, where
$$
 J_D=\{g(m+D)+g(m-D)\}/2,\quad 0\le D\le d .
$$
Here the subscript D means a spread. The formula follows from [Report 16](../../support/codes/README.md) by dropping the nonnegative variance and the second clipping hinge. Also $.14(a-1)(a'-1)=.94-aa'G$.

Define $C,H,Z$ by the three bilinear forms between $(1,x,x^2)$ and $(1,y,y^2)$ with upper triangular entries in order $00,01,02,11,12,22$. Write $z=2.28,\ w=-.8$.
$$
\begin{array}{c|rrrrrr}
 C&1187/1050&-2w/5-16z/175-71/60&.32&1.341&-10.66&331\\
 H&317/144&-w/2-3z/5-77/72&-1.64&8.872&38.44&197\\
 Z&281/144&z&-.41&-20.118&-32.36&499
\end{array}
$$
C, H and $Z+26xy$ have positive definite coefficient matrices by their leading minors. Put
$$
 f(m)=kG+.01(x^2+y^2)+Cm+H(m^2-.2)+Z(m^3-3m/7),\qquad F=H/3+mZ .
$$
The exact scalar assertion, with $\gamma=1$ or $11/10$, is
$$
 kJ_D+R_0(\sqrt{L_{ij}L_{ji}}-p_{ij})\ \ge\
 f(m)+\gamma F_+ D^2. \tag{3}
$$
It is strict if either mark differs from $1/5$. The following signs are certified in §4.

* If $m\le-.505$, then $F<0$ and both caps use the positive branch. Through $-.81$ we have $R_0 L_{ij}>f$ in both orders. From $-.81$ to $-.505$ we check $R_0^2 L_{ij}L_{ji}\ge f^2$. Up to $-.47$ the remaining stretch satisfies $F<0$ and $f<0$.
* For $-.47\le m\le l$ put $v=l-m$. Both $f$ and $f+\gamma Fv^2$ are nonpositive. They are strict except possibly at $m=l,x=y=0$. If $D>v$, the additional cost is $k[q_i q_j(D-v)+(D-v)^2/2]$. It pays for $\gamma F_+(D^2-v^2)$ since $2\gamma Fv\le k q_iq_j$ and $\gamma F\le k/2$.
* For $m\ge l$, $J_D\ge g(m)+D^2$. When the lower argument falls below l the excess over this bound is $(D-m+l)(2q_iq_j-D+m-l)/2\ge0$. The scalar gap $U=kg-R_0p-f$ has nonnegative endpoints on $[l,1]$, strict for nonzero $(x,y)$. Its excess over its chord equals
$$
 (m-l)(1-m)\{H+Z(1+l+m)-k\}.
$$
Here $2<H<2.4,\ 1.7<Z<2.1,\ 0<l<.25$ and $F<k$. The brace is positive. If $1.1F>k$ then $m>.8$, making the chord excess at least $.55(1-m)(2+1.7\cdot1.8-k)>.1k(1-m)$ for $m<1$. This covers the extra spread by $D^2\le(1-m)^2$.

Use $\gamma=1$ and $D=d$, integrate (3) against $\nu^2$, and use (2). The three positive forms paired with the corresponding harmonic kernels give nonnegative expectations by tensor products. Only $-26xy K_3$ remains. This proves the balanced part of (1).

## 4. Exact proof over the continuum

The two normalized box coordinates $X_0,Y_0$ run from $-1$ to 1. For $h=.003X_0$ set
$$
 T=1-6h^2-6h,\quad Q=1-6h^2+4h,\quad d_0=1+6h^2,\quad
 t_i=\sqrt{2/5}\,T/d_0,\quad q_i=\sqrt{3/5}\,Q/d_0 .
$$
The identity $2T^2+3Q^2=5d_0^2$ and strict decrease of $T/d_0$ give the stated full interval. Denote leaf factors by primes and $D_0=d_0d'_0$. Use positive denominators $D_0$ for $l,b$, $D_0^2$ for $R_0,G$, $D_0^4$ for $C,H,Z,f,F$. In the cap region use denominator
$$
 A_{ij}=[d_0^6+(2/5)T^2(5d_0^2/3+1.3x d_0^2)^2]\,(d'_0)^2 .
$$
All signs in §3 are checked by expanding numerators in tensor Bernstein form on closed rectangles. In the m coordinate the breakpoints are $-1,-.81,-.72,-.54,-.505,-.47,-.30,-.15,0,l$. The last interval uses $m=l t$, $0\le t\le1$. Its last Bernstein coefficient for the base and spread tests is exactly the hinge numerator times a positive power of $D_0$, handled separately. The two signs at $l$ and 1 have a second-order zero. For either symmetric polynomial take $Y_0=X_0 t$, $-1\le t\le1$, and divide by $X_0^2$ exactly. Symmetry covers the other sector.

The squared test needs one more reduction on $[-.72,-.54]$. Put
$$
 P=D_0^8 A_{ij}A_{ji}(R_0^2 L_{ij} L_{ji}-f^2),\quad
 m_*=-.6+.019(X_0+Y_0)-.008X_0Y_0 .
$$
Divide twice by $m-m_*$, giving $P=P_0+P_1(m-m_*)+P_2(m)(m-m_*)^2$. Division is polynomial, even if the trial center falls outside a subcell. The certificate gives
$$
 P_2>.1,\qquad P_0/X_0^2>.009|P_1/X_0|,\qquad |P_1/X_0|<.0036
$$
on the sector, with the quotients interpreted as polynomials. Therefore $4P_0 P_2>P_1^2$ off the origin. At the origin only the term with $P_2$ remains. This proves the sign including the double contact without any floating-point estimate of a root. The [84-array ledger](ledger.csv) covers 44,268 positive signs. [Extra spread checks](transfer.log) repeat the needed inequalities with $\gamma=1.1$. The printed minima are rounded down and pertain to scaled polynomials. They give no positive lower bound on the vanishing physical gap.

## 5. Actual split spectra

Let $s=e+e'$, $B=\sqrt{aa'}$, $u=(a-1)(a'-1)$, $D=(d-40s/B)_+$. The half-sum estimate [43 §5, (8)](../../triple/upper/README.md#restoring-the-wedge-term) gives, for $s<.12$,
$$
 C_{\rm actual}\ge .14u+B^2 J_D-66s^2. \tag{4}
$$
We detail the checks needed to move its left endpoint down. Here $1.55<R,R'<1.62$, $1.4<a-1,a'-1<1.6$. The reciprocal ratios of $R+1,R-1$ still sum to less than 5. In that proof $v\le 2R e<4.7e$, the split derivative factor $2/R+2+4R'$ is below 14, all interpolated norms are below four, $B>2.4$ and $1+B<6.5$. Thus the same product and trace bounds hold, in particular the real half-sum spread squared is at least $(Bd)^2-27Bsd-28s^2$ (the cross error from the squared mean is at most $32sd\le(32/2.4)Bsd$; using $|1+Bm|\le3.6$ here improves $32$ to $18$). The square-root step at $Bd\ge40s$ still gives spread at least $Bd-19s$. At a single active hinge the squared surplus dominates the $24s$ error since $2\cdot1.4\cdot18>24$. The both-active case uses the unchanged $12+49+.36\cdot12<66$ bound. Thus (4) does not differentiate product roots. For $s\ge.12$ the same proof below uses (4) with loss $17666s^2$ and $D=d$ directly, since $.14u+B^2 J_d\le .14u+2B^2<15$.

For small s the elementary square
$$
 B^2 d^2\le 1.1 B^2 D^2+17600s^2
$$
uses $(BD-400s)^2\ge0$. Apply (3) with $\gamma=1.1$ and $F_+<k$ to recover the full $Fd^2$ term with loss at most $17600s^2$ after division by k and multiplication by $B^2$. The law of projected planes is common to all three slots in (2). Average exactly as in §3 and use $\mathbb E s^2\le4\mathbb E e^2$ to obtain (1).

## 6. A sharp limitation on the actual sixteen rows

Use the [.obl source](Modes.obl) on the two-pair comparison matrix. Compare each profile with the frame $1,2,7,11,15$. The [native checks](native8.py) recover every even five-bit row once, and reverse each judgment separately. Map bits to signs and normalize by $\sqrt5$ in a common Clifford star. This last encoding, dot products, radii, costs and sampling all use supplied mathematical structure beyond the native operation.

With uniform **size-weighted** law on these directions, and x deterministic on each, the operator with kernel $K_3$ has eigenvalues
$$
 0\ (1),\qquad 16/875\ (5),\qquad 6/125\ (10)
$$
on the constant, single-sign and two-sign functions. Indeed these sixteen columns are mutually orthogonal by parity. At $m\in\{1,.2,-.6\}$ the identity $m^3-3m/7=(16/175)m+(3/5)(m^2-.2)$ follows by factoring the difference into the three linear factors. Expanding the right side in sign columns gives the stated eigenvalues. Hence $B_3\ge(16/875)\operatorname{Var}_\nu x$ sharply. Every nonzero centered assignment **fails** $B_3\le V/1300$, even arbitrarily near D.

For $x=\rho$ times the first sign, $0<\rho\le1/40$, take physical masses proportional to $1/a$. Then $A=5/2$. The determinant baseline is $.14(A-1)^2$, while the self pairs alone add $A^2\mathbb E_\nu[2(1-i)]/16=.625$, reaching .94 in total. There are distinct pairs with both first signs negative and $m=.2>l=.2-\rho$, giving strictly more. Thus failure of the one-moment test is realized without any decrease of actual price. This example also rules out simply imposing smallness of that moment as an identity of the comparison algebra.

The [Lean controls](Wide.lean) prove scalar steps including the leaf inequality, projection, double-contact estimate, harmonic factorization and spread recovery. The comparison over the continuum is computer-assisted over rational coefficients. The measure arguments are mathematical proofs.

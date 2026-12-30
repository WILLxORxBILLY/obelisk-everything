# 53 · Charging the hinge without any cubic hypothesis

[Report 47, notation and cap proof](../../cross/wide/README.md) · [Harmonics](../../support/codes/README.md) · [Normalization](../../support/mixed/README.md) · [Exact check](check.py) · [Ledger](ledger.csv) · [Independent interpolation](replay.py) · [Lean](Hinge.lean)

## 1. The mandatory failure case

Work at $\kappa=7/172$, $L=64(S+\kappa T)/(1+4\kappa)$ for trace-one physical points. Use trace-four shapes $1+R\pm p_0,1-R\pm q_0$ on a probability $\mu$, $a=R^2$, $e=\max(p_0,q_0)$, $A=E_\mu a$, $d\nu=a\,d\mu/A$. Write $i=1-2/a=.2+x$, and $j=.2+y$ at a second independent draw. The oriented unit plane bivectors X,Y come from the two spectral groups. Use any common measurable tie convention. Write $m=X\cdot Y,d=|X\wedge Y|$, $|m|+d\le1$, $V=E_\nu x^2$,
$$
t_i=1/\sqrt a,\quad q_i=\sqrt{1-1/a},\quad
l=q_iq_j-t_it_j,\quad b=q_iq_j+t_it_j,\quad
g(z)=(z+b)(z-l)_+,\quad J_D=(g(m+D)+g(m-D))/2.
$$

Start with the sixteen [native comparisons](../../cross/wide/Modes.obl) in a common star, uniform **ν**, $x=\rho$ times the first sign, $0<\rho\le1/40$, $e=0$. [Replay](fixture.py) verifies all sixteen judgments and their reversals and counts the rows. Report 47 gives $B_3/V=16/875>1/1300$ exactly. Here $A=5/2$. The determinant and diagonal excess already total $.14(3/2)^2+4A/16=.94$. Every pair has $m\ge-.6>-b$, zero wedge and coincident product blocks. Thus its excess over the determinant term is exactly $aa'g(m)$ by the balanced product formula in [Report 16](../../support/codes/README.md). On different signs,
$$
 l=(\sqrt{1.44-\rho^2}-\sqrt{.64-\rho^2})/2>.2 .
$$
Of 160 ordered adjacencies at $m=.2$, precisely 48 have both signs low, 48 both high, 64 opposite. Only the first 48 contribute, each with $g=1.2\rho$. Hence
$$
 \boxed{L-.94=(5/2)^2(48/256)1.2\rho=45\rho/32.}
$$
This is first order even though the missing moment was second order.

## 2. A comparison with the actual hinge location

On the **same full band** $1250135003645/518107029458\le a\le1250135003645/482108973458$, define the signed payment
$$
 \Pi=\mathbf1_{\{|m-l|\le1/40\}}\big(|m-l|-.4(x-y)^2\big).
$$
For arbitrary joint laws of masses, orientations, radii and splits,
$$
 \boxed{L\ \ge\ .94+\frac{9A^2}{25}\left(.14 V+E_{\nu^2}\Pi\right)-70664 E_\mu e^2.} \tag{1}
$$
The inequality is strict for $V>0$. The positive side of the window uses the actual interaction, the other side uses slack of the minorant. For §1, $E\Pi\ge(3/8)\rho-.4\rho^2$ from the 96 same-sign adjacencies, charging every opposite adjacency its worst loss. This already gives strict increase. **No smallness of any signed harmonic is assumed.**

For a cheaper balanced law the following are necessary. Put $N=\{|m-l|<.4(x-y)^2\}$. Then
$$
 E(.4(x-y)^2-|m-l|)_+ > .14V+E\Pi_+,\qquad
 E[(x-y)^2\mathbf1_N]>\tfrac7{40} E(x-y)^2 .
$$
Indeed $|x|<.029$, so the entire negative strip fits inside the window and $E(x-y)^2\le2V$. If the conditional cosine distribution **on this strip for unequal marks** has density bounded by 100 relative to dm, its negative contribution is at most $100(.4)^2 E(x-y)^4\le32(.058)^2V<.14V$ by integrating a triangle. This excludes such laws with unrestricted dependence, including atoms elsewhere. Equivalently it suffices to bound the conditional mass in every centered subinterval of half-length s in the strip by $200s$. At $V=0$ the balanced equality theory is [Report 14](../../support/triples/README.md). [Report 54](../orbit/README.md) tests an atomic law that defeats (1) as a sufficient test.

## 3. Proof

Use the independent third draw from [47 §2](../../cross/wide/README.md#2-a-nonlinear-cap-comparison-without-a-row-error), with $b_i^*=t_i(5/3+1.3x)$,
$$
 L_{ij}=\left[\frac{(-m+b_i^*t_j)_+^2}{1+(b_i^*)^2}-q_j^2\right]_+,\quad
 R_0=.2(1-4x)(1-4y),\quad p=(m-l)_+ .
$$
It gives $E_{\nu^2}R_0(p-\sqrt{L_{ij}L_{ji}})\ge0$. Put $k=25/9$, $G=.2+.2ij-.27(i+j)$. Use three symmetric bilinear forms on $(1,x,x^2),(1,y,y^2)$ with entries
$$
\begin{array}{c|rrrrrr}
 &00&01&02&11&12&22\\
 C&1187/1050&-55981/52500&-.33&1.01&.31&.2\\
 H&317/144&-18013/9000&-3.15&2.55&4.2&8\\
 Z&281/144&2.22&-3.22&2.53&-3.66&5.4
\end{array}
$$
**All three are positive definite** by the leading minors. Define
$$
 f=kG+.07(x^2+y^2)+Cm+H(m^2-.2)+Z(m^3-3m/7),\qquad F=H/3+mZ.
$$
The scalar certificate is, for $0\le D\le d$,
$$
 kJ_D+R_0(\sqrt{L_{ij}L_{ji}}-p)\ \ge\ f+1.1 F_+ D^2+\Pi. \tag{2}
$$

* Through $m=-.504$, $F<0$ and both caps are positive. On $[-1,-.81]$ both orders have $R_0 L_{ij}>f$. On $[-.81,-.504]$ use $R_0^2L_{ij}L_{ji}\ge f^2$. From $-.504$ to $-.47$ both F and f are negative.
* On $[-.47,l]$ set $v=l-m$. For $m\le0$ both $-f$ and $-f-1.1Fv^2$ are positive. For $0\le m\le l$, $t=m/l$, each is at least
$$
 v\left(.5(1-t)^2+1.3t(1-t)+1.25t^2\right)-.4(x-y)^2 t^3.
$$
  In the window $t\ge.85$ since $l>1/6$, so the bracket exceeds 1. Outside, $.5v>.4(.058)^2$. If $D>v$, use $J_D=q_iq_j(D-v)+(D-v)^2/2$ together with $2.2Fv\le kq_iq_j$, $1.1F\le k/2$.
* On $[l,1]$, $J_D\ge g(m)+D^2$ by [47 §3](../../cross/wide/README.md#3-the-comparison-on-the-band). The endpoint values of $U=kg-R_0 p-f$ exceed or equal $-.4(x-y)^2$ at l and 0 at 1. Its surplus over its chord is
$$
 (m-l)(1-m)\{H+Z(1+l+m)-k\}.
$$
  The brace exceeds 1.6 by $2<H<2.4,1.8<Z<2.1,1/6<l<.24$. In the window this pays $m-l$. Outside, the possible chord deficit is at most $(1-m).4(.058)^2/.76$, covered by the surplus. Also $F<k$. If $1.1F>k$ then $m>.8$ and the surplus exceeds the required deficit and extra $.1k(1-m)^2$ together for $m<1$. All contacts in the tests above are strict for $(x,y)\ne(0,0)$.

For the spectral step write $s=e+e'$, $B=\sqrt{aa'}$. Use [47 §5](../../cross/wide/README.md#5-actual-split-spectra), taking $D=(d-40s/B)_+$ for $s<.12$ and $D=d$ otherwise. The true pair cost is at least $.94+B^2(J_D-G)-c s^2$ with $c=66,17666$ respectively. In the first case $B^2d^2\le1.1 B^2D^2+17600s^2$. Thus replacing $1.1 F_+D^2$ by $Fd^2$ costs at most $17600s^2$ after scaling by $B^2/k$ in the first case and zero otherwise. Integrate (2). Beyond the displayed terms in (1) the remainder is a sum of nonnegative quantities. These are the spectral and spread slacks, the scalar slack in (2), the cap comparison, and the three tensor-product expectations of C,H,Z times $m,m^2+d^2/3-.2,m^3+md^2-3m/7$ respectively, the last five scaled by $A^2/k$. There is also $17666(4E e^2-E s^2)$. This proves (1).

For arbitrary tails condition μ on the band with mass w. Multiply (1) there by $w^2$ and add $.14[2w(1-w)\bar g_{\rm in}\bar g_{\rm out}+(1-w)^2\bar g_{\rm out}^2]$, using conditional means of the **square root of the determinant** and the global determinant floor. Omit null terms. For variable physical traces apply [the positive trace reduction](../../support/mixed/README.md) first, multiplying by the square of total squared positive trace mass. Neither step presumes independence within a mark.

## 4. Continuum proof and replay

Use [47 §4](../../cross/wide/README.md#4-exact-proof-over-the-continuum)'s rational box map $h=.003X_0$, $T=1-6h^2-6h$, $Q=T+10h$, $d_0=1+6h^2$, $t_i=\sqrt{2/5}\,T/d_0$, $q_i=\sqrt{3/5}\,Q/d_0$ and the same positive denominators $D_0=d_0d'_0,A_{ij}=(1+(b_i^*)^2)d_0^6(d'_0)^2$. Both coordinates run over $[-1,1]$. Clear denominators in (2)'s tests. The ledger breaks the negative pre-hinge interval also at $-.30,-.15$. On $[0,l]$ subtract $l(.5,13/30,5/12)$ in the first three cubic Bernstein controls of both lower bounds. The last control is $-f(l)$, checked after adding $.4(x-y)^2$ separately. At l and 1 set $Y_0=tX_0$ and divide exactly by $X_0^2$. Symmetry covers the other sector.

On $[-.70,-.55]$ the squared sign polynomial $P=D_0^8A_{ij}A_{ji}(R_0^2L_{ij}L_{ji}-f^2)$ has a double contact. Expand exactly as $P_0+P_1(m-m_*)+P_2(m)(m-m_*)^2$ about $m_*=-.6+.018(X_0+Y_0)-.003X_0Y_0$. Verify $P_2>1/8$, $P_0/X_0^2>.004|P_1/X_0|$, $|P_1/X_0|<.002$ on the sector. These imply $4P_0P_2>P_1^2$ off the origin. Both lower coefficients vanish at the origin. Outside that interval use P directly. All box tests include boundaries. [Direct expansion](check.log) and [interpolation from physical values](replay.log) reproduce 44,529 strictly positive rational coefficients in 89 arrays, including a spare right-slope test. The floors in the ledger concern the scaled polynomials. The [Lean checks](lean.log) cover scalar steps only.

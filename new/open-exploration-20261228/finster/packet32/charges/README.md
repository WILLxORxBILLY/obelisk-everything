# 219 · A sharp charge bound closes all splitting on one ordered plane beyond D

[Uniform probes 34](../../boundary/probe/README.md) · [Insertion 211](../../demi31/adverse/README.md) · [Common charge 215](../../demi31/fiber/README.md) · [Ordered block Jensen 203](../../matrix30/profiles/README.md) · [Angular transport 201](../../matrix30/graph/README.md) · [Cells](ledger.csv) · [Lean](Charge.lean)

**Theorem.** Fix any unitary copy of D. Delete or reweight its vertices arbitrarily. Add an arbitrary population of trace-four admissible Hermitian shapes having a common ordered sign plane, at any mass. Then $L\ge47/50$, with equality only at uniform D. The external shapes may have **arbitrary radius and simultaneous splitting of both signs**, arbitrary internal orientations, singularities and dependence. The plane can have any orientation relative to D. Section 2 gives a quantitative extension for moving planes. This proves copositivity across any number of common-adjustment packets whose combined external law meets the stated condition.

A common ordered plane means every external matrix is block diagonal for the same orthogonal two-plus-two decomposition of $\mathbb C^4$, positive semidefinite in the first block and negative semidefinite in the second. Null spaces can be padded. Use the conventions of 211, including two independent draws, $C=.86Q-.72M^2$ with $M,Q$ the means of product-root moduli and their squares. The physical statement at $\kappa=7/172$ is $S+\kappa T\ge47/2752$ on the corresponding squared-positive-trace tilted law, with constant trace one required at equality by [15](../../support/mixed/README.md). Assume finite price, hence finite second moment for normalized shapes by [72](../../consistency/charge/README.md). The D charges are integrable since these sixteen cross prices grow at most quadratically.

## 1. The bound that survives mixing

Write the ordered spectra $1+R\pm p,1-R\pm n$ with $R\ge1$, $0\le p\le R+1,\ 0\le n\le R-1$. Put
$$
 x=R^2-1,\quad g=\sqrt{\det Y},\quad z=R/\sqrt{5/2},\quad
 N=\frac{n^2}{R-1},\qquad \ell(R)=1.105z-.105,
$$
with $N=0$ at $R=1$. For each arbitrary Y in any orientation use $v_Y$ of 211. Clip the sixteen entries $(C(D_i,Y)-.315)/10$ from above at a common level to give sum one. Feasibility follows from 34. The vector minimizes the Euclidean norm under those upper bounds and the sum condition.

**Charge lemma.** For every Y,
$$
 \boxed{\quad \|v_Y\|\le \ell(R)-.06 N .\quad} \tag{1}
$$
Equality occurs exactly at vertices of D. The bound is sharp at contact. The slope is forced by tangency to the balanced diagonal price at D. No optimality is asserted for the split coefficient. Sections 3–4 prove (1), with a rational certificate on a two-dimensional domain.

Let $\nu$ be the external law, $m=E R$, $a=E N$, and v the clipped vector of its **average** column as in 211. By feasibility of $E v_Y$,
$$
 \|v\|\le\|E v_Y\|\le E\|v_Y\|\le \ell(m)-.06a . \tag{2}
$$
In the common ordered sector $Z=E Y$ is admissible. Let $p_0,n_0$ be its two splits. In the negative block write the traceless part as a three-vector in a Pauli basis. Cauchy gives $n_0^2\le(m-1)a$ and $0\le a\le m-1$.

With the other endpoint fixed, the four product-root moduli are the eigenvalues of $|X|^{1/2}|Y||X|^{1/2}$ by the block signs and product characteristic identity. C is separately convex in each matrix on this sector. Indeed it is $.86$ times the normalized squared Hilbert–Schmidt norm of the traceless part plus $.14$ times the squared normalized trace, and block absolute value is linear there. By independence and Jensen twice, $L(\nu)\ge C(Z,Z)$. The diagonal expansion gives
$$
 C(Z,Z)=4m^2+.14(m^2-1)^2
 +[1.86(m^2+1)+5.16m]p_0^2
 +b(m)n_0^2+.14p_0^2 n_0^2+(p_0^2-n_0^2)^2/4 ,
 \qquad b(m)=1.86(m^2+1)-5.16m .
$$
For $q=m/\sqrt{5/2}$,
$$
 4m^2+.14(m^2-1)^2-.315-10\ell(m)^2
 =\frac7{4000}(q-1)^2(500q^2+1000q-163)\ge0.
$$
When $b<0$ the loss is paid since
$$
 .6(2\ell(m)-.06(m-1)) + b(m)(m-1)>0.
$$
Replacing $\ell(m)$ by the lower $.698m-.105$ gives the positive cubic checked by exact polynomial root count in [audit.py](audit.py). Multiply by a and use $a\le m-1$, $n_0^2\le(m-1)a$ to get $10\ell(m)^2+b n_0^2\ge10(\ell(m)-.06a)^2$. For nonnegative b this holds immediately. Therefore
$$
 L(\nu)\ge .315+10(\ell(m)-.06a)^2\ge .315+10\|v\|^2.
$$
The reweighting identity of 211 proves the result. Any positive external mass off D gives strictness by (2). On D the exact residual $10I$ forces uniform weights.

## 2. A test for arbitrary plane motion

Choose any center two-plane. Let $\theta(Y)$ be the larger principal angle from its ordered positive plane to this center, $A_Y=\tau(Y^2)$, $\tau=\operatorname{tr}/4$. Without a common-plane assumption one still has
$$
 \boxed{\quad B(\nu)=L(\nu)-.315-10\|v\|^2
 \ \ge\ 10[(\ell(m)-.06a)^2-\|v\|^2] -133.12 E A_Y\, E(A_Y\theta^2).\quad} \tag{3}
$$
For example a uniform sufficient condition on a family of packets of common adjustment v is to have, for each packet with the same center, $\ell(m)-.06a\ge h$, $EA_Y\le u$, $E(A_Y\theta^2)\le w$ and $10(h^2-\|v\|^2)\ge133.12uw$, $h\ge0$. These conditions pass linearly to all mixtures.

For (3), align each sign plane by principal rotations, preserving the individual spectra. For an independent pair compare $.86\tau(XYXY)-.72\tau(|X||Y|)^2$ on the simultaneous return paths. This expression equals C on the aligned pair and bounds C from below on the actual pair by [177 §3](../../coherence27/sectors/README.md). Its derivative vanishes at alignment by the off-diagonal block form of the generators. As in 201, the two second derivatives before coefficients are bounded by $64(\theta_X+\theta_Y)^2 A_X A_Y$ and $16(\theta_X+\theta_Y)^2 A_X A_Y$ using commutator norms. Taylor and $(s+t)^2\le2(s^2+t^2)$ give the debit $2(.86\cdot64+.72\cdot16)EA\,E(A\theta^2)$. Apply §1 to the aligned law but use the actual charges on the right of (3). The scalar $\ell(m)-.06a$ is unchanged by the alignment.

## 3. Eliminating the two splits from every deletion inequality

By AM–GM on the two determinant decrements for $R>1$,
$$
 N\le \min\{R-1,\ 2(x-g)/(1+R)\}.
$$
The zero convention makes this true also at 1. If $g\ge1.5$ all charges are nonnegative by the determinant floor, so their norm is at most one. Here $R\ge\sqrt{2.5}$ and $N\le2(R^2-2.5)/(1+R)\le 3(R-\sqrt{2.5})$. Thus (1) is strict except possibly at the unsplit D radius. There equality requires Y in D by 211 §2. Otherwise let $d=1.5-g$, $b=-.021d$, $T=1+.336d$. Then
$$
 f_i=(C(D_i,Y)-.21g)/10,\quad Z_i=v_{Y,i}-b\ge0,\quad \sum Z_i=T,\quad
 \|v_Y\|^2=\|Z\|^2-.042d-.007056d^2 .
$$
The Z entries are the f entries clipped to sum T. For $R\ge2.5$, $\|Z\|\le1.504<\ell(R)-.06(R-1)$ suffices. It remains to cover $0\le x\le21/4$, $0\le g\le\min(1.5,x)$.

We use the Clifford coordinates and deletion bounds of 211 §3. The improvement is to price the splits **before** replacing their bivector mass by zero. Put $s_0=(p^2+n^2)/2$, $A=x+s_0$ and write $s\ge s_0$ for the bivector mass. Then $s_0\le x+2$ and $W=(1+A-s)/2$. For j deletions the combined omitted B forms are at most
$$
 (2.5j+\sqrt{j(j+4)/2})s.
$$
Indeed their first terms cost at most $2.5js$ and the signed term is linear in the sum of the j sign vectors, of norm at most $\sqrt{j(j+4)}$ since distinct inner products are at most one. The operator bound in 211 applies to this sum by rotation. Consequently the retained coefficient is $B_j=24-2.5j-\sqrt{j(j+4)/2}$.

Use the generic lower h of 211 (6), or either one-deletion variant there. Write k for the number of retained terms, $B'$ for $B_j$ or $9.83$ on the ten-neighbor test. Before substituting $s=s_0$ the following are lower bounds on ten times the sum of retained f:
$$
 0,\quad h+B's-k(.75A+.54(x+pn)+.21g),\quad
 r=.64(h+B's)-.48k(A+g),\quad
 .26 r+.1036(h-1.5kg).
$$
Omit the blend for $j>2$ and the second bound for $j=5$. The second bound uses the **strong** third row of 34 §2, $2M^2-Q\le1.5(x+pn)$, before its relaxation to $1.5A$. All these expressions can be evaluated at $s_0$ by the monotonicity calculation in 211 §3. For the two-deletion refinement use only the all-retained h there and the separate bound below.

Now $W=(1+x)/2$ in the substituted h. The contribution $(.64B'-.48k)s_0$ in r is nonnegative except for $j=5$, where it is bounded below by $-.96(x+2)$. In the second bound $B'-.75k\ge0$ in every case used. For $j=1,k=15$ also $B'\ge1.29k$, so absorb $pn\le s_0$ entirely. In all other cases use $pn\le x$. Thus after deleting the remaining split terms the second bound is $h-k(1.29x+.21g)$ for the special case, $h-k(1.83x+.21g)$ otherwise. For the six common neighbors in the two-deletion refinement take the fifth row of 34 directly, giving $\sum f\ge(32/750)(32/3-9g)$ independently of s.

Let $F_j$ denote the resulting lower bounds on the remaining sum of f, taking the maximum with the prescribed alternatives as in 211. Use exactly the prefix and Abel inequalities of 211 §4, (7) to bound $\|Z\|^2$. This requires only five deletion numbers for each $(x,g)$.

## 4. Coverage including the contact

Away from $|t|=|z-1|\le.04,\ 0\le d\le.1$, [check.py](check.py) proves strictness on closed rectangles. Intersect with $g\le x$ by tightening coordinate endpoints. For a lower h use the lower x in $24+8x$ and the upper x for the omitted loss, whose branches increase with W. The ten-neighbor h increases in W. Use upper x and g for the subtractive terms in §3 and upper T in all prefix estimates. For the squared comparison with $\|Z\|^2$ take the lower endpoint of $\ell$, upper N obtained with upper x and lower g in the numerator and lower R in the denominator, and lower d in the positive shift $.042d+.007056d^2$. All square roots use rational brackets of width $2^{-36}$, checked by squaring.

Here is the analytic corner proof. For $t\in[-.04,.04]$ one has $R>1.5$, so
$$
 \ell(R)-.06N\ge1+.865t-.048d-.12t^2 .
$$
In the one-deletion case of nonnegative omitted projection, the ten-neighbor h evaluates at $s_0$ to $10+10z+2.5z^2$. This gives
$$
 r/10=.48d-1.44t-1.04t^2
$$
as a lower bound after dropping the nonnegative split term. For $t\le0$ take $F=.48d-1.44t-1.04t^2$, so $0\le F\le.78d$ since $d\ge-5t-2.5t^2$. For $t\ge0$ average this r bound with the blended bound to get $.3801d-.8095t-.64225t^2$ and take
$$ F=\max(0,.38d-.81t-.65t^2)\le.38d .$$
For omitted projection between $-2$ and zero, use h at least $23+8x$. Thus $r/10\ge(14.72-2.08x-7.2g)/10>.037+.72d$, sufficient in either range. For projection below $-2$, the five far signs give $.1813$ by 211 §4. Hence after **every** one deletion at least F remains. The maximum Z is at most $T-F$ since two tied caps already give $T/2$. Majorizing by $(T-F,F)$ now gives
$$
 \|v_Y\|^2\le1+.63d+.106d^2-2F-.672dF+2F^2
 <1+2(.865t-.048d-.12t^2)
$$
except at $t=d=0$. The last inequality is verified in [Charge.lean](Charge.lean) separately for the two signs of t. This proves (1).

The complete [ledger](ledger.csv) has 2,891 leaves. There are 11 empty boxes and 13 routed to the analytic argument, each with a unit marker. All others record the integer floor of $10^9$ times the scalar comparison margin. The minimum is 8,630. [audit.py](audit.py) checks coverage by vertical sweep and recomputes bounds using expanded expressions and separate rational enclosures, with decimal square roots used solely to propose brackets. Run bash verify.sh with Python 3.12, SymPy and Lean 4.36 with Mathlib. [Transcript](verification.log). The analytic reductions are written proofs. Lean checks the scalar contact, tangent and split implications. The calculation is linear in the number of cells for the primary reader, quadratic at worst for the sweep and independent of the external support size. On finite data the moment test needs sixteen cross prices per shape and one common center, with no pairwise scan of the external support. The unrestricted sign across arbitrary moving planes remains open.

# 167b · Two distinct obstructions to continuing the 26-atom branch

[Main theorem and notation](README.md) · [Algebra and ranks](check.py) · [Independent rational replay](read.py) · [Four-axis witness](four.json) · [Same-site witness](competitor.json)

**The global continuation fails strictly before its first loss to any alternative weights on its own 42 moving sites.** We prove this using actual trace-one Hermitian laws and all independent ordered pairs. Both comparisons concern the original constrained S,T objective. They make no claim of price improvement over W or D at $\kappa=7/172$.

## The 42 moving sites

Extend the same boost with $f=(1,1,1,0,0)$ to all 32 cube signs, including the 16 unselected ones. Restrict $0<t\le1/40$. All sites are admissible since $|v|^2=1+b^2>1$. For arbitrary nonnegative weights of total one on the 42 sites we have
$$
 S=P/16,\qquad T=(A^2+4P)/16,\qquad F=4P+\lambda A^2
$$
with sums extended to 42 labels. Indeed, $H-b_i b_j$ stays constant. The pairs among the ten words satisfy the checks of [167 §3](README.md). For a mismatched word and sign this difference is $-4$, with $b_i b_j\ge(9/10)(27/10)>2$. For two signs differing in k positions it is $2-4k$. This requires $b_i b_j\ge 2k-1$ for $k\ge1$, which follows from $b_i,b_j\ge27/10$ up to $k=4$. For $k=5$, opposite signs have
$$
 b_i b_j-9=(216-16\ell_i^2)t^2/(1-6t^2)^2>0.
$$
Only same-label pairs have a positive hinge. Their increment is $4R_i$.

Use $K,M,r,Z,A,P,B,\lambda$ for the **26-site branch** unless weights are explicitly varied. On the entire interval, $Q=r^2=-K'/M'>0$, $Q'<0$ and $M'<0$, as certified below. Hence $0<r<1/10$. The selected cube sites have $b<3$ since $36t^2<4t\ell_i$, and the same bound is immediate on words. Thus $R_i^{-1}-r>0$ on every selected label and $Z>0$. The denominator $26-K-rM=ZA$ has derivative $(r^2-r)M'-r'M>0$, so $0<\lambda<1/10$.

The budget is increasing. Differentiate $A$ to obtain
$$
 ZA'=(r^2(1+A)-r)M'+(26A-M)r' >0 .
$$
For the first term use $Z[1-r(1+A)]=\sum_i R_i(1/R_i-r)^2>0$. For the second use opposite ordering of weights and $x_i$, which implies $26 A<M$ by summing $(a_i-a_j)(x_i-x_j)$ over pairs. Stationarity of the branch in masses and t, at fixed instantaneous $\lambda$, gives $4P'+2\lambda A A'=0$. Hence $B'=A(1-\lambda)A'/8>0$ and S decreases along this branch.

## The exact same-site threshold

There is a unique $t_*$ in the interval solving
$$
 r(t_*) R_{-1,3}(t_*)=1 ,
$$
where subscripts denote $(\ell,m)$. It satisfies
$$
\begin{aligned}
 .0226855046308 &<t_*<.0226855046309,\\
 .16411425764 &<B(t_*)<.16411425765,\\
 .01138351696 &<P(t_*)/16<.01138351698 .
\end{aligned}
$$

The 26-site candidate uniquely minimizes S at the budget $T\le B(t)$ **among all laws on these 42 sites** if and only if $t\le t_*$. The gradient of F in weights at the active labels equals $8(1-r)/Z$. At an unselected label its difference from this common value is $8(rR_i-1)/Z$. The smallest unselected R occurs at $\ell=-1$. Until and including the root all differences are nonnegative, proving unique minimality by strict convexity of F. Its physical price has positive multiplier, so constrained minimality and uniqueness follow.

For larger t through $1/40$ the smallest gradient difference is negative. Insert a little mass on such a site at the expense of an active label. Restore exactly the original T by an additional transfer between two active labels with different $x_i$. This is possible by the implicit function theorem since on active labels
$$
 16\partial_i T=8(1-r)/Z+2A(1-\lambda)x_i .
$$
The correcting transfer costs zero at first order in F, so S decreases strictly at fixed T. The independent [27-site witness](competitor.json) realizes strict improvement in both coordinates at $t=1/40$, with S saving greater than $10^{-9}$. Its correction uses 90 rational bisections after inserting $10^{-4}$ mass.

### Certificate for the analytic signs

[check.py](check.py) uses exact rational polynomials throughout this check. For each numerator and denominator p after cancellation, with $n=\deg p$, form the coefficients in increasing powers of v of
$$
 (1+v)^n p\big(v/(40(1+v))\big).
$$
These are $\sum_{i=0}^j{n-i\choose j-i}p_i40^{-i}$ in degree j. The map covers $[0,1/40)$, with the endpoint tested by the leading coefficient. The ledger is [check.log](check.log).

| Rational function | Numerator | Denominator |
|---|---|---|
| $Q$ | 45 positive | 45 positive |
| $Q'$ | 67 negative | 69 positive |
| $M'$ | 5 positive | 7 negative |
| $Q-1/R_{-1,3}^2$ | zero, 46 positive, 5 negative | 53 positive |

Descartes' rule and the rational sign bracket certify the unique positive root and its two signs. At each bracket end, bound the square root of the rational Q between consecutive multiples of $10^{-30}$ by integer square root. Bound each positive mass below by using the larger r in its numerator and the smaller r in Z. Reverse these choices for an upper bound. Direct positive sums and monotonicity give the quoted price brackets. [read.py](read.py) independently reconstructs the root bracket by differentiating the boosted spatial coordinates, without symbolic polynomials.

## A different direction wins earlier

At $t=9/400<t_*$ the 26-site branch still uniquely wins its 42-site comparison. Its unrestricted continuation has already failed. Use the original 42 labels but now choose $g=(1,1,1,1,0)$, $w=1673/100000$, $c=9415032/10^8$. Set
$$
 u'_i=z_i+\frac{4w^2(g\cdot z_i)-2wm_i}{1-8w^2}g,\quad
 R'_i=2|u'_i|^2,\quad
 p_i=\frac{[1/R'_i-c]_+}{\sum_j[1/R'_j-c]_+}.
$$
Take $X'_i=I+\Gamma(\sqrt 2 u'_i)$ in trace-four units. All $R'_i>1$ and 32 weights are positive. This is a single law. The two draws used for S and T have joint weights $p_i p_j$ including the same-label pairs. Exact enclosures follow.

| Law | S | T |
|---|---|---|
| Three preferred axes, $t=9/400$ | $(.01139387360546,.01139387360547)$ | $(.16350770003026,.16350770003027)$ |
| Four preferred axes, rational witness | $(.01139386121008,.01139386121009)$ | $(.16350766594945,.16350766594946)$ |

[read.py](read.py) computes $H^2=(1+2u'_i\cdot u'_j)^2$ and $D=(R'_i-1)(R'_j-1)$ explicitly for every ordered pair and sums the actual balanced kernel. The degree-two root formula follows directly from the Clifford identity $XY+D(XY)^{-1}=2H I$ with $\tau(XY)=H$. Thus the four moduli consist of two repeated conjugate moduli or two repeated real-root moduli, with repeated-root and scalar cases included by continuity. No floating sign test enters. The three-axis law is bracketed as above using an independent coordinate derivative. The finite checks confirm savings exceeding $12/10^9$ in S and $34/10^9$ in T. This witness came from exploratory optimization of the boost size and the common weight threshold for two, three, four and five preferred axes. Only the displayed rational choice and its direct replay are needed.

By continuity, the supremum of the initial interval on which the three-axis branch gives the true constrained minimum is **strictly less than $B(9/400)$**. The witness need not be the next optimizer. In particular the global change could occur earlier. The [plot data](branch.csv) are decimal samples of the branch and its same-site gradient factor $rR_{-1,3}-1$ for visualization. The proof uses the algebraic branch, not sampled interpolation.

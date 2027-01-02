# When one comparison gives twice the signal

**The deciding property is whether all exact covers have the same size.** Regular incidence guarantees it. On the prism and Petersen networks, always comparing a point with its swap doubles the change in the retained probability per unit of interior fraction. On another network this same reading can confuse zero interiors with one.

This uses the [native records](../../obelisk-native/README.md#the-invariant-is-a-minimum-overlap) and the [linked preparations](../../disagreement-bridge/README.md#compare-the-point-with-its-swap). A name is sampled uniformly, once regardless of its number of occurrences. Two independent preparations share its direction. They receive the same uniformly random charge test. The cross comparison retains just their disagreement. All claims about recovery use the exact probability.

## The criterion on one known network

Let $N$ be the number of names and $0<a<b\le1$. Take the exact covers $R=\{x=b\}$ and $V=\{y=a\}$, and put $K=|R\cap V|$, $f=K/N$. Assume at least one cover exists.

If every cover has size $s$, the counts of $A,B,C,I$ are $s-K,s-K,N-2s+K,K$. The conditional cross rate is $1/2-xy/6$. Averaging gives

$$
q_\times=\frac12-\frac{ab}{6}-\frac{(b-a)^2s}{6N}
                    +\frac{(b-a)^2}{6}f .
$$

Thus the known network fixes the intercept. If covers of two sizes exist, use each twice, setting $R=V$. Both assignments contain only $C,I$, whose products are both $ab$. They have identical cross rates and different $K$. This proves necessity even without random mixtures.

For uniform incidence, counting occurrences gives $s=N/3$. At $a=1/2,b=3/4$ the two formulas are

$$
q_\times=\frac{125}{288}+\frac{f}{96},
\qquad
p_{\rm three}=\frac12+\frac{f}{192}.
$$

The [exact checks](check.log) cover all 121 legal prism assignments and all 36 Petersen assignments. On the nonregular triples $(0,3,5),(1,4,5),(2,4,5)$ the assignments AAABBC and CCCCCI both give $q_\times=7/16$ although $K=0,1$. Sampling a random row and then a random position instead measures the occurrence-weighted fraction $\sum_{i\in R\cap V}d_i/(3m)$, where $m$ counts rows and $d_i$ counts occurrences. The regular formula then applies to that fraction. Its zero test remains exact because every name occurs.

## Sharp bounds when mixtures are allowed

Allow arbitrary real mixtures of legal assignments and hidden directions. Ask that a single rate recover the mean $f$. If two costs occur, all attainable pairs (rate, mean fraction) must lie on one nonvertical line. Otherwise their convex hull contains two points at the same rate with different fractions. Consequently the rate is $u+gf$ for fixed $u,g$, with $g\ne0$. This also explains why one feasible cover makes the question trivial when it is the only cover.

For the [arbitrary one-bit sign processors](../../disagreement-bridge/README.md#even-arbitrary-processing-of-the-signs-cannot-improve-the-gap), average axis $j$ with its opposite. The response at a corner is

$$
F_j(x,y)=u_0+(L_jx^2+R_jy^2-C_jxy)/2,\qquad
\sum_j(|L_j|+|R_j|+|C_j|)\le1 .
$$

With equal cover sizes the slope is $g=F_j(I)+F_j(C)-F_j(A)-F_j(B)=(b-a)^2C_j/2$ for every axis. Thus $|g|\le(b-a)^2/6$, attained by the cross comparison.

**With unequal cover sizes the original bound returns.** Pick two covers $U,W$ of different sizes. The four legal assignments from choosing each of $R,V$ independently in $\{U,W\}$ affinely span the entire corner simplex. In the equivalent count coordinates $(|R|,|V|,K)$ the first two coordinates vary independently, and the mixed difference in the last is

$$
|U|+|W|-2|U\cap W|=|U\mathbin{\triangle} W|>0.
$$

Hence the identity rate $=u+gf$ extends by affinity to all four pure corners, for each direction. The three noninterior responses must coincide. This recovers the [original uniqueness and optimality argument](../../disagreement-bridge/README.md#recoverability-forces-the-whole-sampling-law), giving $|g|\le(b-a)^2/12$. With the original sign rule the cross, swap-self and site-self probabilities are forced to be $1/2,b/[2(a+b)],a/[2(a+b)]$, each split uniformly across axes. Already the two rows $(0,1,2),(0,1,3)$ have covers of sizes one and two. Thus this stronger requirement follows even for legal mixtures of one such network. It still holds if the network is unknown.

**Deterministic finite assignments alone leave more freedom.** At the sample depths change the two self probabilities by $+\sqrt2/100$ and $-\sqrt2/100$, leaving the cross probability unchanged. The new rate equals $p_{\rm three}+\sqrt2\,\mathbb E[x^2-y^2]/600$. With uniform name sampling both coefficients in the basis $1,\sqrt2$ are rational. The rational part therefore recovers $f$ exactly. This uniqueness of representation supplies no noise tolerance. Arbitrary real mixtures remove the rationality guarantee.

These are paper deductions and finite controls. To reproduce the controls run **python3 -B check.py** here with Python 3.9 or later. The [checker](check.py) uses exact fractions, enumerates all covers and independently solves the nine-mass linear system on the two-row example. No result here finds a minimizing assignment from a measurement of one given assignment.

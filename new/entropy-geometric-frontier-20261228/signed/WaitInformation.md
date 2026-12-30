# What a sign must know about its return

[Report](README.md) · [Exact rank checks and solver](information.py) · [Output](information.log) · [Plot data](atlas/information.json)

## A conditional law forced by the geometry of a wait

Keep the disjoint parser, unit attempts and an independent name process. At a selected start of active name $i$ let $p$ be its return probability per trial, $0<p<1$. Let $T$ count attempts through the first return, and write $Z=pT-1$. The conditional distribution of $T$ is $w_t=p(1-p)^{t-1}$, with $EZ=0$ and $E Z^2=1-p$. Assume the **starting** sign $X$ is fair given this start. Do not require independence of that sign and the future name path $F$. Then the mean at held attempts is exactly
$$
m=E[XZ].
$$
This is the occupation theorem with a mark. It is a constraint on a joint law. If the receiver gets a fresh sign independently of its future, $m=0$.

Here the resource is $I(X;F)$ in bits per start of this name. This quantifies statistical information about future arrivals in the sign. It does not presuppose how the source generates that dependence. Put $M=\min_c E|Z-c|$. All and only $|m|\le M$ are feasible. Subtract a median before applying $|X|\le1$, use the balanced threshold on $Z$ with ties split, and interpolate with a fair sign. This agrees with the $k=1$ sparse bound in Appendix A. For the all-ready source $M>0.69$, while the whole crossing section has $|m|<0.253$.

**Sharp lower bound.** For $|m|<M$ the minimum possible information is
$$
\mathcal I_p(m)=\frac{b m-E\log\cosh(a+bZ)}{\ln 2},
\quad
E\tanh(a+bZ)=0,\quad E[Z\tanh(a+bZ)]=m ,
$$
with natural logarithm in the numerator. Every attaining sign kernel has conditional mean $\tanh(a+bZ)$ even given the entire future. No particular prior over hidden tables or objective for a device has been assumed.

## Proof and stability

For each $b$ the first equation has one $a$ by strict monotonicity and bounded convergence. Put $v=\operatorname{sech}^2(a+bZ)$. Differentiate the second left side along that solution. Its derivative is
$$
E[vZ^2]-(E[vZ])^2/Ev>0 .
$$
The geometric law has all required moments and is nonconstant. As $b$ tends to plus infinity the sign approaches the positive balanced threshold. One way to see this without a continuity assumption at the median is to maximize $bE[XZ]-I(X;T)\ln2$ over fair signs. Pointwise strict concavity of binary entropy, with multiplier $a$ for fairness, gives the indicated kernel. Comparison with a balanced threshold leaves a shortfall in correlation at most $\ln 2/b$. The negative limit follows by symmetry. This proves existence and uniqueness and covers the extreme values by taking the threshold limits.

More precisely let $q(F)=\Pr(X=1\mid F)$ and $q_*(T)=(1+\tanh(a+bZ))/2$. Then
$$
I(X;F)-\mathcal I_p(m)=
E\,\mathrm{KL}_2(q(F)\Vert q_*(T))
\ \ge\ \frac{2}{\ln2}E(q(F)-q_*(T))^2 .
$$
In the divergence expansion all linear terms cancel by the two constraints, since the target log odds are affine in $Z$. The inequality follows from the curvature of binary entropy. This proves sharp stability and the equality case. Independently, $1-g(y)\ge y^2/(2\ln2)$ and Cauchy give $\mathcal I_p(m)\ge m^2/[2(1-p)\ln2]$, sharp to second order at zero by the derivative above.

Average over active starts with the all-ready source. Their names have equal probabilities conditional on being active. The required mean information is at least $q/[2(1-p)\ln2]$ where $q$ is the sphere's active second moment. The **exact** minimum is the average of $\mathcal I_p(m_i)$. It is simultaneously attainable as a stationary path law by attaching independent randomized signs given the future return at every current name. Installation depends only on earlier names. The process is a shift factor of independent names and coins. With the parser slot, the unique stationary name extension is ergodic and the independent marks preserve this property. Consequently almost every path realizes these time means from a fresh start. Independent rank choices within signs give the original single-letter raw law. This construction is a path law with unbounded lookahead. Short raw windows beyond length one are unrestricted here.

## A strict finite-state obstruction

For $m\ne0$ no finite homogeneous hidden Markov source attains the optimum, even if the output need not be reversible. Count all hidden states governing the future immediately after a selected start, including any retained phase. Given $h$ such states, the joint probabilities of a positive initial sign and return at $t$ have the form
$$
u_t=\alpha Q^{t-1}v .
$$
Here $\alpha$ is the unnormalized phase row on a positive start, $Q$ contains the nonreturn edges, and $v$ is the vector of exit probabilities. Thus for any integer stride $s\ge1$ the matrix of $u_{1+s(i+j)}$ for $0\le i,j\le h$ has rank at most $h$.

The minimizing kernel instead requires
$$
u_t^*=p(1-p)^{t-1}/(1+c r^t),\qquad
c=\exp(-2a+2b)>0,\quad r=\exp(-2bp)\ne1 .
$$
The corresponding matrix $B$ is invertible at **every** order. Remove its nonzero row and column factors. The columns evaluate the functions $1/(1+c r^{1+sj}x)$ at the distinct points $r^{si}$. A vanishing combination has numerator of degree at most $h$ with $h+1$ distinct roots. Multiplying by the denominator and evaluating at its distinct poles gives all coefficients zero. The same argument works for any distinct positive sampling powers. The balanced case has constant sign kernel and rank one.

There is even a strict lower bound at every fixed $h$. Let $\sigma$ be the least singular value of this $(h+1)$-square $B$. On a unit kernel vector of the competitor the matrix difference has norm at least $\sigma$. Each $t$ occurs at most $h+1$ times and $w_t\le p$, so
$$
I(X;F)-\mathcal I_p(m)\ \ge\
\frac{2\sigma^2}{(h+1)p\ln2}>0 .
$$
Indeed the squared Frobenius discrepancy is at most $(h+1)p\sum_t w_t(\Pr(X=1\mid T=t)-q_*(t))^2$. Use the stability bound and conditional Jensen. This charges the whole finite source. A finite device fed by an unrestricted tape can borrow the missing dependence from that tape.

## Exact means with bounded delay

If a sign may see the next $L$ names, the effective score is $Z_L=E[Z\mid\text{first }L\text{ future names}]$. Use $pt-1$ through $L$, and $pL$ for a longer wait by memorylessness. The same two-equation theorem applies with this finite score whenever the target lies in its open feasible interval. For large enough $L$ every interior target does. Indeed $E|Z-Z_L|\le2(1-p)^L$ and the median bound changes by at most this amount.

A queue of $L$ names plus fresh randomness realizes the exact means using delayed release, at the stated port cost. Finite probability alphabets with supplied real weights suffice since only finitely many conditional probabilities occur. No fair-bit exactness is asserted for arbitrary real probabilities. The conditional score requires a finite queue, and the output tape must survive if the update is to be inverted.

Let $b_L$ be the finite slope. Since $\log\cosh$ is convex and 1-Lipschitz, evaluating the full dual at the finite maximizer gives
$$
0\le\mathcal I_{p,L}(m)-\mathcal I_p(m)
 \le 2|b_L|(1-p)^L/\ln2 .
$$
The slopes stay bounded for fixed interior $m$ by comparing the optimized objective with the median threshold as above. Thus exact geometry is possible with finite delay, yet the sharp information infimum at nonzero bias requires unbounded memory in this class.

[Plate 7](atlas/07-information.svg) uses rounded numerical solutions. At $p=3/620,m=1/5$ the costs at $L=144,288,8192$ are approximately $0.05859355,0.03922995,0.03069716$ bits. The analytic truncation bound concerns the true optimizer. It is distinct from numerical rounding error. The script also checks rational matrices of orders two through nine and the zero-slope negative control.

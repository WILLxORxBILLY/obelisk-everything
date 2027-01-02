# 222 · Eliminate an entire spectral neighborhood and isolate the sign on its exterior

[Interactive error comparison](Exterior.html) · [Plate 255](255.png)

[Compact formulation 72](../../consistency/charge/README.md) · [Sharp marker alternative 94](../../population/scalar/README.md) · [Universal stability 51](../../hinge/width/README.md) · [Insertion 34](../../boundary/probe/README.md) · [Cap count 26](../../joint/cutoff/README.md) · [Deletion 117](../../partners/reduce/README.md) · [Preceding reduction 220](../band/README.md)

**Result.** A closed region containing *both* known minimizer orbits in its interior can be optimized out exactly, even with arbitrary spectral splitting and an arbitrary external measure. At most 619,838 response sites suffice, independent of the number of exterior sites or the size of a putative saving. The remaining scalar minimum distinguishes a strict defeat, extra equality, and precisely W/D. It is approached by finite algebraic tests with an error charged only to exterior sites. An exact translated W shows why the uniform error alone is impractical. We have not determined the sign.

## 1. Two compact sets

Use the compact units of 220 with $\tau(z^2)=1$, $t=\tau z\ge0$. Keep the inertia bound and the actual kernel
$$
 K(z,y)=.215\sum r_i^2-.045(\sum r_i)^2-.94 t_z^2 t_y^2,\qquad I(\lambda)=K(\lambda,\lambda),
$$
where $r_i$ are the moduli of the product roots. Write the two ordered spectral groups, with zero padding, as $t+r\pm p,t-r\pm q$, with $p,q\ge0$. Set
$$
 J=[\sqrt2,\sqrt{5/2}],\quad \epsilon=10^{-1024},\quad
 f=\operatorname{dist}(r,tJ)^2+(p^2+q^2)/2-\epsilon t^2 .
$$
Call $A=\{f\le0\}$ the bank, $E=\{f\ge0\}$ the exterior. Allow either label on their common boundary. Zero trace gives $f=1$. A is a **thickened** version of the bank of 220, all its orientations included. By 51, 72, I is nonnegative on positive measures carried by A and the only nonzero zeros are multiples of the compact W and D laws. Indeed the trace-four law has $b_J\le\epsilon$ and equality forces zero Wasserstein distance to the model families.

For any positive measure $\eta$ of mass one on E define the optimized response value
$$
 F(\eta)=\min_{\alpha\ge0,\ \operatorname{supp}\alpha\subset A} I(\eta+\alpha),
 \qquad \beta=\min_{\eta\in\mathcal P(E)} F(\eta).
$$
All sublevel sets at finite height have bounded bank mass, uniformly in $\eta$. Otherwise pass to a converging subsequence of $\eta$ and the bank probabilities. Dividing by squared bank mass forces the limiting bank probability to be a zero. By 34 its cross term against every exterior point is strictly positive. For $t>0$ use $z/t$ off the model support. At trace zero, multiplying the distance bound of 34 by $t^2$ gives a strictly positive limit since $|z|=1$ (approximate by shifting the padded positive eigenvalues upward and normalizing). The constant factor from compactifying the model is positive. Hence the nonnegative bank square and eventually strictly positive linear coefficient contradict a bounded sublevel. Weak compactness gives attainment. This argument needs no effective mass constant.

It follows that
* $\beta<0$ iff a strict physical defeat exists.
* $\beta=0$ iff the target is globally optimal and has an additional equality law.
* $\beta>0$ iff the target is globally optimal with just W and D up to unitary.

Indeed every failure or extra zero of I has positive mass off A and can be rescaled to exterior mass one. Conversely a minimizer here has mass on E, where no model is supported. Use 72 to return to trace-four, then physical representatives. In the zero case any mass at trace zero would have a strictly positive self contribution and nonnegative interactions, contradicting global copositivity. Physical equality forces trace one. This is why we separate the two compact sets by a spectral thickness around the models. With the exact band and its open complement there need be no attained positive margin.

## 2. Elimination with a uniform site count

For a finite list B from A put $G=K_{BB}$, $u=K(B,\eta)$. Then
$$
 \boxed{F(\eta)=I(\eta)-\max_{B}\ u^T G^{-1} u,\qquad
 |B|\le619838,\quad G\succ0,\quad -G^{-1}u>0.}\tag{1}
$$
The empty choice contributes zero. Every included candidate is realized by the displayed **positive** added masses. This condition cannot be dropped. For the abstract table with bank diagonal one, exterior diagonal one and cross two, a signed response predicts $-3$ while the best positive addition gives one.

For completeness, minimize in $\alpha$ and set $\lambda=\eta+\alpha$. Its potential is nonnegative on A and zero on the support of the bank component. Signed changes of bounded density in that component show K is PSD on its support, by second variation and continuous approximation of atoms as in 220. Among positive measures on this support preserving the whole bank potential there, choose an extreme point. They all give the same optimum, since their differences have zero K square and zero pairing with $\lambda$. Thus they form a compact convex set by the mass bound. The empty response causes no problem.

On any open cap patch of 26 where products have nonnegative real spectrum, at most 100 bank sites can survive. Otherwise take 101 disjoint positive pieces on the patch. A nonzero combination preserving all 100 symmetric-square coordinates has nonpositive K square by 26 §2 and the additional negative trace square. Thus it has zero potential on the support by PSD. Varying both ways contradicts extremality. In trace-four coordinates $p/t+q/t\le 2\sqrt\epsilon$, $r/t\le\sqrt{5/2}+\sqrt\epsilon$. The ratio d of 26 therefore satisfies
$$
 d\ge\frac{2-10^{-12}}{2(\sqrt{5/2}+10^{-12})+10^{-12}},
 \qquad \sqrt{1-d^2}<.77459667 .
$$
The smallest positive exceeds the largest negative magnitude. The open patches cover the bank support. Integrating the overlap bound using the cap volume of 26 gives at most $\lfloor100/((1-.77459667)/2)^4\rfloor=619838$ sites. The resulting Gram table G must be positive definite, since a null vector would again allow variations preserving the potential in both directions. Stationarity yields the masses and (1). Only this selected response is asserted to be finite. No upper bound on the total exterior count follows.

## 3. A finite sign test with both parts free to move

Let $\beta_N$ be the minimum in §1 with at most N exterior sites. This minimum exists by the same compactness proof. To search for it take $1\le n\le N$ exterior sites, a response list B as in (1), $U=K(B,E_{\rm list})$, and
$$
 M=K_{E_{\rm list},E_{\rm list}}-U^T G^{-1} U.
$$
It suffices to minimize b on systems
$$
 Mp=b\mathbf1,\quad \mathbf1^T p=1,\quad p>0,\quad
 w=-G^{-1}Up>0,\qquad
 M\text{ positive definite on }\mathbf1^\perp. \tag{2}
$$
Every feasible system gives the value b for the actual positive measure with weights $(w,p)$. At a minimizer choose smallest total active count. The proof of (1) applies to secure the bound and positive definiteness of G, choosing a least-count response if needed. The full table is positive definite on changes with zero exterior sum. It is PSD there by two-sided perturbations. A null change would reach a proper face with the same value, since the first variation vanishes. Taking the bank change $-G^{-1}U$ times the exterior change gives the assertion on M. Stationarity gives the other equations. For fixed sites the bordered linear system is nonsingular. This eliminates both probability and response optimization. It is invalid to require $-G^{-1}U$ entrywise positive.

At this same minimizing system the potential is at least zero throughout A. For every exterior site i in the list and **every** $y\in E$ we also have
$$
 K(y,\lambda)\ \ge\ \beta_N-\tfrac12 p_i[K(y,y)+K(i,i)-2K(i,y)]. \tag{3}
$$
Replace the entire atom i by y and retain the current bank. This is still feasible at order N. The inequality follows by expansion. No freely optimized extra probe may be inserted as a new exterior label at this order. Equations (1)–(3) account for cancellation with a common response.

With $m=|B|+n$ one needs at most $m(m+1)/2$ actual pair tables and cubic arithmetic for the linear algebra at fixed sites, with quadratic dense storage. Over variable sites each finite minimum is real algebraic by finite real quantifier elimination, using characteristic coefficients and all four roots as in 72. These operation counts do not bound the bit cost of exact root comparisons or the expense of the search over sites.

## 4. Exterior-only error and its obstruction

For every N and also with the second term whenever $N\ge1818$,
$$
 0\le\beta_N-\beta\le \min\{2.72/N,\ 2080/N^{5/4}\}.\tag{4}
$$
For the first estimate sample the optimizing exterior law N times and keep the bank unchanged. The cross term is exact in expectation and 72 §2 bounds the self error. For the second, at an n-site exterior minimizer with $n>1818$ use the deletion of 117 §§2–3 **on its exterior weights only**. If fewer sites are active the difference to the preceding order is zero. Preserve total exterior mass and the 100 symmetric-square coordinates. The full first variation is already zero by (2), including the bank term, so the rank allowance is 101. The second variation is just the exterior K form. The bound of 117 gives
$$
 0\le\beta_{n-1}-\beta_n\le
 \frac{81}{64}\frac{272}{25}\sqrt{8\cdot101}\,(18\cdot101)^{1/4} n^{-9/4}
 <2600n^{-9/4}.
$$
Reoptimizing the bank can only improve the trial. The first estimate gives convergence, so summing by the integral bound proves (4). No bank cardinality or mass multiplies this error.

Thus a single negative finite level refutes the crossing. A finite level strictly exceeding its error proves the full theorem with classification, and such a level exists if the classification is true. However there is a **rigorous cost obstruction** to this particular sufficient test.

Translate every W vector by $h e_1$ in the same Clifford star, $h=\sqrt\epsilon$. Exactly the negative first axis has radius below $\sqrt2$ by h, hence belongs to E at the boundary. The other nine lie in A. Give the translated shapes equal masses in trace-four units. In compact units give them masses $(1+|v_i|^2)/(1+(\sqrt2-h)^2)$ so the exceptional mass is one. The unnormalized sum over all 100 ordered trace-four pairs has excess
$$
 140h^2+14h^4.
$$
Indeed the determinant baseline $.14\big(\sum_i(|v_i|^2-1)\big)^2$ increases by $28h^2+14h^4$. The diagonal hinges increase by $40h^2$, the 32 affected ordered orthogonal pairs each contribute $2h^2$, and the two ordered opposite first-axis pairs each contribute $4h^2$. All other off-diagonal hinges are zero. These are actual product prices. Hence
$$
 \beta_N\le\beta_1\le
 \frac{140h^2+14h^4}{(1+(\sqrt2-h)^2)^2}<16\epsilon .
$$
For **every $N\le10^{820}$**, both applicable errors in (4) exceed $16\epsilon$. Thus the sign cannot be certified by directly beating those uniform error bars at such a level. This is no lower bound on the complexity of other proofs. It isolates the need for a local error relative to the actual response, or a stronger exclusion enlarging the bank. The fixture has positive excess.

[check.py](check.py) checks the cap and deletion arithmetic, all translated products symbolically, and false signed-response controls. [Response.lean](Response.lean) checks four scalar steps. Compactness, support variation and the spectral arguments are written. Compare [94](../../population/scalar/README.md) and [117](../../partners/reduce/README.md) for the earlier marked finite approach. The new test eliminates the whole thick bank without a mark or distinguished probe and exhibits its own limitation.

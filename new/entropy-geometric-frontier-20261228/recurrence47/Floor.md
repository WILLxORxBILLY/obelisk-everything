# The crossing is the logarithmic centre of an extremal orbit

## The full minimum-length menu

Start from the actual [Reentry directions](../native/controls.py#L79-L108). Index P, Y, Z, Q and the two right cyclic shifts of Q by 0 through 5. They are supplied as reusable unit operands. Start at $B=K(P,Q)$, the [signed counted crossing](../complement/Geometry.md). Use one occurrence of the current $sB$ and ask for a new positive multiple of B. Write $r$ for the **actual** current radius. Test every product with $0<d\le r\le1$. We count one completed return as a step. Full observation of individual products is a different clock.

One gate cannot work since its output is perpendicular to its input and $[B,B]=-4/147$. For the same reason a side built first and used in the last gate cannot work. With two gates the only remaining shape is sequential, with sides i then j in either order at each gate. Even allowing repeated use of the current input at this cost adds nothing. A repeated-input first gate vanishes and a final one is perpendicular to B.

The [full census](menu.json) checks $6^2\cdot4=144$ ordered choices by direct signed multiplication. The last side must be P or Q, the only unit directions in the menu perpendicular to B. For each such j and each distinct i the [triple identity](../complement/Return.md) gives one positive script. Its multiplier is $k^2[i,j]$, equivalently eight times one minus the ordinary dot product of the **signed occurrence triples**. There are ten scripts. The four gains and their multiplicities are
$$
 b=8/21\ (2),\qquad a=128/21\ (2),\qquad
 c=8\ (4),\qquad e=200/21\ (2).
$$
The [intermediate squared radius ratios](menu.log) are $4/21$ for b and $292/21$ or $52/3$ for expansions. Each lies between one and the squared final multiplier. Consequently a script fits exactly when its final radius fits. The same statement holds with a maintained lower bound on radius, including the intermediate.

## A sharp all-size confinement theorem

Suppose the full return menu at every radius consists of a contraction $0<b<1$, the two smallest expansions $1<a<c$, and optional larger factors. All factors are legal whenever the final radius is at most one. Fix a positive integer n and put
$$
 w=a/c,\quad \ell=b^nw,\quad A=ab^n,\quad C=cb^n .
$$
Assume
$$
 b<w,\quad A<1<C,\quad a^2 b^{n-1}\ell>1,
 \qquad e\ell>1\quad\text{for each larger factor }e.
$$
Suppose $\theta=\log(1/A)/\log(C/A)$ is irrational. Then **the largest achievable lower bound on radius along an infinite path is $\ell$**, starting in $[w,1]$. At that bound every path from this band uses exactly n contractions and one expansion, repeated. The radius at those returns rotates on a log interval of length $\log(1/w)$. Its limiting occupation, and the occupation on every intermediate return band, is unique. Apart from one possible endpoint choice the scalar history is forced.

**Proof.** An infinite survivor above or at $\ell$ must expand infinitely often. A larger factor is impossible. Immediately after any expansion its radius is at least $a\ell$. The next n steps must contract by the penultimate inequality, since even just before the nth contraction the smallest expansion would exceed one. Another contraction is impossible because $b^{n+1}<\ell$. Thus every expansion must land at or above $w$ to survive those n contractions. The same reasoning holds initially on $[w,1]$ because $a\ell=Aw<w$. Write R for a radius in this top band. The next top value can only be $AR$ or $CR$. The first stays in $[w,1]$ exactly when $R\ge1/C$, the second exactly when $R\le1/C$, since $w/A=1/C$. Hence the equation on the quotient is
$$
  -\log R_{\rm next}\equiv -\log R+\log(1/A)\pmod{\log(1/w)} .
$$
Every point has a continuation. At a tie both endpoints give the same next top value. Irrational rotation visits each subinterval in its length proportion, as proved in [the occupation lemma](Width.md). Thus the infimum on the last contracted band is exactly $\ell$. A larger lower bound is impossible even from an arbitrary start. The proof derives the best floor. It does not require a process to optimize that floor.

## The exact Reentry answer

Here $n=2$, $w=16/21$, $\ell=1024/9261$, $A=8192/9261$ and $C=512/441$. The strict inequalities are [integer tests](menu.py). If $\theta$ were rational, some nonempty product of A and C would equal one, impossible from the numerator powers of two. Starting from $R_0=\sqrt{16/21}$ eliminates all boundary ties, since each radius is that irrational times a nonzero rational. Writing $L=\log(21/16)$ gives the exact empirical law over completed two-gate returns
$$
 \frac1{3L}\sum_{j=0}^2 {\bf1}_{[b^jw,b^j]}(r)\,\frac{dr}{r}.
$$
No distribution was used to produce it. The infinite histories meeting the sharp bound all give it. Its support is the orbit closure. The countable attained orbit itself has no stationary probability under advancing steps. Point masses would have to be transported along an infinite nonrepeating path. The interval law is invariant for the closed model, with a half-open endpoint convention giving a bijection.

In the top band the geometric mean of R is $\exp(-L/2)=\sqrt{16/21}$. **Its square is exactly the original counted crossing.** Neither the arithmetic mean nor the mean over all three bands gives this identity. Sampling only top visits is a declared section. These visits can equally be recognized by $r>b$ on the optimal orbit. A power of two in the numerator is also an exact obstruction to ever returning to this mean after the start.

A direct feedback implementation at the level of scale decisions uses just the wall. If 8 fits, use it. Otherwise use $128/21$ if it fits. Otherwise use $8/21$. The largest expansion never fits on this orbit. This rule follows on the surviving states from the optimum, even though an arbitrary admissible process can decline it. It needs actual readout of the relevant admission bits, or permission to attempt and roll back. The original primitive list gives no free read of a future compound product. Repeating b forever is a positive legal counterexample to unavoidable survival. Even nonvanishing alone allows a different law by using just b and 8 in their [two-factor band](Width.md), whose floor is $1/21$.

## Why precisely this crossing?

Vary the probe within the same signed first-product family $Q=(1-t,u,t-u)$, with Q unit, $u>t>0$ and $16t\le1$. Unit radius means $t-t^2+u(t-u)=0$. The same six directions give contraction $8t$, first two expansions $8(1-u)$ and 8, then $8(1-t+u)$. Indeed $u=(t+\sqrt{4t-3t^2})/2$ is less than $1/3$ on this interval, and the first expansion is above $2k$, bounding all intermediate radii. The input angles separate the three axis pairs, and the final side is again P or Q. Whenever the confinement theorem applies, the squared top geometric mean is $1-u$. The squared first radius is $16t$. Equality would require $u=1-16t$. Substitution gives
$$
                (21t-1)(13t-1)=0 .
$$
Only $t=1/21$ fits the wall. Thus the recovered directions solve an independent self-consistency equation within this family. This does not force that equation as a physical law, nor does it claim uniqueness outside the family or beyond the specified menu.

## A falsifier when longer preparation is permitted

With a stored side from [four-direction density](Reach.md), choose a unit-direction approximation on a tangent plane. More precisely, the attained tangent rays and scales are dense on $P^\perp$. For target B use last side P and choose as first side X a generated expression. The resulting multiplier is $k^2|[X,P]|$, which vanishes if X is on that same tangent. Use $Y^\perp$ instead. It contains small positive multiples of Y giving multipliers arbitrarily close to one on either side. Their first intermediates are strictly inside the wall even at $r=1$, by $2k/8<1$ with a sufficiently small perturbation. Nonzero depth holds since Y and B have distinct spatial axes. Order the products positively. Hence one can choose two fixed generated sides with gains just below and above one. The [two-factor construction](Width.md) then has floor arbitrarily close to one after reaching the band. This can start at B by expanding until first entering that band. The infimum including the initial radius can therefore equal that initial radius. The supremum of the eventual lower bound is one. A fixed finite list of such rational multipliers cannot preserve one forever. This is why charging only the two dependent gates while granting prepared sides for free would change the answer.

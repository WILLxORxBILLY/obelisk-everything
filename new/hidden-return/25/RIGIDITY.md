## 25.9 · What two classical states can do

**Rigidity theorem.** Every optimal two-state classical device satisfies $z(A)=0$ and in fact the A update fixes zero in signed read coordinates. If A is nonconstant, both updates fix zero and commute. In particular, any such device distinguishing AB from BA must erase its whole input distribution on A.

The two-state read must be nonconstant by 25.8. Thus $z$ identifies the distribution on the two states. Each letter induces an affine map $F_i$ on an interval with slope of magnitude at most one. Equality means a permutation, excluded by the return penalty. Both are strict contractions. Let $I$ be the closed interval hull of subsequential limits of $z(w)$ as lengths tend to infinity. It is forward invariant.

Every point of $I$ is nonpositive. Prepending $A^n$ before any word of length $n$ changes the resulting forecast by at most the interval diameter times the largest absolute slope to the power $n$. It multiplies the target signal by $u^n$, since $Ue=e$. Use the upper strip bound. Conversely the returning words of 25.5 force zero into $I$. Write $I=[-h,0]$.

If $h=0$, both maps fix zero. Otherwise the returning words end in AA. By taking limits just before this suffix we get $0\in F_A^2(I)$. This map is nondecreasing and preserves the interval. Hence $F_A^2(0)=0$. A strict affine contraction cannot have a nontrivial two-cycle, so $F_A(0)=0$. A negative slope is impossible when $h>0$, since it would send $-h$ above zero.

This argument uses the long positive and negative tests on the same stationary device. No assumption about its prepared distribution at an unknown cut is needed.

<!-- page -->

## 25.10 · The order price and its exact range

Suppose $h>0$ and the slope of A is positive. The reverse suffix starts AABA. Hence $0\in F_A^2 F_B F_A(I)$. Injectivity implies $0\in F_B F_A(I)$. Since $F_A(I)$ omits $-h$, a decreasing B cannot reach zero there while mapping $I$ into itself. A nondecreasing B must fix zero. Thus both maps fix zero. Uniform contraction would then force $h=0$, a contradiction. This proves the rigidity theorem.

Write $D=q(BA)-q(AB)$. In the noncommuting case A is constant zero, so $8D=-F_B(0)$. This is nonnegative by invariance of $I$. Take high returning words ending in A. Appending B multiplies their target signal by $b$ while giving the same forecast as AB. Passing to the lower strip bound gives
$$
                  0\le D\le C(1-b)/8 .
$$
Both endpoints and every intermediate value occur. Take $z_0=1-C/2$ so the initial read is exact. For $0\le d\le C$ use
$$
                 F_A(z)=0,\qquad F_B(z)=b z-d(1-b).
$$
The physical classical states have coordinates $-d,z_0$. For an input vertex $z$, use probability $(F_i(z)+d)/(z_0+d)$ of the high vertex. Both maps preserve this interval. Read at each vertex with probability $m+z/8$. These are uniformly interior and the diagonal channel implementation is valid.

In this construction $D=d(1-b)/8$. Even the actual two-letter contrast $ub/8$ can be matched by $d=ub/(1-b)<C$ using the certified intervals. Matching this contrast does not make the individual forecasts exact.

<!-- page -->

## 25.11 · All-word guarantee and calibration

On $B^j$ the order construction gives $z=b^j z_0-d(1-b^j)$ and $a_w=b^j$. The upper bound follows from $z_0\le1$. For the lower one use $1-z_0\le C$ and $d\le C$. On a word with a last A followed by $j$ B's we have
$$
              z=-d(1-b^j),\qquad 0<a_w<C b^j .
$$
This also lies in the strip, proving sharpness of the entire order range. Both prices concern the first move in each round. They do not compound as a constant bound on long joint distributions.

**A numerical resource.** Exact calibration is substantive. The midpoint $m$ is irrational. If $C$ were rational then $r(1-r)=1/C-1$ would make the irrational $r$ quadratic. Its simple continued fraction would be eventually periodic by Lagrange's theorem. The slope string under $x\mapsto x/(1+x)$ and $x\mapsto1+x$ would then be eventually periodic too. Indeed successive inverse B steps above one subtract one, and inverse A steps below one subtract one from the reciprocal. The resulting alternating run lengths are the continued fraction digits, apart from the initial convention. The actual string $L$ has irrational B frequency $\gamma$. Contradiction.

The unique stationary distribution of the A update in any two-state classical optimum yields $m$ by 25.9. Rational transition and read entries would give a rational stationary forecast. Consequently no entirely rational two-state classical device attains the value. This is an arithmetic restriction separate from the finite real-parameter dimension. We do not infer impossibility in arbitrary higher rational dimensions.

A stronger one-bit implementation that is globally monotone has to read exactly $m$ after the first blank by 25.8. Rounding that constant by any signed error $\eta$ raises its tail supremum to exactly $E+|\eta|$.

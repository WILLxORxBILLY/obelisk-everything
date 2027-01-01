# What the proof checker establishes

Run `bash replay.sh | diff -u lean.log -` here with Lean 4.36.0 and MATHLIB pointing to a prepared Mathlib checkout at fc4f59e577feb1a4956671bc04ac18aaaf8cd842. The [driver](replay.sh) checks all 40 explicit theorem statements, treats warnings as errors, lists the axioms of each and rejects placeholders and compiler shortcuts. The [record](lean.log) includes hashes.

## Real coefficients

[Cross.lean](Cross.lean) proves the signed determinant formula, scale equation and exact criterion for every nonzero middle. Align the middle with $(d,r,0)$ for $r>0$. The two incident results have the form $(u,du/r,p)$ and $(v,dv/r,q)$. Their separate cap conditions and $k(pv-uq)=r$ test exact return. The disk calculation includes the missing orientation and exterior conditions and shows that return to a disk target fails strict positive depth. The separate `witness` identity proves the proposed two-use return $K(K(A,B),C)=B$ with $B=(tr,r,0)$, $A=(ay,-ah,ay)$ and $C=(v,tv,-v)$ under $k^2a(2y+th)v=1$. Construction and permission to use these factors are separate obligations.

For unit triples the cap is derived algebraically. The gain bound for the two fitted incident arcs holds at all $k\ge1$ with $4k^2m^2=4k^2-1$ and $m\ge0$. Both the raw and counted constants are checked. The hypotheses concern incident unit arcs before any rescaling.

## Arbitrary generated routes

[Dyadic.lean](Dyadic.lean) derives odd common denominator after cancellation for every rational unit point. Work inside the real ring of $(a+b\sqrt3)/d$ with integer coefficients and odd denominator. Write level $j$ when every coordinate is $2^j$ times a member of this ring. Both coefficients lie at scalar level two. A cross on levels $m,n$ gives level $2+m+n$. There is no fixed upper bound on tree size.

Select one occurrence of a generated input and follow any path of $n$ uses into a later expression. Every other input may be any generated tree, including another copy of the selected input. Node coefficients may vary within scalar level two. Even if every cap test is dropped, `route_cost` raises the guaranteed level by $2n$. Exact equality after a positive number of uses forces all levels by induction. To show only zero survives, divisibility by two forces both numerators even by squaring a relation $u+v\sqrt3=0$ and reducing modulo four. Repeated halving gives descent on $|a|+|b|$. Thus `exact_return_zero`, `no_legal_cycle` and `no_middle` forbid exact nonzero return, including nonlinear reuse. They say nothing against approximate return, projective agreement or a different operation. The formal result depends on rational unit leaves and the unnormalized cross. A generated route is algebraic containment, with no automatic actuation, incidence permission or law of weights.

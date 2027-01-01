# What the proof checker establishes

Run `bash replay.sh | diff -u lean.log -` here with Lean 4.36.0 and MATHLIB pointing to a prepared Mathlib checkout at fc4f59e577feb1a4956671bc04ac18aaaf8cd842. The [driver](replay.sh) checks all 46 explicit theorem statements, treats warnings as errors, lists the axioms of each and rejects placeholders and compiler shortcuts. The [record](lean.log) includes hashes.

## Real coefficients

[Cross.lean](Cross.lean) proves the signed determinant formula, scale equation and exact criterion for every nonzero middle. Align the middle with $(d,r,0)$ for $r>0$. The two incident results have the form $(u,du/r,p)$ and $(v,dv/r,q)$. Their separate cap conditions and $k(pv-uq)=r$ test exact return. The disk calculation includes the missing orientation and exterior conditions and shows that return to a disk target fails strict positive depth. The separate `witness` identity proves the proposed one-use return with two gates $K(K(A,B),C)=B$ with $B=(tr,r,0)$, $A=(ay,-ah,ay)$ and $C=(v,tv,-v)$ under $k^2a(2y+th)v=1$. Construction and permission to use these factors are separate obligations.

The proofs also check the one-use projection and its repair equivalence, the gain functional for the two wirings, squaring under repetition, injectivity for positive gains and the two-shift covariance expansion in [the alignment theorem](../Alignment.md).

For unit triples the cap is derived algebraically. The gain bound for the two fitted incident arcs holds at all $k\ge1$ with $4k^2m^2=4k^2-1$ and $m\ge0$. Both the raw and counted constants are checked. The hypotheses concern incident unit arcs before any rescaling.

## Arbitrary generated routes

[Dyadic.lean](Dyadic.lean) derives odd common denominator after cancellation for every rational unit point. Work inside the real ring of $(a+b\sqrt3)/d$ with integer coefficients and odd denominator. Write level $j$ when every coordinate is $2^j$ times a member of this ring. Both coefficients lie at scalar level two. A cross on levels $m,n$ gives level $2+m+n$. There is no fixed upper bound on tree size.

Select one occurrence of a generated input and follow any path of $n$ uses into a later expression. Every other input may be any generated tree, including another copy of the selected input. Node coefficients may vary within scalar level two. Even if every cap test is dropped, `route_cost` raises the guaranteed level by $2n$. Exact equality after a positive number of uses forces all levels by induction. To show only zero survives, divisibility by two forces both numerators even by squaring a relation $u+v\sqrt3=0$ and reducing modulo four. Repeated halving gives descent on $|a|+|b|$. Thus `exact_return_zero`, `no_legal_cycle` and `no_middle` forbid exact nonzero return, including nonlinear reuse. They say nothing against approximate return, projective agreement or a different operation. The formal result depends on rational unit leaves and the unnormalized cross. A generated route is algebraic containment, with no automatic actuation, incidence permission or law of weights.

## Written extension to the signed counted inputs

The obstruction also covers **mixed rational leaf conventions**, which is essential for the literal $16/21$ crossing. For a rational signed unit-rim triple write $(a,b,c)/D$ in lowest common terms. Unit depth and radius give $a+b+c=D$ and $ab+bc+ca=0$. If $D$ were even there would be zero or two odd numerators. The first contradicts reduction and the second contradicts the pair sum modulo two. Thus $D$ is odd.

The Cartesian chart of this input may contain halves. Apply the level argument to **twice** each coefficient vector, a bookkeeping device only. The initial level is at least zero in both leaf conventions. Now $2K_k(A,B)=K_{k/2}(2A,2B)$ and $k/2$ has level one. Each dependency edge raises the guaranteed level by at least one. The same descent rules out a nonzero exact return in any positive number of products. This extension uses the formally checked vanishing lemma. The odd denominator argument here and the modified induction are written proofs. Arbitrary rational *interior* supplies need not meet this hypothesis.

## The obstruction has zero separation

Fix the three-direction construction in [the source analysis](../Source.md). Keep B fixed and move A and C through nearby rational Cartesian unit points, dense by rational half-angle parameters. D stays strict, X stays a positive multiple of B, and both incident products keep their strict cap margins. The closing result stays a positive multiple of X. In a fixed such bank write it as $mX$. Then $m\ne1$ by descent, but $m$ tends to one. With A and C fixed, $j$ repeated double returns have relative scale $m^{2^j-1}$ by bilinearity. Every finite horizon remains legal for sufficiently close inputs. This also gives an exact tolerance test for all those scales, $|\log m|\le\epsilon/(2^j-1)$ for worst absolute log error at most $\epsilon$, $j\ge1$. Check the intermediate radii separately. The limit uses a sequence of banks. No finite rational bank gains equality by waiting.

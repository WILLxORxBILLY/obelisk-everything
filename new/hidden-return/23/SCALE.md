## 23.22 · Checking the raw return

The [Fork passage](source/Fork.md) omits G00621 and the linked coordinate bytes. We independently reconstruct one balanced bank. We do not identify it as the lost roster. Adopt coefficient coordinates for a quadratic form
$$
        (a,h,c)=(d+x,-2z,d-x).
$$
Substitution into `crossA`, `crossH`, `crossC` in the archived `SharedPorts.lean` gives
$$
        K((d,x,z),(e,u,v))=4(zu-xv,\ ze-dv,\ du-xe).
$$
This is a coefficient calculation. Continued evaluation on these triples, the rim $d=1$, the cylinder $x^2+z^2\le1$ and the positive-depth test are supplied as in the reconstruction.

Choose clockwise orientation. On the unit rim an oriented gap $\theta$ has depth $4\sin\theta$ and radius $8\sin(\theta/2)$. Admissibility is exactly $0<\theta\le\alpha=2\arcsin(1/8)$, or $zu-xv>0$ and $32(xu+zv)\ge31$. We take thirteen rational half-angle parameters from [the code](shift.py), apply the parametrization $((1-t^2)/(1+t^2),-2t/(1+t^2))$ and then the four quarter rotations. The resulting 52 sites balance by antipodes. All 2,704 ordered tests give precisely the two clockwise successors per site.

Every bijective choice on this support has constant shift. For target $j$, exactly one of the predecessor using step one and the second predecessor using step two must arrive, so their step-one indicators agree. The same equation for weights under balanced incoming and outgoing marginals gives one common mixing parameter. It does not decide whether a choice is retained on the next round. The [native example](native/Shift.obl) proves the displacement-three test on the four ordered possibilities.

<!-- page -->

## 23.23 · The missing gain and an infinite-rank witness

Direct expansion gives $K(K(A,B),K(B,C))=-64\det(A,B,C)B$. For consecutive clockwise unit sites with gaps $a,b$ the multiplier is
$$
             g=64(\sin a+\sin b-\sin(a+b)).
$$
Its partial derivatives are positive in the displayed cap because $a+b\le2\alpha<\pi$. Its sharp upper bound is $128\sin\alpha(1-\cos\alpha)=\sqrt{63}/8$. This endpoint is for continuous gaps. All 208 routed triples of our rational bank pass the strict squared bound. The first-level crosses meet the cylinder test and scaling the middle site by $0<s\le1$ multiplies them by $s$. The double cross returns $g s^2 B$. Repeated use assumes fixed neighbors, authorization to retain and use the products, and no compensating gain or normalization.

**Rank obstruction.** Start at scale one, then $s_j=g^{2^j-1}$. If only the direction returns, one state suffices for that direction. If a supplied nonsharp binary read instead exposes $p_j=1/4+s_j/2$, no finite linear, finite classical stochastic or finite-dimensional stationary quantum device gives this wait/read law. For every $m$ the scale Hankel minor is
$$
         [s_{i+j}]_{0\le i,j<m}=g^{-1}[(g^{2^i})^{2^j}]_{i,j}.
$$
It is nonsingular. A polynomial with at most $m$ nonzero monomials has at most $m-1$ distinct positive roots, by dividing out the lowest power, differentiating and applying Rolle's theorem inductively. The evaluation nodes here are distinct and positive. Even through wait $2m-2$, the empty answer and these $m$ read columns span at least $m$ dimensions because they linearly recover this minor. Thus the open quantum dimension there is at least $\lceil\sqrt m\rceil$. The read law is a diagnostic assumption. It is not derived from the cross.

<!-- page -->

## 23.24 · Three independent backreactions

A deterministic alternative exposes a service permission exactly when $s_j\ge\tau$, $0<\tau\le1$. Let $b$ be the first index with $g^{2^b-1}<\tau$. Under always-admitted wait, a nondisturbing permission query and optional restart at one, there are exactly $b+1$ future states. All dates from $b$ on agree. Any two earlier dates have distinct times to denial. Restart merges them and needs an account of lost distinctions for reversible use. The exact real decay, a countdown and a constant direction therefore belong to different continuation kernels.

For a general separation fix a common interface emitting a menu, allowing a named command even after refusal and exposing a separate raw comparison as a diagnostic when requested. Use three flags.

* A. A reporting write changes a subsequent permission. A two-position latch toggles on the write. The gated offer tests its value and idles on refusal.
* B. A designated repair merges two distinguishable damaged inputs. Use a readable binary mark. Repair sets it to zero. Recoverability requires an additional distinction somewhere.
* C. The designated raw return strictly loses nonzero scale. Use the preceding capped return with fixed neighbors. For the inactive control use the identity command.

Take the independent product, replacing each inactive operation by identity with the same request name. Read the mark and latch directly. On the scale factor one may use the finite predicate $s=1$ or the scale-sensitive law above. All eight combinations of A, B and C occur. The named repair acts only on the mark. The raw return is injective on positive scales even though its magnitude contracts. The latch toggle is bijective and can change eligibility without loss of information. These controls separate the three statements of [Algorithm §1.14](source/Protocol.md) without imposing physical identification of their domains. The inactive return is a control operation, not a claim that the prescribed raw double cross can sustain itself.

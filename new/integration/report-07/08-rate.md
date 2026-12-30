# 08 · Exact unrestricted rate at double exponential precision

## Theorem 6

Use the **original** ten vertices, worst-case terminal accuracy and natural logs of 01. If $r/T\to c\in[0,\infty)$, then
$$
 \boxed{\quad\lim\frac{\ln D_Q}{T}=
 \mathcal R(c)=\min\left\{\ln(4/3),\ \inf_{s\ge1}\,[sc+\ln(1+p_s^s)]\right\},\qquad
 1+p_s^s=2(1-p_s)^s.\quad}
$$
There is a unique $p_s\in(0,1/2)$ by strict monotonicity and the endpoint signs. Write $g(s)=\ln(1+p_s^s)$ for $s\ge1$ and $g(s)=\ln(4/3)$ for $0\le s\le1$. The formula is equivalently the infimum of $sc+g(s)$ over $s\ge0$. In particular the exact **exponential rate** starts precisely at
$$
 c_*=\max_{s\ge1}\frac{\ln(4/3)-g(s)}s .
$$
The maximum exists by continuity, positivity somewhere and decay to zero. Section 10 encloses it. The logarithmic asymptotic here does not assert a constant dimension prefactor. Section 07 still gives that stronger conclusion at higher precision. The case $c=0$ follows also from 01. At $r/T\to\infty$ use 07. Irregular schedules obey $\ln D_Q/T=\mathcal R(r/T)+o(1)$ by subsequences and continuity, with the same tolerance ceiling as 01.

### Upper bound by sharing slots across letters

Fix $s\ge1$, $p=p_s$, $q=1-p$, and first take $c>0$. In 02 use $F(H)=H^q$ while $v=-\ln H>T^3$. The three outgoing precisions in $v$ units are
$$
 v,\qquad v_{\rm mark}\le pv+\ln(8T),\qquad qv.
$$
These follow from 02 with fixed $p$. Here the first two are simultaneous in the reset image. The last comes from the opposed pair in a legal gate. Fictitious side vectors at exit have $v_0=2L+\ln4$. The physical exit still writes only the left vector. This convention never supplies a side test.

**Rounding a pair into a common slot.** A pair with separation $h$ can be mapped to a slot with any smaller separation $h'$ by assigning the two images
$$
 \sqrt{(1-h)/(1-h')}\,\Psi'_{s',j}
 \ \oplus\ \sqrt{(h-h')/(1-h')}\,e_{s'},\qquad s'=0,1 .
$$
The $\Psi'$ vectors have the required fixed-position overlap $1-h'$. The two orthogonal $e_{s'}$ are fresh, side-specific directions kept in memory. The inner product is $1-h$. These extra directions need only be copied forever, since the side determines the answer at every demand. Use disjoint ones for different simultaneous inputs of the same letter. This is a linear isometry on a two-vector span, including when the signals are very close. A larger $v$ at the same layer gives a smaller $h'$. No trace or disposal occurs at this rounding.

For one exit time use two identical lists of slots per layer, **one list per bank**, each slot using the four-dimensional position code of 02. No extra copy per position is required. At exit one slot per bank of precision $v_0$ suffices. Keep only slots above $T^3$ in these lists. For a target bank, a reset asks for the list of main and marked precisions of that bank. A gate asks for the list of gate precisions from **both** banks. For each letter separately sort the requested values in decreasing order. Allocate a single target list by the pointwise maximum of the two sorted lists with zero padding. Each letter maps its own requests in order, using the rounding just proved. The specified new position is fixed by the letter. The two summands of a reset have distinct slots. At a gate only the legal two-vector span is mapped. The unused complement is completed later. Different letters impose no mutual orthogonality. Hence the pointwise maximum is sufficient, whereas adding the two lists would give the wrong exponent.

When an outgoing precision falls to $T^3$ or below, give that request a separate continuation from 02 on the remaining layers. The bounds with $p=1/4$ give $\exp(o(T))$ dimensions per such request, uniformly, because $\ln v=O(\ln T)$ at its start, or the pair can freeze at once. It starts with the known bank and the requested position in the comparison code. Frozen directions, continuations and new rounding directions are disjoint from all earlier ones. Layer and exit indices and their polynomial overhead are counted. As in 02 this constructs one unitary per letter and one terminal channel. Every compared sector gives the required exact answer. The one initial discrepancy at exit incurs at most $\varepsilon$.

Let $N_t(u)$ count the slots in one list with $v\ge u$. For $u>T^3$ it satisfies
$$
 N_{t+1}(u)\le\max\{N_t(u)+N_t((u-\ln(8T))/p),\ 2N_t(u/q)\}.
$$
With time counted from exit, induction gives
$$
 N_t(u)\le (v_0/u)^s
 \left[\max\{1+(p/(1-\ln(8T)/T^3))^s,2q^s\}\right]^t .
$$
One can take the limit down to the cutoff to bound the entire list. Every slot makes only constantly many new requests per letter. Summing all layers, side spaces and continuations gives $\ln D_Q/T\le sc+g(s)+o(1)$. The exact allocation supplies the constant branch. Taking the infimum proves achievability.

### Why the converse needs more than a single determinant

A single determinant measures total log precision. A higher moment alone can charge too much for a few arbitrarily accurate directions. In [09](09-converse.md) we simultaneously bound every **interval** of log precisions. An interval starting at $a$ for the reset and one starting at $b$ for the gate pay for an extra interval starting at $a+b$. This is the dual of the two scaled requests $pv,qv$. Selecting the intervals by the heights of two densities deals with the change from interior growth to the exact plateau. This argument uses no internal measurement requirement.

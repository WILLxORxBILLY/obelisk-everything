# The first stationary stock and an invisible handoff

Number the cuts from zero just after startup. Fix the exact six initial inputs. Allow the [Report 50](../present50/Null.md) per-hit errors in log to base $\sqrt2$, at most $e=10^{-7}$ in magnitude, intact storage, and the specified reset. No extra initial uncertainty. A cut refers to the ordered null stock alone. The payload, controller and occurrence identities are distinct.

**Theorem.** With zero error no two distinct cuts agree. With the allowed errors the earliest possible *consecutive* equal cuts are 6 and 7, and all later stocks can stay identical while every call continues. The two frames can do so simultaneously.

## Proof by a residue of the signed product

Use $h=\log_{\sqrt2}(\sqrt8\, r)$ for nulls and $\log_{\sqrt2}(2r)$ for tangents. Exponents add under the three reset products with an extra one for tangent times tangent. A high tree contains two extra ones and a low tree none. Each uses seven leaves in multiplicities 3,2,2, cyclically, and the same m low leaves. Thus if lows are two below highs and the new errors vanish,
$$
 h'_i=h_i+2\sum_j h_j+2-2m_i,\qquad l'_i=h'_i-2.
$$
At startup the common high is $h_0=\log_2(8(17179869184/37822859361)^2)$. Its argument is rational with an odd prime in the reduced denominator. A rational log to base two of a rational would have to be integral by prime exponents. Thus $h_0$ is irrational. Every slot at cut t lies in $7^t h_0+2\mathbb Z$ at zero error, ruling out any repeat. Moreover even an eventually periodic program of m vectors cannot keep a bounded stock forever at zero error. Summing the three updates gives a scalar recursion of slope seven with integer offsets. Its only bounded tail under periodic offsets starts rational, whereas every finite sum here has irrational part $3\cdot7^t h_0$. An autonomous finite control with no data-dependent branching or changing external input therefore fails even in this ideal case.

With errors, each leaf at startup differs from its nominal value by at most $22e$ including propagated errors. Unfolding the actual chosen trees gives distance from that residue class at most $(23\cdot7^t-1)e$ per slot, counting $7^t$ leaves and $7^t-1$ new contacts. No independence is needed. Consecutive equality requires
$$
 {\rm dist}(6\cdot 7^t h_0,2\mathbb Z)\le (184\cdot7^t-2)e .
$$
The [rational enclosures](return.json) disprove this for $t=0,\ldots,5$. At five the left exceeds .82323 against .3092486. Bounds use the first 40 odd terms of twice the inverse hyperbolic tangent series at $(a-1)/(a+1)$ with a geometric remainder for each log, as in [walk](../present50/walk.py).

Now use zero errors on the shared startup preparation, then the same error
$$
 \delta=(85051/117649-h_0)/6
$$
on each of the six products **in each** startup tree. It lies between $5.6042$ and $5.6043$ times $10^{-8}$, within budget. All later errors vanish. This is an admissible witness, with no assumption that a controller can set the error. Every slot is now congruent to $7^t\cdot85051/7^6$ modulo two. At six all highs must be 1, the only odd integer in $[-.10,1.97]$. Lows are $-1$. The same argument repeats indefinitely. The radii are exactly $1/2,1/4$. The Q rotation commutes with K and has the same startup. [Replay](return51.py) runs the original controller on an integer grid with denominator $10^{24}7^6$, including the wall equalities. Both fresh outputs and old operands are simultaneously available under nonconsuming double buffering. Substitution at the stock handoff itself can therefore escape every value test even when all fresh outputs were produced. Repeating such substitutions indefinitely would violate a finite retirement promise. One ambiguous read suffices.

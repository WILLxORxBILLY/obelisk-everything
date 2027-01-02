# An indefinitely renewed high on the crossing ray

Continue [the cap controller](Walk.md), measuring exponents to base $\sqrt2$ with individual contact errors at most $e=10^{-7}$. Use the P stock on entry to a generation while the increments it produced remain available. The following conditioning uses separate scratch.

## Two controlled axes from the same measured products

Let X lie on the actual $B_0=(18,2,-2)/21$ and Y,Z on the second and third coordinate axes. Produce pairs on Y,Z whose high and low null exponents obey
$$
 -.48\le h_i\le1.98,\quad -.20\le h_Y+h_Z\le2.012,\quad
                |l_i-h_i+2|<.00005 .
$$

Put $s=h_Y+h_Z-2$ at entry. The estimate $\sigma=\hat u+2b-2$ has error below .0008 by $51(6/500000+27e)+13e<.0008$. If $\sigma\le.010$, keep both pairs. Otherwise both-high certainly overflowed. Retain the one-low tangent and make the two-low tangent. Their exponents are respectively s and $s-2$ within $13e,25e$. Write $a=\sigma-.001$, $b'=\sigma+.001$. Now $a>.009$ and $b'\le1.942$. Effective increments on either slot lie in $[a,b']$ and $[a-2,b'-2]$ respectively.

Add the negative increment to both slots of the axis with larger estimated high, updating its estimate by $b'-2$. Start with the .002 estimates, choosing the larger anew each time. Repeat
$$
 n=\lceil b'/(2-b')\rceil\le34
$$
times. True final sum lies between $2+b'+n(b'-2)-.002(n+1)$ and $2+b'+n(b'-2)\le2$. The lower endpoint exceeds $-.08$ by minimality. At step j starting at zero the selected true value is at least half the current sum minus $.002+.002j$, by the accumulated error bound. For $n\ge2$ we have $b'>1$. The pre-step sum exceeds $2-.002n$, so the post-step high exceeds $-.11$. For $n=1$ it exceeds $-1+1.5a-.002>-.989$. For $\sigma>.38$ it already exceeds $-.44$. All lows stay above $-3$ since the common increments change each gap by at most $2e$ per step.

For $.010<\sigma\le.38$, $n=1$. Raise that same reduced pair by $\lceil .56/a\rceil\le63$ positive additions. The rise lies between .56 and $.56+.381+.002(63)<1.07$. Before this rise the reduced high was at most $1.97+.381-2=.351$ and the sum at most .762. This proves the required component and sum bounds. At most 64 paired additions change the gap by at most $128e$ beyond the initial $12e$. All decisions use rational counts, never true exponents.

## Returning the direction while replacing both operands

At entry keep X with radius $x\in[.499,1]$ and a mate within .001 log units of half. Start with the [Report 48](../floor48/rail.py) even top and middle. The 39-hit startup has fewer than 100 unfolded products per expression with ample slack by [exact replay](diamond.py). Use cyclic copies for the other two even phases.

Combine X with Y to obtain U, X with Z to obtain V and U with V to return, always in the positive order. The [determinant identity](../recurrence47/lean/Section.lean) gives a positive multiple of X. With y,z the two conditioned high radii, the nominal radii are
$$
          u_*=\alpha xy,\quad v_*=\beta xz,\quad
          w_*=\gamma u_*v_*=\kappa x^2yz .
$$
[Literal K](diamond.py) gives $3.72<\alpha<3.74$, $4.16<\beta<4.17$, $2.024<\gamma<2.025$ and $31.42<\kappa<31.43$. Both intermediate directions satisfy the cone test. From the axis bounds, $u_*,v_*\in(.55,3)$ and $w_*<7.91$. The actual multipliers relative to these values with indicated binary shifts lie between .999 and 1.001 since at most $.0021+3e$ log units accumulate.

On each side use levels 0, 1, 2 respectively made from high-high, low X with high axis, low X with low axis. Find the first fit on each side. Both fit by level two. Each first fit exceeds .499 by the initial lower bound or the preceding overflow and adjacent ratio. Combine them. On overflow increase one nonmaximal level by one and retry. Each new side fits and even at level two exceeds $.55(.999)/4>1/8$. A combined hit must occur by total level three since $7.91(1.001)<8$. A successful first combination exceeds $2.024(.499)^2(.999)>.499$. After overflow the next product exceeds $.999/(2\cdot1.001)>.499$. Thus the new high is in range.

At least one side is below level two. On that side **replace only the axis by its mate** and combine with the unchanged other side. This also fits with the same intermediate floor. The new X mate differs from half by at most $.00005+4e$ in log units. Crucially the old X operands and their errors are identical between these two returns. Otherwise inherited errors could accumulate.

Six intermediate attempts, four combinations and two mate operations suffice after conditioning, which costs at most 129 attempts including the two-low tangent. This gives 423 attempts for the three highs. Both X operands retire after making the next pair. [Moving service](Payload.md) uses these products on an actual payload.

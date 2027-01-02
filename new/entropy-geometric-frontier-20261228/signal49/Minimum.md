# The exact cost of sustaining six phases

Use the original six rays and ordered K with its refusal wall. After exact setup each candidate can acquire a separate unknown gain before the cap decision. Require every successful product to have $1/8<r\le1$. Require products of unbounded dependency depth on every disturbance sequence. The stronger task serves arbitrary right roles on a moving left payload. Programs need addressed operands, nonconsuming reads, intact refusals and actual initiation.

An operand survives as long as any move, copy, snapshot or exact stored version remains available. A new K result is a new operand. Work and live populations at finite prefixes are finite. Count as permanent the operands that never retire on that execution. Identities can be chosen adaptively. No fresh leaves or normalization are available.

**The exact worst-case minimum is two.** Even with perfect sensing and unlimited temporary storage one cannot guarantee at most one permanent operand. With at most two, some execution must retain two on the same ray at unequal scales or on opposite rays at nonreciprocal relative scales. Two specific [opposite references](Antipode.md) suffice for moving payloads. Two [same-ray references](Same.md) sustain a continually replaced six-phase stock. The positive results use the gain interval $[199/200,201/200]$ under a stated storage contract. The lower bound holds for any positive floor and any gain interval containing $[e^{-E},e^E]$, $E>0$.

## A grid that follows a changing choice of reference

Put $t=\sqrt{27/28}$, $R_e=(32t)^{-1/3}$ and $R_o=4t R_e^2$. In relative log radii $x=\log(r/R_i)$ a match on phases $i,i-2$ gives $x_1+x_2+\delta$ at $i-1$, $|\delta|\le E$, by [direct K](../floor48/Floor.md). All usable coordinates satisfy $|x|\le C$ for finite positive C. No coordinate change acts on an operand.

All assignments respecting the sum are exactly the gauges
$$
                 g=(u,v,v-u,-u,-v,u-v).
$$
Two adjacent entries solve the recurrence. Any two nonparallel rows have determinant $\pm1$. All other rows have coefficients in $0,\pm1$ in that basis. A list extends to a gauge iff duplicates agree, opposites negate and all coordinates obey the equations against two independent present rows if present. With only one axis, complete by taking a missing independent coordinate zero.

Fix the service policy. Use grids $g_i+W\mathbb Z$. Each actual operand x has a designated grid point y, its shadow. Grid membership implies all those equations modulo W. In particular if $W>3(C+E/4)$, shadows bounded by $C+E/4$ extend exactly to one gauge, since every residual is an integer multiple of W and has magnitude below W.

Start at zero gauge, $W=E/2$. Assign nearest shadows, breaking ties oppositely for opposite rays. Place each new candidate at the sum of its parents' shadows. The single required log error is at most $E/2$. Apply the usual cap. Every new operand is aligned exactly. End an epoch when at most two operands from its initial population remain and their actual logs extend to a gauge. If this never happens, the finite initial list eventually stops losing operands. Its permanent remainder has size at least three or contains an incompatible pair, proving the lower bound. An epoch may have zero length.

At every such boundary the only nonexact shadows belong to surviving old operands. Their shadows extend to a gauge h. For independent phases this is automatic. At the first boundary compatible parallel values round compatibly. Thereafter $W>E/2$, so compatible values with shadow errors at most $E/4$ have compatible shadows by uniqueness modulo W. Choose $|h_i|\le 2(C+E/4)$ by the row formulas. For no survivors take zero. Set
$$
 \rho=1+\frac{E}{16(C+E)},\qquad W'=\rho W,\qquad g'=\rho g+(1-\rho)h .
$$
Replace the shadow by $y'=\rho y+(1-\rho)h_i$. Old exceptional shadows are unchanged. An exact shadow moves at most $(\rho-1)3(C+E/4)<E/4$. Thus the same rule works at every enlargement. Only the candidate gain is perturbed. No stored parent moves. Targeting the oldest operand and restarting at retirement would leave a loophole for repeated retirement. The changing gauge closes it.

If all required boundaries arrive, finitely many suffice to reach the large width. Subtract the common gauge of the current shadows. Every actual coordinate now exceeds or equals $-E/4$. Choose $+E$ at every subsequent contact. Every child exceeds either parent by at least $3E/4$ in these bounded coordinates. All later dependency depths are bounded, including the finite depths already present. This proves the claim. [Exact controls](grid.py) count enlargements at $C=2,E=1/256$. This counts retirements down to compatible survivors, without bounding the duration of an epoch.

## What retention must buy

The adversary uses an admitted history with unchanged stored values. The upper bounds need controlled access. They also tolerate changing values between reads if each actual use has a multiplier in $[.999,1.001]$ relative to the stored original and the contact itself in $[.998,1.002]$ relative to the values used. The product lies inside the proved interval. These bounds concern absolute deviation since creation, even for a permanent operand. They are operational guarantees that must be supplied.

If every value has finite hard shelf life, however large, and uncertainty includes the gain histories above with values otherwise intact until expiration, unbounded service is impossible. A stationary slot with replaced contents cannot evade the theorem. Pure continuous drift with no intact history and no expiry is a different contract. The proof does not replace drift by erasure.

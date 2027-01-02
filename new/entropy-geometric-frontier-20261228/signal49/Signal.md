# The complete sign experiment

## A moving receiver

Use the two [antipodal operands](Antipode.md), a replenished P,Q pair and a moving payload. Start from the six signed inputs given by cyclic shifts of $(1,0,0),(20,5,-4)/21$. On a signed triple x write $d=\sum x_i$, $r^2=d^2-3\sum_{i<j}x_i x_j$ and $m_i=d-x_i$. Use the ordered product $K(x,y)=2m(x)\times m(y)$ and the actual acceptance condition $0<d\le r\le1$. The floor is an additional service requirement. Before noise, [prepare](../floor48/Floor.md) the 48 hits, three refusals and eight extra hits, 59 attempts in total. Load the initial payload from the top at 0 or 3. Original six-ray directions and intact refusal are essential. A perturbation rotating the ray or a secretly false report falls outside this theorem.

For each fixed question d on the binary bank (d no longer denotes depth), load phase $3B(d,x)$ at the starting grade x. Count one read **before** each charged step $x\mapsto x+a$. Renew P,Q once per scan and use the first successful matching contact on the moving payload. It reveals the incoming phase by the matching address and decrements phase by one. Execute three scans if $B(d,a)=1$ and six otherwise. Thus the first scan supplies the sign and the last output already carries the next sign. The proof is the binary identity $B(d,x+a)=B(d,x)+B(d,a)$ modulo two. It holds across laps. Only the logical payload returns. Exact operands, trace and product hits need not recur. The scan exposes the match. Hiding the act or erasing the trace reversibly would be a different task.

The [programmed lap](../floor48/Charge.md) pays six binary hit productions for 3 and 252, ten resident actors, a 120-position program, the initial comparison and a control comparison and step for each read. One direct controller uses seven position bits and a 120 by four bit actor table plus the within-step state. Hardwiring this table still costs circuitry. For d=255 eight of the 120 acts preserve sign. Thus 384 scans suffice and the certified ceiling is 153,600 K attempts including balancing and every negative contact. For arbitrary d the ceiling is 288,000. Also pay for controlled initiation, addresses, protected access to the two references, the transient pair, payload, up to 400 scratch results and their retirement per scan. These are upper bounds, except the separately proved permanent count. No time in seconds follows.

[Replay](live.py) uses gain $199/200,201/200$ in the repeating order low, high, high, low, low, high, low, indexed by **attempt**, including refusals. Outward rounding of squared radii at 1536 binary places certifies 60,997 attempts, 38,451 writes, 210 attempts at most in one scan. All-low, all-high and unit gains require 47,966, 86,713 and 64,023 attempts. The [data](live.json) export the first run rounded outward to 80 places. The varying work is a reason to keep attempt counts separate from pre-state counts. A gate cannot obtain a guard outcome by writing its expected answer. See [the native controls](Replay.md).

## Exact signal and information price

Write $z_d=(2q(d)-1)m_d$ with $m_d$ the listed mean of $(-1)^{B(d,x)}$. Use all 255 nonzero questions. The average of the z coordinates is $1/15$ for **any** reader list by the constant column sums 17. Thus $\gamma=\min z_d\le1/15\le Z=\max|z_d|$. Equality on either side forces the equal 120 shares by character inversion. The paid lap attains both. These are empirical counts.

Separately let each registered sign contribute an unknown intensity between $l'>0$ and $h'\ge l'$. Put $\kappa=(h'-l')/(h'+l')$. This tests an analogue aggregation, independent of the product gains above. One read with authenticated sign can instead be counted once. For raw sum per contact, normalized sum per total intensity and greatest absolute normalized sum, respectively, the exact adverse extrema across all d and all allowed weights are
$$
 \tfrac12(h'+l')(\gamma-\kappa),\qquad
 \frac{\gamma-\kappa}{1-\kappa\gamma},\qquad
 \frac{Z+\kappa}{1+\kappa Z}.
$$
Indeed the two classes have fractions $(1\pm z_d)/2$. Extremize at opposite ends for their intensities, then use strict monotonicity. Even a single common weight vector over readers can target the worst d. The three worst cases need not use the same vector. Equal shares uniquely optimize all three. Positive oriented contrast survives every gain exactly when $\kappa<1/15$ at optimum, equivalently $l'/h'>7/8$. A mere $1/8$ detection floor gives no such calibration guarantee.

For a **declared intensity ensemble**, with question known and reader hidden, the maximum guaranteed binary entropy over lists, against any question and perturbation, is
$$
       g(c),\qquad c=\frac{1/15+\kappa}{1+\kappa/15},
       \qquad g(t)=h_2((1+t)/2).
$$
Worst conditional variance is then $1-c^2$. On that same optimal list the highest entropy reachable for any fixed question is $g(\max(0,(1/15-\kappa)/(1-\kappa/15)))$, by interpolation. Full reader disclosure gives conditional entropy zero. If all stored signs are available, the charged margin and worst hidden-reader entropy select the same **preparation shares**. They do not demand that nature generate those shares.

## Why the historical peak stays separate

For the historical signed reader X with record R, use $m=E[X\mid R]$, $d=E X$, $U=E(1-m^2)$, $r^2=d^2+U=1-\operatorname{Var}(m)$. With the declared inner product and conditional projection, multiplication T by X gives $PT(I-P)TP=L^*L$ acting on record functions by $1-m^2$. The [F09 arc](../marked/Arc.md) uses the perpendicular residual, with orthogonality on a fibre at $m=0$. At the unrecorded tour $r=1$ even though $U=224/225$. Keeping the reader gives $r=1/15,U=0$. Axial $g(d)$ has not changed.

The spectral plus conditional sum obeys
$$
 g(r)+E g(m)\le g(\sqrt{U})+g(\sqrt{1-U})\le 2g(1/\sqrt2).
$$
For the concavity step use the expansion $1-\sum_{j\ge1} x^j/[(2j)(2j-1)\log 2]$ with continuity at the endpoints. The function is strictly decreasing and strictly concave. Equality requires and suffices for $d=0$ and $|m|=1/\sqrt2$ almost surely. No finite integer fibre can attain it. It differs even from the balanced sign centre with $m=0$ on every fibre.

The [original packet](../marked/packet.csv) is left intact. Counting each of 294 names once gives each of 286 flats 512 units and each of 4096 curved rows one unit. The four-slide sign yields 269 positive and 17 negative flats and eight balanced names with 512 phases each. Therefore $d=6/7$, $U=4/147$, $r^2=16/21$ and $4k^2 U=r^4$ at $k=4/\sqrt3$. This is also the initial squared radius of $K(P_0,Q_0)$ in the real seed. That equality restores the crossing scale, without equating the two experiments. On the historical area chart a sphere of radius R and its tangent cylinder both assign $R\,d\phi\,dz$ to a longitude-height strip away from the poles. Neither fixes the counts. The closed service above sustains detectability, with changing radii. It does not stabilize the crossing coordinate or implement the spectral maximum.

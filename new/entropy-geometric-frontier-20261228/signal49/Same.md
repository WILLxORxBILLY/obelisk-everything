# Two references on one ray

**Two calibrated expressions on phase zero sustain a continually replaced stock on all six phases.** This result concerns availability. It does not grant an arbitrary new amplitude, an attached reader or a particular commanded payload. Assume repeated operand access, retention until release, no error in storage, the cap test after gain error and intact inputs after refusal. Each fresh product after setup admits its own arbitrary gain between $199/200$ and $201/200$. Enlarge that interval to $[1/q,q]$ with $q=200/199$. Let $a=4\sqrt{27/28}$ and $b=8/a$ be the even and odd gains. Every product below uses the phase order of [Report 48](../floor48/Floor.md). In formulas we name radii by the same letters as their operands. The symbol $[j]$ as a factor denotes some number in $[q^{-j},q^j]$.

## Actual setup

From the [Report 48 bank](../floor48/rail.py) retain permanently $A_0$, the phase 0 top, and $A_1$, the product of phase 1 top with phase 5 low. Write $t=A_1/A_0$, $G=aA_0$, $C=8/G$. Numerically $t$ is about 0.626 and $C$ about 2.98. For $i=2,4$ start each mobile packet with the middle of phase i and the product of middle $i+1$ with low $i-1$. These pairs have exactly the same ratio t. Call the pairs B and D, in phase order 2 and 4. For each packet X also store its four actual products
$$
 U^X_{ij}=GX_i t^j[1],\qquad i,j=0,1,
$$
with the corresponding $A_j$. These are phases 1 and 5, respectively. The 48 successes and 3 refusals of the predecessor, three additional products and eight first probes give 62 attempts. [Exact checks](same.py) verify the setup against the real K. The invariant is
$$
 t/q^{12}\le GX_0\le q,\qquad X_1/X_0=t[4].
$$
The four probes must have fit when made. Their continued availability avoids retesting a marginal hit under a new error.

## The four possible branches

For each X in B,D in turn, use the old stock throughout. Try $(i,j,k)$ in order $000,100,110,111$. Form $V_{jk}=K(D_k,B_j)$ once per distinct pair as needed. Form Y by combining $U^X_{i0}$ and $V_{jk}$, with V first for B and last for D. On a hit try Y against $A_0$. On either refusal advance. At first double success, keep Y and the probe. Make Z from the same V using $U^X_{i1}$ instead. Keep Z and make the remaining three probes. Replace X by $(Y,Z)$ with its four probes after both packets are ready.

The [rational check](same.py) verifies by squaring
$$
 Ct^2>q^{27},\quad Ct^3 q^{19}<1,\quad tq^6<1,\quad G>q,
$$
$$
 \frac{a t^2}{G^2 q^{25}}>1/8,\quad
 \frac{a q^3}{G^2}<1,\quad G b q^{19}<8,
 \quad \frac{t^2}{G q^{16}}>1/8,\quad t^3/q^{17}>1/8.
$$

For the first two branches $V_{00}$ lies between the first two bounds of the second display. All other V have the same upper bound. Write the potential radius even on overflow,
$$
 GY=C(GX_i)(GB_j)(GD_k)[3].
$$
At the first branch $GY\ge Ct^3/q^{39}>t/q^{12}$. On rejection $GY>1/q$, since Y overflowed or its probe did. At the next trial just one index changes, so the ratio of potential values is $t[10]$ using the packet ratio and up to six product errors. Hence $GY>t/q^{11}$ there. This comparison uses a hypothetical error in the allowed interval if a trial would not be reached.

In particular for the last two branches $i=1$ and $U^X_{10}\le tq^6$, so $V_{jk}\ge1/(Gbq^{19})>1/8$ from $GY\ge t/q^{12}$ and $Y=bU^X_{10}V_{jk}[1]$. Thus every V attempted is safe. At 111 one has $GY\le Ct^3q^{18}<1/q$, ensuring both hits. On acceptance $GY\le q$. Since V is the same occurrence for the two final products, $Z/Y=t[4]$. Hence $Z>1/8$ and $Z<Y$. Every new probe has radius at least $t^3/q^{17}$, and the three remaining probes are at most $tq^6<1$. This proves the invariant and the floor without numerical tests at run time.

Both packets together cost up to three V products, eight trials of at most two attempts each, two low mates and six remaining probes. Thus 27 attempts and 21 successful writes suffice, both attained in the [200-round nominal replay](same.py). The three V products occupy phase 3. One may hold the last successful V until its successor is available. The two permanent expressions, twelve old and twelve new mobile entries, three V entries and two trial registers suffice with 31 slots. This bound allows one old V carried between rounds to share the scratch budget. Every mobile operand retires. No claim of optimal work or physical retention follows.

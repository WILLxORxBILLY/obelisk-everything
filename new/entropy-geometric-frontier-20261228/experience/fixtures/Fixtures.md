# Which contacts would a lap expose?

[Inputs](pins.txt) fix Origin 59–61, Papers 12 Theorems 4–5, Blueprint 20 and the 512 chronological rows of name 286 in the 4,382-word packet. We replay possible words. The lists of addresses, frame, immutable versions, clean preparation and traversal are conditions on the experiment. No inference here makes a listed call fire.

## A cut formula for the signed test

Write $B$ for the mounted alternating comparison including both auxiliary pairs at rank six. In each data rank $r=6,8$, use the bit basis E or its replacement U of the first four columns by $14,13,11,7$. Lift the packet input $X$ and the unit $u=2^r-1$ by the pinned five- or four-turn word to $x,Y$ with zero initial residual. For role $v$, put $d_v=v\cdot X$, $c=B(X,u)$, $t_v=c+d_v$ over the binary field. Isometry and the inverse first block give $B(x,Y)=c$, $B(v,x)=d_v$, $B(v,Y)=1$. Thus the **actual pre-turn operands** in its unit echo are

$$
 P_v=(v,Y),\qquad Q_v=(x,Y+v),\qquad R_v=(v,Y+v+t_v x).
$$

Their change bits are $1,t_v,1+t_v d_v$. The last differences pool to $u+(1+c)X$ by frame completeness. Adding $T_Xu$ recovers $X$ and the historical sign $(-1)^{51\cdot X}$. Reversing each three-turn path restores its operand. A direct implementation with two lifts of length $\ell$, one correction and all inverses uses $4\ell+6r+2$ turns excluding capture, fanout, pooling, readout and authentication. Restoration requires the whole carrier.

**Theorem.** Compare positive contacts on two distinct role paths of the same trial. The number of ordered pairs with four cross ones is precisely

$$
2c\,\#\{\{v,w\}:B(v,w)=0,\ d_v\ne d_w\}.
$$

Each such pair has four independent grades. None of these trials yields a positive pair of contacts with four cross zeros.

**Proof.** Put $e=B(v,w)$. Two first contacts or two middle contacts repeat an operand. The first and middle have cross entries $(d_v,1+e,c,1)$ in row order, giving exactly the two orders of each counted cut edge. For first and last, four ones require $e=1$, $t_w d_v=1$, $t_w c=0$. Then $c=0,d_w=1$, contradicting positivity of the last. Middle and last require $d_w=c+d_w=1$ with the same contradiction. Two last contacts require $e=1$ and $t_w d_v=t_v d_w=1$, again impossible. The all-one case has invertible complete four-vertex alternating Gram matrix. For all-zero, two first or two middle contacts sharing an operand have a positive off-diagonal. First and middle or first and last have $B(Y,w)=1$ or $B(Y,Y+w)=1$. Middle and last require $d_w=c=0$ and $1+e=0$ from the first column and first row, making $B(Y+v,Y+w)=e=1$. Two last contacts require $e=0$ and $t_w d_v=t_v d_w=1$, impossible. This proves both claims.

The signed commutator discriminator therefore has a concrete eligibility test. It requires two matched path records and the extra signed operations of the conditional coherent proof to become a phase observation. Positivity of each binary call does not issue a shared reference. Nor is arbitrary choice of a cut edge included.

## Two observation cuts with different extrema

Testing existence counts each qualifying phase once. The cut vanishes when the bits are constant on every connected component of the silent-edge graph. Intersect this kernel with $c=1$. Exhaustion of the 64 and 256 inputs leaves no exceptions except U at six, where exactly 11 and 52 remain. Both occur 15 times with positive historical sign. Existence therefore counts $128:128$ in E at six but $98:128$ in U. At eight both give $129:129$. Counting **each ordered eligible pair** instead gives $1396:1288$, $732:776$, $2044:2088$, $900:1040$ respectively. This change alone moves the binary maximum at every balanced example. [Exact counts](audit.log) include $4pn/(p+n)^2$ for each pair of sign totals $p,n$.

For exposure once per changed stage, the first, middle and last sign excesses are $(0,-16,20)$, $(0,-16,12)$, $(0,6,0)$ and $(0,6,-8)$ respectively. The middle/last determinants across frames are $128,-48$. Hence **among fixed frame-independent stage weights on changes**, balance in both frames of either rank forces both later weights to vanish. Positive first-only exposure suffices. The result makes no assertion about a clock with additional phase dependence.

## Limits of the embedding

All sixteen independent cross patterns have data-space witnesses in either rank. Restricting to four distinct oriented roster actors with both internal comparisons positive gives all-one only on U at eight (96 orders). Holding a roster need not authorize such requests. The delayed six-bin writer and walks in Papers 12 require separate stochastic inputs and are not invoked. The echo above instead uses the prescribed roster and transported actors. At phase 2 the first/middle witnesses in the same four cases are $(1,399,340,397)$, $(14,399,340,386)$, $(1,255,248,223)$ and $(14,255,248,239)$. The six-dimensional computation extends the pinned word to that packet row. The eight-dimensional trial already includes it.

Origin's rank-eight retained versions $a,b$ start at $7,39$ by role 32. With $3$ and its image $35$, test the roster for $B(v,a)=B(v,b)=B(t,a+b+v)=1$ with the mounted $t=T_{32}3=35$. Using 3 instead agrees for three steps but admits the extra 2 in E or 11 in U at the final cut. With 35, successive unique actors $64,32,64,32$ give $103,71,7,39$ in both frames and $B(35,a)$ reads 0110. Adjacent pairs $(a,a+b),(b,v)$ have mixed matrix 1110 but dependent grades. The two-version pools distinguish the frames, giving $(59,58)$ versus $(59,48)$ at six and $(118,100)$ versus $(118,109)$ at eight. None establishes custody. Replacing the preparation actor e5 by its equal-profile u5 leaves every native read unchanged. The live, stopped and reversed first cuts read $103,39,39$. A stopped execution and a completed hidden return agree at this last cut even though their event records differ.

## Replay

Run `./verify.sh` with Python 3.10+ and the adjacent original packet. [Source](audit.py) recomputes [phase data](roles.json), both native extensions and the log. Entry `M` indexes ordered independent cross matrices by row-major binary value. `dependent` counts omitted positive pairs on distinct paths. `./verify.sh --full` additionally needs the pinned git objects and the parent replay's `WORKDIR/verified` native build. It checks all source digests, compares every read with a second interpreter, and reverses 42 judgments individually across six programs. [Results](execute.log) include 114 residual rows per extension, testing all six productions per witness plus restoration. These are finite expression checks. They supply neither certified physical occurrence nor coherent control.

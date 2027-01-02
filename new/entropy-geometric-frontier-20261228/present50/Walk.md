# Sensing three exponents by cap outcomes alone

Use the [null reset](Null.md) packets. All logarithms have base $\sqrt2$. Independent product errors have magnitude at most $e=10^{-7}$. No read of a real variable is allowed. Retain all packet entries unchanged through the sensing pass.

## Three edges and a fallback

For each pair i,j form its tangent on the high leaves, with would-be exponent $s_{ij}+\delta$, where $s_{ij}=h_i+h_j$. On overflow use one low leaf instead. Record $b=0,1$ for these two cases. The retained increment u satisfies
$$
 |u-(s_{ij}-2b)|\le13e,\qquad -.201<u\le2 .
$$
Indeed both-high has sum at least $-.2$ and at most 3.94. If refused the sum exceeds $2-e$, so the reduced candidate fits strictly. Each increment acts by addition, up to a fresh error e, on either of its two null endpoints.

To add u to a current exponent x, first attempt the corresponding product. If it overflows, use a tangent prepared with one more low leaf. In the both-high case take the first low, then if necessary both lows. In the one-low case use both lows. For a fallback of index $j=1,2$ the new increment is $u-2j$ within $26e$. Make these tangents only when needed. The first is inside its lower bound since $u>-.201$. The second can be needed only when $u>2-27e$, by the preceding overflow and $x\le3$. It is then certainly legal. A retained one-low increment never needs a second fallback since its exponent is at most $1.94+13e$. A tangent of two lows always fits the upper wall. A fallback of one low in place of a both-high hit fits too. Every accepted fallback result exceeds $1-54e$ because the previous requested exponent exceeded three and consecutive candidates differ by at most $2+54e$. This procedure uses at most three null attempts per completed addition and two extra tangent preparations per edge if cached.

## Finding the drive

For each edge start at one high endpoint and repeatedly add u up to eleven times, stopping at its first overflow. Even eleven negative additions stay above $-.10-11(.201+e)>-3$. A refusal certifies
$$
 u\ge (3-1.97)/11-e>.09 .
$$
Use any such edge as a drive with exponent v equal to u. If none is found, each $u\le(3+.10)/11+e<.283$.

If no drive was found and some both-high tangent overflowed, its two endpoint exponents exceed $.03-e$, one greater than $1-e$. A nonpositive third would combine with that larger endpoint to make a both-high tangent above $.89$ and below two, contradicting failure to find a drive. All three highs are positive. Hence every retained u exceeds $-14e$. This special case needs no drive.

Otherwise no both-high overflowed. All highs are at most $.383+e$ since each other high is at least $-.10$. Form $K(T_{ij},T_{ik})$ in the positive order and then combine this null with high j. The first exponent is $1+u_{ij}+u_{ik}+\delta$, strictly between $.599$ and $1.567$. The result is a tangent on edge ij whose exponent v lies in $(.49,1.96)$. Use this as the drive. Replacing high j by low j makes the single fallback within $14e$ of $v-2$. It is safe and always fits after overflow.

## Counting in place of measuring

Run each walk for $n=500000$ completed additions and count the sum J of fallback indices. Every measured walk starts at an original high endpoint. Only the final bound on displacement, six, will be used. Each actual increment differs from its named value less twice the fallback index by at most $27e$.

In the special case with no drive add each u in a separate walk, using the fallbacks. The exponent stays above $-.10-15ne> -3$ by the lower bound on u and the reset after fallback. Thus estimate u by $2J/n$ within $D=6/n+27e$ by telescoping.

When a drive exists estimate v by that same formula on its own walk. Positivity and the fallback bound guarantee the floor. For each edge u, choose a shared null endpoint with the drive. Two edges of this triangle always meet. Attempt v there. If it fits, count one v. On its overflow use u with fallbacks in its place, counting one u. A raw u hit then exceeds $3-2-e-.201-e>0$, and all fallbacks are safe. Denote the respective counts by p and q, so $p+q=n$. Each v hit adds at least $.0899$. Each completed u including fallback adds at least $-2.21$, since the second fallback requires $u>2-27e$. Thus $.0899p-2.21q\le6$, so $q>n/26$. From the endpoint bound
$$
 \left|u-\frac{2J-p\widehat v}{q}\right|
 \le \frac{6+27ne+pD}{q} <51D .
$$
These decisions require no distinction between a computed and a measured exponent. The controller receives only addressed hits and actual refusals.

Recover each pair sum by adding back $2b$ to its estimated u. Recover $h_i=(s_{ij}+s_{ik}-s_{jk})/2$. Rounding to the nearest thousandth with a fixed tie rule and clipping to the invariant interval gives error at most
$$
             \tfrac32(51D+13e)+.0005 < .002 .
$$
All estimates are rational computations on finite integer counts. Six initial tangent attempts, 33 drive-search attempts, at most three synthetic drive products including its fallback, at most six cached ordinary fallback products, four walks with at most four attempts per addition and 36 output hits give at most $8,000,084$ attempts per generation. These are deliberately conservative bounds. A slot survives no longer than two generations after setup. The 500,000-step counter needs 19 bits, J needs 20, and each mixed count needs 19. The rational decoding and the finite interval selector are additional control costs. The feedback proof requires serial use of one live walking null with a second slot for its successor. Old copies, attempted hits and failed products are retired once no longer needed. Unlimited history storage is unnecessary for forward operation. No reverse transcript is promised.

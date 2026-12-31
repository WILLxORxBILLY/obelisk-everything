# Appendix B · A cutoff even when ranks escape

## B1 · Equality in a local orbit inequality

**Theorem 14.4.** Write
$$
 L_i=(A_i+A_{i+1}+B_{i+1}-B_i)/2,\qquad
 \delta=E L_i^2-k=1+(a-d+f-j)/2-k.
$$
For any projection specifying these entries, including the full ten, $\delta<0$ is impossible under saturation. At $\delta=0$ stationary feasibility, finite feasibility and membership in the projected hull of the eleven recipes in B2–3 coincide. The least universal common period is twelve. The least $d_C$ is one if an endpoint $e=\pm1$ is possible and two otherwise. Independent sign changes, AC interchange and mathematical reversal of indices transport the result. [Exact solver](edge.py).

Write $w_h=E B_i C_{i+h}$, so $(w_{-1},w_0,w_1)=(g,c,i)$ with the last i naming the BC step. The integral charge $L$ gives
$$
 D_{ij}=L_i^2-L_i C_j\ge0,\qquad
 d_h=E D_{i,i+h}=\delta+(w_h-w_{h-1})/2 .
$$
These D entries are scalar penalties. The signed operator defect is treated separately in C5. Summing over any $n$ successive available offsets gives at most $n\delta+1$. Thus $\delta\ge0$ in the infinite test.

**Diagonal estimate.** Take $n$ consecutive rows and the $n$ columns matched at lag h. Within each sample group columns by their C value. In a group of size $m$ let $u$ be its diagonal sum, $x$ the sum down one column. Then $0\le u\le6m$ and $u\le x$. Thus $u^2\le6mx$. Adding both groups and squaring costs at most a factor two. Consequently
$$
 n^2d_h^2\le E(\text{diagonal sum})^2\le12 E(\text{whole sum})\le12 n(n\delta+1).
$$
The final inequality sums each row separately. In the infinite equality case let n grow. All $D_{ij}$ vanish simultaneously almost surely.

<!-- page -->

## B2 · How the eleven recipes arise

On each trajectory with some nonzero L, C is globally constant and every nonzero L equals it. Flip all signs together to make $C=+1$. The active graph on $(A,B)$ thus allows precisely $L\in\{0,1\}$. A stationary flow decomposes into simple cycles of length at most four. There are seven, listed in [face.json](data/face.json), including cycles with all L zero. Every such word has all AC means equal to its average L, also its average $L^2$.

On the remaining trajectories $L=0$ everywhere and C can vary. On this neutral part $AB$ flips each step. From a vertex with $A=x,B=-x$ the next is $(-x,-x)$, followed by $(y,-y)$ with either y. Thus up to phase the tiles are
$$
 A=(x,-x),\qquad B=(-x,-x).
$$
Condition within this stationary class. Directly averaging the two tile positions gives
$$
 d=\Pr(x_{\rm next}=x),\quad a=-d,\quad b=0,\quad f=d-1,\quad j=1-d.
$$
After subtracting the active contribution the AC profile is still constant. It is zero since sums of A on long intervals are bounded by two. The identity in B1 now makes every $w_h$ a single value z. This forces
$$
 |z|\le d,\qquad |z|\le (1+e)/2 .
$$
Indeed pair $B_{i-1},B_{i+1}$ against $C_i$ and use $E|B_{i-1}+B_{i+1}|/2=d$ by the tiles. Pair $C_i,C_{i+1}$ against $B_i$ for the other inequality. Only a common timeline justifies these two comparisons. There is no claim that experimental access to all three signs in a single call is available.

<!-- page -->

## B3 · Realization, rank and sharp common period

Spend mass $|z|$ on constant C and $B=\operatorname{sign}(z) C$ with alternating A, already among the seven cycles. This uses that much of both d and $(1+e)/2$. On the rest mix the four corners $d=0,1$ and $e=-1,1$ independently to match the residual averages. For d zero alternate x between tiles, for d one keep x fixed. Use independently oriented constant or alternating C. The two orientations cancel at **all** cross lags. This supplies the last four recipes. Constant or alternating C gives rank one per recipe and at most two after mixing. Rank one globally would mean $C'=\pm C$ with a common sign multiplier, equivalent to $|e|=1$. Test both choices when e is free.

![Two projections of the exact hull. The eleven rows include coincident vectors.](atlas/03.png)

Every period divides twelve. Conversely $f=-1,j=1$ forces $(A',B')=(B,-A)$ of order four, attained with independent constant C. For the factor three take $A=-++$, $C=+++$, $B=-+-$, periodically repeated. Here $e=1,k=1/3,f=-1,a=-1/3,j=1/3$. Since $B'=-A$, A has lag-two mean $-1/3$ too. The sum of three successive A signs has mean square one. It must have absolute value one. Its product with the constant C has mean one, hence the sum equals C pointwise. Subtract consecutive sums to force period three. Nonconstant A occurs with positive mass. No smaller common period covers both examples.

<!-- page -->

## B4 · A quantitative finite-window theorem

**Theorem 14.5.** Let a saturated balanced block of $H+1$ dates pass, $H\ge1$. Use its full moment vector x, filling any free entries from the block. Let $\mathcal R$ be the hull in B3. Then
$$
 \operatorname{dist}_\infty(x,\mathcal R)
 \le70\sqrt{\max(\delta,0)+1/H}.
$$
In particular a separating rational functional of normalized margin $\mu>0$ from the projected hull on the equality face gives rejection by any $H>(70/\mu)^2$. The constant is conservative. The exponent is sharp.

**Proof.** Put $n=H$, $r=\sqrt{\max(\delta,0)+1/n}$. Assume $r<1/25$ or the claim is immediate. Balance makes the offset expectations well defined. In B1 take the n edges against columns $0,\ldots,n-1$ or $1,\ldots,n$. The used offsets in D are between $1-n$ and n. Thus $|\delta|\le r^2$ by the sum bound and
$$
 |c-g|,\ |i-c|\le 2(\sqrt{12}r+r^2)\le 9r.
$$

Orient each sample to majority positive among the first n C signs. Let h be the minority fraction and p the fraction of edges with $L=1$. The expected average D over this first square is at most $r^2$. On a row outside $L\in\{0,1\}$ its average is at least one. A row with $L=1$ pays $2h$. Thus the expected outside fraction is at most $r^2$, and $E\min(p,h)\le\sqrt{E ph}\le r/\sqrt2$.

If $h\le p$ replace C throughout by plus and use the active graph. Otherwise retain C and require the neutral graph. The expected fraction of illegal edges is at most $r^2+r/\sqrt2\le2r$. The expected fraction of changed C vertices among the first n is at most $r/\sqrt2$. The final vertex costs at most one extra change. Orientation does not affect any moment.

<!-- page -->

## B5 · Closing repaired words and correcting their moments

The zero-L graph is strongly connected. Any ordered vertex pair, including equal endpoints, connects by a positive path of length at most four. This follows immediately from the two positions of the tiles. Replace every illegal edge by such a path, then append such a path from the last vertex back to the first. Keep plus C in the active case and fill new neutral C slots arbitrarily. Weight the resulting words by their length times the original mass, then normalize.

The ten coordinates change by at most $\epsilon=10r$. Indeed a changed C costs at most four units across incident edges for each feature. Removing and replacing a bad edge costs at most five and adds at most three to the normalization. Closing costs at most four and adds at most four. Divide by original length n to bound the error by
$$
 4(r/\sqrt2+1/n)+8(r^2+r/\sqrt2)+8/n\le10r .
$$
The repaired words need not yet be saturated. The active part already is. Its AC equals the entire repaired average $L^2$. Consequently replacing the neutral AC contribution by zero changes the **original** k by at most $2\epsilon+r^2$, using the four-term formula for $E L^2$.

Write $g_*,c_*,i_*,d_*,e_*$ for unnormalized repaired neutral entries and m for that mass. Active $g,c,i$ coincide. Hence $|c_*-g_*|,|c_*-i_*|\le R=2\epsilon+9r$. Regardless of saturation the tile inequalities give
$$
 |g_*+i_*|/2\le d_*,\qquad
 |c_*+i_*|/2\le(m+e_*)/2.
$$
Clip $c_*$ to the intersection of the two symmetric intervals of these radii. This moves it at most R. Replace all three by that value using B3 scaled by m. No other neutral entries need change apart from AC. The total error on each of these three is at most $\epsilon+2R$.

Thus the largest error is at most $68r$. For $r\ge1/25$ distance at most two suffices. This proves the stated bound.

<!-- page -->

## B6 · A sharp family of false finite extensions

For $H\ge1$ take $u=1/(2H+1)$ and the seam in [10 B3](../10/SHARP.md) with B negated. Before negation use $B=-^{2H}+^{2H+2}$, $A_i=(-1)^i B_i$ and $C=-^H+^{2H+1}-^{H+1}$. The signed data after negation are
$$
 (u,0,0,1-2u,2u-1,1-2u,-2u,-2u,2u,2u).
$$
Every offset through H has mean u, but the next fails. Slack is $-u$ and $c-g=2u$. Mix this with weight $\lambda=u/(2t^2+u)$ **on the other law**, [12's reciprocal construction](../12/density.py) at $t=1/p$, $p=\max(5,\lfloor\sqrt{4H+2}\rfloor)$. That law has slack $2t^2$ and gap $4t(1-t)$. The mixture is strictly noisy, passes radius H, has zero slack and
$$
 c-g=4\lambda t=\frac{4p}{p^2+4H+2},\qquad
 \sqrt H(c-g)\longrightarrow1 .
$$
Every point of the hull has $c=g$, so the distance is at least half this gap. The family works already retaining the local rows, tail and 34678. Inputs vary with H.

![The ordered error can be larger than the exchangeable diagonal correction.](atlas/02.png)

<!-- page -->

## B7 · Which extension argument transfers?

[Finster 67](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d5a72bf/new/open-exploration-20261228/finster/consistency/law/README.md) and [68](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d5a72bf/new/open-exploration-20261228/finster/consistency/extension/README.md) require a common population of exchangeable slots. Their three-angle pair law extends to six but fails at seven. [The Beal selector calculation in 69](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d5a72bf/new/open-exploration-20261228/finster/consistency/selector/README.md) fixes labelled signed-axis pairs in a shared bank. For fixed $j\ge3$ the worst j-slot discrepancy is of order $1/n$ among exchangeable n-slot extensions. The frame weighting and authenticated labels matter.

**Compatible restriction.** Randomly permute the n dates of a sampled block. For j slots this conditional sample without replacement couples to iid empirical draws except at a repeated index, with total variation cost at most $\binom j2/n$. Every distinct-date AC average survives saturation. Ordered neighbors need not survive. For example in the forced rotation of B3, averaging uniformly over ordered distinct dates makes $AB'$ and $BA'$ exchangeable in expectation, a tie that destroys their opposite prescribed values. Thus the sampling estimate applies to this extra randomized experiment. Neither the six-slot constant nor the selector theorem applies to ordered steps. B6 disproves a general $O(1/H)$ bound to the **equality hull**. The unrestricted periodic join estimate in §2 still holds since the join can leave that hull.

**A fixed-input obstruction.** In the neutral model take p independent fair tile signs cyclically, an independent fair array of $2p$ C signs, and uniform phase, $p\ge3$. The means are $d=1/2,a=-1/2,f=-1/2,j=1/2$, otherwise zero. Mix equally with the all-plus recipe, and symmetrize. The same strictly noisy rational point with $k=1/2$ results for every p. It has a rank-two completion by B3. Yet a supported orbit with one negative tile and one negative C slot has both ranks at least p. Restrict A to every second position and shift by two. The p cyclic shifts of a single negative among pluses are independent since their matrix is $J-2I$ up to permutation. The same proof works on C at length $2p$.

<!-- page -->

## B8 · Why graph deletion can miss a small certificate

For the fixed point in B7 there is also a stationary neutral realization with iid tiles and an independent iid C sequence on all dates, mixed as there with the constant recipe. Every finite neutral path therefore has positive mass. At each depth the extracted graph contains the entire neutral higher-block graph. This is a strongly connected subgraph because the AB tile graph is strongly connected and C is free. The neutral part has a **plane** in A1.

To see this without computing large matrices, take the joint spectral density of A and C under that neutral stationary law. C is white, the cross density is zero, and the A density is $1-\cos\theta$ relative to normalized angle. Indeed the only nonzero off-origin autocorrelations of A are the two adjacent values $-1/2$. Thus the density has rank two almost everywhere. The range argument in A2 forces generic dimension two on any component containing this support.

This separates three kinds of bound on the same public data.

| Quantity | Result |
|---|---|
| Every witness, even allowing the cheaper sign on each orbit | No finite bound at this point |
| Best possible C rank | Exactly two, since $e=1/2$ |
| An order sufficient for a new physical device | Twelve suffices by replacement |

A bound on the **least** certificate is the decision problem. On rational inputs a total decision algorithm would itself compute such a bound by rejecting first or searching ranks on yes instances. Conversely a total computable upper bound for yes instances decides existence by [13 A3](../13/DECISION.md). Neither B7 nor the growing five-step family in [13 A8](../13/DECISION.md) refutes this possibility.

The remaining hard case has to survive every finite saturated test, keep a plane or a cancelling collection of lines at every tested depth, and evade an independent replacement result such as B3. An algorithm for replacing witnesses *within* that surviving part, or a reduction forcing a noncomputable minimum there, would settle the original question. The one-direction obstruction of §3 already fails a finite saturated test.

# Rebuilding the original six directions

The two stocks below feed an actual old even-to-odd round, with all six old directions replaced at every generation. All inputs expire. This is renewal with an auxiliary circuit outside the old rays. It does not require an arbitrary old payload to survive into the next generation.

Use the [null reset](Null.md) twice. Besides the three cyclic axes $P_i$, use the three matching cyclic probes $Q_i$ as another frame. Here $P_0=(1,0,0)$, $Q_0=(20,5,-4)/21$, and each successive index rotates by $(a,b,c)\mapsto(c,a,b)$. The map taking $P_i$ to $Q_i$ preserves sum, dot product, hence radius, and commutes with K by checking every basis pair and bilinearity. In particular $B_i=K(P_i,Q_i)$ obeys $K(P_i,B_i)=(8/21)P_i$ and $K(B_i,Q_i)=(8/21)Q_i$. Thus both stocks have lawful startup. The three $B_i$ can be shared during preparation, giving 87 initial hits. Thereafter the stocks may incur unrelated gains.

## Extracting an output pair

After [sensing](Walk.md), the controller has estimates $\hat h$ within .002 and $\hat u$ within .001 for each high and retained increment. On each of the six nulls produce two expressions with log coordinates within .02 of $X,X-2$, where $.90\le X\le2.901$. All choices use estimates only.

* If $\hat h_i\ge .90$, keep the two slots for this read. Set $X=\hat h_i$.
* Otherwise if either incident $\hat u\ge.20$, set $k=\lceil(.90-\hat h_i)/\hat u\rceil\le5$. Add this u exactly k times to each slot, giving $X=\hat h_i+k\hat u<.90+2.001$. The error throughout is at most $.002+12e+5(.001+e)<.02$. All steps increase, and both endpoints fit.
* Otherwise put $Z=1+\hat u_{ij}+\hat u_{ik}<1.4$. Join those tangents to get actual null coordinate z within $.002+e$ of Z and strictly above .599 since each retained increment is at least $-.2-e$. If $Z\ge.90$ repeat with a first tangent lowered by one additional low leaf. This tangent is legal by the fallback bounds and the two results fit with $X=Z$.
* If $Z<.90$ then some $\hat u_{ij}<-.05$. Thus $u_{ij}<-.049$, so this was a both-high hit by the overflow lower bound $-14e$. Thus $h_j<.052$. Combine z separately with the high and low of j. The first tangent lies in $(.49,.96)$ and the second differs by $-2$ within $14e$. Apply each to z. This gives $X=2Z+\hat h_j$ in $(1.09,1.86)$ with total error at most $2(.002+e)+.002+12e+2e<.007$. Every call fits.

This takes at most ten hits on each null. Keep old slots and sensed tangents unchanged for the duration.

## The actual crossing to the old phases

Pair the resulting two frames at each i. For $S=X_{P_i}+X_{Q_i}$ take the top of each, except take the lower P slot when $S>4$. The predicted sum is now in $[1.8,4]$. Including the new contact error the true sum s is in $(7/4,81/20)$. Apply K in P,Q order. This gives the old direction $B_i$ at even phase $4i\bmod 6$. Its squared radius equals $2^s/84$ since $r(B_i)^2=16/21$. Thus its radius lies strictly between .19 and .45. For each odd j apply K to even phases $j+1,j-1$ in that order. The old gain $\sqrt{108/7}$ times the product of the two radii, with its own disturbance, lies in $(.14,.81)$. Both layers therefore make genuine hits above $1/8$. [Exact comparisons and a signed replay](bridge.py) use the startup cap counts, then check all six output directions [in rational coordinates](bridge.json).

The bridge adds at most 66 hits to the two sensing and renewal passes, for at most 16,000,234 attempts per generation. The actual dependency depth of every output grows without bound through the renewing null stocks. No supplied old phase, restored retired value or fresh input occurs. This proves an on-demand full supply and one prescribed layer. A stricter requirement that all payload paths traverse only old phases remains subject to the six-ray obstruction.

# Appendix C · The full ten coordinates

## C1 · A sharp noise threshold for local testing

**Theorem 10.6.** For menus with up to four step comparisons and absolute requested correlations at most $r$, a uniform stationary lag radius exists exactly when $r\le1/3$, where the quantifier is over all such menus. For any greater $r$ there are failures at arbitrarily large radii even on the full menu.

For $r\le1/3$ the orbit inequality is automatic, since $2-2k-BB'+AA'-AB'+BA'\ge2-6r$. For 3468 use the 34568 template. Its extra self row may take its value from the balanced window, as may any missing local comparisons. The orbit cuts use none of these added coordinates. Radius three suffices by A2. Exchange endpoints for 3579. Other four-step menus and all smaller ones already have radius two.

For the converse take the [anchor law](data/anchor.json)
$$
 y=(1,0,0,1,-1,1,1,0,-1,0)/3.
$$
It is physical and on the orbit equality plane. Use one sixth of constant equal $A,C$ with independent constant $B$, one third of alternating $A,C$ in independent phases with constant $B$, and one quarter each of row R of B1 and its reflection in time with $B$ negated. Supply uniform phases and a global sign.

For any radius $h$ form $(1-\epsilon)y+\epsilon x_h$ with $x_h$ the trial of B3 and $0<\epsilon<1$ rational small enough that $(1+2\epsilon)/3\le r$. The relaxed witness is just the mixture, and its orbit inequality fails by $2\epsilon/(2h+1)$ in the doubled normalization. Thus a bound on each of the four cells, even arbitrarily close to $1/6$ from below, does not supply a fixed radius. This argument uses the actual assigned probabilities across all scripts.

<!-- page -->

## C2 · A universal region with no exclusions

**Theorem 10.7.** For all ten coordinates, $1/5$ is the largest centered cube radius in the maximum norm for which every point is feasible. Four is the smallest uniform period bound on that cube.

**Sufficiency.** The [certificate](data/rays.json) contains 96 representatives of the 1,024 choices of ten signs under the transformations in A3. The first two fields give a radius $b\ge1/5$ and weighted four-letter words achieving $bv$ on direction $v$. The [checker](radial.py) enumerates all signs, verifies complete coverage and evaluates every plan at all offsets modulo four. Interpolate to zero by an independent fair sign per name per slot chosen at preparation, then take the convex hull. This proves the cube inclusion with a four-date implementation. The [solver](decide.py) uses at most eleven corners by thresholding all ten rescaled coordinates against one common uniform variable and retaining only its finite interval index.

**Necessity.** Take all ten correlations equal to $-r$. The sum of the six signs at two successive dates has expected square $6-30r$ by saturation, which must be nonnegative.

**Period.** Take all ten equal to $-1/5$ except $BC'=+1/5$. Periods one and two force $BC'=CB'$ by cyclic translation. At period three sum the nine signs of three dates. Every pair product has expectation $-1/5$ except three cyclic $BC'$ pairs. Indeed both distinct gaps are adjacent in one orientation. The expected square would be $9-60/5=-3$, though an odd sum has square at least one. This also explains the stronger bound $2/15$ on that direction for length three.

The cube concerns independent amplitudes in all ten entries, including the tail. Omitting entries cannot shrink the feasible region on the others. Requiring all requested cells positive allows absolute correlations far beyond $1/5$.

<!-- page -->

## C3 · A complete answer on 1,008 sign directions

**Theorem 10.8.** On a full ray $x=rv$ with $v\in\{-1,1\}^{10}$ and $0\le r\le1$, the following table gives the entire closed interval $[0,r_{\max}]$ of finite feasibility except in the last row. Every determined endpoint admits common period twelve. Each count includes labeled directions.

| Maximum | Directions | Evidence |
|---|---:|---|
| $1/5$ | 96 | Both inclusions |
| $1/4$ | 436 | Both inclusions |
| $2/7$ | 32 | Both inclusions |
| $5/17$ | 16 | Both inclusions |
| $11/35$ | 16 | Both inclusions |
| $1/3$ | 408 | Both inclusions |
| $1$ | 4 | Both inclusions |
| $[63/227,7/25]$ bounds on the supremum | 16 | Lower attained |

**Proof.** After the first two fields of C2 each entry contains an achieved value $z$, its weighted plan, an affine inequality $g$ and an edge multiplier. Evaluate all coordinates and all endpoint lags modulo the supplied period. Verify the multiplier by A3, with blocks up to radius five. Check $g_{1:}\cdot v<0$, so $r\le -g_0/(g_{1:}\cdot v)$. The upper value equals $z$ except for the orbit of the single vector
$$
 v_*=(-1,-1,+1,+1,-1,+1,-1,+1,+1,-1).
$$
The [exact results](data/limits.json) give every comparison and orbit size. Interpolation with zero completes the proof. At $v_*$ all radii through $63/227$ pass and all above $7/25$ fail. The interval in between includes its upper endpoint as an open question. The theorem is restricted to equal absolute magnitudes. It does not classify arbitrary directions by rounding them to signs.

<!-- page -->

## C4 · An exact sixteen-date minimum

**Theorem 10.9.** At $x=(63/227)v_*$ the smallest feasible wait order is 16. The largest achievable magnitude on this ray with any order at most 15 is $179/645$. The exact gap is $2/146415$.

| Length | Maximum | Length | Maximum | Length | Maximum |
|---:|---:|---:|---:|---:|---:|
| 8 | 23/83 | 11 | 41/149 | 14 | 44/159 |
| 9 | 3/11 | 12 | 29/105 | 15 | 123/445 |
| 10 | 179/645 | 13 | 315/1139 | 16 | 63/227 |

Every smaller length below eight divides a length between eight and fifteen. The [order certificates](data/orders.json) give rational witnesses and integer upper forms for each row. Append the products $A_iC_{i+j}$ for $1\le j<p$ to the ten features, repeating the $k$ entry of $v_*$ in the direction. The claimed upper bound is the constant coefficient divided by the negative slope along this extended direction.

To verify the form, hold the entire $A$ word fixed with first letter negative by global sign. At each date use four states $s=(C_i,B_i)$. The edge $s\to t$ carries the local and step terms plus the constant, charging the extra lag $j$ as $A_{i-j}C_i$ by cyclic reindexing. For each possible start state propagate the least cost at each endpoint by taking the minimum over predecessors. Induction gives the minimum path sum. Close on the start and minimize over starts and $A$. [Rust](checks/verify.rs) obtains zero for all nine lengths. All coefficients have magnitude below 100,000, so finite path sums have absolute value below 42 million. The 100 million sentinel cannot interfere with a true minimum.

Hence all words and mixtures obey the inequalities. [Python](radial.py) verifies every matching plan exactly. Period feasibility is not monotone in the integer period. A longer word can even lower the best possible magnitude when the old length does not divide the new one.

# Compressed reconstruction and the bill for readings

[Report 28](README.md) · [Rank proof](Record.md) · [All settings](panel.json) · [Controls](panel.log)

## 1. A stable square system for every coarsening-minimal chart

Use [the actual receipt classes](Record.md) with $c$ addresses sharing a minus flat, the others a plus. There are 278 pure flat entries, $261+c$ plus and $17-c$ minus. At each address $i$ let $\epsilon_i=1$ if its attached flat is negative, zero otherwise. Write $n_i(j),v_i(j)$ for the masses of its minus and plus signed entries. Both include any attached flat of their sign. At target they are $(1/2+\epsilon_i)x$ and $(3/2-\epsilon_i)x$, $x=1/294$. Use the same sign and advance for each observation. No precondition of equal weights is needed.

At delay zero these are the 293 crossings.

* A baseline of four plus and four minus pure flats, then each side's single replacements connecting those entries as in [Report 27](../mass/Three.md), give 277. Use six pure plus and three pure minus once more. Hence every pure mass equals some $x$ and the common variance is $8x$.
* Use the seven edges $0i$ of the star and the edge $12$. For each edge $il$ put four pure positives opposite the two negative address entries and $3-\epsilon_i-\epsilon_l$ pure negatives. Equality of variance gives $n_i(0)+n_l(0)=(1+\epsilon_i+\epsilon_l)x$. The odd triangle determines $n_i(0)=(1/2+\epsilon_i)x$ and the leaves follow.
* The total negative mass is $21x$. The same [strict scale equation](../mass/Three.md) gives $x=1/294$. Its monotonicity holds here since $278x<1$. For the seven star edges take the two positive entries and $1+\epsilon_i+\epsilon_l$ pure positives opposite four pure negatives. Subtracting nominal values, the seven equations say that each leaf deviation negates the central deviation. Normalization gives zero sum, hence all deviations vanish.

At each of the 511 remaining delays use just the eight negative edge readings. Equality across those tests makes $n_i(j)-\epsilon_i x=z$ common by the triangle. The depth is $1-34x-16z$ and stays positive since the pure positive mass exceeds one half. It decreases in $z$, while $H(4x,3x+2z)$ increases. The residual strictly decreases and vanishes at $z=x/2$. The signed masses now determine all raw probabilities by [the rank test](Record.md).

## 2. Three different uses of the observations

**Crossing.** The total is $293+511\cdot8=4381$. At $c=0$ with source fairness, use just the 278 pure settings, one negative edge and seven positive star edges. The negative entries are already equal, so these 286 suffice. At the count all the preceding scalar inversions have nonzero derivative. The full rank argument uses subtraction at common depth as in [Report 27](../mass/Three.md). The same steps on differentials first fix the pure weights up to common scale and the eight negative entries relative to it. Strict scale derivative fixes it, the star with normalization fixes the other entries and later blocks have strictly negative common derivative. Thus the Jacobian is invertible on the simplex. Dropping any row admits nearby exact alternatives by the inverse function theorem.

**Area alone.** Include the eighth positive edge at delay zero and drop the numerical crossing request. This gives 4,382 records. Equate each area with the baseline, using 4,381 scalar differences. Both triangles now fix all the signed entries at zero relative to the common pure mass $x$. Normalization gives $294x=1$. Every subsequent edge comparison against the baseline has the same meaning by strict increase of $H$. The same differential argument gives full rank. This works without a signed depth reading. The pure baseline is the same event at every delay.

**Full numerical inversion.** The [pooled tree](Gauge.md) uses 4,381 numerical areas to reconstruct arbitrary positive laws. For incident reciprocal readings $B=1/p_1+1/q$, $D=1/p_2+1/q$, $E=1/(p_1+p_2)+1/q$, the calibration is explicit,
$$
 1/q=E-\sqrt{(B-E)(D-E)} .
$$
In fact $B-E=p_2/(p_1(p_1+p_2))$ and the other difference interchanges the roles. Graph propagation and linear inversion follow. All three procedures attain the dimension bound for smooth measurements with locally Lipschitz inverse in their stated sense. The first two have global uniqueness at the counted target and a local inverse there.

## 3. Reproduction

[panel.py](panel.py) generates all nine charts, checking each mask against the actual signed receipt counts. Each question is encoded as delay, positive cell indices and negative cell indices. Each cell is a pre-answer label and a minus bit. At $c=0$ the extra positive edge is stored separately. The program evaluates all nine exact priors. To certify derivative rank modulo 1,000,003 it uses the 294 signed masses at delay zero followed by eight negatives at each further delay. The coordinates are invertible by the negative-indicator convolution. In these coordinates use $d=1-2\Pr(-)$ and include normalization as an equation. Multiplying the residual differential by $441/32$ gives coefficients $-216$ for negative total and $-819$ for unresolved variance. The block checks are independent of the written real-variable proof.

[gauge.py](gauge.py) reconstructs entire counted and skewed integer tables on four charts. Its arithmetic uses masses in unnormalized integer units with the corresponding known total. The area scales linearly with this change of unit. An exact modular inverse suffices since every input weight is between 1 and 4,021 and direct forward evaluation precedes the comparison. The real inverse follows from the rank proof, independently of the integer examples.

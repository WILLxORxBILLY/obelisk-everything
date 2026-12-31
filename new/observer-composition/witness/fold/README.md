# Six bins · An invertible panel can accept wholly wrong evidence

[Lean, 17 declarations](Fold.lean) · [Independent full walk](check.py) · [Replay](verify.sh)

## Physical geometry and available readings

All equations below hold over the rationals. The same real linear identities hold by extension. Supply both initial folded margins on six bins, a mass table realizing them or enough data to construct such a reference, and the reflecting walk. The known margins fix a reference only up to a choice. Different choices translate the ten unknown coefficients. Subtract the evolving reference at the correct stage. Normalization and subtraction require exact scalar processing. The remainder is a signed deviation.

Lift the unordered mass table to a symmetric ordered table by distributing off-diagonal mass equally to its two orderings and keeping diagonal mass unchanged. Write $Y$ for its deviation and $H_{ij}=\sum_{a\le i,b\le j}Y_{ab}$ on cuts $1,\ldots,5$. For folded row and column sums, the column prefix is the mass with maximum at most the cut, hence $H_{ii}$. The row prefix is the mass with minimum at most the cut, hence twice the ordered one-coordinate prefix minus $H_{ii}$. Both folded margins initially agree with the reference. Thus $H_{ii}=0$ initially, and the ordered margins of the deviation vanish. Extend $H$ by zeros at cuts 0 and 6. Mixed first differences recover $Y$ uniquely. Symmetry and zero diagonal leave exactly ten independent coordinates. At a strictly positive reference any finite family of directions can be uniformly scaled into actual nonnegative tables. On a restricted boundary population use its actual differences when asserting necessity.

In one specified tick propose a unit move in one of the four coordinate directions with weight $1/4$ each, holding at a blocked end. The one-coordinate reflecting Laplacian has prefix sum equal to right flux $y_{i+1}-y_i$. Applying this in each coordinate to the table update gives the second differences of $H$ in the two indices. Their two central coefficients of $-2$ cancel the old value after division by four. Thus
\[
 T H=(AH+HA)/4
\]
for five-path adjacency $A$. Ordered margins stay zero under the linear evolution of deviations. At each positive tick the two folded marginal prefixes are $H_{ii}$ and $-H_{ii}$. The evolving diagonal must be retained. The [checker](check.py) independently implements the full 36-cell reflecting walk, exchange fold, both margin prefixes, difference lift and cut stencil for every launch basis vector over sixteen ticks. The dynamics presuppose the indicated tick operation. A waiting interval need not be a tick.

## The ten equations

Use lexicographic coordinates $12,13,14,15,23,24,25,34,35,45$ and the first three cuts at odd ticks, first two at even ticks 2 and 4. At $(t,i)$ return $4^t(T^t H)_{ii}/2$. Write the ten scalars in chronological order as $(a,b,c,d,e,f,g,h,j,k)$. Then the initial coordinates are
\[
 \left(
 a,\ d,\ f-2a-3b,\ j-d-4e,\ b-a,\ e-2d,\
 4a+3b-3c-3f+g,\ a-b+c,\ 4d-j+k/4,\ -3a+2f-g+h/3
 \right).
\]
The determinant is $-12$. With both choices of even-tick sensor pairs independently ordered as $12,13,23$, the nine determinants in row order are $-12,-45,-108,-24,-90,-216,12,-18,-144$. The [Lean proof](Fold.lean) unfolds the actual symmetric stencil and proves both inverses for the first choice on arbitrary rational data. It proves that a miswired acquisition changing even one packet has a matching proper packet from a different launch. Every complete predicate of the ten scalars alone accepts every rational packet. For restricted physical starts this conclusion applies to the attained image. Linear rerouting collisions persist at small scales around interior launches.

The ranks of all five diagonals through successive ticks are $4,7,9,10$. Consequently no placement achieves this full task sooner than four ticks. With only the left prefix of one through five sensors the first full ranks occur at ticks $11,5,4,4,4$. Thus three sensors are necessary by tick four and the ten scalars suffice. Within fixed scalar linear tests ten are necessary by dimension. For deterministic adaptive choices from such tests with no advice the same bound follows along the zero transcript by retaining a nonzero common null vector and scaling. These counts concern geometric degrees of freedom. They do not price bit widths, activating the walk or proving a sensor's physical origin.

## Sharp repair with delayed geometry

Fix the stated ten readings. The only permitted additions here are further individual left-three diagonal readings of this walk at fixed positive ticks. An erasure is explicitly marked at its known place. An arbitrary scalar corruption may change any one symbol, including a supplementary symbol. Other readings retain their correct cut and stage. No plant evolution is altered by a read.

* Detecting one scalar corruption or recovering one marked erasure requires and admits **two extra readings**. Choose $(5,2),(6,1)$ if only later calls are available, or $(2,3),(5,2)$ when planning from launch.
* Correcting one unmarked scalar corruption requires and admits **four extra readings**. Choose $(6,1),(6,2),(7,1),(7,2)$.

**Lower bounds.** The stencil switches parity of $i+j$ at every application. Odd ticks depend only on the six opposite-parity launch coordinates. Even ticks depend only on the other four. The primary ten rows exhaust the dimension of each block. Recovering any $s$ erased entries requires at least $s$ extra rows in **each** block, since all erasures can fall there. Over the rationals a nonzero packet difference supported at at most one position defeats one-error detection. A nonzero difference supported at at most two positions yields a common received word by choosing one packet on one differing position and the other packet elsewhere. This defeats one-error correction. Conversely distances at least two and three suffice respectively by testing image membership and decoding the unique packet within one altered symbol. These are exactly the rank requirements after deleting one or two rows. The lower-bound witnesses scale into strictly positive tables.

**Sufficiency.** The [independent row reduction](check.py) verifies full column rank for all twelve one-deletion submatrices of each 12-row augmentation and all 91 two-deletion submatrices of the 14-row augmentation using exact fractions. The earliest possible completion from launch is tick five for detection and seven for correction with four extras, since the six odd-tick primaries already exhaust the three stationary readers through tick three. For correction at tick five only cut 2 of tick five has nonzero coefficients on all six odd primary coordinates. Indeed the other two give odd-block coefficients $(2,-2,-5,-1,5,0)$ and $(0,0,-36,0,0,15)$. With four extras exactly two odd extras are available, since two are needed in the even block. Each odd extra must have nonzero coefficients on every odd primary coordinate, since an adversary can erase the other extra and that coordinate. This is impossible before tick seven.

These protections cannot detect the equal-valued shadow, prove a read occurred or handle an arbitrarily shifted future stream. Those events need typed evidence outside the ten-equation inversion. A missing unmarked delivery is a deletion with unknown alignment and may leave the program pending forever.

## One inverse versus reconstruction from an unknown age

The launch subspace has trivial intersection with $\ker T$ by the packet inverse. On arbitrary symmetric sheets $T^2 h=T^2 k$ implies $Th=Tk$ by self-adjointness in the Frobenius inner product, or by the direct Lean calculation. Thus every fixed age preserves launch information in its full sheet by induction. The restriction to the image is injective, even though the ambient step is singular. For example the antidiagonal with entries $(1,-1,1,-1,1)$ is killed. The one-step inverse on the union of launches and later sheets needs at most one extra bit specifying the predecessor regime.

Write $e_{ij}$ for the symmetric unit pair. Put
\[
 W=e_{12}-e_{14}-e_{25}+e_{45},\qquad
 V=e_{13}-e_{15}-e_{24}+e_{35}.
\]
Direct substitution gives $TV=W/4$ and $T^2 W=W/4$. Therefore the distinct predecessors $4V$ and $4TW$ have identical successor $W$. A bit is necessary for the single inverse in this population. The second predecessor is genuinely attained after one tick. No algorithm can derive the bit solely from that successor.

More strongly, for each $r>0$ use launches $r4^k W$ at age $2k$ and $r4^{k+1} V$ at age $2k+1$. All arrive at the very same nonzero sheet $rW$ and have identical continuations from there under the autonomous walk. They have distinct launch coefficients. For every finite horizon $m$ choose the common reference $1/36$ on the ordered square and $r=1/(288\cdot4^{\lceil m/2\rceil})$. Each mixed first difference has magnitude at most $1/72$, so every launch is physical. The reference is stationary. Any label enabling exact launch recovery from full current state for ages $0,\ldots,m$ must therefore distinguish $m+1$ alternatives. Supplying age suffices by fixed-age injectivity and linear solution. This costs exactly $\lceil\log_2(m+1)\rceil$ extra bits at that cut, unbounded over horizons. A single common bounded label set cannot work for all ages even on strictly positive inputs. This concerns launch recovery, independently of the easier task of simply predicting the next sheet. The result assumes actual committed ticks. Waits can make the count of attempted activations differ from age.

Lean proves both packet identities, the abstract miswiring obstruction, fixed-age injectivity, the two families, their separation and the age-label implication. The lifting calculation, deletion arguments and finite matrix census are mathematical and executable checks. Run the entire directory with `bash verify.sh` using Lean 4.36 and standard-library Python.

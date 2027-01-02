# Full five-direction arithmetic

The flat case has 16 sites and 16 centers. Use $D=65536$ and $K$ with all 80 signs positive. The [generator](five.py) uses the earlier sparse integer-valued matrix and orbit enumerator. The values of its floating construction are small integers, with integer sparse arithmetic after conversion. Site translations and coordinate permutations preserve the star family. These actions partition the 16-bit strings into 151 orbits, checked against the prior table. They simultaneously permute the Pauli flip and phase masks. The full state space is used. Orbit multiplicities count all columns and all flip masks, including those outside the invariant vector sector.

## Incoming vector

Compute columns of $(K/27)^{80}$ on representatives of both parities. Start at integer scale $2^{52}$ and round each division by 27 to nearest. Permuting the representative columns gives the full matrix, as this algorithm commutes exactly with permutations. For each representative flip mask $a$, use the inverse column action to read entry $(x+a,x)$ for each $x$. Round again to scale $S=2^{44}$ and use the integer Walsh transform to get
$$
 z_{a,c}=\sum_x (-1)^{x\cdot c}[(K/27)^{80}]_{x+a,x}.
$$
Thus in the absence of rounding $z$ equals $D$ times the Pauli coefficient vector in coordinates $X^a Z^c$, with Euclidean norm $256$ times the Frobenius norm of the matrix. Here $b=A^t(c+a)$ is the center mask. Remove skew coordinates $a\cdot c=1$ by orthogonal projection.

For $L\ge\max(1,\|K/27\|)$ the error in this vector after starting at degree $n$ is at most
$$
 E_n=256(nD\, 2^{-53} L^n+D\,2^{-45}).
$$
Each matrix entry incurs at most half a grid unit per step, and Walsh is a scaled isometry. The [main intervals](bounds.txt) take $L=1.003$ from the [inherited norm certificate](../../Certificates.md). The [independent intervals](bootstrap.txt) take $L=1.014$ by the following test. If $x=\|K/27\|\ge1.014$, the sharper first error term with $x^{79}$ at degree 80 implies
$$
 1\le \frac{\|\widetilde z\|/256 + D2^{-45}}{1.014^{80}}+
 \frac{80D}{2^{53}\,1.014}<0.845
$$
by $x^{80}\le\|(K/27)^{80}\|_F$. This is impossible. The degree-80 normalized trace is also checked for overlap with the inherited interval. Only this cross-check and the narrower bounds require the inherited norm. The independent signed gain bounds use the observed integer vector.

## Signed steps

For destination $(a,c)$ and edge $(i,j)$ the input is $(a+e_i,c+h)$ where $h=A_j+e_i$. The left sign is $(-1)^{(a+e_i)\cdot h}$. Input and output must both be symmetric to survive. Indeed multiplication by a symmetric Pauli preserves symmetry exactly for commuting products. The implementation has already set all skew inputs to zero, then zeros skew outputs. The phase-mask permutation is linear, so it suffices to toggle the permuted shift on the permuted index.

Let $Q,Y,U$ be the squared norms of the incoming integer array, signed output before division by 27, and sum of absolute incoming contributions at each surviving destination before the same division, respectively. Each output norm includes orbit multiplicities. Only the signed array passes to the next step. For exact arrays the factors are
$$
 \eta=Y/U,\qquad u=U/(1280 Q),\qquad g=Y/(1280 Q)=\eta u.
$$
Here $1280=M^2r$. The cancellation is computed at each destination before squaring and before summation. The integer program checks the int64 range before sparse products, transfers and Walsh butterflies. For sums of squares and dot products it splits signed values into three 20-bit limbs with signed top limb. A chunk sum of $2^{16}$ products has absolute value at most $2^{56}$. All shifts and orbit sums after such partial sums use Python integers.

For a vector error bound $e$, the raw signed output has error at most $28 e$ by the operator norm bound. Taking absolute values entrywise is nonexpansive and each surviving move is a partial permutation, so the raw unsigned output has error at most $80 e$. After division and rounding the new signed error is bounded by $L e + D/(2S)$. For any recorded sum of squares $q$ and norm error $d$, [bounds.py](bounds.py) brackets the true norm by
$$
 [\lfloor\sqrt q\rfloor/S-d,\ (\lfloor\sqrt q\rfloor+1)/S+d].
$$
All lower endpoints used for squares or divisions are checked positive. Rational interval arithmetic bounds all products. The actual product also telescopes to $Q_{96}/Q_{80}$ times $(729/1280)^{16}$ for exact arrays. Integer sixteenth-root brackets are rounded outward. The averaged switched upper bound uses the [exact length-32 trace](../exact5.json).

## A second decomposition of the matched sum

[Cross products](cross.py) independently propagate to 160 and 32 with $L=1.014$. Let $C,E$ denote the approximate Walsh vectors in real units. Their exact counterparts have inner product $D\operatorname{Tr}(K/27)^{192}$. Symmetric coordinates suffice, and the full inner product is checked against degree 96. For any subset of coordinates the sum of the absolute componentwise product errors is at most
$$
 d=E_{160}\|E\|+E_{32}\|C\|+E_{160}E_{32}
$$
by Cauchy–Schwarz, also when leaving the small skew rounding residues in the norm estimates. If $s$ is the computed symmetric inner product and $v$ the corresponding sum of absolute products, the normalized error for any signed or absolute subsum is at most $d(1+v/s)/(s-d)$. The [receipt](cross.txt) gives less than $1.23\cdot10^{-8}$. This controls the shares in the **left** expansion of §3, with both degree powers normalized by the same total. In particular the negative signs at combined weights 22 and 24 are resolved. This calculation alone says nothing about the signs of the corresponding Jordan coefficients.

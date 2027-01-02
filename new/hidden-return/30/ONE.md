# 30.24 · The stationary hierarchy starts at 35

The same fixed detector on the same 135 positions with **one** noisy answer has stationary minimum exactly 35 at depth six. With two addressed answers the minimum rises to 50. This identifies the cost of admitting the second observation on an encoding that actually tracks the moving position.

For the lower bound in the first claim, the legal detector words evaluate to nonconstant charged rows. Under a stationary encoding, the map from positions to densities is an intertwiner for the turn group on their span. It must be nonzero on $V_{84}$ since a single charged row has a nonzero centered part there. Hence the star algebra must contain $V_{84}$. In 30.16–20, below degree 35 all fixed blocks have no extra stabilizer-fixed direction at all. For swapped blocks, the same argument in 30.21–22 excludes the 20-dimensional $(6,2)$ constituent of $V_{84}^{\bar N}$. Indeed it occurs once in the whole position module on sign orbits. Its presence in the visible part follows directly from the counted questions.

The 28 charged orbits of size two correspond to coordinate pairs. Their summed character columns evaluated on the 35 paired singular orbits are proportional to the cut signs of these pairs on a balanced partition. On a position represented by a signed four-subset, both root lines of a coordinate pair give $-1$ exactly when the two endpoints are on opposite sides. These functions vary. The only common nonconstant type between the unordered pair module and the complementary four-set module is $(6,2)$, of dimension 20. Thus it occurs in the visible part. Both 20 and 14 remain distinct irreducibles on $A_8$. Neither occurs in the commutant of a swapped block of size at most 24 under the sign subgroup. This proves the lower bound.

<!-- page -->

## 30.25 · An explicit one-answer instrument

In each position the 16 norm-four representatives give eight mutually perpendicular lines. This follows by transporting the coordinate frame of position 6. In the 35-dimensional space of complex symmetric traceless eight-by-eight matrices with Hilbert–Schmidt metric, write the normalized projector onto the seven-dimensional diagonal space in that frame. Each root reflection acts by orthogonal conjugation. These actions transport the encodings exactly.

For the fixed detector let $r$ be its real unit root. Let $P_-$ project onto the minus space of the reflection action and $P_0$ onto the line of $rr^\top-I/8$. These spaces are orthogonal. Use return effect $I/225$, other-agreement effect
$$
 \left(\frac{104}{225}+\frac18\right)I-\frac12 P_-+\frac{77}{360}P_0
$$
and the complement. All three are positive by inspection of the three scalar eigenvalues.

To verify, put $l=\sum_j r_j^4$ in the current frame. The root has two equal nonzero absolute coordinates on silence and eight on a hit. Hence $l=1/2$ or $1/8$. The two projection probabilities on the diagonal mixture are
$$
             \frac{2(1-l)}7,\qquad \frac{8l-1}{49}.
$$
For the first, a diagonal rank-one coordinate has squared minus norm $2r_j^2(1-r_j^2)$, and the identity contributes zero. For the second, the diagonal part of the centered root tensor has squared norm $l-1/8$ and its full norm squared is $7/8$. Substitution gives $119/225$ or $104/225$ exactly for other agreement.

The test is implemented at one fixed root. [weyl.py](weyl.py) checks the formula on all 1,080 lines and all 16,200 frame–root combinations, including a wider orbit than required. The construction is an upper bound without stationarity as well. The lower proof explicitly uses stationarity or continued access. The detector is noisy in both experiments.

<!-- page -->

## 30.26 · A finite window really can conceal a different update

The stationary assumption cannot be read off from successful finite tests. Take the exact 50-level staged model and an eight-valued private counter. Initialize to zero, increment cyclically on each turn and leave it unchanged on releases. On counter seven substitute a constant sign-independent last law. On all other cuts use the honest reader. Conditional unitaries and the cyclic shift realize the turns reversibly. This device is exact through six. After seven turns it is wrong, even on a repeated actor that leaves a given position fixed. It uses 400 levels. This counterexample demonstrates a quantifier error. It does not establish the existence of a cheaper clocked reader.

A stronger diagnostic holds **at the optimal stationary width itself**. Replace the second turn actions on the padded residual by the same honest actions followed by arbitrary global phases. The resulting trajectories of densities and all probabilities are unchanged. A phase returned relative to another coherent path is an additional target. Conversely, merely counting phases of a unitary cannot provide a lower bound here. The proof excludes small carriers even after passing to projective actions on the blocks that are actually seen.

The outstanding distinction concerns devices without a stationary position representation. Six-step interpolation only says that prepending a letter gives the prescribed action on the projections of depth-five tests. It gives a surjection on depth-six projections but no intertwiner on their complete span. The seven filters in 30.8 work despite this failure. The argument in 30.23 requires the next projection equality at a plateau. Replacing one statement by the other would silently assume an extra set of legal continuations.

# The direction a probability leaves out

Hold three transition probabilities fixed, one per pair of complex lines. Take all three to be one half. Ask whether the phase on the loop has positive imaginary part. The two phase angles $+\pi/4$ and $-\pi/4$ induce the same probabilities, the same Gram determinant and the same minimum dimension. They disagree on the answer.

In [the interactive experiment](../Loop.html) these two phases appear as a pair of points at equal height. A complete description of all the pairwise tests can leave a distinction that the joint experiment can make. The matrix calculation also shows when no joint experiment of the prescribed kind can exist.

## The common space

Take three isometries $A,B,C$ with the same number $r$ of columns. Write $A^\dagger B=aU,\ B^\dagger C=bV,\ C^\dagger A=cW$, with positive real scales less than one and unitary matrices. Multiplying $B$ on the right by $P$ and $C$ by $Q$ changes the three unitaries to $UP,P^\dagger VQ,Q^\dagger W$. Set $P=U^\dagger$ and $Q=(UV)^\dagger$. Two of the three disappear. The last becomes $H=UVW$. Each dimension obtained this way gives a solution in the original frames by the inverse change.

The three lists of columns taken together have Gram matrix

$$G=\begin{pmatrix} I & aI & cH^\dagger\\ aI & I & bI\\ cH & bI & I\end{pmatrix}.$$

The first block has rank $r$. On eliminating it, the second pivot is $(1-a^2)I$, also of rank $r$. The last Schur complement is a positive multiple of

$$R=\frac{H+H^\dagger}{2}-qI,\qquad q=\frac{a^2+b^2+c^2-1}{2abc}.$$

The only remaining feasibility test is $R\succeq0$. Each invertible elimination preserves rank. In the feasible case the least common dimension is $2r+\operatorname{rank}R$. To see why the bound is attainable, take a square Gram factor, choose an orthonormal basis in the span of its columns, and rewrite each column in this basis. All inner products survive. Splitting the resulting factor into its three groups gives the required isometries.

[Positivity](../checks/Loop/Phase.lean) · [Rank](../checks/Loop/Rank.lean) · [Minimum dimension](../checks/Loop/Carrier.lean) · [Arbitrary starting frames](../checks/Coordinates/Frames.lean) · [Kernel report](../checks/Coordinates/replay.log)

## The same error in two experiments

For a single complex line $H=x+iy$, hence $x^2+y^2=1$. Positive semidefiniteness demands $x\ge q$. Expanding the determinant gives $\det G=2abc(x-q)$. In the model with no upper limit on the carrier dimension, any point on that arc is available. There are three regimes.

| Threshold | Allowed phases | Worst error for the imaginary part |
|---|---|---|
| $q>1$ | None | No estimation problem |
| $0<q\le1$ | The arc with $x\ge q$ | $\sqrt{1-q^2}$ |
| $q\le0$ | Includes both imaginary poles | $1$ |

Fix $q\le1$. Even revealing the entire real part leaves the uniform error in the table unchanged. The two extremal phases share $x=\max(0,q)$. Their imaginary parts are opposite and as far apart as possible. Every estimator of $y$ from any function of $x$ returns a single answer there. Its maximum error is at least half their separation. Zero everywhere attains that bound. The determinant fixes $x$, and the bit $[y\ge0]$ selects the remaining sign. For $q<1$ the sign bit is necessary up to a choice of encoding on each two-point class. When $q=1$ there is only one phase.

The sensor on page 30 has an entire interval of missing components, where each fixed nonzero magnitude allows both signs. For fixed front and back readings the worst error for its normalized contrast is $e=2\sqrt{fb}/(f+b)$. The entropy increase from erasing the side depends only on its magnitude. Thus both experiments contain the same obstruction. An even reading can cost information and still leave the hardest signed decision entirely unresolved. This conclusion uses exact records and worst-case absolute error. It says nothing by itself about the typical error under an observed distribution of inputs.

[Scalar arc and recovery](../checks/Orientation/Orientation.lean) · [Mirror sensors](../checks/SensorProof/Angle.lean) · [One-bit classification](../checks/fresh/Otherness.lean) · [Compare the light experiment](../Bearing.html)

The formal scalar model starts with the displayed arc and affine determinant as definitions. The page 36 calculation identifies them with the scalar specialization of the matrix theorem. The angular parametrization and the laboratory interpretation are separate arguments.

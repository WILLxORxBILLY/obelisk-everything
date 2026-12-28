# How accurately can one tell which way the loop turns?

For fixed positive pair amplitudes put $H=x+iy$, $k=2abc>0$ and $q=(a^2+b^2+c^2-1)/k$. In the rank-one case the positive Gram criterion gives the allowed arc $x^2+y^2=1$ and $x\ge q$. Expanding the determinant gives $k(x-q)$. Those identifications are the scalar specialization of the page 36 calculation. [The formal model](Orientation.lean) starts with the arc and the affine determinant expression as definitions.

For $q\le 1$, the least possible worst absolute error in estimating $y$ from any function of $x$ is exactly

$$
\sqrt{1-\max(q,0)^2}.
$$

The proof uses two states at the same $x$ and opposite maximal $y$. Neither the exact determinant nor the whole real part helps this worst case. For $q<1$ these two states violate the v6 recovery test. With the determinant, one further bit saying whether $y\ge0$ suffices for full recovery. At $q=1$ the sole possible phase is $1$. For $q>1$ no triple exists. Compare the [light and entropy theorem](../SensorProof/README.md), where a different admissible set has the same reflection symmetry.

Use the [loop experiment](../../Loop.html) to choose three probabilities. The minimum dimension refers to the selected phase. The error bound refers to the entire arc at those probabilities.

From the edition root run

    bash checks/Orientation/run.sh

The [compiler and kernel replay](replay.log) covers the ten named theorems using the v6 recovery theorem and a direct minimax proof.

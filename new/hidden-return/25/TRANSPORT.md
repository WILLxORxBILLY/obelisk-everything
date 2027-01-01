## 25.12 · Optimal devices which keep the word

Keep the **same target** $p$ and error $E$. For positive $s\le u,\ t\le b$, let $D_A=sU,\ D_B=tV$. These are simulator matrices in a two-dimensional real representation. They do not replace the target waits. Put
$$
              q_{s,t}(w)=m+\frac{z_0}8 e^t D_w e,
        \qquad z_0=1-C/2 .
$$
The empty read is exact. For every nonempty word the signed forecast is positive and bounded by $a_w$ by componentwise attenuation. The lower strip bound is negative by 25.7. Thus any finite realization is optimal. For a common retention $\lambda$, set $s=\lambda u,\ t=\lambda b$. At each length $n$ the probability difference between any two histories is exactly the target difference times $z_0\lambda^n$. Every equality and strict ordering at **that length** is preserved.

For any such positive pair the orbit remembers the entire open word as a conditional row. The last letter of a nonzero-slope point is determined by whether slope is below one or at least one. Peel by formal linear inversion until slope zero and identify the remaining $A^j$ by first coordinate $s^j$. Testing empty and A separates the two coordinates. Thus the real orbit has no mergers, despite the uniform approximation and finite carrier dimension. This assertion concerns exact laws. A single private draw or measurement does not identify that point.

For the particular choice $s=t=1/2$, both blank transformations are injective on the full classical simplex in 25.13 and on the full qubit ball in 25.16. The issuable read separates AB from BA. Under this additional requirement the sharp minima are **three classical states and two quantum dimensions**. Two classical states are excluded by 25.9–10. The common-retention example $\lambda=4/5$ also fits both constructions.

<!-- page -->

## 25.13 · The three-state threshold

**Theorem.** The ordered law $q_{s,t}$ has a realization on three classical states exactly when
$$
                              s+t\le1 .
$$
At least three are necessary. The histories empty, A, B have affinely independent coordinates $e,se,t(1,1)^t$. The constant, empty-read and after-A tests separate all affine coordinates. Consequently the real rank including the constant is three.

**Construction.** Put $h>0$ between $t/(1-t)$ and $(1-s)/s$. In coordinates $y=\operatorname{diag}(1,h)x$, the two matrices become
$$
 \begin{pmatrix}s&s/h\\0&s\end{pmatrix},\qquad
 \begin{pmatrix}t&0\\th&t\end{pmatrix}.
$$
Their column sums are at most one. Add a third absorbing state taking the missing mass. Start in state one. Read $5/8$ there and $m$ elsewhere. These are stochastic actions of nonzero determinant. Such $h$ exists exactly under the displayed condition.

**Necessity reduces to a triangle.** Any three-state solution spans the full probability plane affinely by the rank test. The affine map from this plane using the empty and after-A answers to recover $x$ is an isomorphism onto the predictive plane. On attained points it intertwines both stochastic maps with $D_A,D_B$, so it does so on the whole plane. The probability simplex gives a nondegenerate triangle $K$ invariant by inclusion and containing $e$. This argument permits arbitrary hidden bases and distributions.

Since $D_A^n e\to0$, the origin belongs to $K$. We must consider positions on the boundary as well as in the interior. A construction with a third absorbing state alone would not prove the lower bound.

<!-- page -->

## 25.14 · Boundary triangles and edge tests

If zero lies in the interior of an edge, its tangent cone is a half-plane through zero invariant under both invertible shears. Its boundary line would have to be invariant under both. No such line exists. At a vertex the invariant pointed cone contains $e$ and by iteration of B also the second coordinate ray. A vector with negative second coordinate would bring in $-e$ by repeated A. A negative first coordinate would bring in the negative second ray by repeated B. Thus the cone is exactly the positive quadrant.

The remaining edge then joins $(x,0)$ and $(0,y)$ with $x,y>0$. Testing its two endpoints under the opposite shear gives
$$
        y/x\le(1-s)/s,\qquad x/y\le(1-t)/t.
$$
Multiplication gives $s+t\le1$.

Suppose instead that zero is interior and $s+t>1$. A positive diagonal change of basis makes the two shear coefficients $\rho$ and $1/\rho$ in $sU_\rho,tV_{1/\rho}$, where the subscript denotes the off-diagonal entry. Choose
$$
                  (1-s)/s<\rho<t/(1-t).
$$
For two consecutive counterclockwise vertices $(x,y),(X,Y)$ of the transformed triangle let $\Delta=xY-yX>0$. An outward normal is $(Y-y,x-X)$, its value on the edge is $\Delta$. Testing the second vertex under the upper shear and the first under the lower gives
$$
    Y(Y-y)\le\frac{1-s}{s\rho}\Delta<\Delta,\qquad
    x(x-X)\le\frac{(1-t)\rho}{t}\Delta<\Delta.
$$
These strict tests and positive determinants survive small perturbations. We may assume all three first coordinates are nonzero. The next argument uses only these tests on the perturbed triangle.

<!-- page -->

## 25.15 · Three edges cannot all pass

Write $v=y/x,\ w=Y/X$ on the directed edge. Rearranging the last two strict tests gives
$$
 x^2 < xX(1+w-v),\qquad
 Y^2 < xX(vw+w-v).
$$
The right sides are positive, so multiplying and dividing by $(xX)^2$ yields
$$
 0<(1+w-v)(vw+w-v)-w^2
     =(w-v)F(v,w),\qquad F(v,w)=1-v+vw.
$$
The sign of $w-v$ is the sign of $xX$ since $\Delta>0$.

The first coordinates have both signs. Negate the whole triangle if necessary so two are positive. Start at the first of the two consecutive positive vertices. Call the three slopes $i,j,k$ in that cyclic order. The determinant signs give $i<k<j$. The strict edge tests demand
$$
             F(i,j)>0,\qquad F(j,k)<0,\qquad F(k,i)<0 .
$$
Now $k(1-i)>1$ forces $k>0$ since $i<k$. Hence $j>0$ and $1-i>0$. But
$$
          F(i,j)=j F(k,i)+(1-i)F(j,k)<0 ,
$$
a contradiction. This finishes the lower bound for **every** three-state stochastic implementation. [Lean](proof/Attain.lean) checks the two polynomial identities over integers. Their use for real slopes follows by the displayed expansions.

The [finite controls](checks/independent.py) also test all 3,536 triangles strictly surrounding zero with vertices on the specified seven by seven integer grid. Every such triangle has a tight or violated test for the pair $U/2,V/2$. The argument above is independent of the grid.

<!-- page -->

## 25.16 · The one-qubit threshold

**Theorem.** A qubit realizes $q_{s,t}$ exactly if and only if
$$
                     (1/s-s)(1/t-t)\ge1 .
$$
**Necessity.** On differences of qubit density matrices the trace norm is the Euclidean length of the Bloch-vector difference. A trace-preserving positive map contracts this norm. Take the real span of reachable differences and quotient by the kernel of all suffix effects. The quotient is exactly the plane of 25.12, since empty and A separate it. The induced norm minimizes Euclidean length over an affine fibre. Orthogonal projection to the kernel complement makes it an inner-product norm. Thus some positive definite $G$ makes both matrices contractions. This includes translated channels and invisible directions. Blank instruments certain on the reachable set can be completed as in 24.17.

Write $G=S^tS$. The conjugated upper shear differs from identity by the rank-one matrix $(Se_1)(S^{-t}e_2)^t$ whose factors are perpendicular. In an orthonormal basis its shear coefficient is $G_{11}/\sqrt{\det G}$. The lower one similarly has coefficient $G_{22}/\sqrt{\det G}$. Their product is at least one. For a nonnegative coefficient $h$, the larger singular value of the determinant-one shear is the positive solution of $\sigma-1/\sigma=h$. This follows by summing the squared singular values. Contraction therefore requires each coefficient bounded by its corresponding factor in the displayed inequality.

**Sufficiency.** Choose $1/(1/t-t)\le h\le1/s-s$ and set $S=\operatorname{diag}(1,1/h)$. The conjugated matrices $sU_h,tV_{1/h}$ contract the Euclidean plane. Initialize at unit X in the Bloch XZ plane and read the effect $m I+(z_0/8)\sigma_X$. Both eigenvalues are in $[3/8,5/8]$. The required channel extensions follow next.

<!-- page -->

## 25.17 · Positive execution and the two thresholds

Each planar contraction has positive determinant. Use a singular value decomposition with two proper rotations and diagonal entries $p,q\in(0,1]$. The rotations act by qubit unitaries around Y. Between them apply a Pauli Z flip with probability $(1-p)/2$ and independently an X flip with probability $(1-q)/2$. The average multiplies X and Z by $p,q$ and Y by $pq$. This proves complete positivity, trace preservation and linear invertibility. The read uses the two complementary effects and then re-prepares the closed frame. Neither an inverse measurement nor a physical rotation law in Obelisk is assumed.

For common retention $s=\lambda/R,\ t=\lambda\alpha/R$ the sharp cutoffs are
$$
 \lambda_3=\frac R{1+\alpha}=0.8055941442\ldots,\qquad
 \lambda_2^{\rm qubit}=\frac R{\sqrt{(J+\sqrt{J^2-4\alpha^2})/2}}
       =0.9879098096\ldots,\quad J=1+\alpha+\alpha^2 .
$$
The second threshold comes from the larger root in $(R/\lambda)^2$. Both inequalities include equality. At $\lambda=0.9$ the qubit fits this ordered law and three classical states are impossible. The read remains minimax in both the low- and high-retention examples. These are thresholds for the stated calibrated family, not for all optimal devices.

At $\lambda=1$ the simulator law would give the original signal with a changed offset and a nonzero amplitude. The two-limit argument of 25.5 again rules out every finite quantum realization. For each $0<\lambda<1$ a larger finite classical device exists by [24.18](../24/COST.md) with the adjusted effect. The size must diverge as $\lambda$ tends to one by compactness at each fixed dimension. The minimum dimension of an unrestricted optimum nevertheless stays two.

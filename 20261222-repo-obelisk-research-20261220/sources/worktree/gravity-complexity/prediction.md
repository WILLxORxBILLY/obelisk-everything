# Why a common response appears

The earlier cell model required equalization of each row while preserving its sum. Here the row can issue any array of linear predictions. A loss function, a family of hidden placements and a distribution of signs replace that mixing assumption. This makes it possible to identify precisely where a proposed physical principle would enter.

## Raw data from the port

In the Obelisk boundary basis let
$$
J=\begin{pmatrix}0&1\\0&0\end{pmatrix},\qquad S_t=I+tJ,\qquad
H=\begin{pmatrix}a&p-iw\\p+iw&b\end{pmatrix}.
$$
The [port identities](Port.lean) identify $J$ with the boundary element and $S_{1},S_{-1}$ with a modular generator and its inverse. Since $J^2=0$, a word of signed unit glides is $S_t$ with $t$ the sum of its signs. Every raw word preserves the determinant. Its effect on the **coefficients** is
$$
S_t H S_t^\dagger-H=t^2D(H)+tL(H),
\quad D(H)=JHJ^\dagger,\quad L(H)=JH+HJ^\dagger.
$$
In the ordered coordinates $(a,b,p,w)$ the increments are $(bt^2+2pt,0,bt,0)$. The only varying operator entries are therefore $(t^2,2t,t)$, with $D=(1,0,0)$ and $L=(0,2,1)$. Static entries have zero optimal increment. The chosen coordinates count the real off-diagonal once.

## The prediction problem

Take a row of $n\ge2$ addresses. A history allows a count $k$ of incoming events, with maximum $K$ over the nonempty finite set of compatible histories. Each event applies a single unit glide at one address in this row. The observer knows neither the locations nor the signs. The possible placements must include every choice of a single address receiving all $K$ events. In particular the observer cannot use a known diagonal location. This is a real information restriction.

For a fixed allocation $m_1,\ldots,m_n$ summing to $k$, take the signs at each site to be independent fair signs conditional on that allocation and history. The signs here are internal glide choices. The optional signed packet labels in the [other experiment](hardness.md) have a separate meaning.

Choose an arbitrary vector of predicted operator increments $X_j$ at each site. Minimize the worst expected loss
$$
\max_{\text{allowed }m}
\sum_{j=1}^n \mathbb E\left[\left\|X_j-t_j^2D-t_j L\right\|^2\right].
$$
Here $t_j$ is the signed sum at site $j$. The maximum is over placements and counts. The expectation is over signs. This asymmetry is a hypothesis. No direction of curvature, falloff exponent or metric appears in the objective.

**Prediction theorem.** The unique minimizer is
$$
X_j^*=\frac K n D
\quad\text{for every }j.
$$
The result holds for any fixed positive definite inner product on coefficient space shared across sites, by taking orthonormal coordinates. The site weights are equal.

### Proof

For $m$ independent signs the first four moments of $t$ are $0,m,0,3m^2-2m$. Averaging over the last sign proves these by induction. Thus the [site loss](Walk.lean) is
$$
\left\|X_j-m_jD\right\|^2+V(m_j),\qquad
V(m)=2m(m-1)\|D\|^2+m\|L\|^2 .
$$
Consider first the $n$ placements that concentrate $K$ events at one address. The average loss over those placements is exactly
$$
B+\sum_j\left\|X_j-\frac K n D\right\|^2,\qquad
B=K^2(1-1/n)\|D\|^2+V(K).
$$
The worst loss is at least this average. Thus only the displayed candidate can attain $B$. This averaging argument assigns no prior probability to the hidden address.

For the candidate, the loss at a single address carrying all $k$ events falls below $B$ by
$$
(K-k)(K+k-2K/n)\|D\|^2+V(K)-V(k).
$$
This is nonnegative for $0\le k\le K$ because $n\ge2$ and $V$ is nondecreasing on the nonnegative integers. Distributing the same events across several addresses reduces the candidate's loss by a further
$$
3\|D\|^2\left(k^2-\sum_j m_j^2\right)\ge0.
$$
Hence the bound is attained and sharp. [Location proof](Radius.lean) · [Operator proof](Projection.lean) · [Arbitrary placements](Allocation.lean)

When the physical count is given, $K=k$. A restricted observer has a common optimal prediction even if the actual coefficients at individual addresses differ. The result requires neither row communication nor conservation of a row sum as an optimization constraint. It establishes no physical mechanism that broadcasts the optimal answer.

## From a matrix to a spherical metric

**Additional hypothesis.** Take the optimal prediction for a specified actual count as the common kinetic symbol of a probe. Then
$$
\widehat H=H+uJHJ^\dagger,\quad
u=k/n,\quad
\det\widehat H=\det H+u b^2.
$$
With $a=2V+R$ and $b=-R$ the [negative determinant](Bridge.lean) is
$$
2VR+(1-u)R^2+p^2+w^2.
$$
Use the same radial frame on all layers. Assign equal area to each of the $n^2$ ordered positions so that $r=hn$, take $p,w$ as orthonormal angular components, fix the normalization of the cone, and conserve $k$ between layers during a quiet interval. These inputs give
$$
ds^2=-(1-u)\,dv^2+2\,dv\,dr+r^2d\Omega^2,\qquad
u=\frac{hk}{r}=\frac{2M}{r}.
$$
Here $M=hk/2$ in geometric units. This is the constant-mass case of the [ingoing Vaidya metric, equation 2.5](https://arxiv.org/pdf/gr-qc/0308013#page=3). Its curvature invariant is $48M^2/r^6$. Thus $\mathcal I=r^4 R_{abcd}R^{abcd}=12u^2$. The last conversion is classical geometry supplied to the Lean theorem. One value of the determinant at one position alone could never establish curvature. It requires the radial profile and the spacetime interpretation across layers.

**A control.** Change the signs to all positive. Then the concentrated word has $t=k$ with certainty. Even for known $k$ and unknown single location the optimal mean increment becomes $(k^2D+kL)/n$. The linear mass law has lost its original derivation. Change the score to error in the raw determinants and every target is simply $\det H$. Computation alone selects neither the statistics nor what the probe reads.

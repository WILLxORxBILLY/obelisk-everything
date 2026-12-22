# What selects the coincidence rule and the null direction?

Two assumptions do different jobs. Attenuation under enlargement of a uniformly sampled ordered table restricts where a write can occur. Exact addition under repeated positive updates restricts what a write can do. Together they leave a direction and a gain to be supplied.

## Which positions can respond?

Let $S$ range over all nonempty finite chains of nonapex labels. For a single event assign each ordered pair a real-linear increment $D^S_{ij}$ on the same space of Hermitian two-by-two symbols. Require the following.

1. Every strictly increasing injection $u:S\to T$ preserves the response, so $D^T_{u(i),u(j)}=D^S_{ij}$. This includes insertion of arbitrary extra labels.
2. All increments send positive semidefinite inputs to positive semidefinite outputs. The next section gives a sufficient condition.
3. A uniform average over the full square $S^2$ attenuates a single event. It suffices that the trace of the mean increment at the identity tends to zero as $n=|S|\to\infty$.

Embedding a singleton or a two-element chain realizes every pair. Consequently there are just three maps $D_{<},D_{>},D_{=}$, independent of $n$. Counting gives

$$
\bar D_n=\frac{n-1}{2n}(D_{<}+D_{>})+\frac{1}{n}D_{=}.
$$

By attenuation and positivity both strict increments have zero trace at the identity. Their outputs there are positive semidefinite, hence zero. A positive linear map vanishing at $I$ vanishes everywhere, by applying it to $-cI\le H\le cI$ for sufficiently large $c$. Thus $\bar D_n=D_{=}/n$. The surviving positions are precisely the swap-fixed pairs when $D_{=}$ is nonzero. The [setpoint calculation](Incidence.lean) identifies these positions with the lateral boundary.

**Dependence on the sampling rule.** The full square includes both strict orders. Only the triangle $i\le j$ consists of cells in that meridian. Sampling the triangle uniformly instead gives $2D_{=}/(n+1)$ after attenuation, with the omitted order unconstrained. Folding the square with weight two on strict unordered pairs and one on the diagonal preserves $D_{=}/n$. The distinction matters at finite $n$.

Naturality under all order embeddings is stronger than invariance under bijections of chains. With bijections alone, the assignment $D^S_{ij}=D/n$ at every position also has mean $D/n$. Without positivity opposite strict increments can cancel. The theorem uses a specified average over positions. It supplies no mechanism synchronizing physically independent probes.

## What can a repeated write do?

Let $T=\mathrm{id}+D$ be a real-linear event rule on Hermitian symbols. Require $T^2=\mathrm{id}+2D$ and preservation of the positive cone by $T$. Then $D^2=0$, so $T^m=\mathrm{id}+mD$ for every natural $m$. For $H\ge0$ the positive matrices $T^m(H)/m$ tend to $D(H)$, proving positivity of the increment.

**Selection theorem.** Every nonzero such increment has the form

$$
D(H)=\beta\,\operatorname{tr}(P_-H)P_+=\beta JHJ^\dagger,
\qquad J=|+\rangle\langle-|,\quad P_-=I-P_+,\quad \beta>0.
$$

Here $P_+$ is a unique rank-one orthogonal projection, the kets span the indicated lines with unit norm, and $\beta=\operatorname{tr}D(I)$. The phases have no effect.

**Proof.** Positivity gives $U=D(I)\ge0$, and $U\ne0$ by the order bound above. If $U\ge cI$ for some $c>0$, applying $D$ gives $0\ge cU$, impossible. Thus $U=\beta P_+$ has rank one. For $0\le H\le CI$, the bound $0\le D(H)\le CU$ confines the range of $D(H)$ to that same line. Since positives span the Hermitian space, $D(H)=\operatorname{tr}(AH)P_+$ for a Hermitian $A$, using the nondegenerate trace pairing. Testing rank-one inputs shows $A\ge0$. Now $D(U)=0$ gives $\langle+|A|+\rangle=0$, so $A|+\rangle=0$ by positivity. Its trace is $\beta$, hence $A=\beta P_-$. Conversely this formula gives a positive increment with square zero. $\square$

The conclusion gives complete positivity as well. It does not make $T$ a normalized quantum channel. In the selected basis the increment adds $\beta H_{--}$ to the upper diagonal entry and leaves the other entries unchanged. With the same direction and gain for every event, $k$ events each writing at all $n$ diagonal positions yield the mean symbol $H+(k\beta/n)JHJ^\dagger$. The [port calculation](Port.lean) evaluates its determinant. Choosing the direction to follow an ingoing radial frame, defining area and energy units, and identifying this mean with a common propagation symbol remain physical inputs.

## Verification

[Selection.lean](Selection.lean) proves the map selection directly on the Lorentz cone $\{(t,x):t\ge\|x\|\}$ over any real inner-product space. Its theorem `selected` produces a unit $s$ with $D(1,0)=a(1,s)$, $a>0$, and $D(t,x)=(t-\langle s,x\rangle)D(1,0)$. For the three Pauli coordinates $P_+=(I+s\cdot\sigma)/2$ and $\beta=2a$. The file also checks the two-write implication and positivity from additive repeats. The [attenuation proof](Attenuation.lean) checks the finite count, limit and support conclusion. [Join.lean](Join.lean) composes these with conservative row sharing to derive the common quadratic shift for a general family of initially unspecified operators. [Lean output](selection.log).

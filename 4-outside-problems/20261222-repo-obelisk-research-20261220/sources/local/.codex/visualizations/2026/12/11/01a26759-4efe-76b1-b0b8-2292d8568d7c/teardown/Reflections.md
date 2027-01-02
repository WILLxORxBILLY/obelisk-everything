# One preparation and one readout suffice

**Mathematical supplement · 11 December 2026**

The four-state cutoff survives a change of experiment. Prepare one point and measure just its horizontal coordinate. An extra gate before measurement reveals the other coordinate. This gives a test with **23 probabilities** and a sharp cutoff for every product angle from 60° through 90°. A separate geometric argument covers arbitrarily many vertices.

These are written derivations. The [existing Lean theorem](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Memory/FourStateSixty.lean#L46) covers the original 60° experiment with four preparations, two probes and 56 probabilities. The arguments below extend the [reachable-space and reverse-matching proof](/Users/will/Developer/obelisk-v6/research/record-cutoffs/four_state_sixty.md#L22) and the [four- and five-vertex analysis](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/SixtyDegreeMemory.md#L68). Neither extension has been checked in Lean.

## 1. The scalar experiment

Let $0\le a\le1$, let $\beta$ be the angle between reflection axes, and set $\alpha=2\beta$. Use

$$
A=a\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad
B=a\begin{pmatrix}\cos\alpha&\sin\alpha\\\sin\alpha&-\cos\alpha\end{pmatrix}.
$$

Words run from left to right, so appending $B$ applies $B$ last. Starting at $p=\lambda e_2$ with $0<\lambda\le1/\sqrt2$, let $z_w$ be the point after word $w$. The only probability requested is $(1+(z_w)_1)/2$. A classical device has one initial distribution $q$, two fixed column-stochastic matrices $T_A,T_B$, and a fixed row $u$ with entries in $[-1,1]$. Its probability is $(1+u q_w)/2$, where $q_{wg}=T_gq_w$ and $q_\varnothing=q$.

**Theorem 1.** For $\pi/3\le\alpha\le\pi/2$, the following are equivalent.

1. A device with at most four states agrees on all words of length at most three and the length-four words ending in $B$.
2. Such a device agrees on every finite word.
3. $a^2(1+\cos\alpha)\le1$.

Every individual device of this size that passes the finite test agrees on every scalar word. The count is $1+2+4+8+8=23$. At 60° the inequality becomes $3a^2\le2$. This changes the experiment and permits longer words. It gives no lower bound on the number of tests needed and makes no assertion about unmeasured preparations of the same device.

### Recovering the second coordinate

Assume $a>0$. Define a linear map on hidden columns by

$$
Ex=\left(ux,\ \frac{uT_Bx/a-\cos\alpha\,ux}{\sin\alpha}\right).
$$

For each $|w|\le3$, both $w$ and $wB$ are tested. The first row of the visible matrix $B$ therefore gives $Eq_w=z_w$. The second row of $E$ is a calculation. Its coefficients need no probability bound.

Write $R_j=\operatorname{span}\{q_w:|w|\le j\}$. The points $p$, $Ap=-ap$ and $Bp=a\lambda(\sin\alpha,-\cos\alpha)$ are affinely independent. Since hidden columns have unit mass, adjoining the mass coordinate to $E$ proves $\dim R_1\ge3$. Either $R_2=R_1$ or $R_2$ is the whole hidden space. In both cases $R_2$ is invariant. For $g=A,B$, the identity $ET_gx=gEx$ holds on the spanning columns of $R_2$ by the length-three reconstruction, hence throughout $R_2$. Induction gives all-word agreement. No inverse of a preparation matrix occurs, including when the reachable span is proper.

Let $\Delta$ be the hidden probability simplex. The image $P=E(R_2\cap\Delta)$ is invariant, contains $p$ and has at most four vertices. Indeed, if the span is full, the simplex has at most four vertices. Otherwise it is a three-dimensional linear subspace of four-space. The unit-mass section is then a plane cut by four coordinate half-planes, giving at most four vertices. A linear image cannot increase their number.

Theorem 2 below with $k=4$ gives $a\cos\beta\le\cos(\pi/4)$, equivalent to condition 3. Conversely its regular square of circumradius one lies in the readout square and contains the disk of radius $1/\sqrt2$. Decompose $p$ and both images of each vertex into convex combinations of vertices. The coefficients give $q,T_A,T_B$, and the first coordinates give $u$. This device works for all words.

If $a=0$, all target means vanish and one state suffices. For any passing device $u$ vanishes on $R_3$. This span is invariant because $\dim R_0=1$ and each strict growth step adds at least one dimension until growth stops or the full space is reached. This also proves the individual-device assertion at zero.

## 2. A sharp geometric interval for every $k\ge4$

**Theorem 2.** Let $k\ge4$ be an integer and write

$$
b=\frac{\pi}{k+2},\qquad \theta=\frac{\pi}{k},\qquad b\le\beta\le\theta.
$$

A convex hull of at most $k$ points containing some nonzero point and invariant under $A,B$ exists exactly when

$$
a\cos\beta\le\cos\theta.
$$

At equality every such hull is a regular $k$-gon centered at zero, with one vertex direction $(\beta-\theta)/2$ modulo $\theta$. Scale is free. The angle interval is continuous. The product rotation need not have finite order.

**Attainment.** Take the regular polygon of circumradius one with vertex angles $t+2i\theta$ for $t=(\beta-\theta)/2$. The outward normals have angles $t+\theta+2j\theta$ and the supporting height is $\cos\theta$. Each reflected vertex direction differs from a normal by $\pm\beta$ modulo $2\theta$. Since $\beta\le\theta$, the largest normal projection after damping is $a\cos\beta$. This proves sufficiency, extending the [regular construction](/Users/will/Developer/obelisk-v6/ObeliskV6/Analysis/Information/MemoryPolygon.lean#L17) to real angles.

### How the rotations bound all gaps

For necessity and rigidity suppose $a\ge\cos\theta/\cos\beta>0$. Starting from a nonzero $v$ in the hull, the points $(BA)^jv$ for $0\le j<\lceil\pi/\beta\rceil$ have cyclic directional gaps at most $2\beta<\pi$. They fit in no closed half-plane through zero, so zero is interior.

If a vertex maximizes the projection on a unit direction and their unsigned angular separation is $s$, positivity gives $s<\pi/2$. One of $AB,BA$ rotates toward the direction by $2\beta$ and scales by $a^2$. Thus $a^2\cos(s-2\beta)\le\cos s$, giving

$$
\tan s\le\frac{a^{-2}-\cos(2\beta)}{\sin(2\beta)}
\le\frac{\tan^2\theta+\tan^2\beta}{2\tan\beta}=\tan T,
\qquad 0<T<\pi/2.
$$

The last expression decreases as $\beta$ increases to $\theta$. Also

$$
\tan(T-\theta)=
\frac{\sin^2(\theta-\beta)}
{\sin(2\beta)+\tan\theta\,\sin^2(\theta-\beta)}.
$$

Evaluate at $\beta=b$, use $\theta-b=2b/k$ and $\sin(2b)\ge(3\sqrt3/\pi)b\ge8b/5$ by concavity on $[0,\pi/3]$. This gives

$$
0\le T-\theta\le \frac{5b}{2k^2}.
$$

Every edge normal is within $T$ of each endpoint direction. Thus vertex gaps and successive normal gaps are at most $2T$. Since $(k-1)T<\pi$, the hull has exactly $k$ vertices.

### Incidence and reverse matching

Write $v_i=r_i(\cos t_i,\sin t_i)$ in cyclic order. Let $p_i$ be the reciprocal support height on the edge from $v_i$ to $v_{i+1}$, with outward normal angle $\phi_i$. Lift angles by adding $2\pi$ every $k$ steps. The incident offsets $x_i=\phi_i-t_i$ and $y_i=t_{i+1}-\phi_i$ lie in $(-\pi/2,\pi/2)$ and sum over both lists to $2\pi$. Indeed the normal faces both endpoints and the gap between the endpoints is below $\pi$. Then

$$
r_i p_i\cos x_i=r_{i+1}p_i\cos y_i=1,\qquad
\prod_i r_i p_i\ge\sec^k\theta.
$$

The inequality follows by multiplying the incidences and applying strict concavity of $\log\cos$ to the $2k$ offsets of mean $\theta$.

Pair vertex $i$ with normal $j-i$. Put $e_i=t_i+\phi_{j-i}-\beta$. Advancing $j$ by one increases the mean of the $k$ errors by $2\pi/k$, so choose $j$ giving mean of magnitude at most $\theta$. A difference of errors equals the difference of two forward arcs of the same number $q$ of gaps, one from each list. Each arc lies between $2\pi-2(k-q)T$ and $2qT$ by bounding its complement. Consequently

$$
D=\max e_i-\min e_i\le 2k(T-\theta)\le5b/k.
$$

The two reflected images obey every supporting inequality. For the matched normals this gives

$$
a r_i p_{j-i}F(e_i)\le1,\qquad
F(e)=\max\{\cos(e-\beta),\cos(e+\beta)\}.
$$

If $|e_i|\le2\beta$ throughout, all factors are at least $\cos\beta$. Otherwise negate all errors if needed, using evenness of $F$, so $\max e_i>2\beta$. Their mean $\mu$ now satisfies

$$
\theta\ge\mu>2\beta-\frac{k-1}{k}D
\ge2\beta-\frac{5(k-1)b}{k^2}\ge\beta.
$$

The mean minimizes the sum of squared distances, so comparison with the midpoint of the range bounds the variance by $D^2/4$. Hence

$$
\frac12\sum_i(e_i-\beta)^2
\le\frac{k}{2}\left[\left(\frac{5b}{2k}\right)^2+\left(\frac{2b}{k}\right)^2\right]
=\frac{41b^2}{8k}
\le\frac{41b^2}{32}
<1-\cos^4 b\le1-\cos^k\beta .
$$

The strict inequality uses $(1+\cos^2 b)\sin^2 b\ge63b^2/(4\pi^2)$, since $b\le\pi/6$ and $\sin b\ge3b/\pi$. Each factor is at least $1-(e_i-\beta)^2/2>0$. The product of these lower bounds is at least one minus the sum of the deficits. Thus in either case $\prod_iF(e_i)\ge\cos^k\beta$.

The matching uses every normal once. Multiplying yields

$$
1\ge a^k\left(\prod_i r_i p_i\right)\prod_i F(e_i)
\ge \left(\frac{a\cos\beta}{\cos\theta}\right)^k .
$$

At equality strict concavity forces every offset to equal $\theta$. All angular gaps are $2\theta$, and the incidence identities force equal radii. The matched errors are consequently constant, of absolute value at most $\theta<2\beta$. Here $F(e)=\cos\beta$ forces $e=0$. Substitution gives the vertex directions stated above.

## 3. Where the operational conclusion stops

Theorem 2 concerns polygons. It applies directly when the readout intertwines the gates on **every** hidden column. A general experiment only forces this relation on the reachable span. For four states the simplex section argument in Theorem 1 closes the gap. With five states, a three-dimensional section of the four-simplex can have six vertices. The [separate five-state proof for 60°](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/SixtyDegreeMemory.md#L118) needs a further trace argument. No unrestricted $k$-state lower bound for $k>4$ follows here from vertex counting alone.

## 4. Fifteen pooled settings across the whole interval

The [parallel pooling argument for 60°](/Users/will/.codex/visualizations/2026/12/11/01a2673d-bbc7-7640-b742-a53d189e8783/kernel/Experiment.md#L1) uses quaternion multiplication to detect a rank-one error. Here it also works for the horizontal readout and every angle in Theorem 1. This counts pooled settings, still using 23 distinct strings. We keep our chronological word convention.

For $a>0$, measure separately the seven words of length at most two and the four length-three words ending in $B$. Write $U=T_A$, $V=T_B$, $g=u$ and let

$$D=\begin{pmatrix}
gU-ag\\
gVU+agV-2a^2\cos\alpha\,g\\
gV^2-a^2g
\end{pmatrix}.$$

For each of the empty word, $A$ and $B$, the eleven plain means suffice to check that the three rows vanish on its hidden column. This follows from the corresponding identities for the two visible matrices. Also $E$ already recovers the three affinely independent images there. Hence $D$ has rank at most one.

Use the four length-two prefixes $AA,AB,BA,BB$ indexed by $j=0,1,2,3$. For each prefix append the three suffixes $A,AB,BB$ indexed by $i=1,2,3$. The errors in their measured means form a matrix $Z$ equal to $D$ on the four prefix columns, since every correction term in $D$ is already fixed. Thus $Z=vw^t$ for real columns of lengths three and four. Use four further settings with pooled errors

$$\frac13\begin{pmatrix}
 Z_{11}+Z_{22}+Z_{33}\\
 Z_{10}+Z_{23}-Z_{32}\\
 Z_{20}+Z_{31}-Z_{13}\\
 Z_{30}+Z_{12}-Z_{21}
\end{pmatrix}.$$

Each setting privately draws one of its three words uniformly, inverting the binary outcome on a minus sign. Its target is the same signed mean of the prescribed visible outputs. The model receives only the gate string. Expanding squares, the sum of the four squared errors equals $\|v\|^2\|w\|^2/9$. Thus all four settings pass exactly when all twelve remaining errors vanish. Theorem 1 now applies. The required randomization, shared stationary transition matrices and fixed readout are explicit experimental assumptions. This extension makes no claim of minimality. A [symbolic check](check_pool.py) verifies the visible matrix identities, affine determinant and sum of squares. [Check output](check_pool.log).

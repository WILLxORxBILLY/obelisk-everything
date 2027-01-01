# Transporting an ordered sign through grade-only instructions

[Correspondences 17](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d08d64cecb645fc2cb76f15dfa2a2c2aa83eaee8/new/correspondences/17) used signed turn representatives. Here we separate a canonical prediction, an encoded implementation and a physically independent test.

## A cut identity for every ordered basis

Let $a_0,\ldots,a_{m-1}$ be independent binary grades with alternating Gram G. Scalars and coordinates in exponents are binary. In the ordered real signed section, lift $a_i$ to square −1 and set
$$L_{ij}=[i=j]+[j<i]G_{ij},\qquad S(x)S(y)=(-1)^{x^tLy}S(x+y).$$
On a hit by i multiply the target on the left by $(-1)^{\alpha_i}S(a_i)$. This lift, the section and direction are supplied. Free silent address factors have zero L rows and columns. Define $w_i=1+\alpha_i$. Use each basis actor once in order, or permute by adjacent interchanges of orthogonal actors. For a cut after the prefix P, let Q be its complement. Write x for the initial actor coordinates, y for those at the cut, h for the hit vector so far. Then
$$\boxed{\Delta s=w^t h + y_P^t G_{PQ} y_Q,\qquad h=x+y.}$$
Here s means the exponent relative to S. Only the first term remains on a complete pass.

**Proof.** Immediately before actor i, let p and t be the parity sums at its earlier and later neighbors, and z its current coefficient. The guard is $b=p+t$. The phase increment is $b(z+p+\alpha_i)$. Moving i across the cut removes pz and inserts $(z+b)t$. The identity
$$b(z+p)=b+pz+(z+b)t$$
follows from $b^2=b$. Telescope from the empty cut. Orthogonal interchanges preserve every oriented edge and have commuting signed actions. A silent address component never enters the computation. The local Boolean equality is checked in [Logic.lean](Logic.lean).

This supplies a static endpoint gauge for **any number of complete passes with one orientation**. The sign change is $w^t(x_{start}+x_{end})$. One comparison from the actor span reads this linear potential on arbitrary grades precisely when $w\in\mathrm{im}\,G$. This is equivalent to vanishing on the radical. For the actual bank and canonical signs the all-ones vector vanishes on $c=a_0+a_1$. Elimination gives a potential involving 524 actors. On the published lap the relative sign simplifies further to
$$s_i=i\bmod 2=B(a_{524},x_i)=B(a_{525},x_i)$$
when starting the address-zero trajectory at section sign zero. The eight addresses use the same orientation. This equality is a finite fact of all 512 positions, checked independently of sign predictions by direct signed multiplication. Either raw comparison suffices, and no readings without phase or history suffice because both values occur.

### Exact Boolean product cost

Supply arbitrary independent starting coordinates, actor signs fixed. Allow linear reads and XOR with constants freely, and count binary ANDs. At a specified cut the minimum is exactly $r=\operatorname{rank}G_{PQ}$. This applies with only initial coordinates because prefix transport is invertible linear, so y also ranges freely and $w^th$ is linear. Factor the cross matrix to give r products. The polar form of the required answer has rank $2r$. For a circuit with k products, proceed in topological order. On the current affine subspace all earlier gate outputs are affine. Restrict one nonconstant input of the next product to zero when needed, losing at most one dimension. After k products the answer is affine on a nonempty affine subspace of codimension at most k. Its direction is isotropic for the polar form, with dimension at most $m-r$ by quotienting out the radical. Thus $k\ge r$, including circuits with nonlinear intermediates. This is the classical quadratic multiplicative-complexity argument. The identification of the precise cut form uses the ordered signed law.

The optimal worst cut in the commutation class is consequently the minimum maximum binary cut rank among linear extensions of its oriented edge order. On the published word there are 264 cuts of rank one, 262 of rank two and two of rank zero. Issue
$$0,1,3,2,5,4,7,6,\ldots,525,524,526.$$
Every directed comparison edge retains its order. After the initial leaves, the crossing edges meet a common spine vertex on one side of the cut. Thus **all 526 proper nonempty cuts have rank one**. Connectivity excludes rank zero at such a cut for any order. This halves the peak product cost and lowers the sum for independently recomputed proper cuts from 788 to 526. Shared circuits and initial probe preparation have different prices.

### The missing internal distinction

At the cut after actor 0 alone, x and $x+c$ have identical internal grade observations at every time. Their phase increments differ on a hit, because $L_0 c=1$. Taking $x=a_3$ gives the explicit pair. After both twins the ambiguity disappears. For any cut the same calculation shows the increment descends through the internal comparison quotient precisely when the polar form kills the transported radical and the increment vanishes on it. Indeed $f(y+v)+f(y)=f(v)+f(0)+\mathrm{polar}_f(y,v)$ and here $f(0)=0$. The radical is pointwise fixed, so its isolated increment is zero. For this bank c is the whole actor radical, and at every other cut the twins occupy the same side with identical crossing rows or columns. Thus precisely one interior cut in either displayed schedule requires extra grade access on unrestricted A. This lower bound concerns canonical predictions and does not assume an independent scalar readout.

## An encoded implementation using only turns

Fix a data profile X, a marker direction D orthogonal to X and an actor a orthogonal to D. Let the second profile M satisfy $B(D,M)=0$. On M issue the six actors
$$X,\ a,\ a+D,\ X,\ a,\ a+D.$$
The result is
$$M\longmapsto M+B(a,X)B(X,M)D.$$
For any current Z silent to D, the adjacent pair adds $B(a,Z)D$. The first X adds $kX$ with $k=B(X,M)$. The first pair adds $(B(a,M)+kB(a,X))D$. The second X removes the original payload, and the final pair removes $B(a,M)D$. This pulse uses two calls from the current X and no call from M to X.

Two variable-actor calls are necessary for this clean, read-only-source pulse on a full linear input space of dimension at least three when the product uses independent forms. With no calls the target is constant. With one call the difference from the zero-input output is $\lambda(X)R X$ for invertible R and linear λ, by absorbing all fixed turns into the surrounding isometries. It cannot take just one nonzero vector value on the $2^{m-2}>1$ points of the product support. The bound assumes a specified initial marker independent of X and no data-dependent operation except the source call. It does not assert that six total instructions are shortest.

### Realization in the original ambient form

Use the actual alternating word, with data in $A\oplus U$ as in 17. Let $D=d_1$ be the original address difference 576 and s the printed public centre at coordinate 532. The space $H=A+\langle s\rangle$ is nondegenerate because s hits only actor 1, hence pairs with c. It is orthogonal to the three address differences. For each j choose the unique $m_j\in H$ pairing with the actor basis by row $L_j$ and with s by zero. For a negative actor one can instead use $L_j+G_j$. The supplied second resident at the jth boundary is
$$M=m_j+\sigma D.$$
The pulse above updates σ by the exact signed increment, leaves X intact, and never needs a scalar instrument. Now apply the original turn to X and route the marker to the next frame. A fixed turn by $m_j+m_{j+1}$ suffices for a hot pair. For different silent nonzero markers choose a vector hot to both by independence of their functionals and pass through it in two such turns. All route actors in H preserve D. Return the last frame to the first. For canonical signs there are 262 one-turn and 265 two-turn routes. Including all misses this construction takes $527(6+1)+792=4481$ issued turns per complete pass. The six-turn pulse also works command by command under reordering if routed to the correct frames.

An ordinary comparison with a listener dual to D and silent to H reads σ. In [sign.py](sign.py) start with the listener of bit six and subtract its unique H projection. The resulting explicit masks, initial marker and inter-frame route actors are in [sign.json](sign.json). [Pulse.obl](Pulse.obl) checks all eight cases of hit, phase factor and incoming bit. The full-bank evidence is binary reconstruction and written proof. The native runtime has a 64-port limit. The small gate shapes are checked separately. The 535-coordinate storage uses the known form of the prior packet. The extra reader, initialized marker, compound constant actors, permissions and ordered commands are **supplied resources**. This second implementation has a larger fixed menu than the raw-bank theorem. It does not require a larger ambient vector space.

### Exact limit

A scalar fault that changes only an unencoded sign leaves every grade, every pulse and every comparison unchanged. Even adaptive algorithms have identical transcripts by induction, including any computation on other grades initialized independently of the fault. The new machine makes σ a physical *variable in the mathematical grade model* and computes the signed law by construction. It cannot infer the hidden sign of an independent sealed process. It has neither certified a shared source nor derived an occurrence law. The adversarial extension and replacement tests of 17 still apply.

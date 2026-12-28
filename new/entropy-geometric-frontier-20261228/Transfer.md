# From a fair answer to the next three operations

## What survives without choosing arbitrary weights?

In the [F18 turn](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md), the transformed profile is $T_a x=x+B(a,x)a$. On a fixed comparison this becomes the XOR of the original answer and a product of two comparisons. This is an actual `other` and `change` identity. The signed multiplication involution used to analyze a **bit** is a different operator from this update of the **whole profile**.

For independent uniform profiles, and an actor label $L$, the [one-turn proof](history/proofs.md) gives conditional biases $\pm p_L$, where $p_L$ is the conditional frequency of actors silent to the specified parity direction. Under a constant $p$ we obtain

$$
d=0,\qquad q=V=p^2,\qquad U=r^2=1-p^2,\qquad C=g(p).
$$

This is the **upper** boundary of the balanced disk. [Actors.obl](native/Actors.obl) reaches $p=3/4$ using four distinct actors and all targets on one positive plane. More generally use the complete uniform product with $n$ distinct actors, $m$ silent to the parity. Add orthogonal tags in other positive planes so distinct actors can have the same effect on the target plane. This gives all and only rational $p\in[0,1]$ when these finite menus are allowed. The tag space and input menu are supplied. If instead *all* actors on the full cube occur uniformly, one gets $p=1/2$. Refining solely by a label of that same actor preserves $E p_L=1/2$. Thus $E p_L^2=1/2$ forces $p_L\in\{0,1\}$. Equilibrium radius is then attained with only $1/2$ bit of conditional entropy, a strict separation from the simultaneous optimum.

For an added actor label, the inward shift in $r^2$ equals $\operatorname{Var}(p_L)$ from the unlabelled start. More generally the increment on a refinement is the weighted variance of the new silent frequencies within old labels. This is the [refinement theorem](Realization.md) on the actual experiment. To move outward while retaining the full record and the **same** question and law is impossible. Forget something, change the law or target, or change which action has been performed. Such changes must be declared.

## A consequence for reusable readings

On the four supplied anchors $A,B,C,D$ let $\langle A,B\rangle=\langle C,D\rangle=1$ with all other independent pairings silent. Ask for the comparison against $A$ before and after the ordered turns $B,A,B+C$. Denote the initial comparisons against $A,B,C$ by $u,v,w$. Direct substitution gives
$$
(q_0,q_1,q_2,q_3)=(u,u\oplus v,u\oplus v,v\oplus w).
$$

On the 16 profiles all eight triples occur. Thus the successive numbers of distinct prefixes are $2,4,4,8$. The first update needs $v$. The second requires nothing beyond the first answer. The third exposes $w$, even though the second answer was already forced. Zero and $D$ have identical first three readings and opposite last readings. The full observed trace is still blind to one independent coordinate. The [third-turn fixture](succession/Third.obl) returns the colliding rows 0 and 8, and a one-bit repair. A record storing $u,v,w$ achieves the bound. This is a finite trace claim. It does not assert that a current-value-only machine can always supply those inputs.

More generally, for a prescribed linear trace on a full uniform binary space, pull each required parity back to the initial case. If the old record spans $R$ and all desired questions span $W$, the minimal extra bits are
$$
b=\dim(R+W)-\dim R.
$$
Indeed on each old fibre the answer map has $2^b$ values with equal-size preimages. These words give $b$ residual bits and $2^b-1$ extra simultaneous signed dimensions **per old fibre**. A basis extension from the requested rows realizes the width, and the fibre count rules out even a nonlinear shorter supplement. This unites the count, Walsh and entropy tests exactly here. With restricted source reads, missing profiles or unknown actors, repeat the collision test instead. [Actor repair and independent-turn survival](history/proofs.md#further-turns) detail the different laws.

## Why all affine averages still miss a force distinction

On two fair three-bit words take $Y_H=x\cdot y\oplus H(y)$ and observe $x$. For $H(0)=0$ the unnormalized signed Walsh coefficient at $(s,t)$ is
$$
\sum_{x,y}(-1)^{x\cdot y+H(y)+s\cdot x+t\cdot y}
=8(-1)^{H(s)+t\cdot s}.
$$
Summing over $x$ proves it. Every member has signed mean $1/8$ and identical squared spectrum. For the observation $L(x,y)+c$, conditional expectation keeps exactly the characters in the row space of $L$. Its squared norm is $2^{\operatorname{rank}L}/64$. Thus every affine average residual agrees, as do all directional influences since the shift autocorrelation is the transform of the squared spectrum. It vanishes at every nonzero shift. With independent fair bits the conditional dual total correlation equals the sum of coordinate influences minus output entropy, by expanding $H(\text{input}\mid Y)$ and subtracting the one-coordinate entropies conditioned on all other inputs and $Y$. It too agrees.

For $H=0$ the bias at $x=0$ is 1 and all others vanish. Flipping just $y=111$ with $H=y_1y_2y_3$ changes each bias by $-(-1)^{x\cdot111}/4$. Hence [Twins.obl](native/Twins.obl) has the requested control.

| Observation $x$ | $U$ | $C$ in bits | Free labels | Additional signed dimensions |
|---|---:|---:|---:|---:|
| Dot product | $7/8$ | $0.875$ | 7 | 7 |
| Dot product plus cubic | $7/8$ | $0.903075307959\ldots$ | 8 | 8 |
| Dot product plus quadratic $y_1y_2$ | $7/8$ | $\approx0.905639062230$ | 8 | 8 |

The last two have the same defect rank and different entropy. The first two have the same geometry and different local force. For identical entropy and rank but different future force, use the **same** current balanced sign with a constant reading on two cases. One next probe can reveal that sign, or keep a constant answer. Even the current full law does not choose between those action tables. For a fixed menu, take two independent signs and compare records retaining either sign, with their product as current target. Both records leave it balanced on every fibre. Only the first determines a next query for the first sign.

A further contrast uses the same observation in both dynamics. At a fixed horizon a sufficiently small pair of homothetic representatives has the same enabled words. [The crossing separation theorem](native/README.md#a-sharp-test-for-persistence-under-re-entry) gives a later test with opposite acceptance. Put equal weight on those two starting cases and ask which was prepared. Before that test the two cases have identical responses to all shorter words, so the target is at the hidden rim. At the first distinguishing test the response record moves it to the recovered center. The point on the *comparison disk* here belongs to the target “which start?”, not to either geometric input. This realizes an exact one-bit recovery transition using the original acceptance question. No universal test depth exists. The late-morning [persistence and selector controls](history/proofs.md) explain why a repeated, selected, observed quarter turn requires more than the quarter turn of a single hidden comparison.

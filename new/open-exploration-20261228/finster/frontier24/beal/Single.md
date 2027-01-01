# 151B · A single exact Beal output is universally too expensive

[Experiment and transfer](README.md) · [Two-pair selector](../../../beal/Count.lean) · [Diagonal conventions](../../joint/rank/README.md)

**Theorem.** Fix any $m\ge1$. Decode the exact conditional J by **any deterministic assignment** of admissible physical Hermitian sites, taking a fresh J for the second draw. Require only the mean trace constraint. At $7/172$,
$$
 \boxed{L>32/27>.94}
$$
even allowing arbitrary dependence of trace, splitting, radii, orientation and degeneracy on J. Assignments all of trace one give $L>32/25$. If instead decoding straight to compact coordinates as in 151, the compact excess itself is $I\ge177/5000$. No rank hypothesis is used. This obstruction holds for every probability law of J satisfying the power-sum criterion below. It concerns the entire single-record interface. The [repetition theorem](README.md) explains exactly which input restriction is dropped for universality.

## Sharp diagonal inequality

Use $C$ homogeneous of degree two separately in each matrix as in 151. For a compact z, $\tau(z^2)=1$ and $t=\tau z$, we have
$$
 C(z,z)=.14+.86(\tau(z^4)-1),\qquad \tau(z^4)-1\ge2t^2.
$$
Equal nonzero positive slots and both negative slots zero show sharpness. Flip all signs if needed to have $t\ge0$, and write the four padded slots as $a,b,-c,-d$ for nonnegative magnitudes. Let $n=c^2+d^2$ so $a^2+b^2=4-n$. To show $2\sum\lambda_i^4-8-(\sum\lambda_i)^2\ge0$, equalize a,b keeping their sum of squares. This only lowers the left side since the positive sum increases and its fourth powers decrease. Write $v=2cd/n$ or zero at n zero. The resulting expression is
$$
 3n^2-7n-nv-n^2v^2+2\sqrt{2n(4-n)(1+v)}.
$$
It is concave in $v\in[0,1]$. At one it equals $2s(2-s)$ for $s=\sqrt{n(4-n)}\le2$. At zero it is nonnegative immediately for $n\ge7/3$, and otherwise by squaring since
$$
 8(4-n)-n(7-3n)^2=8+(n-1)^2(24-9n)>0 .
$$
This includes all boundary slots.

For general X let $\ell=\tau(X^2)$ and $t=\tau X$. By scaling and Cauchy on the two slots of the trace's sign, $\ell\ge2t^2$ and
$$
 C(X,X)\ge .14\ell^2+1.72\ell t^2\ge4t^4.
$$
Use $X=4x$ so t is the original physical trace and the mean of C is exactly L. This gives the general necessary condition for a deterministic decoder with case probabilities $p_j$, including one mapping several inputs to the same site:
$$
 L\ge4\sum_j p_j^2 t_j^4\ge \frac4{(\sum_j p_j^{2/3})^3}.
$$
The first bound keeps only identical input pairs. The second is Hölder applied to the mean trace, with absolute values.

## Applying the sharp input law

For $m=1$ the two equiprobable cases have power sum $2^{1/3}<3/2$. For $m\ge2$ the exact weights have $p_0=p_1\le3/7,\ p_2\le1/7,\ p_3\le1/49$ with omitted entries taken as zero. Each subsequent ratio is at most $1/15$. Thus
$$
 \sum_j p_j^{2/3}
 <2(.5685)+.2733+.0747/(1-.165)<3/2.
$$
Cube each rational comparison to verify. This proves the physical bound even with negative traces or zero slots. Also $p_0=p_1>2/5$, since $\sum_{j=0}^m 1/D_j\le 2+1/3+(1/21)/(1-1/15)<5/2$. If every trace equals one, those two diagonals alone give $L>8(2/5)^2$.

Finally in the compact encoding let $T=t_0^2+t_1^2\in[0,1]$. Since every other $t_j^2\le1/2$, we have $E t^2\le .4T+.1$. Keeping the two raw compact diagonals and the full baseline gives
$$
 I\ge .16(.28+1.72T)-.94(.4T+.1)^2\ge.0354
$$
by concavity and the endpoint values.

The primary cost of the reduction is clear. The independent count problem allows the answer J to be sampled very precisely, but a deterministic assignment of that answer cannot even approach the conjectured price. The same conclusion need not hold after disclosing lengths or actor histories or admitting an extra randomizer. In particular a fresh random index for W would bypass J entirely. This theorem uses the supplied price and independent-product convention, without an occurrence or execution inference.

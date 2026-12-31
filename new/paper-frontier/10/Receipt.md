# A receipt for a question chosen later

Use the [packet's protected reference experiment](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Receipt.md#L3-L23). Fix one matched cell with m equally likely labels, $m\ge2$. Write $\Omega=m^{-1/2}\sum_i|i,i\rangle$. The response is a system-only isometry with all output registers retained. Loss is the probability of leaving the original matched row on live system and protected reference. A registered reply is read on the apparatus alone. Demand error at most $e\in[0,1/2]$ on **each** label and each allowed question. For the flower take $m=3$, the uniform seed of the minimum-conflict coupling. Each hub selector asks whether the label is i.

Compare an early fixed yes/no question, one question selected **after** the apparatus has been prepared, and one whole-label reply that can then answer every question consistently. The middle task allows different incompatible measurements. There is no promise of a second use after a destructive measurement. A measurement dilated on the apparatus leaves the unconditional matched weight unchanged. The packet's sharp binary loss for the early question is
$$
 L_1=\frac{2(m-1)}{m^2}(1-2\sqrt{e(1-e)}).
$$
The proof correctly bounds the norms of the correct-return components in each apparatus sector by the norms of the full components. This requires protecting the reference. The binary optimizers for different questions cannot simply be identified.

## Sharp delayed choice

Put $q=(m-2)/(m-1)$, $a=\sqrt{1-e}$ and $b=\sqrt e$. Let R be the **larger** root of
$$
 F(r)=r^2-(2ab+qe)r+qe=0 .
$$
The exact delayed loss is $L_D=(m-1)(1-R)/m$.

To prove this, denote by $u_i$ the apparatus vector on the correct live return for label i. Matched weight is $\|\sum_i u_i/m\|^2$. We may optimize over unit reply vectors $x_i$ with perfect live return. Indeed place $u_i$ in a common summand and each wrong-return component in a separate orthogonal copy indexed by input and returned label. Repeat the old effects on all copies. Probabilities are unchanged and squared mean norm can only increase. Conversely appending any such vectors while preserving live labels is isometric.

Take the orthogonal direct sum over permutations of the labels with equal amplitudes, permuting the effects accordingly. The squared mean norm stays fixed and all distinct inner products become a common real r. Matched weight is now $(1+(m-1)r)/m$. Put $y_i=\sum_{j\ne i}x_j/(m-1)$. Then
$$
 \langle x_i,y_i\rangle=r,\qquad d=\|y_i\|^2=1-q(1-r).
$$
For the yes effect E of question i we have $\|\sqrt E x_i\|\ge a$ and $\|\sqrt E y_i\|\le b$ by the triangle inequality.

It suffices to consider $0<e<1/2$. The endpoints follow by orthogonality or a fair coin. At $t=b/a$ one has $F(t)=e(1-t)(q-1-t)<0$ and $F(1)>0$. Only $r\ge t$ needs consideration. Then $d\ge r\ge t>t^2$. The normalized yes amplitude of the mean is at most $b/\sqrt d<a$. Cauchy in the two sectors, or the cosine of the smallest angle between the two admissible amplitude pairs, gives
$$
 r\le ab+b\sqrt{d-e}.
$$
Subtracting $ab$ leaves a nonnegative left side. Squaring gives $F(r)\le0$.

## Attainment and a reusable classical answer

Take unit vectors with diagonal Gram entries one and off-diagonal R. This Gram matrix is positive. For each i the ordered pair $(x_i,y_i)$ has the Gram matrix of $(a,b),(b,\sqrt{d-e})$ by the root identity. Use the projection onto the first axis in this plane and zero on its orthogonal complement. Every other $x_j$ projects onto the plane as $y_i$, since the difference is perpendicular to both vectors spanning the plane. The yes probabilities are exactly $1-e$ and e. Thus **one preparation** achieves all delayed tests.

For a whole-label receipt the exact loss is
$$
 L_A=1-\frac{(a+\sqrt{m-1}\,b)^2}{m}.
$$
Dilate the m-outcome measurement. For a unit direction with sector norms $t_i$, the overlap of reply i with this direction is at most $h(t_i^2)$, where $h(z)=a\sqrt z+b\sqrt{1-z}$ below $a^2$ and one above it. This follows by allocating amplitude to the correct sector first. The function is concave with zero joining slope for $e>0$ and concave also at zero error. Average and use $\sum t_i^2=1$. The bound $h(1/m)$ on the mean norm is attained with correct amplitude a and equal remaining amplitudes $b/\sqrt{m-1}$.

For $m>2$ and $e>0$, $L_D<L_A$. The whole-label construction tested for membership has false positive probability $e/(m-1)<e$. Take a sufficiently small coherent direct-sum branch with identical reply vectors and an always-yes effect. It increases matched weight and preserves feasibility. At zero error the two losses coincide. For $m=3$, $e=1/5$, the three minima in order are $4/45$, $(11-\sqrt{41})/30$, $(9-4\sqrt2)/15$.

These costs apply to a specified physical response model conditional on access to a matched seed. They neither price accessing the source nor obviate the odd-set obstruction. A whole-label error bound differs from allowing inconsistent simultaneous noisy binary replies. No equation identifies these losses with the Shannon costs in [Information](Information.md) or derives the isometry from a native turn.

# A six-product parity need not contain an optimal five-product span

The first-answer theorem cannot be iterated by assuming that a computation one above optimum always contains an optimal answer subspace. This fails on the actual five-site alphabet even if one can replace all six paid outputs by arbitrary linear combinations and add arbitrary free corrections.

Take the [pair readings](../fives26/probes/README.md#1-a-failed-lower-bound-strategy) $x_i,y_i$ with $q_i=x_iy_i$. Each pair takes all four values. In the free bank let
$$
X=\sum_{i=1}^5x_i,\qquad Y=\sum_{i=1}^4y_i,\qquad v_i=y_i+Y .
$$
Then $\sum_{i=1}^4v_i=Y$, so the change from y to v is invertible. Form six products
$$
G_i=x_i v_i\quad(1\le i\le5),\qquad G_6=XY .
$$
Their sum is the required Q. We claim that no five-product calculation of Q confined to their span with the free bank exists, even with nonlinear reuse.

## Rank test on the full pair cube

For $I\subseteq\{1,\ldots,5\}$ and $\epsilon\in\{0,1\}$ the sum with that mask is $x^\top Mv$ with
$$M=\operatorname{diag}(\mathbf1_I)+\epsilon\,\mathbf1(1,1,1,1,0).$$
The alternating quadratic rank of this function in the ten bits is twice the binary matrix rank of M by its off-diagonal block form. Any combination of at least two gates has alternating rank at least four. When $\epsilon=0$ this is immediate. When $\epsilon=1$ and $|I|\ge3$ the perturbation costs at most one rank. When $\epsilon=1$ and $1\le|I|\le2$, the new left and right vectors lie outside the respective spans of the chosen coordinate vectors, so the rank is $|I|+1$.

## Hidden readings cannot evade the test

Restrict to the six cells. For any free reading its sum modulo two over each pair fibre gives an affine reading on the pair cube, since the local total parity is even and the fibre sizes are odd. The sum of a fibre-constant function over a fibre reproduces its value. Thus the six products are independent modulo the free bank. We also need a stronger fact. A product of two free readings U,V that equals a function of the pair coordinates modulo a free correction must have averaged alternating rank at most two.

If both readings are constant within every fibre, their averages are affine, giving the claim. Otherwise choose one site on which replacing a label by another with identical local pair changes at least one reading. With all other labels arbitrary the difference of UV equals the difference of the free correction, a constant independent of all other labels. If the changes of U,V at the chosen site are $\alpha,\beta$, this forces $\beta U+\alpha V$ to be supported on that site up to a constant. Use this as first factor in an invertible change of factors, adjusting the free correction by idempotence. Its averaged product equals the product of the averaged factors plus a discrepancy confined to the chosen site, since different sites factor on the Cartesian fibres. Write u for the averaged first factor's linear part and v for the other's. The top quadratic form is
$$u\wedge v+\eta\,x_i\wedge y_i$$
where u is in the span of $x_i,y_i$. If u is zero the rank bound follows at once. Otherwise $x_i\wedge y_i=u\wedge w$ for a local w, giving the same bound. This proves the stronger fact and excludes all nonsingleton masks as single free products.

## Even arbitrary reuse inside this span fails

Suppose a five-product calculation of Q were confined to this span. The single-class [rigidity theorem](../price25/derivative/EQUALITY.md) forces all five product operands to be free on the six-cell restriction. Each paid result would then agree with a singleton or zero modulo free. Their span cannot contain the all-ones six-mask because all six are independent.

This counterexample survives the lift to sixteen cells by using the pulled-back pair contrasts and restricting any proposed cheaper computation back to the six cells. It is a statement about retaining a given six-product span. Elsewhere the original five site products compute Q optimally. The example supplies only one parity on one axis. A full seven-product solution must satisfy further simultaneous constraints.

## All sizes and all rank-one perturbations in this scheme

For any $k\ge2$ use two binary masks R,T, each of weight at least two and with $R^\top T=0$. Take $X=R^\top x$, $Y=T^\top y$, $v=y+RY$ and form $x_iv_i$ and $XY$. Again $Y=T^\top v$ and the products sum to Q. For $\epsilon=1$ the matrix is $\operatorname{diag}(\mathbf1_I)+RT^\top$. The rank argument for $|I|\ge3$ and $|I|=1$ is unchanged. When $|I|=2$, either R lies outside the column span or T lies outside the row span, in which case the rank cannot fall by quotienting out that added vector on the corresponding side. Otherwise both vectors equal $\mathbf1_I$ and on I the matrix simply swaps the two coordinates. Thus the same obstruction holds for every k, for example by taking R and T both supported on the first two indices. For nonzero masks of even overlap the two weight conditions are necessary for this property. If R or T is a singleton, adding the extra product to the corresponding diagonal produces one rank-one matrix or zero. Replacing that pair by its sum gives the optimal k-product computation inside the span.

## Replay

Run [six.py](six.py) with Python 3.12 and the absolute path to the native CLI as the argument. Compare stdout with [six.log](six.log). On the five-site example, [Six.obl](Six.obl) checks all 1,024 attained pair words, with the sign target used only for verification. The checker charges six products. Deleting each one causes 256 errors, although the stronger span obstruction relies on the proof. The [receipt](six.json) includes eight verdicts with reversed controls and all 64 matrix ranks. The script checks the reduction from 7,776 labelled inputs to the pair words and the sign identity on all sixteen local cells. It also enumerates every ordered nonzero orthogonal mask pair for sizes two through six and checks the sharp weight criterion in each case.

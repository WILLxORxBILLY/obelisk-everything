# Passive receiver conditioning at five endpoints

Let the pair and triple hypotheses each have five latent coordinates and all ten supports of their respective order, once each. A write has positive active amplitudes, and each active amplitude divided by the sum of its write's amplitudes is at least $a$. The coordinate axes carry a fixed Euclidean metric in each hypothesis. One fixed injective linear receiver per hypothesis maps into the same measured coordinate frame. Receiver conditioning is the ratio of largest to smallest singular value on its five-dimensional domain. Baseline observations are matched positive rays, with free positive gains on entire writes. Matching may permute the ten anonymous buttons.

Define $K_*(a)$ as the infimum of the common receiver condition cap allowing any identical pair and triple baseline transcripts. For $0<a\le 1/32$, set $s=2a/(1-2a)$ and $\eta=3s+s^2$. Then

$$
\left(\frac{1+a/\sqrt{3}}{1-a/\sqrt{3}}\right)^{1/4}
\le K_*(a)\le
\left(\frac{1+\eta}{1-\eta}\right)^{1/2}.
$$

Thus the amount of receiver ill-conditioning required for an exact passive collision, $K_*(a)-1$, is $\Theta(a)$ as $a$ tends to zero. The bounds do not give an exact finite-$a$ threshold or a noise tolerance.

## Lower bound for every matching

Positive complete pair columns span five dimensions. A functional annihilating all columns cannot have two nonzero coefficients of the same sign, and any zero coefficient would force all the others to vanish. Thus no nonzero functional annihilates the columns. When transcripts coincide, the two receiver ranges coincide and there is an invertible change of coordinates $A=T_{\rm triple}^{-1}T_{\rm pair}$ on this range. Its condition number is at most $K^2$ if each receiver has condition number at most $K$.

Each row of $A$ is nonnegative on all pair columns and vanishes on exactly four. If all row coefficients are nonnegative, the number of zero columns is $\binom{z}{2}$ for $z$ zero coefficients, which cannot equal four. Two negative coefficients contradict nonnegativity on their shared edge. One negative coefficient forces every other coefficient positive, and all four zeros must lie on its star. Two rows using the same star would be proportional, since annihilating each incident edge fixes a ratio to the negative coefficient. Invertibility therefore assigns one row to each star. After relabeling, the triple corresponding to each pair is its complement. [Weighted-switch proof and mixed-support limits](perplexity-arity-handoff.md)

Take one pair and let $r$ be a largest coordinate of its unit-norm triple image. That coordinate is at least $1/\sqrt{3}$. Form the second pair from the two vertices outside both the first pair and $r$. The pair inputs are orthogonal. Their triple images share only $r$, where the second unit-norm image has coordinate at least $a$ because its Euclidean norm is at most its sum of amplitudes. Hence the unit triple images have dot product $d\ge a/\sqrt{3}$.

Rescale the orthogonal pair inputs to $u,v$ so that $Au,Av$ have unit norm. Then $\|u+v\|=\|u-v\|$, and
$\|A(u+v)\|/\|A(u-v)\|=\sqrt{(1+d)/(1-d)}\le\kappa(A)$.
Combining with $\kappa(A)\le K^2$ proves the lower bound.

## Explicit collision near condition one

Index the endpoints cyclically modulo five. Let row $i$ of $A$ have entries $(-s,1,s,s,s^2)$ in columns $i,i+1,i+2,i+3,i+4$. For an adjacent pair use weights $(1,s)$ in successor order, and for a nonadjacent pair use equal weights $(1,1)$. Cyclic permutation reduces verification of $y=Ax$ to two rows of this table.

| Pair | Nonzero entries of $y$, up to permutation |
|---|---|
| Adjacent | $s+s^3$, $s+s^2$, $1+s^2$ |
| Nonadjacent | $1+s^2$, $s+s^2$, $1+s$ |

The entries on the original pair vanish. In both cases the smallest positive share of $x$ and $y$ is at least $s/[2(1+s)]=a$, by the displayed entries and $s\le1/15$. The matrix $A$ differs from the cyclic permutation by a sum of permutation matrices with total absolute coefficient $\eta<1$. Therefore its singular values lie in $[1-\eta,1+\eta]$. To balance the receivers, write $A=U\Sigma V^\top$ and use $T_{\rm pair}=\Sigma^{1/2}V^\top$ and $T_{\rm triple}=\Sigma^{-1/2}U^\top$. Then $T_{\rm triple}A=T_{\rm pair}$ and both condition numbers equal $\sqrt{\kappa(A)}$. Normalizing each latent write changes only the positive whole-write gain.

At $a=1/50$, the exact minimum active share of this example is $25/1202$. The rational checker bounds its balanced cap strictly between 1.036 and 1.038 by enclosing the smallest and largest eigenvalues of $A^\top A$. The construction supplies an exact collision, including if the observer receives amplitudes with the corresponding free write gains.

## What the instruments add

- The [weak-mask bound](weak-mask-cycle.md) concerns aligned rays before and after the same calibrated one-coordinate mask, with a separate receiver condition cap. It gives $\Theta(ca/K)$ angular separation for mask contrast $c$, $0<a\le1/32$, $0<c\le1/2$, and $K\ge14$. Mixed-support rivals can retain identical observations under a different mask model. [Mixed-support counterexample](perplexity-arity-handoff.md)
- The [physical pad test](one-pad.md) excludes direct triple incidence on seven connected fixtures. Its fixed signed mixer gives a triple explanation with exactly the same contact as the pair model. The [local source saturation tests](source-side.md) distinguish specified pure rivals given a controlled source plane upstream of the mixer, coherent drives, the calibrated equal-arm baseline and bounded gains. The support recovery covers two constructed mixed examples.
- The [actuator-placement control](actuator-placement.md) exhibits a downstream nonlinearity that exactly reproduces the source-plane model in the original receiver's readings. The [pre-mixer tap](coarse-mask.md) adds a spatial observation. At that tap, the [two-intensity replay](two-intensities.md) excludes every fixed spatial attenuator even with a common gain free at each intensity. This conclusion requires the stated per-mode repeatability, stable aperture, detector linearity, additive error and brightness assumptions. A fixed monotone detector outside the calibrated linearity bound matches both levels exactly, and an intensity-dependent spatial profile driven by total power can still match this one drive direction. The replay supplies an exact simulated interval gap greater than 0.01704627 in the dimensionless aperture-ratio statistic. It supplies no experimental calibration or hardware arity verdict.

The passive result is a statement about any injective receiver on five latent coordinates and exact rays. The simulated source and detector results require the additional fixture assumptions above.

## Reproduce the lane

Run from the repository root with Python 3.9 or later and the checked-out walk sources in `arena/write_reset`. The replay uses the Python standard library, assertions enabled, and fresh temporary output files. The first command checks the exact passive witness. Each forecast/score pair replays the stored hash before running its held-out check. The remaining commands exercise the same lane's control calculations and the available arena hosts.

```sh
set -e
scratch_dir=$(mktemp -d)
review_dir=reviews/research-frontiers
python3 "$review_dir/passive_arity.py"
for test in one_pad source_side source_adjacent two_intensities; do
    python3 "$review_dir/$test.py" forecast "$scratch_dir/$test.json"
    python3 "$review_dir/$test.py" score "$scratch_dir/$test.json"
done
for test in one_pad_power source_two source_support actuator_placement coarse_mask; do
    python3 "$review_dir/$test.py"
done
```

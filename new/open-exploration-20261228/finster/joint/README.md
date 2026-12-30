# 04 · One common law

[Previous checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/7ac7a8aabeb040693ef3d556d64d12bdf99a9154/new/open-exploration-20261228/finster/support) · [Offline atlas](atlas/Joint.html) · [Replay and source tables](Replay.md) · [Verification log](verification.log)

**The unrestricted crossing is open.** Neither a global certificate nor a strict admissible counterexample at $\kappa=7/172$ emerged. We can now bound the size of the balanced search from both sides, even for completely dependent radii and orientations. For split spectra we get a lower size bound without any determinant restriction, a weighted upper count, and a proof that every remote insertion into W costs more.

Throughout, W means the ten equally weighted words and D the uniform sixteen-point demicube. The normalized price $L=64(S+\kappa T)/(1+4\kappa)$ equals $47/50$ for both at the crossing. Physical prices and feasibility differ in the separate budget problem.

| Law | S | T | $S+7T/172$ | Feasible at $T\le9/80$ |
|---|---:|---:|---:|---|
| W | $1/80$ | $9/80$ | $47/2752$ | Yes |
| D | $5/512$ | $23/128$ | $47/2752$ | No |
| Projection star | $3/160$ | $3/40$ | $15/688$ | Yes |

The [computer-assisted unrestricted theorem](../residual/README.md) at $\kappa=1/8$ and [budget result](../range/README.md) stand. The words minimize at the unique budget $9/80$, with equality rigid up to common unitary conjugation. The unrestricted W multiplier interval still contains $[1/8-2^{-39},1/8+2^{-39}]$ and is contained in $[7/172,1/6]$. The corrected [Report 14 harmonic calculation](../support/triples/README.md#exact-order-two-optimum-on-the-whole-missing-interval) supersedes the originally archived transverse density. The comparison algebra and F18 supply frames and turns. The price and admissible measure problem are additional inputs.

## The new finite reduction

[Report 26](cutoff/README.md) and [Report 23](rank/README.md) put a strict balanced counterexample, if one exists, on a list of **11 to 79,099,391 points**. In a single Clifford star the upper bound is **6,064**. For a single star through squared radius $5/2$ it falls to **567**. These are upper cutoffs for the smallest witness, not evidence of existence. They make the balanced question a finite real-algebraic decision problem. The number of variables still makes direct elimination impractical.

Here is how the reduction works. Discard nonpositive traces, normalize to physical trace one and weight by squared trace. Write X for four times each normalized operator. A strict improvement gives a finite strict improvement by approximation. Minimize over weights on this list and use a minimizer with smallest support. By the [finite alternative](../support/rank/README.md#reduction-to-stationary-supports) the actual crossing matrix C is positive definite, $C^{-1}\mathbf1>0$ coordinatewise and $\mathbf1^T C^{-1}\mathbf1>50/47$. This works even with splitting. Conversely these tests give exact improving weights. Any subsequent test of the measure must use those **same** weights.

* **Lower cutoff.** On ten or fewer normalized shapes the pure action itself satisfies $S\ge1/80$, with equality only for W. The proof first optimizes pure-action weights, then adds the earlier certified supporting line. It removes the previous determinant hypothesis. A strict failure needs at least eleven positive directions for each of pure action and the crossing price. A new [triple bound](rank/README.md#6-a-weighted-triple-constraint-for-every-spectrum) charges differences between cost rows seen by a third independent draw. It includes spectral splitting and determinant variance and is sharp on W and D. If the mean of $\sqrt{\det X}$ reaches $3/2$, a cheaper stationary list needs at least seventeen points.
* **Upper cutoff.** Wherever all pair products have real nonnegative spectrum the price has positive index at most 100, by decomposing it into symmetric and exterior squares. One random reference two-plane picks out such a sublist. A joint count using exact complex Grassmannian cap volumes bounds the number of points. On a single star the corresponding index is twenty. For split spectra the bound weights points by their own cap volumes, which can vanish when the two groups of absolute eigenvalues overlap.
* **Dependence.** For a balanced stationary witness the radius is a single Lipschitz function on its support of oriented planes. Its mean squared radius A exceeds two and every squared radius is below $54/7$. The [six-dimensional incidence test](../support/codes/README.md#4-excluding-every-five-dimensional-hyperplane-with-stability) requires $\mathbb E(a|P_x u|^2)\ge(3/50+A^2/400)/(12A)$ in **every** ambient unit direction u. By [Report 21](even/README.md) some unsigned plane and radius in the finite witness must put less than one twentieth of its conditional probability on one of its signs. It also lies outside the [fifteen Pauli axes theorem](mark/README.md#4-remove-all-fifteen-marginal-constraints). These restrictions apply after weight optimization.

![Index cutoffs](atlas/18-cutoffs.png)

## Independence is stronger than a common joint record

[Report 20](conditional/README.md) gives an exact three-draw identity with a freely weighted anchor, two leaves from one shared probability law and an arbitrary nonnegative edge weight. Disintegrating by squared radius keeps the two conditional rows at the same root when the root moves. The resulting lower bound includes a positive radial variance term. It excludes every mixture of spherical 3-designs in varying Clifford stars between squared radii 2 and $5/2$. The precise moment conditions are weaker. A signed remainder quantifies what a law outside them must overcome.

There is a concrete reason to keep independence. [Hidden-return 04.6](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b28d9b9897622839569b9bd345b86f25a9376985/new/hidden-return/04/REPORT-04.md#L70-L83) exhibits a PSD sign Gram with no common restored assignment. Here the relaxed pair law actually extends to **four exchangeable real planes** and passes every continuous PSD pair test. At $a=20/9$ it still exceeds the allowed rooted overlap by $87/33800$. The four slots require coordination. This supplies an exact obstruction to replacing product sampling by finite joint compatibility. The hidden-return theorem is used for comparison only.

![Independent and coordinated experiments](atlas/14-law.png)

## What splitting can and cannot do

[Report 22](split/README.md) proves for every admissible insertion Y at trace four
$$
 \mathbb E_{X\sim W}C(X,Y)-47/50\ge
 \operatorname{dist}(Y,W)^2/100000 .
$$
Distance uses normalized Hilbert–Schmidt norm in the given orientation. Combined with [Report 17](../support/split/README.md) this proves weak local minimality modulo unitary conjugation even for unbounded remote split perturbations and variable trace. A cheaper stationary support cannot contain a complete oriented W. [Report 22B](dplus/README.md) supplies fourth-moment, covariance and determinant restrictions on the sixteen D probes. Two cheaper scalar tables violate joint restrictions. Neither is an admissible counterexample. Unrestricted split insertion against D is still open.

[Report 25](tube/README.md) handles simultaneous motions of every point, with no angular moment conditions, on an explicit band. Write the spectra as $1+R\pm p,1-R\pm q$. The split cost loss is bounded quadratically in $e^2=(p^2+q^2)/2$ because the first derivative is proportional to the wedge of the two projected planes. The coefficient on $\mathbb E e^2$ falls from 14,400 to 90 when all projected planes meet pairwise. The [exact table](tube/strip.csv) pairs upper caps on $R^2$ and lower means with the allowed mean squared split. The bound is conservative and does not cover general large splits.

![Insertion ledger and split restriction](atlas/15-split.png)

## The Beal experiment makes a different support test possible

In [Report 24](mark/README.md), one count N feeds conditionally independent histories for intersection dimension, an axis collision bit, and a marked transported axis. Entire blocks are independent. Under the [specified inclusive-hit attempt clock](../support/mark/README.md#5-the-clock-can-hide-every-adjacent-difference), lag-two returns recover the joint marked probe masses. A six-column inverse gives a functional on every off-star mark that must be nonpositive **even with unbounded counts**. On the aggregate off-star event, zero certifies $N\le5$ almost surely within the model and recovers all count-by-mark masses. The unmarked axis record detects support through ten. A genuine positive definite clock with the same adjacent observations fails the marked test by $3/10^6$.

For independent unsigned axes from an initial star let $\lambda=\mathbb E(5/8)^N$. At the crossing the optimal assignment switches at $107/146$ from all squared radii one to a hybrid raising only the initial star to two. The exact [Beal selectors](../../beal/Proof.md) have $\lambda\le4/13$. Even after optimizing arbitrary conditional radii and signs the best independent L is $2766/1625$. Holding a common transported frame for the entire law permits W at $47/50$. Both protocols can use a selector of mean $240/91$ requests. Changes of frame, actor randomness, observed occupation and the variational price are separate quantities. This test does not determine the general sharp Beal selection support.

![Marked clocks](atlas/17-marks.png)

## Verification and remaining target

The general reductions and measure arguments are written proofs. The [ledger checks](verification.log) include 44 Lean scalar declarations, the native frame replay, independent exact polynomial readers and two checks of the W insertion cover. [Replay](Replay.md) records the software and limitations. No rule was added to Obelisk.

The most direct remaining targets are a uniform obstruction to a positive definite list above index ten, and control of the interleaved absolute spectra where the cap count gives zero. The local and finite results cannot rule out a disconnected cheaper support. There is no global crossing certificate here.

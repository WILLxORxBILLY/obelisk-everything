# 29 · Recovering split costs from one population

[Unbounded radius theorem](dual/README.md) · [Sharp two-block extension](dual/Cone.md) · [Contact loss](restitution/README.md) · [Offline atlas](atlas/Recovery.html) · [Replay](Replay.md) · [Handoff](Handoff.md) · [Parent 28](../frontier28/README.md)

**At $\kappa=7/172$ the unrestricted crossing remains open.** Two previously missing payments can now be made. One uses a spectral weight chosen once for the entire population. The other uses the fact that two independent sites must see the same possible third sites. No cheaper iid law has been established.

The supplied problem has Hermitian matrices on $\mathbb C^4$, at most two strictly positive and two strictly negative eigenvalues, mean trace one and **independent draws from one measure**. In positive-trace coordinates normalize each shape to trace four and weight by squared physical trace. Its eigenvalues are $1+R\pm p,\ 1-R\pm n$ with $R\ge1$, $0\le p\le1+R$, $0\le n\le R-1$. Expectations here use that normalized law. At the crossing $L=.94$ means physical price $S+(7/172)T=47/2752$ at constant unit trace. Trace reduction can only strengthen a positive lower bound. See the [primary-source comparison](../frontier24/primary/README.md).

## A whole sector with no upper radius cutoff

[196](dual/README.md) proves W uniquely optimal up to unitary on **every** population with
$$
 E R^2\le2,\qquad n=0
$$
throughout $\kappa\in[1/26,11/76]$. Positive splitting p is completely free up to singularity, even on nonorthogonal planes with dependent marks and unbounded radii. At the crossing [197](dual/Cone.md) permits both splits. One sufficient condition is
$$
 n\le \frac{R-1}{1700(R+1)}p.
$$
The exact larger region uses a spectral inequality with sharp constant $T_* = 1.002397349\ldots$ for this scalar method. On it,
$$
 L\ge .94+\frac{17}{75}(2-E R^2).
$$
The proof selects one weight in $[0,1]$ at each site and uses the product of those weights. A two-variable convex dual determines when their gain suffices. This also yields a sufficient test for arbitrary spectra without the raw mean cutoff, and an unrestricted quantitative bound using the previous global stability theorem. On a strict separation example, unit weights give only $85/96$, while the new guarantee is $27979/27960$ for **all** orientations.

![The attained prices and the restricted and unrestricted intervals](atlas/227.png)

D lies outside the raw mean hypothesis. It has $ER^2=5/2$ and also attains $.94$. Below $7/172$ it strictly beats W. The first unrestricted W threshold remains in $[7/172,23/200)$.

## Through the two-root collision

[189](../frontier28/obstruction/README.md) exhibited a loss exceeding $.09p$ against the old angular projection even after averaging the independent law. [194](restitution/README.md) replaces that comparison and proves
$$
 2\le R^2+.23p^2\le5/2,\quad p\le10^{-40},\quad n\le10^{-7}p
 \quad\Longrightarrow\quad L\ge.94+.01 E p^2 .
$$
Only W and D hit $.94$. The numerical cutoff here is very small. The law needs **no conditional centering and no angular assumption**. The projected band includes the uncentered counterexample for small p. A double insertion estimate forces wedge norm below $.137$ between every two support points in a hypothetical modified minimizer. A compressed pencil then leaves a specific vector cancellation. The two sides of the hinge need different estimates, with a signed blend on the inactive side. A localized Gram kernel moves the payment between pairs without changing the sampling experiment.

![The independently enclosed radius square](atlas/221.png)

[191](alignment/README.md) proves the needed quadratic angular cost by a rooted triple inequality. It also proves a uniform obstruction to changing the three harmonic coefficients to handle all angles pairwise. [193](compete/README.md) gives a separate quartic identity on a Clifford star with an additive split payment based on the spread of R, including an RMS test for negative splitting.

## What exact contacts certify

[192](jordan/README.md) forces an entire invertible word or demicube contact graph into one balanced star from four or six specified balanced anchors. Singular replacements break that rigidity. A Gram identity still pays for plane-supported replacements, including uncentered ones. [195](native/README.md) separates three sizes of calibrated panels.

| Task on the stated labelled tuples | W | D |
|---|---:|---:|
| Local balance without seeds, sufficient | 25 | 43 |
| Global propagation with seeds in the diamond calculation | 30 | 52 |
| Local Lorentz classification, optimal differential rank | 35 | 65 |
| Full graph | 40 | 80 |

The supplied matrix test is stronger than equality of root moduli. The native 32-word experiment verifies schedules on comparison labels. It cannot supply a calibrated matrix, an iid acquisition or an occurrence rule. The [Beal history experiment](../frontier28/selector/README.md) still distinguishes independent draws, one shared count and retained history. Nothing in this weighting argument converts one into another. The sharp Beal selection-support problem and the earlier unrestricted $9/80$ budget theorem are unchanged.

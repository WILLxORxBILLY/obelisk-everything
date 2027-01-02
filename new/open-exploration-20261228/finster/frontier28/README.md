# 28 · What the contacts force, and what a projection loses

[Contact theorem](lorentz/README.md) · [Continuum theorem](spin/README.md) · [Offline atlas](atlas/Frontier.html) · [Replay](Replay.md) · [Handoff](Handoff.md) · [Pinned sources](sources.tsv) · [Parent 27](../coherence27/README.md)

**At $\kappa=7/172$ the unrestricted crossing remains open.** No cheaper iid law is certified here. This pass classifies the exact balanced completions of both contact graphs, proves the price throughout the resulting noncompact families, and allows genuinely split spectra at every relative orientation under a conditional mean hypothesis. A two-site obstruction shows why removing that hypothesis is hard.

## One graph has three different completions

A product on a designated edge of the word frame W or demicube D obeys
$$
 (X_i X_j-(\det X_i\det X_j)^{1/4}I)^2=0.
$$
Consider preserving those matrix equations, allowing radii and orientations to move together. [188](lorentz/README.md) proves that for distinct balanced sites the graph forces all planes into one Clifford star. There all possible tuples come from a common isometry of a form of signature $(5,1)$ acting on the five spatial coordinates and the determinant coordinate. For W use the original tuple. **For D there are three starting types.** One may reflect a vertex or two nonadjacent vertices before the isometry. The 80 prescribed contacts survive each time. The remaining pairs distinguish the three types.

| D starting type | Labelled choices | Changed nonedges | Normalized price with uniform weights before the boost |
|---|---:|---:|---:|
| Original | 1 | 0 | $47/50$ |
| One reflection | 16 | 5 | $571307/548800$ |
| Two reflections | 40 | 9 | $74299/68600$ |

![Two reflections and the complete price matrix](atlas/212.png)

The unrestricted optimization **within these families** permits arbitrary weights and any boost with nonnegative resulting times, including singular endpoints. Only the original W and D laws attain $.94$ up to common unitary. The reflected types stay strictly above $.94001$ by two independent integer proofs. For arbitrary nearby matrix spectra the exact equations leave twenty local freedoms. They remove all ten genuine split directions allowed by the weaker first-order price test in [17](../support/split/README.md). Even five well-chosen neighbors can locally force a site.

There is also a price theorem **without any matrix contact equations**. Keep the list of ten or sixteen determinants of any unreflected boosted frame. Change every orientation, split the spectra and choose arbitrary weights. The price still cannot fall below the crossing. The more general [moment criterion](lorentz/README.md#6-a-spectral-test-with-no-geometry-or-contact-premise) has a sharp fourth-moment cutoff $4418/32325$ on the normalized D scalar law. Its sharpness concerns the scalar information supplied to the test.

## Beyond a common star

* [183](trace/README.md) transfers a hinge estimate through determinant-adjusted radii and two-sided splitting with conditional mean zero. This covers 222 directions and separate continuous sectors.
* [184](charts/README.md) glues all 222 balanced directions at arbitrary radii with 480 ternary directions at squared radii $[1,21600/12769]\cup[54/25,\infty)$. An unsigned candidate for that proof has eigenvalue $-2$. Three signed channels work.
* [185](adverse/README.md) erases splitting by a single population tilt. Its [six-star extension](adverse/All.md) admits individual singular spectra under conditional moment bounds on all 222 directions in the stated range. It retains a strict wedge charge.
* [186](spin/README.md) has **no restriction on the relative orientations or their polarization**. Effective squared radii must be in $[2,5/2]$, raw radii in $[1.4,1.6]$, positive split at most $10^{-7}$, negative split at most $1/250$ of that split, with the internal operator centered given the whole label. The proof combines a weakened common-spinor inequality with factorization into whole quadratics and a compressed Hermitian pencil at collisions. Section 5 supplies a broader pair-dependent test.
* [187](native/README.md) finds 246 word frames and 12 demicubes within the 702 directions when their nominal spectra are admitted. The extra 240 W frames show why the strict ternary remainder in 184 cannot continue across the missing interval. Actual comparison controls require three binary answers for a common projective frame, five for the validity of independently assembled rows.
* [189](obstruction/README.md) constructs a genuine iid law on which the projection of 186 overcharges by more than $.09p$ for arbitrarily small positive splitting p. Any quadratic correction to that projection alone fails. Its true price is above four.
* [190](selector/README.md) derives a price of $4/75$ per changed relative column comparison. For the specified injective six-endpoint decoder, independent histories always prefer four opposite settings. Sharing just the count first permits a different optimum at cap five. The single-site experiment and the Beal target are unchanged.

## Units and provenance

Use the supplied spin-two Finster price on $\mathbb C^4$, admissible Hermitian operators with at most two eigenvalues of each sign, a probability measure of mean trace one, and the **product** of this law with itself. As in [52](../hinge/split/README.md), take trace-four shapes on positive traces, weighted by squared physical trace and renormalized. For mean root modulus M and mean squared modulus Q, the normalized shape price averages $.86Q-.72M^2$. Restoring traces, $L=64(S+\kappa T)/(1+4\kappa)$, so $.94$ means $47/2752$ in physical units. The multiplier, spectral calibration, preparation and independent draw law are supplied. The 32 comparison words do not specify these data.

The unrestricted interval in [155](../advance25/global/README.md) and budget $9/80$ are unchanged. The first W multiplier remains in $[7/172,23/200)$. A missing implication is whether a cheaper population must have enough jointly persistent contacts or enough diagonal and angular surplus to pay the loss in 189. Equal root moduli alone do not enforce the matrix contact equations.

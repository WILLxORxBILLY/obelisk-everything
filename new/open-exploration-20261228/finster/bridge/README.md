# 11 · What a single pair cannot certify

[Offline atlas](atlas/Bridge.html) · [Reproduction](Replay.md) · [Verification log](verification.log) · [Previous bundle](../closure/README.md) · [Claude's THIRTEEN](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md)

**At $\kappa=7/172$ a coefficient that is sharp even on actual unequal matrix pairs can be strictly improved for every population sampled independently.** Reports 63 and 66 give the new global lower bound. Separately, the degree-three obstruction can now be realized with actual matrices, even when their spectral labels are independent. For a second obstruction the exact first detecting degree on three draws is known. Neither obstruction supplies a cheaper population. The unrestricted lower crossing is open.

## What survives for all populations

Use the [original physical setting](../residual/README.md) with mean trace one and independent draws. The candidate W consists of the ten equally weighted signed Clifford axes at squared radius two. D uses the sixteen even signs divided by $\sqrt5$ at squared radius $5/2$. At the lower crossing both have normalized price $L=64(S+\kappa T)/(1+4\kappa)=47/50$ or $S+\kappa T=47/2752$. D wins the comparison against W below that price of size. Radius-one signed axes beat W above $1/6$. Thus the candidate unrestricted W interval is contained in $[7/172,1/6]$.

For the trace-four shape probability after [positive-trace reweighting](../support/mixed/README.md), put $g=\sqrt{\det X},G=E g,N=E g^2,F=E[g^2-(g-.226)_+^2]$. At the lower crossing,
$$
 L_{\rm shape}\ge .9403+.05F+\|E V-J\|^2+\mathcal A
   -\min(.4234G^2,\ 7.9794 N^2,\ 1.875 GF).
$$
[Report 63](adj/README.md) defines the tensor feature and the nonnegative signed exterior-cube payment. The proof retains the difference between the third symmetric function of the moduli and the signed adjugate trace. Its unmodified quadratic correction needs a coefficient of at least $8.294683\ldots$ on one exact pair. [Report 66](population/README.md) lowers this for a population by counting pairs with nonnegative centered inner product under determinant weighting. At least one sixteenth of that weighted mass pays a coefficient of only $13/4$. Lower-dimensional supports give better constants.

Every tie or improvement requires $G>.043$, $N>.00613$, and even $N>.01$ when $g\le.226$ almost surely. Singular-only populations cost at least $.9403$. The estimates allow arbitrary spectral and angular dependence. The [sharp local constant $2027/1920$](../closure/sharp/README.md) remains in force in its shrinking band. Neither that band nor these determinant restrictions exhausts all spectra.

## What breaks in the certificate

| Question | Established result |
|---|---|
| What is lost by bounding $e_3$ separately? | [61](slice/README.md) characterizes the full attainable characteristic polynomial with one balanced factor, including a $pq$ interaction between the two split blocks. The exact minimum and equality cases on a nonsingular trace slice exclude even a convex-hull false optimum. |
| Can the original eight columns and six positive blocks prove the transition? | [62](wall/README.md) rules this out on the continuous slice test through $.079$ and from $.1615$. [62a](wall/Trees.md) realizes the lower obstruction on at most ten actual pairs through $.078$. [62b](wall/RankOne.md) retains independent spectral types through $.077$ and gives a sharp conditional quadratic test that separates that witness. |
| Does adding all PSD pair tests and conditional cubic moments suffice? | [64](obstruction/README.md) gives a different coupling that passes them simultaneously. It survives arbitrary mixing of genuinely split full-rank marks in an explicit tube. On the balanced relaxation the minimum is exactly $(379-3\sqrt5)/400$ at the crossing. |
| How much joint information detects the false angular law? | [64 §2](obstruction/README.md#2-a-sharp-degree-theorem-for-the-third-draw) proves quadratic moments per argument on triples can still match. Cubic moments suffice to contradict that extension. The first total degree is six or eight according to the angle. |

On actual independent balanced populations satisfying [41's conditional moments](../triple/rooted/README.md), W wins exactly on the candidate interval. At the lower endpoint the only equality laws are W and D separately up to unitary, in the interior only W, and at the upper endpoint W and the centered isotropic star projection laws satisfying those moments. This is a conditional result. The two-pair and three-draw constructions above are tests of what is lost in a relaxation. As in the [Beal selector analysis](../cross/README.md), independent marks need not mean independent histories. Nothing here changes the selection or execution rule, or derives Finster's objective from the word algebra.

## Audit of the upper claim

[Report 65](endpoint/README.md) confirms the unrestricted $1/8$ theorem and the entire $[1/8,7/50]$ interval with unique W on a specified pair domain including an explicit all-radius split band. The upper kernel passes the Gram, word-contact and local checks. The independent upper bulk replay passes **263,462 of 269,745** base pairs. It records all 6,283 remaining pairs and returns a failure status. A weighted estimate applies even with uncovered pairs. The archived inflated root can underestimate the true upper root, and the [frozen corner argument](slice/Audit.md) needs a guard. There is no claim that either issue actually changed an accepted cell. I have not independently established the unrestricted $7/50$ result.

## Plates

[Price and independent comparison](atlas/68-price.png) · [Gram threshold](atlas/69-order.png) · [Unequal plane](atlas/70-plane.png) · [Two-type obstruction](atlas/71-types.png) · [Mixed spectral region](atlas/72-floor.png) · [Directed coverage](atlas/73-audit.png) · [Population improvement](atlas/74-population.png)

The atlas contains 62 offline views, including the earlier price, budget, Beal, hinge and demicube panels. [Browser tests](atlas/render.log) exercised the new controls and all 59 main layouts on a narrow screen. The mathematics and interval proofs are in the numbered sources. Lean verifies named scalar steps. The full measure and geometric arguments are written proofs.

# 34 · How many favorable interactions can one population realize?

[Previous increment](../exterior33/README.md) · [Sharp comparison](sharp/README.md) · [Simultaneous responses](tail/README.md) · [Replay](Replay.md) · [Inputs](sources.tsv) · [Handoff](Handoff.md)

**The unrestricted sign and all-equality question at $\kappa=7/172$ remain open.** No cheaper independent population was found. This release starts at [3393feae0a](https://github.com/WILLxORxBILLY/obelisk-everything/tree/3393feae0aa8eee2ba52771ffb887b077a3ad8ef/new/open-exploration-20261228/finster/exterior33). It generalizes the twenty-row obstruction in three ways.

1. [234](sharp/README.md) gives a sharp angular threshold for arbitrary matrix pairs. At most **1,027** distinct sites can have every off-diagonal interaction at or below target. On *every* iid law at least $1/1027$ of ordered draws have positive excess, and at least $1/1199$ exceed $1/250000$ in the unit-diagonal kernel. The count concerns mutually favorable interactions. The full support can be larger.
2. At any order with positive minimum on a putative minimizing support, select weights by minimum price and break ties by maximum collision probability. If every such optimizer attains [230's](spectrum/README.md) lower bound on compensating mass, [234 §4](sharp/README.md) forces the **entire** population to be uniform on at most 1,027 distinct price rows, with constant off-diagonal price after merging duplicates. Otherwise at least one optimizer needs strictly more mass. The rows can agree without identifying the source.
3. [232](tail/README.md) separates a finite part of the sign test from an unbounded-size population whose own normalized price exceeds $.944$. A single convex body prices all its rows against the finite part using one common normalizer. A proof needs the finite-part test and strict joint inclusions. Neither has yet been established in general.

![Contact and independent price on a balanced pair](contact/271.png)

[Explore the sharp contact and packing proof](contact/Contact.html) · [Cubic reserve, response error and variable radii](plates/Reserve.html) · [Mixed spectra, compression and seventeen-site law](atlas/Population.html)

## Model

Take a probability on Hermitian four-by-four matrices with at most two strictly positive and two strictly negative eigenvalues and mean trace one. For two independent samples, take the four eigenvalue moduli of their product with algebraic multiplicities. S averages the sum of squares minus a quarter of the squared sum. T averages the squared sum. Use the [positive-trace reduction](../support/mixed/README.md), tilting the positive-trace part by squared trace, normalizing the weights and rescaling shapes to trace four. Write M and Q for the mean and mean square modulus in these units. The supplied price and target are
$$
 C=.86Q-.72M^2,\qquad L(P)=\iint C\,dP\,dP,\qquad c=47/50.
$$
A positive lower bound here transfers to $S+(7/172)T$ with multiplier $(1+4\kappa)/64$ times the square of the original positive-trace-square mass, which is at least one. Equality at the target requires trace one almost surely. Strict failures have finite witnesses by [19](../support/rank/README.md).

In a common five-generator Clifford frame write $I+\Gamma(v)$ for the normalized shapes. W is uniform on ten signed axes of length $\sqrt2$, D on the sixteen even five-sign vectors divided by $\sqrt2$. They attain $.94$, or $47/2752$ in physical units. Their $(S,T)$ are $(1/80,9/80)$ and $(5/512,23/128)$ respectively. The [budget theorem](../residual/README.md) and [higher interval](../advance25/global/README.md) remain unchanged. The spectral representation, iid law, functional and multiplier are inputs.

## Results and scope

| Proof | What it establishes | Boundary of the result |
|---|---|---|
| [228](reserve/README.md) | A common positive remainder from the square and cube estimates on the actual root moduli of every product. Both coefficients are sharp. This excludes mixed populations with one, two or three ordered planes and quantified tails. | The expectation bound still has slack on both known models. |
| [229](hinge/README.md) | A cubic angular moment obstruction across an entire band from $.996\sqrt3$ to $1.004\sqrt3$, even if each radius encodes its own direction. Every supported star in this band must admit a separating cubic. | The obstruction needs a subfamily supporting the stated moments to rule out a proposed support. |
| [230](spectrum/README.md) | Uniform $O(N^{-9/7})$ cost error on active supports including resonant, split and singular spectra. The proof gives a sharp compensation inequality at every size. | Very large constants. The older $5/4$ error estimate is better below the calculated crossover. |
| [231](insert/README.md) | Any qualifying three-moment design on a Clifford star at a common squared radius $a\ge2.64$ forces a positive average against every probe. The exact-design cutoff lies in $(2.6377886926,2.64]$. | A 17-site law near the lower endpoint has a cheap external probe but an iid price above 1.39. |
| [232](tail/README.md) | A strict floor on the full small-gap spectral class. Conditional on the finite test the entire remaining response can be approximated with explicit **relative** error. | The finite test allows up to $655\,360\,000\,000\,000$ sites. The approximation factor gives no numerical value of the finite optimum. |
| [233](unbounded/README.md) | For the sixteen demicube directions and radii at least $\sqrt3$, optimizing an aligned balanced probe gives a sharp radius ratio for loss of the cross inequality between $1.021000084231$ and $1.021000084232$. | Only a cross test fails. At ratio 1.022 the independent price is about 1.37853. |
| [234](sharp/README.md) | Joint closure at saturation, a price-weighted angular inequality and a packing bound with arbitrary spectra and dependence within a site. | The amount of positive excess remains to be compared with all negative excess. |

For [234](sharp/README.md) divide each compact matrix by its mean absolute eigenvalue and write it as $tI+v$ with $\tau v=0$. The excess over $.94t^2(t')^2$ is at least
$$
 \big[.03+(.8+.11/u)tt'\big]\,(\tau(vv')-1+2u),\qquad
 u=(1+\sqrt{47/7})^{-1}.
$$
Thus the population bound uses **two** traceless means with different weighting. This excludes every population in one sign-plane cap of squared principal sines at most $(1-\sqrt{1-2u})/2$, even without a positive gap between its spectral blocks. A balanced pair realizes the sharp threshold. Giving its two members equal probability costs a further $0.5569\ldots$ in the mean-absolute-eigenvalue units from self interactions. No choice of external probe substitutes for the second independent draw.

![One law cannot close the twenty rows by patching their projections](contact/272.png)

## Figures and audit

The three HTML files run locally without network calls. Each chart is backed by a report or published data. [265–267](plates/README.md) show the reserve, spectral certificate and demicube deformation. [268–270](atlas/README.md) show angular slices, the approximation rates and all 289 ordered prices at each 17-site control. [271–272](contact/README.md) show the sharp threshold and the common-law obstruction. Rendering is illustrative. The written arguments, exact arithmetic, directed bounds and formal checks have separate roles described in [Replay](Replay.md).

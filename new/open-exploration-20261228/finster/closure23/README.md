# 23 · The lower transition and the price of one missing edge

[Interactive atlas](atlas/Transition.html) · [Complete replay](Replay.md) · [Previous release](../contact22/README.md) · [Source checkpoint](https://github.com/WILLxORxBILLY/obelisk-everything/tree/aa1a22c912f0670131963cc73ef69d18aa870d15/new/open-exploration-20261228/finster/contact22) · [Checks](verification.log)

**The unrestricted transition exists, has a genuine second attaining population, and has a strictly positive jump in size. Its exact location remains open.** For iid draws from the Hermitian laws in [142](phase/README.md), with the supplied action S and size T, the first multiplier where W minimizes satisfies
$$
 \frac7{172}\le\lambda<\frac18-2^{-26}.
$$
At $\lambda$ every other optimizer has $T>9/80+10^{-1033}$. There is a strict multiplier duality gap on the intervening budget interval. At $7/172$ the ten words W and sixteen demicube vertices D have the same price $47/2752$, or $47/50$ in L units. Both minimize if and only if $\lambda=7/172$. Neither a global proof there nor a cheaper iid law is claimed. The certified upper interval and original budget theorem in [139](../contact22/transfer/README.md) stand.

## Where the price proof changes

The real dimension in this table counts traceless directions. The ambient complex dimension stays four. Each failure uses actual independent draws. Only the lower estimate is cheaper.

| Input to the lower bound | Certified scope | First obstruction |
|---|---|---|
| Seven scalar product bounds, determinant-marked harmonics | Any spectra on up to four dimensions, with an explicit neighborhood | On five dimensions, replacing only one edge by the seven-bound maximum gives 0.936504 instead of 0.940804 |
| Optimal paired roots with fixed trace, determinant and ordered cap | Common balanced radius up to five dimensions, exact price in any single star even at mixed radii | On six dimensions the estimate is 0.867273 and the true value is 1.335372 |
| Actual product spectrum | All dimensions at common balanced radius by [14](../support/triples/README.md), full splitting on large involution frames by [144B](pauli/Width.md) | Arbitrary correlations of radius, orientation and spectral splitting remain unresolved |

The first certificate excludes any competing law having at most $1/1225$ of its weighted traceless second moment outside some real four-space. Two independent readers agree on all 21,322 leaves. The second calculation shows precisely why retaining the ordered cap repairs the first example. The remaining term on balanced pairs is the convexity gap and variance of the two principal cosines' magnitude readings. Broadening the extension hierarchy on a deficient price table cannot restore that lost information.

## Proof ledger

| Result | Content | Static plate |
|---|---|---|
| [142](phase/README.md) | Attainment, jump, strict budget gap, no assumed second phase | [155](atlas/155.png) |
| [143](star/README.md) · [143B](star/Wall.md) | Every active neighborhood spans a minimizing finite star. Each nonsingular site needs a moving contact | [154](atlas/154.png) |
| [144](pauli/README.md) · [144B](pauli/Width.md) | Adjugate defect, common flow and the full squared-radius threshold $5/2$ on involution frames | [156](atlas/156.png) |
| [145](four/README.md) | Determinant marks and a five-variable certificate for four-dimensional directions | [157](atlas/157.png) |
| [146](relative/README.md) | Two-sided approximation of the actual multiplier, exact corrected collision test, explicit finite costs | [158](atlas/158.png) |
| [147](switch/README.md) | Sharp information cost under conditional independence, F18 return and retained count experiment | [159](atlas/159.png) |
| [148](envelope/README.md) | Sharp root relaxation with dimension ceilings four and five and minimal eleven-site obstruction at the word radius | [160](atlas/160.png) |

The finite bracket is a computability theorem. For example, one billion tail slots plus at most 318,989 core sites suffice to turn an exact finite threshold into an interval of width less than 0.00468. We have not performed that optimization. The [search budget](relative/budget.csv) counts sites and symmetric price positions. The [certificate cost](four/README.md) counts the proof actually replayed. The [information cost](switch/README.md) measures a declared sampling experiment. These quantities have different definitions. The supplied physical functional, the choice of a law and the execution of an elementary comparison remain separate.

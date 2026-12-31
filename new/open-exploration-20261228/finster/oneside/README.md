# 18 · One-sided price bounds and inverse matching

[Offline atlas](atlas/OneSide.html) · [Replay](Replay.md) · [Reports 101–106](../matching/README.md) · [Full index](../README.md)

**The unrestricted crossing is still open.** W and D attain $S+(7/172)T=47/2752$, equivalent to $L=.94$ with $L=64(S+\kappa T)/(1+4\kappa)$. I found no cheaper iid population. The results below show that a finite-degree one-sided certificate exists **if and only if** W and D alone minimize, and that every invariant certificate in this class needs at least 735 negative directions. No passing global degree has been verified.

## What changed

Previously the inverse equation required all finite sizes. The new construction preserves both exact zeroes and their local stability while approximating from below. It makes a finite stopping theorem possible for a single price comparison, without assigning a special test atom. A separate argument shows why even one intermediate balanced spectrum demands many more negative directions than the W–D table.

| Report | Result | Scope |
|---|---|---|
| [107 · Six contacts](jets/README.md) | A fourth trace power has positive quadratic variation at defective contacts. A degree-96 polynomial in augmented compact shapes preserves W and D and gives local coercivity. | Globally a lower bound, locally sharp. Its very large negative penalty makes it unsuitable by itself for deciding the global sign. |
| [108 · Finite criterion](minorant/README.md) | A monotone one-sided polynomial sequence, with bounded list size at each degree, is complete for the two-orbit conjecture. Matching error and independent error have an exact conversion. | Constructive in real algebra. The first passing degree and even its existence remain undetermined. |
| [109 · External replacements](replace/README.md) | An exact test for adjoining a shape while dropping any old site. A simultaneous lift of norm at most $146/25$ prices W together with D rotated in two independent coordinate planes. | The replacement test is unrestricted. The realized joint lift is specific to this menu. Separate optimum columns can miss $15987/256000$ of the price. |
| [110 · Partner potentials](determinant/README.md) | At a suitably chosen first defeat each shape minimizes price against its own inverse partners over the whole compact domain. Every invertible site needs an above-floor interaction or a defective product. | All radii, orientations and splits. For balanced lists only, each upper set of radii has a quantitative positive-side contact demand. |
| [111 · Cap obstruction](caps/README.md) | Even near D, the symmetrized geometric-mean cap fails with arbitrary continuous mark weights and PSD corrections in every angular degree. | A dual obstruction. Its test weights do not have iid signs. |
| [112 · Dimension obstruction](modes/README.md) | Matching the angular moments of a fictitious test through degree four and again at six forces negative dimension at least **735**. | Continuous unitary-invariant lower kernels. The squared-radius bound also applies without invariance. No bound on the dimension of a list-specific or nonlinear proof is inferred. |

## How the unrestricted tests work

Use [72](../consistency/charge/README.md) on all probability measures of mean trace one on Hermitian four-by-four matrices with at most two positive and two negative eigenvalues. The compact sign problem uses $\tau=\operatorname{tr}/4$, $\tau(z^2)=1,\ t_z=\tau z\ge0$ and the same inertia restriction. Include every product eigenvalue with multiplicity. Its excess kernel is
$$
 K(z,w)=.215\sum r_i^2-.045(\sum r_i)^2-.94t_z^2t_w^2,\qquad r_i=|\lambda_i(zw)|.
$$
All prices average two independent draws. Angular, radial and splitting variables of a single draw may be arbitrarily dependent.

* **Proof side.** Seek a polynomial B below $K-cD$ for $c>0$, where D is the distance polynomial of 107. For every value matrix A of B up to its rank bound find a real V of trace one with $V^\top A+AV$ entrywise nonnegative. The tests include every face. This would prove the crossing and equality classification. Report 108 supplies the converse. Even if the proof exists, the generic sequence can require extremely large finite tests.
* **Counterexample side.** On a list of actual matrices seek a symmetric entrywise nonnegative R with $KR=-I$. By [103](../matching/inverse/README.md), $Q=R/\sum R$ has margins p giving $p^\top Kp=-1/\sum R<0$. Apply 72 to obtain physical weights. For the partner test of 110 use diagonal-normalized k in place of K and its corresponding inverse and weights. The determinant extremum and the price extremum in 109 can be different lists.
* **Critical distinction.** On a minimal list the matching law Q is an auxiliary coupling. The desired iid law of pairs is $pp^\top$. In the diagonal controls of 108, Q can charge zero error exactly when iid draws require the entire missing correction. A failure for a lower polynomial is a candidate to reprice on actual K.

The sharp negative-index obstruction uses actual signed-axis and 80-point sign-permutation laws, and the uniform sphere, all at $a=40/17$. Their tested convex combination averages iid prices after a shared choice of experiment. The fictitious angular law would have price $.94-252/41905$, which cannot be obtained by iid sampling at that radius by [14](../support/triples/README.md). The 80-point control itself costs $18183/14450$.

## Geometry, information and verification

The [native sign table](replace/Signs.obl) implements the five sign characters and ten product characters on sixteen labels. The [32-frame map](../assembly/six/README.md) still forgets all sixteen complementary imbalances. Equality of matrix costs supplies no source identity. The Clifford map, price functional, physical admissibility and sampling convention remain explicit assumptions. No execution or coordination primitive has been added.

[118 · Curvature](atlas/118-jets.png) · [119 · Matching error](atlas/119-repair.png) · [120 · Rotations](atlas/120-lift.png) · [121 · Exchange](atlas/121-partners.png) · [122 · Cap tests](atlas/122-caps.png) · [123 · Negative directions](atlas/123-index.png)

[Arithmetic logs and dependency checks](verification.log) · [Atlas checks](atlas/render.log). The analytic, compactness and representation arguments are written proofs, with exact finite checks and selected scalar statements in Lean.

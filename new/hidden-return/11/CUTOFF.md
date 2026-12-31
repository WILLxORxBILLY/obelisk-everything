# Appendix B · Period twelve on bounded ranges

## B1 · Proof objects for Theorem 11.5

A radius $a$ bounds the absolute values of **all** specified entries including the tail and both local products. Start with the eight templates below. They cover the nineteen residual masks under exchange of $A,C$ and reversal of the cyclic indexing. A radius is a sufficient range for the decision procedure. No claim of maximality is needed.

| Mask | Radius | Plans | Vertices | Cuts | Lag |
|---|---:|---:|---:|---:|---:|
| 34678 | 3/11 | 125 | 500 | 12 | 1 |
| 35678 | 3/11 | 64 | 256 | 0 | 0 |
| 36789 | 1/3 | 28 | 256 | 0 | 0 |
| 46789 | 1/3 | 61 | 424 | 72 | 3 |
| 345678 | 3/11 | 427 | 1708 | 32 | 3 |
| 346789 | 3/11 | 184 | 1244 | 24 | 1 |
| 456789 | 3/11 | 110 | 1352 | 16 | 2 |
| 3456789 | 1/4 | 116 | 1248 | 32 | 2 |

[Exact proof objects](data/boxes.json) give representative plans and cut multipliers. [The checker](boxes.py) expands each template by sign flips of the endpoints, their exchange and reversal, restricted to operations preserving the coordinate set. The resulting counts include 6,988 vertices across eight different polytopes. The 188 cuts exclude box walls. Lag is the maximum offset used in an inequality proof. A zero means the whole indicated cube is feasible.

Each plan lists positive rational weights summing to one and word triples in order $A,C,B$. Uniform shift and common sign give a fair experiment. The checker calculates every requested moment, including all cyclic endpoint offsets after mixing. All word lengths divide twelve. Group action on words induces exactly the signed permutations of coordinates used on the inequalities. In particular no new reset, inverse or independent sign at a later date is required.

<!-- page -->

## B2 · Certifying the opposite inclusion

For each additional affine inequality $g\ge0$, its certificate has positive scale $d$, a reserved zero and two lists of $h$ integers $u_i,v_i$. At each edge store the preceding $h$ endpoint pairs and preceding $B$. Shift in one new triple. On the resulting block with dates $0,\ldots,h$ charge
$$
 d g + \sum_{i<h} u_i(A_i C_h-A_h C_h)
 +\sum_{i<h} v_i(A_h C_i-A_h C_h).
$$
Evaluate $g$ on the final step with local products at its source. The added terms have zero mean by saturation. The [integer verifier](../10/verify.py) produces vertex potentials by relaxing all edges from an initial zero labeling. It verifies on every edge that charge plus source potential is at least destination potential. The potentials telescope around every periodic word. Averaging proves $g\ge0$ at arbitrary finite order. The 28 representative inequalities require 8,704 edge checks.

Intersect with the box walls. To verify that no inside point was missed, homogenize the inequalities in coordinates $(z,x)$, with $z=1$ the target slice. The walls force $z\ge0$ and only the zero vector has $z=0$. All constants are positive. Independent initial normals give a pointed simplicial cone whose rays are computed by integer elimination.

Insert each further inequality. Keep nonnegative rays. For adjacent rays with values $r>0,-s<0$, insert their positive combination with coefficients $s,r$, reduced to primitive integers. Common active constraints describe their smallest face. It is two-dimensional exactly when they are its only rays. A new extreme ray can only arise by cutting a two-face transversely, since the dimension drops by one on a transverse section. These facts justify the exact incidence update in [10 A5](../10/CUTOFF.md).

The computed rays equal the normalized homogeneous vertex set from B1, with every inequality rechecked. This proves both inclusions. Exact rational simplex on those vertices provides a mixture or a separating form. The enumeration and all word checks are reproducible without the exploratory numerical search.

<!-- page -->

## B3 · Coverage and rejection controls

For each mask left open at arbitrary tail in [Report 10](../10/data/summary.json), [coverage.json](data/coverage.json) supplies a template and action. The radius is $1/3$ on 36789, 46789 and 56789. It is $1/4$ on 3456789 and $3/11$ on the other fifteen. All these assertions include the two local means. If a local is omitted, the projected solver can certify a positive bounded completion. Rejection then excludes only completions within the box.

The full all-negative quarter target is a useful rejection. All fifteen pair products of the six signs on two consecutive dates have expectation $-1/4$, including both directed endpoint products. The expected square of their sum would be $6-30/4<0$. The zero vector passes. The [controls](checks/box_test.py) check these, a positive template sample in each orbit, and a request outside the certified radius.

The growing-order family uses a different inclusion test. Require the mask to **contain** an image of 35678. The possibilities are

* 34679, 34789, 35678, 35689,
* 345678, 345679, 345689, 345789, 346789, 356789,
* 3456789.

Use the full affine target after the indicated coordinate transformation, then forget the missing entries. The five-step projection still proves necessity, and all additional entries are realized by the full plan. [clock.json](data/clock.json) records the transformations. The noisy examples, the nonalgebraic slice and the growing minimum all transfer.

Finally, the clock parameter changes only numerical means. On admitted transcripts even a linear description of the response law can use a fixed finite guard storing the first name and sign, a gap category zero, one or later, and the release stage. Conditional answer probabilities are $(1+ijx)/2$. Guarded linear representations therefore have a uniform dimension bound. This descriptive device has no duty to restore a source point. The execution problem does, and it is precisely there that the lower bounds apply.

<!-- page -->

## B4 · Zero budget restores a sharp cutoff

**Theorem 11.6.** If $r_C=|k|$ is specified or forced, period twelve decides the entire remaining problem, with arbitrary amplitudes and any subset of the other rows. The same holds with $A,C$ exchanged. This cutoff is sharp even on 35678.

Negate $A$ if necessary so $k\le0$. A1 forces $r_C\ge |k|$. At equality the probability of a $C$ repetition with an $A$ match at any given dates is zero. Thus **on each positive seed** either there is a $C$ repetition and all $A$ signs are identical, or $C$ alternates everywhere. Distinct seeds may use different cases.

* In the constant case normalize $A$ to positive by common sign. The four vertices are $(C,B)$ and the allowed edges exclude only $C=C'=+1$. The endpoint product averaged over shifts is independent of lag on each walk.
* In the alternating case use the four vertices $(AC,BC)$ with every edge allowed. All local and step products are functions of consecutive vertices because $CC'=-1$. The endpoint mean at lag $j$ equals $(-1)^j$ times the mean of the first vertex coordinate. The weighted sum of this coordinate **over the alternating class alone** must vanish by comparing gaps zero and one. This single equation suffices for all lags.

Split each closed walk into simple cycles, weighting by edge counts. All required averages and the cancellation equation are preserved. Lift each alternating cycle of odd length by going round twice. The resulting lengths all divide twelve. Conversely any mixture of these cycles satisfying the rows and cancellation gives a realization. [Exact simplex](face.py) uses 37 simple cycles up to rotation across the two graphs. It restores the original labels and checks every positive plan at every lag.

Even with $CC'$ missing, $r_C\le1-|CB-BC'|/2$ by bounding the mean of $B(C-C')$. The same holds using $CB'$ in place of $BC'$ by shifting. Equality of either upper bound with $|k|$ suffices. Thus even 36789 has a nonempty noisy subclass here. [An example](data/face.json) has $k=-1/3$, $CB=2/3$, $BC'=-2/3$.

<!-- page -->

## B5 · Sharpness on the forced face

Use the following two uniformly shifted words with a common fair sign, chosen with the indicated probabilities. The full target is
$$
 (-1/36,1/36,1/36,-1/36,1/12,-17/18,17/18,1/36,-8/9,-1/12).
$$
All entries are noisy. Already 35678 forces $r_C=-k$.

![The first component cancels every endpoint lag on its own. The second has constant A and no positive C repetition.](atlas/06.png)

Suppose the order $p$ were below twelve. The sum of probabilities of $A\ne B'$ and $B\ne -A'$ is $1/12$. Over $p$ dates some positive seed avoids both errors. Then $A_{i+2}=-A_i$, so four divides $p$. Both remaining candidates permit every word to be written at length eight.

Let $z$ be the same-date $AC$ mean on an alternating-class walk, zero on a constant-class walk. On every eight-date walk of either B4 graph the form
$$4-2z-2AB-4CB+2BB'-3AB'-4CB'+BA'$$
is nonnegative. For an explicit finite check, use these coefficients as edge costs, replacing each mean by its edge value. Start at any vertex at cost zero, all others at infinity. At each of eight steps take the minimum preceding cost plus edge cost over allowed incoming edges. By induction this is the minimum path cost. [All eight diagonal minima](face.py) are zero. In the mixture $z$ cancels. The target gives $-1/18$, impossible. This proves sharpness.

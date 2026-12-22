# Can the boundary supply its own reference?

**Obelisk · 18 December 2026**  
[Try the two paths in 3D](index.html) · [Four-crossing proof](Four.md) · [Two-site C76 proof](TwoSites.md) · [Port operations and geometry](Geometry.md) · [Reproduction](Checks.md)

**A boundary can supply a relative comparison if it retains the parts to be compared. There is no unconditional source of an absolute sign.** The strongest construction here uses the input's own crossings. The observer receives unsigned answers and can even be ignorant of the crossing order. Four crossings per test suffice. Losing the identity of the crossings between tests can destroy the answer even if every possible subset is measured.

The original obstruction in the [previous study](../README.md) was the pair $b,b\sigma_1^4$. Their signed braid lifts are opposites. Every intensity of every continuation agrees. I take that central sign as the main target. I also tested the different sign of the C76 example. It has its own answer and a different observation law.

## What survives removal of the choices?

| Admitted operations | What is forced |
|---|---|
| Completed braid as a channel, or all unsigned continuations | No sign decoder. The entire projected state can still be recovered in the closure model. An extra observation separating each opposite pair is necessary and sufficient. |
| Every unsigned contiguous window, including cuts across the end of a loop | Still blind in general. Even loops with the same projective endpoint can have opposite lifts. |
| Counts of intensities of all subsets, separately at each size | Still blind. Two three-strand knots disagree in sign and match every histogram. |
| Consistent identities of crossing occurrences and unsigned closure after keeping a specified subset | **Width four is sufficient and sharp** in general. No external braid, comparison phase, inverse, repeat within a query, crossing labels, orientation, or observer's clock order is required. With the order known, three strands need width two. |
| Two sites with access to their module composition coefficients | A four-entry ratio detects C76 on every eligible block, with no line input. The two cuts agree. Erasing access to a responsive block can kill detection. |
| Exchange of bare ports | Under the extra port axiom, three distinct ports implement a comparator. Neither a distinguished port nor the physical coupling to braid histories follows. |

Width is the maximum number of crossings retained in one fresh closure. It counts neither the number of trials nor qubits. The decoder is for the stipulated fourth-root evaluation with all trace sectors. A hidden arbitrary phase applied to the whole device is outside that model.

## A direct witness

Let $x=\sigma_1$. Compare using $y=\sigma_2$ and using $y=\sigma_3$ on four strands. Do the eight crossings $x x y y x x y y$.

* In the first case the two squared crossings anticommute. The product is $-1$.
* In the second they commute. The product is $+1$.
* Both return to the identity downstairs. Every cyclic window has the same intensity in both cases. Even allowing arbitrary ordered selections of up to three individual crossings fails.
* Keep positions **1, 3, 5, 7**. The intensities of $xyxy$ are **2 and 0**. That one comparison settles this pair.

The difference between two apparently identical returns is a property of how separated pieces fit together. The general decoder recovers a binary quadratic form from these comparisons. Its signed sum gives the answer. This is a calculation of a topological invariant from a repeatable procedure, with no physical measurement of an unobservable global phase.

## What one bit means

For an attained projected state $g$, write the two possible lifts in arbitrary local coordinates as $(g,0),(g,1)$. A refinement $p$ allows every future signed response exactly when $p(g,0)\ne p(g,1)$ for every $g$. This is [BoundaryRef.exactRepair](Probe.lean) applied to the [inverse-suffix separation proof](../Proof.md). The converse decoder selects the matching lift in the fibre. For three strands the [native calculation](native.log) gives 24 future classes when observing intensities and 48 for signed closure. The checked one-bit refinement in that calculation comes from the [geometric path test](Geometry.md).

When an endpoint is available, a choice of comparison representative can also be removed from the *answer*. For two histories ending at the same projected element, reverse and invert one and compare the closed product, or compare the values after any common nonzero closure. Both give their relative sign. To use the subset decoder alone for an arbitrary future, the apparatus must retain the ability to query the joined history. A single scalar at a zero closure cannot encode the whole lifted endpoint.

**Physical constraint.** For density matrices including ancillary factors, $U\rho U^\dagger=(-U)\rho(-U)^\dagger$. Repeated uses, adaptive choices and ordinary composition preserve equality of the entire transcript distribution by induction. Both columns of the observation law coincide, so their total variation distance is zero. A bypass sector can instead carry $1\oplus U$ and compare branches. This changes the supplied operation. See [Araújo et al., p. 2](https://arxiv.org/pdf/1309.7976#page=2) and [Vanrietvelde and Chiribella, `6](https://arxiv.org/pdf/2106.12463#page=16).

## The limit of the conclusion

The boundary can provide both sides of a comparison. Access to their shared incidence, meaning which pieces or sites participate together, is a substantive input. The stripped operations do not force a controller that can cut and reclose braid histories, expose module phases, or initialize a distinguished vacuum. Those are separate experimental capabilities. There is no identification of the braid double cover with a bulk four-cocycle. No claim of historical priority or hardware realization is made.

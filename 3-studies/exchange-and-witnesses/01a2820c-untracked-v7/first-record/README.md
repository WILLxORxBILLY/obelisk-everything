# Where the first record lives

[Start with one comparison](index.html#order) · [Ordered reconstruction and memory](Order.md) · [Unordered reconstruction](Reconstruction.md) · [Quantum proof](Quantum.md) · [Physical recording](Occurrence.md) · [Checks](Checks.md)

**The two fields already express a recoverable distinction in their native order.** Erase all boundary points, coordinates, projection maps and the pairing between the sides. Keep only the answer to a mathematical comparison for each pair of sites. Is the interior site strictly lower than the exterior site in both coordinates?

On one meridian, include all strict pairs on a common menu of two or more positive depths up to 1. The comparison recovers the menu, its order up to reversal, and each site's two boundary marks. No earlier measurement, motion, initial memory or clock enters this reconstruction. Only order survives. Numerical depths can be changed by an increasing relabeling.

## The first distinction before a readout

[Shuffle the fields](index.html#order). Order the rows by inclusion of their lit squares. The minimal rows are the gaps between consecutive marks. Two gaps are neighbors when a row contains exactly those two minimal rows. This draws a path. Every row is a run of that path. On the full dense interval a different [chain and union argument](Order.md) recovers endpoint sharing without requiring a smallest gap. The greatest mark 1 is the only extremal point of $(0,1]$. This identifies a particular endpoint even before an observation is made.

The ordered relation also leads back to the original classical and quantum question. Add a device with positive probability exactly on the ordered comparison and certainty when testing a site against its partner. The finite gaps **must** be perfectly distinguishable. At the least dimension, requiring the probabilities to agree when the fields exchange roles forces each longer interval to be a coherent superposition on its gaps. A fully diagonal rival gives the same binary table and fails that reciprocity condition. These are explicit conditions on a device.

[Choose which future tests must stay exact](index.html#protect). Every required interval joins its constituent gaps. A classical label can identify the resulting connected group. It can never distinguish alternatives within a group while preserving those tests. Protect every neighboring test and the classical flag must be independent of the input. This follows already from the finite table of gap and matched input probabilities.

[Try storing the result](index.html#memory). With five marks, four gaps, and one qubit per classical label, three labels suffice for perfect gap recovery and optimal common contrast $(\sqrt5-1)/2$ on the three normalized neighboring interference tests. A classical copy of the exact gap reduces that contrast to zero. The [proof](Order.md) derives the path, gives the instrument and states the choices behind the memory problem.

## What survives if only shared setpoints are retained?

We can also erase the order. Take the same two fields and keep only whether their sites have a common setpoint. This second relation is also definable in the native model. It treats all marks symmetrically. At five marks both binary tables have 70 positive entries, with different implications.

This differs from the [previous experiment](../first-event/README.md), where each field **issued** one mark and contact meant equality of the two answers. Here the question comes before any answer is issued.

### Recovering marks without order

At five marks each field has ten sites. Shuffle the rows and columns independently. Every complete block of four rows against four columns identifies a single missing mark. Exactly five such blocks occur. Each original site belongs to two. Every minimum explanation by shared classical labels yields those very same blocks.

| Marks | What the cross-field relation determines |
| --- | --- |
| Three | Every pair overlaps. One shared label explains everything. |
| Four | Four labels are necessary. Thirty inequivalent minimum explanations fit. |
| Five or more | Every mark and both memberships of each site, up to renaming. |

[Shuffle the two fields](index.html#lab). At five marks you can identify each local site from just five carefully chosen opposite-site probes. Four fail. No measurement history is used to establish the existence of the distinction.

## A quantum distinction in the unordered relation

Consider a single fixed device in which one field prepares each site and the other tests a site. Require a positive probability exactly when the sites overlap. The minimum dimension is $n-2$ at $n\ge5$. Such a device has to distinguish some relations among the recovered marks even though the initial overlap pattern treats all marks symmetrically.

Now require that a site always passes its own test. Every minimum-dimensional implementation then singles out **exactly one mark**. There is a way to find it without knowing the device's coordinates.

1. For each triple of marks take the three sites joining its pairs.
2. Add the three transition probabilities between those sites.
3. Intersect all triples with total above one.

The intersection contains exactly the distinguished mark. At five marks in the balanced three-dimensional example the six triples containing it score $13/9$. The other four score $3/4$. [Rotate the rays](index.html#quantum) and [decode the mark](index.html#decode). A symmetric four-dimensional realization has no preferred mark.

A shared random choice can hide the distinction in average statistics. At the least possible mean acceptance on incident pairs, a symmetric average of these calibrated devices in dimension $n-2$ must distribute the hidden choice uniformly across all $n$ marks for every $n\ge5$. This holds even allowing mixed preparations, general effects and extra zeros in individual components. [Compare the four-mark exception with larger menus](index.html#rank). At five marks, two fresh trials of the same test give covariance $35/648$ when the choice persists, and zero when independently redrawn, under the stated conditional independence model. [Try both cases](index.html#mix).

## What forces information into the second field?

If the first site is uniform and every realized pair is compatible, the second field carries at least $\log_2(10/7)$ bits about the first on the five-mark menu. This is a sharp information bound from the joint constraint. It is compatible with a frozen preparation. [Allow silence and errors](index.html#information).

An executed interaction still need not create a physical record. With the same conditional sign operation, a detector can retain nothing, distinguish the alternatives partially, or distinguish them perfectly. It can even reverse the site's relative phase while its own state has no distinguishing information. [Change the detector preparation](index.html#detector).

So the initial relation forces a **recoverable distinction**. The quantum result forces a **distinction expressed in a specified probability law**. The first physical inscription would require a realized coupling and a carrier whose conditional states differ. The static premise alone permits an entirely silent realization.

## Status

The study is local, under `research/v7/first-record`. The [33 Lean statements](lean.txt) check selected logical, combinatorial and algebraic steps. The classification and physical interpretations are written deductions, with finite witnesses from [all 18 kernel operations](native.txt). The minimum rank counts have prior literature linked in the proofs. No experimental measurement or claim of priority is made. The earlier live proof registry and locked primitives are unchanged.

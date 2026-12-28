# Signed transport without the large-K assumption

[Interactive study](index.html) · [Joint proof](Proof.md) · [Radial proof](Window.md) · [Language and source map](Grounding.md) · [Audit](audit.txt)

**Result.** The shared-star contribution to Q can be isolated. There is an equivalent test for the conjecture using only disjoint stars at sublinear cube distance, with polynomial error amplification. The numerical ceiling $1/e$ remains open. No physical nonvanishing advantage was found.

![Spectrum, three exchanges, control, signed weights and sensitivity](figure.png)

## 1. What the record forced

At the original clock $h=N\lceil\log r\rceil$ write $s$ for the common distinct-edge pairing in a shared star. The weighted sum Q of [the previous three signed commutators](../Proof.md) satisfies
$$
 Q=\frac{J^2}{(1+2J)^2}rs+O(1+|s|\log r).
$$
In particular Q stays bounded exactly when $s=O(1/r)$. The previous lower test now holds **without any assumption on K**,
$$
 \liminf (Q-J^2/(1+2J))\ge0 .
$$
A copy of a smaller cube inside the two-edge products bounds the disjoint pair orbits. One simultaneous Gaussian interaction controls up to $M/r^6$ orthogonal coefficient rows. The signed pairings then become moments of a single positive measure on the spectrum of normalized cube adjacency. Its constant mode is exactly J. These are [written proofs](Proof.md) with Lean-verified steps.

More directly, with $W_v=r^{-1/2}\sum_{e\ni v}D_e$ and $f_j$ the distance-j average of $\Re\phi(W_v W_w)$, there are explicit rational weights with
$$
 J=\sum_{4\le j\le O(r/\sqrt{\log r}),\ j\ \mathrm{even}}b_j f_j+o(1),
 \qquad \sum |b_j|\le 4^{2\lceil\log r\rceil}.
$$
All time and state dependence is in the readings. The [second proof](Window.md) gives both filters and a lower bound on the coefficient cost of uniform precision.

## 2. What it did NOT force

This removes the need to assume that K vanishes. It does not establish that the actual powered law has small K. A physical, side-symmetrized product control has limiting $J=1/e$, $s=1/(2e)$ and a raw pair-difference Q growing linearly. It need not satisfy the powered commutator condition. Thus controlling raw Q by an unconditional constant across physical states would exclude even a benchmark example.

[Exact product control](control.txt) gives a simultaneous test with persistent K. At dimension 1025 the independently evaluated squared energy is 0.3680589967 and the shared pairing is 0.184209215. The rational reconstruction errors were below 7 × 10⁻¹³ and 4 × 10⁻⁷⁸ on this input. The finite-size excess vanishes.

The [three-cube calculation](stats.json) uses the actual $h=24$ and produces $J=0.97056697536\ldots$. The [three exchange controls](signed.txt) at $r=7,9,11$ instead use $h=2$. They independently evaluate the four-letter sums and check the projected identity in exact arithmetic. At that clock, expand $H^2=N+2\sum_{a<b,\ a\sim_{\rm commute} b}D_aD_b$ and square it. The denominator is $N^2+2N(N-1-\Delta)$ with conflict degree $\Delta$. For a distinct commuting pair the numerator is $4N+8c$, where c counts the other letters commuting with both. These are controls, not numerical estimates at the asymptotic clock.

## 3. Exact minimum repair

The [one-bit experiment](Memory.obl) has exactly two possible targets on a common middle reading. One extra sign is necessary and sufficient. For the spectral test, the short filter gives a radius of order $\sqrt r\log r$ with very high sensitivity. The second gives a sublinear radius with polynomial sensitivity. The optimal radius at each error budget remains open.

[Grounding](Grounding.md) distinguishes the 32 runtime words, author definitions, 20 resource entries and 221 replayed sources. [Native receipts](atlas.json) match all captured source hashes and receipts. Python controls enumeration, rational arithmetic and file routing. [Probe.lean](Probe.lean), [Filter.lean](Filter.lean) and [Cost.lean](Cost.lean) check recovery, sign identities, scalar measurement bounds, weighted projections, positive sums, sensitivity and the finite sublevel estimate. They do not formalize the full asymptotics, cube embedding or continuous measurement.

Run `bash verify.sh` with the existing local binaries and libraries. The script uses only single-file Lean 4.36.0 checks with one thread and warnings as errors. All generated files stay here. [History](history.txt) is the frozen session readback index.

## 4. Next foundational reduction

For each odd r, use the exact same powered signing law and query only the distance pairs retained by the second filter. Prove or refute
$$
 \limsup_{r\to\infty}\sum_{j\ge4} b_j f_j\le1/e .
$$
The two-sided error proof shows that a fixed excess on this statistic would transfer to the original optimized shell. The question now involves disjoint stars only. The signs of the radial coefficients matter. Bounding the readings independently loses the cancellations. The main missing result is a common-state bound on this weighted sum. Neither the entropy of one bit nor a count of classical likelihoods supplies it.

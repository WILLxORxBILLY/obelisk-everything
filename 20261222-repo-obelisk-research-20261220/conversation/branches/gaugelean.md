# Gauge formalization and extensions

[All threads](../README.md) · [Parent discussion](../Portfolio.md)

01a2951e-b450-7371-a0ae-03738cdd6495


<a id="entry-1"></a>

## Answer · 2026-12-20T20:35:24.029Z

Completed [Gauge.lean](../../b03a-frontier-20261220/Gauge/Gauge.lean), [memo](../../b03a-frontier-20261220/Gauge/README.md) and [axiom checks](../../b03a-frontier-20261220/Gauge/gauge.log). `B03a.Gauge.binary_fix` proves that fixing \(K-1\) independent X logicals simultaneously preserves both distance lower bounds and leaves one logical qubit. It uses common padded cubes of dimension \(r\) with \(2^r\ge m\), adding exactly \((K-1)r2^r/2\) edge qubits. The proof includes cube expansion, generation by squares, arbitrary overlapping supports and the exact rank loss for dependent constraints.

Lean 4.36.0 compiled the file cleanly. The eight audited theorems use only `propext`, `Classical.choice` and `Quot.sound`.

The remaining gap for the sparse construction is the path routing and incidence estimate. `Certificate.fix` accepts any valid routed extensions. `binary_fix` obtains extensions by linear duality without controlling their congestion.

---

<a id="entry-2"></a>

## Answer · 2026-12-20T20:50:17.458Z

Completed the finite sparse logical-fixing theorem in [SparseFix.lean](../../b03a-frontier-20261220/Gauge/SparseFix.lean). For \(m\le 2^r\), an initial \(k+1\) logical qubits, and old row and column bounds \(w\), it yields one logical qubit, exact length \(m+kr2^r/2\), and both original distance lower bounds.

The routing proof gives length at most \(2r\) per packet and at most \(4w^2\) routed rows per edge. The proof also verifies star and square incidence, simultaneous overlapping support placement, and physical Hamming coordinates. [The memo](../../b03a-frontier-20261220/Gauge/README.md) records the precise bounds. [Lean’s dependency check](../../b03a-frontier-20261220/Gauge/fix.log) lists only `propext`, `Classical.choice`, and `Quot.sound`.

No routing or graph assumptions remain. Initial code existence and subsequent weight reduction remain external inputs to the larger theorem.

---

<a id="entry-3"></a>

## Answer · 2026-12-20T21:03:20.629Z

I found no flaw in the compression argument. The key point is that each exceptional restriction has a unique full-row lift, because all four row indices through its high vertex have distinct restrictions. This rules out a projected singleton at its inactive partner. The corrections \(e_q+e_p\) then affect only their distinct pivot equations, preserve the compressed sums, and force the corrected lift into \(K\), where every inactive bit vanishes. I’d make the unique-lift step explicit. No edits made.

---

<a id="entry-4"></a>

## Answer · 2026-12-20T21:19:13.545Z

[Review.md](../../obelisk-final-20261220/tripod/Review.md) gives an independent proof and a stronger construction. The tripod survives the audit. An explicit quadratic-size cylinder and disk filling replaces [HLL Lemma 3.2](https://arxiv.org/html/2510.09601v2#S3.SS1), so neither that lemma nor the full HLL weight reduction is needed.

For \(W=\max(5,w+3)\), the result gives check weight five, total degree six, \(O(sQW^4)\) length, and a distance loss of at most \(\lfloor W/2\rfloor\) in either sector. The improved bound follows by reading each qubit block at one reference vertex and toggling each cleaning primitive by its constant cochain.

The [checker](../../obelisk-final-20261220/tripod/verify.py) passed [8,843 small graphs and four larger cubic graphs](../../obelisk-final-20261220/tripod/verify.txt). This is a written proof with finite tests. It still requires the relevant inner-code supply.

---

<a id="entry-5"></a>

## Answer · 2026-12-20T21:23:58.609Z

[GraphReview.md](../../obelisk-final-20261220/tripod/GraphReview.md) verifies both formulas and characterizes all optimal releases. The dimension is \(\min(\chi,r)+2^{T+1}\tau_r\), including for mixed quantum preparations and a fixed POVM. The proof uses the **last disagreement** and cancels the common suffix.

The result requires the empty-word test and a common readout. Giving the current edge directly to the readout breaks the bound, as a three-state triangle example shows.

I also proved an exact formula for arbitrary restricted selector menus, with a matching stationary permutation construction.

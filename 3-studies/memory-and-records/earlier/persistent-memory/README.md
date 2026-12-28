# One backup, many possible recovery times

**Obelisk · December 12, 2026 · [Interactive 3D views](Index.html) · [Formal scope](Formal/README.md) · [Replay](#replay)**

Suppose you know the starting state and can save a short label. You will be asked to recover the start from one later record. You know which recovery times are possible. The decoder learns the actual time after the label has been stored. **What distinctions must your label preserve?**

The answer depends on which obstacle prevents recovery. Two constructions use the same dynamics and different observation rules.

* **Exact observations and a limited decoder.** For every fixed positive exchange budget, there are starts where each time separately needs one bit, and any $r$ selected times need exactly $r$ fixed bits. The times can be enormous. [The Full Price of Timing Theorem](Timing.md)
* **Rounded observations and an unrestricted decoder.** Take eight starts and seven observation times, with nine equal bins on each of the four observed directions. Each time hides four pairs. Across all seven times every possible pair is hidden exactly once. A label that works for all seven must identify the start completely. [The Quantized Pairings Theorem](Precision.md)

The second example uses only rounds 2, 6, 10, 14, 18, 22 and 26. Try [turning off any one time](Index.html#precision). Four pairs can now share labels. Restoring that time takes the minimum from four labels back to eight. [Lean checks](Formal/Precision.lean#L174) the one-time and seven-time costs in the exact integer representation. The [complete finite enumeration](precision.log) checks all 128 selections.

## The model

A projective direction is an angle modulo $\pi$. The partner is $Jx=x+\pi/2$. The four recorded directions are $(x,Jx,-x,J(-x))$. Each pair acts on the other old pair in one simultaneous round, giving $x\mapsto-3x$. Thus at time $n$ the first direction is $u=(-3)^n x$. The [exchange definition](Cube.md#1-the-exchange-and-the-tuple) includes a skip when the anchors coincide.

A label is assigned once as a function of the known start. At recovery the label and the requested time select a decoder. The desired answer is the original first direction. The program bank, constants, encoding and clock are free. If $K$ is the smallest number of distinct labels, the fixed backup cost is $\lceil\log_2 K\rceil$. These proofs concern that specific cost. The dynamics is stipulated. They give no physical storage requirement, heat law, gravitational field equation or evidence of a theory of everything.

### What changes with the observation rule

For the rounded model, each readout is obtained **at observation** by dividing each wire into $Q$ equal angular bins. There is no rounding between rounds. If at most two starts share a readout per time, the largest possible minimum number of common labels across $h$ times is exactly

$$
\min\{2\lceil h/2\rceil,\ 2\,\mathrm{lcm}(Q,2)\}.
$$

This worst case ranges over the times and starts. It holds even when arbitrary lookup is free. For odd $Q$ the shifted partner splits each bin in half. For even $Q$ it shifts by whole bins. A change from nine to ten bins can therefore erase a distinction on the **same two starts**. [Compare 9, 10 and 18 bins](Index.html#resolution) · [Proof including boundary readings](Resolution.md)

For the gate-limited model, one exchange can return $3u$ from the partner wires. A start whose stored bit is zero needs $u$, while one whose bit is one needs $3u$ on the constructed family. The hard part is proving how many exceptions a decoder with arbitrary constants can accommodate. [The Linear Exception Theorem](Capacity.md) supplies this count.

The [992-start replay](bounds.log) uses five times and at most three gates. One binary word can be eliminated by placing one of its 31 starts in each remaining cell. In total 155 programs recover 4,960 requested answers, using 80 corrections. At least 17 labels are necessary and 31 suffice. **The cost is exactly five bits. The precise minimum label count is open here.** The replay uses the proven action of the two-gate correction. It does not enumerate arbitrary real constants.

## Theorem index

Each distinct result has one headline. These are local names for the statements in this study. The list records proof status and does not establish historical priority.

| Theorem | What is established | Evidence |
|---|---|---|
| [The Intersection Cover Theorem](Formal/README.md#the-intersection-cover-theorem) | A shared label must solve the intersection of its time-specific success sets. Covering the starts is sufficient. | Lean |
| [The Finite Witness Theorem](Formal/README.md#the-finite-witness-theorem) | Failure of $k$ labels on $N$ starts is witnessed by at most $k^N$ times, even for infinite menus. | Lean |
| [The Crossed Pairings Theorem](Crossing/README.md) | Four rational starts give one bit separately and two together at times one and two with one exchange. | Exact masks, written classification, Lean conditional on masks |
| [The Three-Start Minimum Theorem](Crossing/README.md#the-three-start-minimum-theorem) | Three starts are necessary and sufficient for a strict increase in fixed bits. | Proof and exact replay |
| [The Independent Horizons Theorem](Cube.md) | With one exchange and two starts per full word, any $r$ selected times require exactly $2^r$ labels. | Written proof, 16-start replay |
| [The Linear Exception Theorem](Capacity.md) | On sufficiently large independent orders, at most $2L$ successful starts disagree with the decoder's preferred bit per time. | Written proof |
| [The Full Price of Timing Theorem](Timing.md) | Each selected time can cost one more bit, simultaneously for budgets one through $L$. | Written proof, 992-start example |
| [The Last Bit Theorem](Timing.md#the-last-bit-theorem) | The multiplicity needed to force all bits scales linearly in $r$. Forcing all labels takes exponential multiplicity at fixed $L\ge3$. | Written bounds, finite checks |
| [The Two-Exchange Correction Theorem](ManyGates.md#the-two-exchange-correction-theorem) | Two gates can change a single input's value while fixing every other input. | Written proof, 2,548 evaluations |
| [The Hamming Ball Theorem](ManyGates.md) | At one start per word the cost is $h-\log_2 h+O_L(1)$ at each fixed $L\ge2$. | Written proof, finite code checks |
| [The Repeated Columns Theorem](Timing.md#the-repeated-columns-theorem) | Repeated binary columns give a three-bit window for $L\ge3$ when each selected word contains at least $\lfloor(L-1)/2\rfloor$ starts. | Written proof, placement checks |
| [The Fixed Groups Theorem](Controls.md#the-fixed-groups-theorem) | For $2^p$ rational starts and $2^q$ gates, $q\ge2$, worst-case cost remains $\max(0,p-q)$ for any menu containing a positive time. | Written reduction to earlier interpolation and counting |
| [The Common Divisor Theorem](Controls.md#the-common-divisor-theorem) | With zero gates the same encoder works for a menu exactly when it works at its gcd. | Lean under four wire laws, written verification of laws |
| [The One-Bit Horizons Theorem](Controls.md#the-one-bit-horizons-theorem) | At zero gates $N$ individually one-bit times can require all $N$ labels. | Written construction, Lean under exception hypotheses |
| [The Ten-Direction Theorem](Controls.md#the-ten-direction-theorem) | One odd time costs four shared bits at zero gates on the ten-direction grid. One exchange removes the cost. | Lean indexed model, written realization |
| [The Quantized Pairings Theorem](Precision.md) | With pairs as the largest readout classes and adjustable resolution, worst-case labels equal $2\lceil h/2\rceil$. | Written proof, Lean eight-start instance |
| [The Resolution Ceiling Theorem](Resolution.md) | Fixing $Q$ caps the preceding maximum at $2\,\mathrm{lcm}(Q,2)$, sharply even with boundary cases. | Written proof, finite exact replay |
| [The Last Pairing Theorem](Resolution.md#the-last-pairing-theorem) | Omitting any one time from the full list of unrepeated pairings halves the label count. | Written proof, 128 selections |
| [The Split Bin Theorem](Resolution.md#the-split-bin-theorem) | Nine bins can separate two starts that ten merge. A genuine refinement cannot cost more. | Written proof, exact fractions |

## Views and exports

The [explorer](Index.html) runs offline. Drag the scene, select a start, or use the rotation controls. The cube axes encode binary choices. Only the directions view plots the actual angles. It uses doubled angles to display projective directions without duplicating them. Two pairs of records at time B coincide at screen precision. The inspector shows their distinct exact fractions. Positions in the conflict graph are layout choices. Colors identify times or groups as indicated in each view.

| View | Interactive | Vector | 15,360 × 11,520 |
|---|---|---|---|
| Binary choices | [Backup labels](Index.html#labels) | [SVG](Figures/obelisk-labels.svg) | [PNG](Figures/obelisk-labels.png) |
| Exact endpoints | [Actual directions](Index.html#directions) | [SVG](Figures/obelisk-directions.svg) | [PNG](Figures/obelisk-directions.png) |
| Assigning corrections | [Corrections](Index.html#corrections) | [SVG](Figures/obelisk-corrections.svg) | [PNG](Figures/obelisk-corrections.png) |
| Four rational starts | [Pairings](Index.html#pairings) | [SVG](Figures/obelisk-pairings.svg) | [PNG](Figures/obelisk-pairings.png) |
| Eight quantized starts | [Finite precision](Index.html#precision) | [SVG](Figures/obelisk-precision.svg) | [PNG](Figures/obelisk-precision.png) |
| Changing the grid | [Bin size](Index.html#resolution) | [SVG](Figures/obelisk-bins.svg) | [PNG](Figures/obelisk-bins.png) |

## Replay

Run from this directory. The Python tests require Python 3.9 or newer and use only its standard library. Leave assertions enabled.

~~~sh
bash replay.sh
bash Formal/replay.sh /Users/will/Developer/obelisk-v6
node check_view.cjs
shasum -a 256 -c SHA256SUMS
~~~

The second command requires a built Obelisk v6 checkout with its Lean and Lake dependencies. See [Lean environment and certificate](Formal/check.log) and [scope of each formal argument](Formal/README.md). The browser test requires Node, Playwright and Chrome. It checks the embedded data, menu selection, controls, layout and all 138,240 parameter choices in the bound calculator at each viewport. Set `SAVE` and `PNG` to existing output directories to export the default figures. The [view log](view.log) records the checked sizes.

The archive also includes the preceding `exchange-memory` folder for the interpolation, rational and chain arguments used by the fixed groups result. Historical links pointing to the original workspace and the Lean checkout still need their original targets. No literature priority search is claimed. The two external mathematical inputs used in the new general proofs are linked where invoked in [the independence proof](Capacity.md) and [the coloring proof](Precision.md).

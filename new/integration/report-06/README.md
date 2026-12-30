# Obelisk 06 · Precision and closed reversible memory

[Interactive atlas](index.html) · [Precision diagram](figures/01-phase6.png) · [Probes and nested banks](figures/02-mechanism6.png) · [Origin tests](figures/03-pairs6.png) · [Legal graph](figures/04-banks.png) · [Bloch channel](figures/15-experiment.png) · [Replay](verify.sh)

Continuation of 8870d122d40866769816af8286df8cfd1f970e9f. A closed device gets one legal command at a time. It has one initial preparation, one fixed permutation or unitary per command, and a common decoder per terminal name. All persistent registers count. No fresh seeds, receipts, intermediate releases, history input, or extra legal inverses. Tolerance is worst-case trace distance at each required stop, on the actual prepared mixture. The new graphs use independent command generators. The earlier conditioning and release contracts keep their own hypotheses.

## Principal findings

Write $T$ for horizon, $D$ for number of points or Hilbert dimension, $d=\log_2 D$ for memory bits and $L=\log_2(1/\varepsilon)$. The ten-vertex graph of [Report 05](../report-05/05-critical.md) requests two nonorthogonal pure states at distance $1/\sqrt2$. The results below are for that one experiment unless a new graph is indicated.

* **Mixed classical interpolation is sharp in order.** Uniformly below any fixed ceiling strictly less than $1/\sqrt8$, $d_C=\Theta(\min\{T,\sqrt{TL}\})$. At zero, or with a definite classical start at any error below the midpoint, $d_C=T\log_2(4/3)+O(1)$. Above or at the midpoint one state works.
* **Quantum interpolation differs.** At $L=T$ a coherent device uses at most $(1+o(1))T\log_2\log_2 T/\log_2 T$ bits. More generally $L=o(T\log T)$ suffices for sublinear bits. At $L=T^\beta$ for $0<\beta\le1/2$ the exact power of the quantum bit cost is $1/2$. At zero the same $4/3$ base as classical is necessary and sufficient. A nonzero region reaching that base is proved in 03. The unrestricted transition between the sufficient scales remains open.
* **Five leading laws for coherent probes.** A log determinant comparison controls even very rare spectral components, with sharp coefficients under two explicit internal tests. The experiment does not force those tests in general. In particular a deterministic exact slot implementation can beat the probe estimate at very high precision.
* **Other fixed-error powers exist.** Nested launches with one shared question give $d=\Theta(T^{(k-1)/k})$ for every integer $k\ge2$, at any fixed interior tolerance in either mixed model. Exact and deterministic costs remain linear in bits for the specified pure targets. The family gives a structural sufficient mechanism, leaving a general classification open.
* **Descent and Bloch.** A distributive lattice of simultaneous support obligations with compatible answers descends to actual classical permutations. Independently, no two hidden Bloch commands can use a common origin decision at competitive cost, even allowing a swap. The unrestricted sequential rate stays in $(1.270450366546,1.270541306944)$ bits per update.

## Numbered proofs

1. [Powered overlap and the classical crossover](01-interpolation.md). The opposite bias preserves a small shared mass, after the ordinary Hellinger bound stops detecting it.
2. [Delayed coherent routing](02-coherence.md). Collect a weak position only when it is followed by a legal gate. Compress the unselected tape, retaining overflow amplitudes.
3. [Robust intersections](03-precision.md). Split principal angles of future-test subspaces to certify the exact dimension order at nonzero error.
4. [Nested banks](04-nesting.md). Amortize entropy from an arbitrary preparation and sample each level on one counted clock.
5. [Shared-context descent](05-descent.md). Coordinate profiles, support intersections and Hall matchings. Includes counterexamples for full-support laws and released outcomes, with the [first refresh](../pins/47.tsv) and [second refresh](../pins/48.tsv) of related branches.
6. [Paired origin decisions](06-pair.md). A dimension-independent information loss for each command pair in both orientations.
7. [A rare-shell converse](07-logdet.md). Leading probe costs, an unrestricted upper improvement, and a counterexample to spectral majorization.

The exact faithful reset theorem, the classical penalty $I(I;A\mid J,Y)$, the conditioned-loop reduction, parallel versus sequential command distinction, and the dimension obstructions in Reports 01–05 are unchanged. See the [ledger](../capacity/Ledger.md). A gate in the new ten-vertex results requires complementary positions, not knowledge of hidden command history by a decoder.

## Verification scope and plots

These are written mathematical proofs. The checks below verify finite specializations and supporting certificates. No foundational rule was added.

* [Integer controls](check.py) and [phase cells](certificates/phase.json) cover 216 combinations $T=2^t,L=2^j$ and one larger witness. At $T=2^{120}, L=2^{60}$ the conservative classical lower is 10,905,838,240,387,423,642,673 bits and the coherent upper is 45,540,399,431,970,456,220 bits. Their ratio exceeds 239. This is a symbolic size certificate, without constructing a device of this size.
* In the grid the deterministic budget is $9+\lceil0.416T\rceil$ by $k_t\le4(4/3)^t$, $l_t\le25(4/3)^t$ in Report 05, summing all layers. The classical sampling budget takes $K=q=\lceil\sqrt{0.7TL}\rceil$, list size $128(T+1)2^L$ and four time/count fields plus two flag bits. This covers the choice $\xi=1/2$ in 01 since $\ln(\gamma/2)<-1$. The coherent search uses powers of two for $K$, integers $j$ with $mj\ge L,\ 3T2^j\le4Km$, tape cap $w=m-1$ and per-excitation budget $\lceil\log_2(3T/w)\rceil$. It is a search over explicit upper constructions. Lower displays use rounded-down 01 and [Hellinger](../report-05/07-stretched.md) inequalities, conservatively capping $L$ at 32 only when calculating the distance margin. Large integer data use strings. The heatmap compares upper designs. It cannot alone prove quantum superiority.
* [Finite graph data](certificates/controls.json) include 8,852 legal prefix visits with early freezes, 16 signed Gram values, and nested contexts through $k=7$. [Exact determinants](det.py) check 108 comparisons, one majorization reversal and 36 rational [spectral tests](certificates/determinants.json). [Arb](pairs.py) certifies all four [command pair thresholds](certificates/pairs.json) with outward integer brackets.
* [Lean](Phase.lean) checks ten arithmetic and Boolean lemmas including rank combination, gain accounting, routing and the three-copy overlap threshold. [Native source](Phase.obl) tests legal equality, routing, joint demand and label flips on 16 literal rows. Each of the twelve judgments passes and reversing it gives that sole rejection. [Log](certificates/finite.log). Neither language is used to assert a general analytic proof.
* [Build](build.py) and [browser replay](render.py) check embedded data, all precision cells, probe counts, six graphs, four hidden decisions, shell cases, leading schedules, inherited controls and responsive widths. [Render log](certificates/render.log) · [Complete replay receipt](certificates/replay.log). The self-contained HTML includes data export. Use the archive toolchain instructions, then run the following command.

~~~sh
bash new/integration/report-06/verify.sh --render
~~~

# Overlapping stars inside the middle-layer trace

[Mathematical proof](Proof.md) · [Interactive normalization and length explorer](explore.html) · [Lean](Probe.lean) · [Obelisk](Arm.obl) · [Core replay](native/arm-replay.out.json) · [Verification](verification.txt)

**The unrestricted squared ceiling $1/e$ remains open.** I found a trace comparison that retains the whole high-energy spectrum, a quantitative suppression of the signed count, and a fixed-length obstruction to interpreting a large count as physical advantage. These results continue the [composition report](../README.md). They do not lower its worst-sign leading ceiling.

![Overlapping-star return test and spectral comparisons](figure.png)

## 1. What the record forced

Take odd cube dimension $r$, $M=2^{r-1}$ sites on one side, $N=Mr$ incidence letters, $a=\sqrt r/N$. For the [middle-layer operator](../../../../Proof.md), let $Z_h$ be the raw trace counting signed alternating returns of length $2h$. Write $T_\sigma=a\sum_e\sigma_e P_e$, $B=\max_\sigma\|T_\sigma\|$ and $\tau=2^{-M}\operatorname{Tr}$. Then for $1\le h/N\le O(\log r)$,
$$
 \log((4a^2)^h Z_h)=\log\left(\sum_\sigma\tau T_\sigma^{2h}\right)+o(M).
$$
This replaces a comparison of two largest values by a comparison of traces with all multiplicities. One direction uses a common linear lift of an entire high-singular-value subspace. The other direction uses all signing characters as a tight frame and all physical eigenvectors.

Partition the incidences into matched edges and two families of arms. Summing the two arm families gives anticommuting operators, so their mixed quadratic terms vanish. This improves the uniform random signing mean to at most $1.11228+0.7/r$. The earlier common-state response budget supplies an exponential tail bound. Inserting both in the trace comparison gives, for $h=N\lceil\log r\rceil$ and sufficiently large odd dimensions,
$$
 \boxed{Z_h\le\left(\frac{1.60576^2N^2}{4r}\right)^h 2^N e^{-0.02239N}.}
$$
The reference is the dimension-times-ceiling estimate. The gain is on the $N$ scale, while the requested leading coefficient is on the $h$ scale.

## 2. What it did NOT force

For fixed positive $p=h/N$, every optimizing signing has exponentially many nearby signings that retain much of its energy on the same physical state. As a result
$$
 \liminf\frac{4a^2 Z_N^{1/N}}{B^2}>1.017 .
$$
At general lengths the raw squared root divided by $B^2$ converges to one exactly when $h/N\to\infty$. When $M\ll h\ll N$, the **dimension-normalized amplitude** instead converges in difference to the uniform mean norm. There is no assumption that this mean itself converges. The actual finite three-direction example in the explorer uses normalized physical traces, normalized middle traces and raw counts in separate rows.

## 3. Exact minimum repair

At a fixed matched edge, a pair of outer arms in the same direction closes a square and gives the four-letter product $+I$. Distinct directions give $-I$. Recording the anchor alone loses the sign, and the one bit indicating whether the directions differ recovers it. [The native test](record.py) checks all 48 choices at three directions. This is the minimum for that specified local query, with no extrapolation to a minimum cost for the entire trace.

## 4. Next foundational reduction

The positive measure on signings proportional to $\tau T_\sigma^{2h}$ and conditional state $T_\sigma^{2h}/\operatorname{Tr}T_\sigma^{2h}$ retain the exact physical compatibility. Under that measure the expected $T_\sigma^2$ differs from $B^2$ by $o(1)$ at the requested length. A bound on uniform-sign probability alone cannot eliminate a single optimizing signing, whose uniform mass is already $2^{-N}$. The unresolved task is to force the energy bound on this power-weighted measure itself. The proof ends with its precise ratio criterion.

### Scope of the checks

Run `bash verify.sh` in this folder with the existing local dependencies. [The verifier](test.py) checks exact Pauli products, all 49,152 signed subset toggles at three directions, the four small exact moments on each side, the sign-frame identity on 21 eigenvectors, and block partitions through odd dimension 13. Numerical spectra, the sampled block exponential bounds and the explorer are diagnostics. The original LPs, the two four-face enumerations and previous collision tests also replayed. Only local files are generated.

Lean 4.36.0 checks the recovery collision, anticommutation sum and even powers, the frame scalar expression, the polar ladder arithmetic, termwise ordered trace comparison, moment-series certificate, signing-cost algebra and the integer comparison at $h=N$. The matrix order and min–max arguments, frame resolution, trace exponential inequality, entropy coupling and asymptotic passages are written proofs. There is no end-to-end Lean theorem for $Z_h$ here. No builds or native decisions are used.

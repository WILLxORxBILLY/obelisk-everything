# What an optimal record has to forget

**At 20% public bit noise the exact three-qubit optimum for all intervals is 0.2387158626919…. Every optimizer erases every interference term between strings differing in four, six or eight positions.** This includes the products of two disjoint interval flips. Both single questions remain accessible, but the relative sign needed for their product is gone even if the decoder is told which two inputs were superposed.

The previous [guarded construction](../../../ObeliskV6/Analysis/Information/StabilizerCeiling.lean#L1201) gives 0.2380768… with the same publication and storage. The gain in contrast is small. The new information is a characterization of **all** optimal instruments and the [sharp price of preserving another question](Reuse.md).

| Public bit noise | What the optimum forces |
|---|---|
| Zero | The printout reveals the input and all contrast vanishes. |
| Positive and below 0.0434853366848… | Some branches have to retain four-position interference. Its mean availability is fixed by the optimum. |
| From 0.0434853366848… to 1/2 | Every branch stores the position of one flipped bit relative to a private reference string. All four-position interference vanishes. |

The three-qubit optimum beats **unlimited stabilizer storage** exactly for noise strictly between 0 and 0.2448655773068…. [The crossing proof](Crossing.md) closes the upper endpoint left open in the [earlier study](../public-record-magic-limit/obelisk-ceiling-reduction/README.md).

[Rotate the register and change the sign](lab.html) · [Explore the two thresholds](index.html) · [Inspect all 28 interval corrections](balance.html) · [Read the full derivation](Proof.md)

## How many classical labels buy that optimum?

**Exactly 87 private labels in addition to the public string** throughout the interval from the switch through 20% noise. Every even report needs 64 compulsory labels, at least one more for the largest error, and at least 22 to cover errors in six positions. The same look-up table can reuse its names across public strings. [The label theorem](Labels.md) gives an instrument using 87 on even and 58 on odd reports. Two designs in the odd reports cancel a small imbalance across all 3,584 input and interval combinations at once. The two visual experiments deliberately show different encoders. The sign experiment uses the symmetric instrument and the balancing experiment uses the compressed one.

## What remains quantum

Every optimal encoder at 20% has the **same quantum channel capacity of 2.866564814914… qubits per use**, even if its flags are asymmetric. For a uniform input the private flags add 1.909063453817… bits of classical information beyond publication. The required private register is seven bits for even public reports and six for odd reports. [Capacity and classical cost](Capacity.md) proves these statements using the exact equality conditions and a standard coding theorem. Coding over repeated uses and restoring a particular lost sign are different tasks.

The [many-position theorem](Many.md) derives the exact optimum from a single parity moment for multiples of four n≥16 with n quantum levels under a stated root condition. For each fixed noise strictly between zero and one half this condition holds at all sufficiently large sizes. Pair contrast approaches 2/n with exponentially small relative loss. The same proof pins down the competition with unlimited stabilizer storage for noise near 1/√(2n).

## What is supplied

Two fields meet on the boundary. The two setpoints order the ends of an interval in one meridian. Use eight selected heights, the [ordered Ising path representation](../record-future/README.md), and composition of gap flips. An interval changes exactly two charges since the internal changes cancel. This is the sixteen-port case, with seven independent input bits. This identifies the requested operations. It does not follow from metric-free order alone that a device implements them.

Use an arbitrary trace-preserving quantum instrument on the even eight-bit strings E. It releases a classical string g before the question, with independent crossover t per charge on each basis input. The decoder receives g, any private classical flags and at most eight quantum levels per flag. Include shared randomness in the flags. There is no retained quantum side channel. On demand the basis measurement must be exact. On a different run ask for any one of the 28 Hermitian swaps X_s, s of weight two, optionally with prescribed conjugate unit phases on each pair. Use the greatest common multiplier V achievable on all input states. Equalizing the entries also gives minimum worst-case operator-norm error 1−V. All upper bounds apply already to mean aligned contrast.

## The exact law

Let T_j = binom(8,j) t^j (1−t)^(8−j). Work in units P=28 V. At t=0 set V=0. For 0<t≤1/2 write r=t/(1−t). Define

    D(s) = 7(T₀+T₈)/(1−7s)² − (T₂+T₆)/s² + 15 T₄/(1−3s)².

If D(1/18)≥0 take s=1/18. Otherwise take the unique zero of D on [1/18,1/8]. Set

    b = min(s, 2r/(1+14r))
    z = (1−7b, 1/8, b, 1/8, (1−3s)/5, 1/8, s, 1/8, 1−7s).

Then the optimum is

    P = Σ_j T_j / z_j − 1.

The exact construction uses these same z values as amplitude ratios. [Proof and equality cases](Proof.md) · [Cost of further questions](Reuse.md) · [Numerical thresholds](Crossing.md).

## A measurement that probes reuse

Randomize the two signs of a superposition of a known input pair. Give the decoder the question after storage. Half the difference in mean signs is the aligned matrix entry. Average over uniform inputs and over the requested shifts of each weight. At t=1/5 let C₂ and C₄ be these mean contrasts. Even allowing different readers on the same encoding,

    C₂ + 1.3204873160 C₄ ≤ 0.238715862692

for nonnegative C₄, with constants rounded outwards. The exact coefficient is the largest possible at this intercept. A measured C₂ of at least 0.238 allows at most 0.000543 mean four-position contrast. This is a prediction about the specified memory and readback contract. In an experiment one must verify the memory dimension, the public law, readback precision, isolation and timing. The [error correction to the inequality](Reuse.md) covers imperfect basis recovery. No laboratory data are reported.

The collision has a simple physical form. For x and y differing at four positions the plus and minus superpositions have identical stored states at the exact optimum. Changing the decoder, adding an ancilla later, or learning which product is desired cannot recover their relative sign. At the same public law, [a slightly different encoder](Reuse.md) recovers a specified small amount of product visibility with the minimum loss in pair contrast. The installed algebra and complete index do not change. The distinction lies in what the record can still do.

## Evidence and scope

This directory is a standalone research study. The main result combines a written proof with exact finite certificates. [Price.lean](Price.lean) proves the local sorting inequality, one mixed-support quadratic inequality, a scalar mass equivalence and the zero-residual implication from branch bounds. It also bounds the residual for a separating row, proves positivity of the compulsory differences, and verifies the last cancellation identity. [Axiom output](lean.txt) covers all seven lemmas and the imported separation theorem. The new channel theorems are written deductions outside the live registry. [Results of the exact replays](checks.txt) accompany the scripts.

From this directory run

    bash verify.sh
    bash triangles.sh
    bash lean.sh

All nine Python checks use only the standard library and require assertions enabled. [Triangle search](triangles.txt) uses a C++17 compiler. [The self-audit](Audit.md) records independent checks and dependencies. [control.py](control.py) separately replays the native and local engines when installed. Their [receipts](controls/clique.result.json) show the four-level collision and one-bit repair on an eight-input clique. They do not certify the spectral bound. The standalone Lean replay uses the built cache read-only. No live module or predecessor was changed.

The underlying reduction to nonnegative rows comes from [Instrument](../record-future/Instrument.md). The [subsequent general SDP](../public-record-magic-limit/obelisk-ceiling-reduction/README.md) permits arbitrary public channels. The mathematical tools have precedents in [Bollobás, Lee and Letzter, §2](https://arxiv.org/pdf/1605.06360#page=4) on sorting cube vectors and [Zheng, Fantuzzi and Papachristodoulou, §5.2](https://arxiv.org/pdf/2107.02379#page=30) on factor width. Here the sorting must preserve every public error layer, and the supporting inequalities have to hold across layers. A targeted search for spectral compression, sparse positive semidefinite cones and delayed quantum measurement compression did not establish priority for the exact law or the reuse constraint.


## Visual replay

Open [lab.html](lab.html) locally. Play the 34-second tour or select the two intervals, their product, and a rare branch at 3%. The rotating cube shows orthogonal register addresses. The lower plot shows the normalized complex amplitudes in three real coordinates. The branch probability in the tour refers to a single specified report and row. The principal contrast always averages over the whole instrument. [The second view](balance.html) lets you toggle each gap bit to reach all 128 inputs, then inspect a specific interval.

The HTML pages are self-contained. Optional `node render.cjs` checks interaction with Playwright and Chrome. Supplying a fresh directory as an argument also writes the tour as a 1920×1080 MP4 with two still frames using a local FFmpeg binary. Set `FFMPEG` if it is outside the search path. No footage, random simulation or external media are used.

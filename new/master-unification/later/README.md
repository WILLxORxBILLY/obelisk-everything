# Master XIV · When records return

[Offline atlas](atlas.html) · [Five plates](plates.pdf) · [995 statements and 1,147 typed links](graph.json) · [Handoff](HANDOFF.md) · [Replay log](logs/replay.log) · [Master I–XIII](../INDEX.md)

**A detector can pass every test on individual histories and still lose all the protection its companion provided.** At seven counts and 10% missed registration, compare two devices returning one uniform classical frequency. The first samples a dummy. The second reads the actual companion. They give identical states on every definite count. On a coherent count path the latter lets the selector undo the phase, raising the maximum mass of exact imitations from 10% to **30%**. A two-history interference test distinguishes the pair statistically.

There is a different obstruction for the third Bell share. A late comparison harmless today can become dangerous after an allowed reorientation. In the original two charts, **three turns suffice to expose any nonconstant channel for any decoder with 64 minority labels. Two can fail.** This is uniform over the calibrated preparation class, allowing a different witness for each exposed direction. It does not say every device spontaneously generates that correlation.

## Results and how to use them

| Problem | Certificate | Sharp obstruction |
|---|---|---|
| [Third share](SHARE.md) | Test signed directions that translate the negative early labels across their boundary | Any surviving direction changes the small-error order from linear to square root |
| [Decoder choice and joint use](COMPOSE.md) | December’s critical predictive record size must divide the minority size | With Integration 40’s sender and joint late access, one turn can force a quantitative bias on a chosen slot |
| [Correlated retries](RETRY.md) | Test the whole transcript through m²−1 returns for stationary m-dimensional memory | Every shorter horizon can miss a signal. Every proper subcollection can be uninformative |
| [Protected companion](TAG.md) | Full Choi rank on input times actual output support, for the conjugate index-one family at r≥3 | A tiny flagged release can defeat exact protection. Approximate imitation needs a separate error test |
| [Exact price](TAG.md#5-exact-price-for-an-arbitrary-known-return-and-a-deceptive-classical-record) | Optimize the honest substate on the inaccessible environment | Definite-count tomography misses the phase on a coherent history |

For a binary occurrence meter of separate error ε and a matched early Bell decoder with joint error budget R≤ε, the exact maximum of acceptance probability p times delivered Bell distance V is

    pV = √(R(2ε−R))/2.

This optimizes over the allowed joint extensions and full third-share access. At half acceptance it gives **5/101** at ε=1/4 and R=1/202, establishing optimality of the [XIII example](../joint/BINARY.md) for this contract. The attaining planes satisfy V²/ε² equal to the original F09 compression defect. Direction generation, the physical running generator and the measurement channel are distinct inputs.

## Reproduce

From this directory in a checkout containing the pinned Git objects, including [opening](open.tsv) and [closing](closing.tsv) histories, run

~~~sh
bash replay.sh /absolute/path/to/obelisk-lang
python3 -B atlas_check.py
~~~

Omitting the reader argument invokes [the pinned historical build](../native/build.sh), which requires Cargo, Rust, Swift and locked dependencies. The reader digest and versions are in [the log](logs/replay.log). This run used Python 3.12.14, NumPy 2.3.5, SymPy 1.14.0 and Lean 4.36.0. Browser controls use Playwright with /usr/bin/chromium and Poppler. The second command regenerates the PDF. Open the HTML locally, preferably inside the master tree for local proof links. The downloadable source archive omits the Git objects used by provenance checks.

* [Native derivation](native.py) replays 459 judgments including historical and peer reissues twice per polarity. [Future rows](logs/native.log) record the failures of reuse and the 255-class lower control. The host uses the reader's actual comparisons before choosing the negative set, translation probes and retry tests.
* [Exact checks](check.py) recompute the chart actions, ranks, horizon witnesses and companion algebra. [Composition](compose.py) checks 2,560 graph equalities, joint counts and scalar constants. [Coherence](coherence.py) checks the frequency example by integer character sums.
* [Lean](Return.lean) proves nine components with [reported axioms](logs/lean.log), covering Boolean periods, parity deletion, divisibility, span-growth arithmetic, variance and scalar identities. The operator, rank, sharpness and physical-composition arguments are written proofs. No device data were collected. No literature priority is asserted.

The two fetches reached 107 and 108 heads. [Evidence boundaries and source links](PEERS.md) distinguish the selected proof passages from the full branch histories.

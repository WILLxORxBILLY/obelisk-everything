# The observable loop · What survives a repair?

[Interactive laboratory](Loop.html) · [Full replay bundle](Observable-Loop.zip) · [Cross-session handoff](HANDOFF.md) · [Peer and historical pins](SOURCES.md) · [Complexity and prior art](AUDIT.md)

**A guaranteed return can arrive too late to read.** In this model, work done one contact farther away can accumulate for one more change before a receiver gets its turn. An exact bound on this work turns the local return condition into a detector test. The result is conditional on a specific meter and actual execution. The branch makes no world-priority or physical implementation claim.

![Live signal and three contacts](run.png)

## 1. What is forced

For a known locally gated ray, let λ_d be the maximum log loss per nonroot act at d, and b_d the count of disjoint inward comparison pairs through d. Write S=Σλ_d and M=Σ(d−b_d)λ_d, summed over nonroot sites. For a contraction b=8/21, expansion g and at most f(n) denied expansions on n services, put

    D = M + sup over n≥0 of [n(S−log g) + f(n) log(g/b)].

Under the movable worst-block and independent-loss assumptions of the [signal theorem](SIGNAL.md), the **best guaranteed binary radius** is (b/g) exp(−D). One local availability bit and one calibrated scale comparison attain it. A positive floor is possible with the four-gain menu iff D is finite at g=200/21. [Proof of the exact exposure](WINDOWS.md) · [Adversarial controls](scale.py).

The [three-contact accumulator](GATE.md) uses the original eight. Its middle hit is the conjunction of the two separately loaded bits and its stored grade records parity. There is no central product inside the fixed path word. The charged bank alone cannot repair all nonzero corrupted grades. Any one nonzero uncharged actor brings the diameter to exactly three in every nondegenerate binary alternating space of dimension at least six with a quadratic refinement and all charged actors available.

![Same signal, different histories](loss.png)

## 2. What is supplied

The earlier [one-seed construction](../observable-act/regeneration/SEED.md) gives local direction, return and phase recovery under unbounded productive activity. Here a completed root visit includes a serialized local service, reusable side inputs, phase and role binding, a trustworthy guard and successful coupling. Loss is proportional to specified work and can vary adversarially. The graded data path, calibrated analog radius and empirical actor margin are three different records. None implies that the next operation occurs.

## 3. Minimum repairs

For the all-available greedy meter, M≤log g, the number of expansion counts behind an exact radius after k visits can reach 1+floor(Σλ_d(k−1−b_d)₊/log(g/b)). [Meter](METER.md) proves the sharp bound and the price after parity. At visit 12 identical final grades and radius hide three versus five expansions.

[Actor contrast](CONTRAST.md) prices singular repair uses in the actual counted comparison panel. At a quarter share, the optimal worst oriented score is −1/5 with one such reader and +1/30 with 64. The latter needs at least 64 singular readers, with shortest period 3,840 at this minimum support. [Both tours](data/tour.json) consist entirely of productive turns and return to the identical grade.

![Full comparison panel in the productive period](bank.png)

## 4. Next irreducible reduction

The stopped-prefix alternative remains. The first site can be unique while the history stays empty. See [the handoff](HANDOFF.md) for the coupled repair-job problem and [the audit](AUDIT.md) for costs and provenance.

## Replay

Extract the ZIP and use the loop directory beside observable-act. Open Loop.html offline or run the following from observable-loop. For a checkout use new/observable-loop. The distribution includes the original Atlas engine and Swift source plus the earlier Python dependencies. The complete previous study is [pinned separately](https://github.com/WILLxORxBILLY/obelisk-everything/tree/f3f5749ee8594573a1e1e553a9cab31f1d4dfa50/new/observable-act).

~~~sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
python3 lab.py
python3 check_view.py
~~~

The [recorded clean run](replay.log) exited 0. Its temporary staging path is omitted. Use Linux, Python 3.12, Rust 1.90 with access to locked dependencies or a populated cache, Swift 6.0.3, Lean 4.15 Std, Bash and GNU coreutils. The [archived interpreter](../observable-act/Atlas/REPLAY.md) includes the previously documented stand-in dependency. The [runner](replay.sh) builds the interpreter and Swift Core in a fresh directory and compares regenerated evidence. Nine native panels contain 90 judgments and 90 reversed controls. Intentional mismatch messages correspond to reversed fixtures, checked for exit 2. Six original Swift Core requests cover local menus. Four Lean files report their axioms, with no sorry or native-decide shortcuts. The real optimization, general diameter and Fourier classification are written proofs. No claim of complete formalization.

For the optional headless UI check use Python Playwright and Chromium at /usr/bin/chromium or set CHROMIUM. Run graphics regeneration in a disposable copy as fonts may change the screenshots. The script tests 390 and 1420 pixel widths. Run python3 bundle.py on unchanged sources to rebuild the ZIP and its external SHA256SUMS. The bundled manifest verifies the contents excluding itself. The external manifest includes the ZIP and is deposited beside it on the branch.

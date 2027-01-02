# Master XI · How fast is mixing, and which wire carries it?

[Master index](../INDEX.md) · [Interactive atlas](atlas.html) · [Seven plates](plates.pdf) · [829 statements and 935 typed links](graph.json) · [Handoff](HANDOFF.md) · [Replay](logs/replay.log)

**Twelve completed contacts contract trace distance by at least a computable fraction K(h,ε)(f−B)².** This works even at the crossing of the two obstructions in [Master X](../stability/README.md). A second theorem guards the actual returning carrier over any finite number of such contacts. It permits coherent, history-dependent interference on that wire. Neither theorem establishes that a particular apparatus meets the access or calibration assumptions.

## The rate

Use [VIII’s fresh label](../reset/SENSOR.md) with the [two-group processor](COEFFICIENT.md#1-what-is-forced). The complete nominal hidden memory fits in 16 levels. The clean visible pass with feedback bypassed is at least h>15/16. The two fresh conditional tags have root fidelity at least f. Each programmed channel moves the unnormalized identity by at most ε in operator norm. The same calibrated joint unitary acts after processing. Prescribed changes of device are allowed with uniform bounds. A controller that chooses the next map using hidden records needs its own accounting.

    b = 1 − (1−ε)(1−2√(h(1−h)))/8
    B = b                           when 0 ≤ ε < 1/5
    B = max(b, √(2/3+ε))            when 1/5 ≤ ε < 1/4
    β_N ≤ min(1, 16 exp(−K(h,ε)(f−B)² floor(N/12)))     when f > B.

Here β is half diamond distance to replacement, allowing a spectator. A fixed device can converge to a biased state. See the [explicit product and proof](COEFFICIENT.md) and [finite filling lemma](FILL.md). At equality a bit can persist. At ε≥1/4 even h=f=1 does not suffice. [Slow families](../stability/POWER.md) certify the worst-case power for fixed admissible h,ε. No optimality claim is made for K, the block length or the prefactor.

The [native rank search](native.py) forces a choice between a six-plus-six stall and growth to complementary eights. One joint product separates the cases. Eleven retained directions per group quantify the stall. In the growth case four iterations force complementary ranks, then every six-dimensional subspace fills its destination eight with floor 1/100. Only the decisive comparison spends the squared excess fidelity. This avoids multiplying that small quantity at every step.

* At the exact tie ε=163/768, 2√(h(1−h))=221/605 and B=15/16. Halving the margin from .001 to .0005 quarters the [certified gap](data/budgets.json) exactly.
* At h=1, ε=.23, f=.95 the twelve-call gap is at least 6.44897 × 10⁻⁴⁸. A conservative sufficient budget for β≤.01 is about 1.373 × 10⁴⁹ contacts. This is a finite proof bound of limited practical use. Compare [the weighted method](../stability/RATE.md) at small defect.

## The live return

[The masked wire theorem](WIRE.md) tests the **actual receiving path** at each crossing. Park the payload privately. At each attempt use seven private decision signs. One word releases the payload under an independent eight-bit mask. The other 127 send test rays. The [native search](frames.py) starts from the unresolved pair 0,6 in both charts. [Extending the search](mask.py) gives nine common four-turn settings and all 256 masks. The same slot must process tests and live inputs before learning the decision. Keep mask keys permanently isolated.

If p is whole-run acceptance, the accepted mass b_bad of nonidentity live terms after averaging the masks obeys

    b_bad ≤ min(p, (1−p)/112) ≤ 1/113.

The bound has no run-length multiplier. A fixed grade attack attains it in the stated menu and **every accepted run of that attack is faulty**. Thus one observed acceptance cannot establish a 99% conditional guarantee. When nominal discards can reach the side memory, the conditional distance to replacement for p>0 is bounded by β_N + 1−p + min(p,(1−p)/112), capped at one. [Selection through discarded records](SOURCE.md#6-sharp-failures) can bias even perfect reset.

Allow at most 128 expected attempts per crossing. Each uses 19 reads and 130 positive turns before injection, then four turns on live receipt or 96 turns and four reads for a dummy. Storage, isolated controls, calibrated instruments, fresh comparisons, switching, actual continuation and disposal are physical costs. The nominal contact is separate. Every additional path back into it must be intercepted. A switch to an honest duplicate makes all diagnostic reports compatible with a substituted live source. No hardware data were collected. See [full exposed output and unmasked variants](SOURCE.md) and [a bounded classical controller alternative](boundary/README.md).

## Reproduce

Run in this directory in a Git checkout containing the pinned historical objects and peer tips. The calculator and offline atlas can also be used from the extracted master directory.

```sh
python3 -B coefficient.py --point 1 .95 .23 .01
bash replay.sh /path/to/obelisk-lang
# Alternatively build the pinned reader as part of replay
bash replay.sh
# Optional browser checks and PDF regeneration
python3 -B atlas_check.py
```

Tested with Python 3.12.14, NumPy 2.3.5 and Lean 4.36.0. The [reader build](../native/build.sh) uses Cargo, Rust and Swift. The tested reader SHA-256 is `2ea7a2b34d1f6b8f91569b90f7f3fabf5af257b06fec3c9e947e5fb1b8724fa9`. The optional [browser check](logs/atlas.log) uses Playwright, Chromium at /usr/bin/chromium and Poppler. It rewrites the PDF, whose metadata can vary.

The [replay](replay.sh) checks 1,418 native judgments including historical reissues, twice per polarity. It regenerates the data, compares the graph and atlas, checks [adversarial examples](logs/controls.log) and [signed matrices](logs/signed.log), and runs 24 Lean components in [Matching](Matching.lean), [Wire](Wire.lean) and [Cut](boundary/Cut.lean). The general operator estimates and adaptive protocol are written proofs. The [intake](intake/README.md) and [closing snapshot](intake/closing.tsv) record the scope of source review.

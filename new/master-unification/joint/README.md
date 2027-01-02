# Master XIII · Which records can meet?

[Interactive atlas](atlas.html) · [Eight plates](plates.pdf) · [960 statements and 1,107 typed links](graph.json) · [Handoff](HANDOFF.md) · [Verification log](logs/replay.log) · [Master I–XII](../INDEX.md)

**A perfect reading can itself certify that no extra address information came back.** Two conditions make this possible. The occurrence meter emits one classical bit, and the rest of the accessible record has the same marginal state at every address. Together the records can reveal the occurrence even if each is unreliable. If they reveal it perfectly, their whole joint state depends only on that occurrence. Split just one meter outcome and the conclusion fails.

This matters for a machine whose output is supposed to forget its input. A selector sees the returned records and decides which outputs to deliver. Follow the actual [one or three packet bank](ACCESS.md#2-grounding-physical-constraints-and-first-collisions) through the [signed contact](../selection/parity/README.md#2-the-same-calibrated-contact) with the five-sign private recoder. Write p for delivery probability and V for the largest trace distance of the delivered output from ideal replacement, allowing a spectator. R is the error of a specified **joint** decoder that reverses its decision when the meter bit flips. These probabilities require a source law or a declared finite population.

## What changes at the third share

[Binary theorem and proof](BINARY.md) · [64 native refinements](data/Outcome.obl) · [Exact signed matrix replay](logs/binary.log)

For the calibrated full Bell parent, and fewer than all of its 2N waste shares, the following guarantees apply.

| Returned alongside the bit | What can be certified |
|---|---|
| Zero or one share | No selection bias after charge-private recoding |
| Two shares | pV ≤ 7R/8 on the eight groups, with equality possible |
| Three or more shares | pV ≤ √(R(1−R))/2. The coefficient is sharp over binary meters |
| A third meter outcome allowed instead | Even R=0 for the original binary report and mark permits V=1/2 at p=17/192 with the extra detail |

On two shares all admissible blocks are diagonal in a single Bell basis. On three the original charged grades 1 and 2 give pair readings that overlap once and anticommute. At **25% separate meter error**, a permitted coherent return has R=1/202. A different read of that same source selects half the calls with V=5/101. At the same p and R, two shares allow at most 7/808. The exponent changes. This example uses a joint operator coupling. Copying only earlier classical labels need not realize it.

## How to certify an installation

1. **Bind the event.** The [native E and U executions](ACCESS.md) derive an occurrence choice on the promised packet bank. One and five complete packets collide. An unwrapped extra pair can restore the whole grade. Including only issued commands cannot exclude those alternatives.
2. **Measure the joint error.** The unconditional response and nine zero-reply pools give G=R+e₀/16, where e₀ is the error at address zero. This detects zero exactly, gives R≤G≤17R with optimal positive linear distortion, and supplies the binary bound above. For the matched error-mark reference at 1/4 error, dropping one frame permits optimal decoding error 15/256 with every retained transcript distribution unchanged.
3. **Test the correct combinations.** At a different, independent product reference with positive meter error, even all 270 singular panels can miss a correlation. [The audit theorem](AUDIT.md) characterizes protection by membership in the tested linear span and two balance equations. To save three of eight fresh signs in that model requires eight joint pools. The first successful native rule attains it using five signs and three forward products. Verifying the grouping takes six adaptive or seven fixed charged comparisons, costing 24N or 28N turns in the sequential flag menu. Under relative operator error a the bias is at most a/2.
4. **Account for rare delivery.** With only separate calibration and one intact Bell pair, [the exact response theorem](operator/README.md) permits V=7/8 at p=1/1,024 even when the meter misses only 1 in 256 at each address. Without abstention, full address guessing succeeds at most 2 times in 256. The [four-operand C76 bank](intake/FOUR.md) shows what can be hidden by matching all proper marginals.
5. **Price coherence and later access.** [Autonomous occurrence](activity/README.md) derives the protected dimension for a seven-count meter. At 10% missed registration a hidden three-level conjugate tag reduces the greatest mass that exactly imitates an honest return from 30% to 10%. Two levels cannot do it. In the [historical spin annulus](ANNULUS.md) the goal reverses. The maximum mass of error-free twist readings equals the largest trace of a positive substate common to the two hidden records.
6. **Apply to a sealed inventory.** [Finite delivery](BATCH.md) gives a census verifier, an optimal retention calculation and a confidence bound from sampling without replacement. In the constructed 4,096-slot example the verifier retains 3,968 at zero bias. Even a perfectly balanced single-use inventory can leak on its second call.

## Replay and limits

In a repository checkout containing the [opening](intake/refs.tsv) and [closing](closing.tsv) commit objects and prior source pins, run from this directory

~~~sh
bash replay.sh /absolute/path/to/obelisk-lang
python3 -B atlas_check.py
python3 -B batch.py examples.csv 8 0
~~~

Without a reader argument the first command uses [the pinned build](../native/build.sh), requiring Cargo, Rust, Swift and the locked dependencies. The logged environment uses Python 3.12.14, NumPy 2.3.5, SymPy 1.14.0 and Lean 4.36.0. The reader digest begins [the log](logs/replay.log). The second command uses Playwright, Chromium at /usr/bin/chromium and Poppler, checks both viewport sizes and regenerates the PDF. Open the HTML locally for the interactive views. The source archive omits Git history needed for provenance checks.

The native replay issues **747 judgments including reissues, twice at each polarity**. It rebuilds the case banks, collision tables and controls. The 36 Lean components in [Joint](Joint.lean), [Four](intake/Four.lean), [Tag](activity/Tag.lean) and [Operator](operator/Operator.lean) cover specified Boolean, counting, dimension and scalar steps. The general operator, geometry and minimax results are written proofs. These are conditional mathematical experiments. They establish no actual hardware occurrence, guaranteed isolation, unique physical dynamics or exhaustive historical audit.

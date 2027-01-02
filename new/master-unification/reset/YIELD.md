# Private signs and an independent carrier at the same cut

[Sensor construction](SENSOR.md) · [Native coverage](data/Yield.obl) · [Independent signed verification](yield.py) · [Checks](logs/yield.log)

## 1. Exact resource curve

The tester wants m classical bits B, uniform and independent of the initial external reference, **and** wants to return its 16-level carrier S in the tracial state, independent of both. Start with arbitrary S, possibly entangled with any reference. The target channel is

    D_m(X) = tr(X) (I_B/2^m) ⊗ (I_S/16).

Allow at most n binary measurements with a single Kraus operator for each outcome on S, arbitrary reversible visible commands depending on previous outcomes, and deterministic selection of the classical output from the history. Unused outcomes are inaccessible to the subsequent experiment. No other random source, external state preparation, hidden discard, or unmeasured system for carrying away data is free. A branch can stop early. Let error be half diamond distance of the whole returned channel to D_m.

**Theorem.** The minimum error in this menu is exactly

    max(0, 1 − 2^(n−m−8)).

It is attained in both signed charts by the same fixed grade-6 detector and the same repeated seven-turn word. No branch feedback is needed. With n≥m+4 the reported bits in the achieving construction are already exactly uniform and independent of the initial reference. The remaining loss comes from the state of the carrier and its correlations. With fewer readings the optimum concerns joint distance and does not require the bits separately perfect.

For exact return the budget is **m+8 binary contacts and 7(m+7) positive turns**. The contact count is optimal over the declared menu. The pulse count is for the fixed repeated program. A one-read shortfall forces error at least 1/2. If instead one requests a **known pure** carrier and uniform signs, the exact minimum is m+4 contacts with feedback.

## 2. Proof and equality cases

Feed half a normalized Bell pair. The target state on the retained reference, S and B is maximally mixed on D=2^(m+8) dimensions. A binary decision tree of depth n has at most 2^n leaves, each supplying at most one pure Kraus vector, including its declared output tag. Thus the support projection of the candidate state separates it from the target by at least 1−2^n/D. This lower bound allows arbitrary adaptive unitary controls. For a fixed pure output the target has a uniform nonzero spectrum of rank 2^(m+4), proving the other lower bound.

Run the [issued recurrence](SENSOR.md) for n≤m+8. Report the m positions starting with read five, padding missing positions with zeros. Return the carrier immediately. For n≤4 every transcript is a product of independent commuting projections up to a common unitary, with equal Bell weights 2^(−n) and orthogonal supports. For n≥4, conditioned on the first four results the input has been reduced to a rank-one ray. Each subsequent step is fair, so the same weight formula holds. The Kraus vectors for two different complete histories are orthogonal for at least one of three reasons.

1. Their first four outcomes differ. The reference factors are conjugate vectors of distinct input basis rays.
2. Their private outputs differ. The classical tags are orthogonal.
3. A remaining outcome differs. There are at most four remaining positions after the reported block. Each such position lies in the final four reads and is encoded by orthogonal output rays.

Thus the candidate's normalized Choi matrix is a projection divided by 2^n. The target minus 2^n/D times the candidate is completely positive, by the Choi criterion. For 2^n<D the difference divided by 1−2^n/D is a channel by trace preservation. Therefore the diamond error is at most 1−2^n/D. At equality of ranks the two channels coincide. Extra budget can remain unused.

For a pure return, read exactly m+4 times and apply the [common correction](data/Restore.obl) to the last four signs. The same terminal frame applies in every four-window since the circuit is time homogeneous. The output ray is fixed, and all m signs from the fifth onwards are fair relative to the initial reference and earlier signs. The correction uses four further positive pulses after the 7(m+3) inter-read pulses.

[Yield.obl](data/Yield.obl) asks for full history coverage in the first complete four-bit experiment with 4,096 possible trajectories. The program refutes deletion of the input frame, the returning frame and each private position. [The matrix control](yield.py) independently multiplies literal X and Z words, forms the time-ordered signed projectors and tests equal norms and all pairwise orthogonality within each tag for every m=0,…,4 and every n≤m+8. This checks 15,867 Kraus histories counting the different budgets in each chart. The proof above covers all m and n.

## 3. Composition with earlier experiments

* The [Master VII audit](../continuity/BRIDGE.md) uses 16q+3 private bits on q wires. A **separate tester carrier** of the present type returns tracial and independent after 16q+11 readings, with the bits ready. At q=1 this is 27 reads and 182 positive turns. For [uncertain occupation](../continuity/BYPASS.md) add two further bits and two further reads. Keep these commands isolated until the intended pulses. The source reset is destructive and cannot be applied to the tested payload as a free seed generator.
* The [14-dimensional character test](intake/CHARACTERS.md) for k blindly chosen words needs 14k private bits to answer arbitrary sequences without reuse correlations. This particular source supplies the bits and its own tracial return in 14k+8 reads. The timed actuator still needs the four-act padding established there. Those bits alone do not erase the coherent X eigenstate.
* A bank can produce setting bits **before** probing an apparatus with which it was initially correlated. Complete replacement guarantees independence even from that initial memory. It supplies no protection against copying the settings into a side channel after generation.

## 4. Limits of the claim

The conclusion uses the calibrated quantum instrument and the law of its outcomes. The finite comparison algorithm provides the command word and distinctions. It cannot derive indeterminism, the Born rule or mechanical continuation from otherness. Only the m selected bits are issued to the tester. The first and last four readings can be discarded irreversibly or retained outside the future causal cut. A future party that can inspect the whole measurement dilation changes the target and nullifies the independence argument. The [suffix formula](SENSOR.md#3-minimum-repair-records-and-cost) gives an exact partial failure already for classical leaks.

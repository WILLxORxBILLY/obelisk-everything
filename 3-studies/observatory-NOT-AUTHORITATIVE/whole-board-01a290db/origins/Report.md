# Which encounter can read what another left behind?

Will posed a predictive question before the language of ports had settled. In [turn 82](file:///Users/will/Developer/turn-master-1/history/STEERING_SESSION/record/turns/turn_082.md) the object was “heading into the print, this is what the stock will move on”. The instrument should identify in advance **which further interaction can reveal a distinction**. That is a stricter target than finding a distinguishing interaction after seeing the result.

## Two different questions about foundations

In the November [steering record](file:///Users/will/Developer/turn-master-1/history/STEERING_SESSION/record/turns/), turns 11, 16 and 24 ask how one portable system could connect microscopic rules and collective behaviour. In turn 97 Will recalls a deliberate concession. “the system takes A as defined and never tests the definition of it. the system only tests what follows from A.” This specifies the scope of the early instrument. The later foundational project asks how much of the instrument can itself emerge.

On December 11 Will wrote “positivity exists”, then “two alternatives” and “there exist fields”. When the assistant promoted a particular otherness operator to the starting point, Will corrected it. “the dualities emerge”. The assistant constructed complementary pairs on a power set. Will then asked whether the construction was inevitable, wrote “it is just charge and otherness” and immediately asked “or does positivity imply that?” The power set and complementation belong to the proposed construction. Their internal availability remains a separate claim. See the [compressed original](file:///Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T19-01-57-01a267c5-5c63-7a83-9d43-d949105ef3ca.jsonl.zst) lines 428 and 440 and [continuation](file:///Users/will/.codex/sessions/2026/12/11/rollout-2026-12-11T19-27-28-01a267c5-5c63-7a83-9d43-d949105ef3ca_01a267dc-b8f1-7331-9085-714505a48737.jsonl) lines 9, 236–311.

## What survives a fold?

Turn 54 asks which Markov properties travel across a fold. Turns 102, 139, 140 and 160 distinguish a present distribution, the memory carried in its state, and differences between readings. Will explicitly endorsed “instantaneous L3”. The [historical measurement specification](file:///Users/will/Developer/turn-master-1/canon/measurement.md) §§6–9 leaves the functional open. A Markov update of the full state can retain a past distinction invisible in its current report. No global clock is required.

On [December 18, line 3119](file:///Users/will/.codex/sessions/2026/12/18/rollout-2026-12-18T08-36-35-01a28995-563e-72b1-8cc3-a2b02d242f50.jsonl#L3119), Will asked “Can the encounter itself make its signed result available to another encounter?” Here is a concrete obstruction in the rational port model.

## Exactly which additional wiring makes a difference?

Take traceless involutions
\[
 X=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\quad
 Y_b=\begin{pmatrix}-1&b\\0&1\end{pmatrix},\qquad b\in\{0,1\}.
\]
For \(H=XY_b\), both cases give the [memory invariant](file:///Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/MemoryHolonomy.lean) \(2+\operatorname{tr}H=0\). Every word in these generators has the same trace across the two cases because upper triangular products multiply their diagonals independently. Yet the commutator vanishes only for zero. For one it is nonzero and square-zero, with unique shared port spanned by the first basis vector. Direct multiplication gives
\[
 H^{2n}e_2=(-2nb,1)^T.
\]
The second case therefore has infinitely many distinguishable directions under exact direction readout. This specializes [SharedPortMemory](file:///Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/SharedPortMemory.lean), especially `share_one_iter`. Here \(n\) counts repetitions in a word.

For any further matrix \(C\),
\[
 \operatorname{tr}(H^{2n}C)=\operatorname{tr}C-2nbC_{21}.
\]
For positive \(n\), the trace separates the two cases **exactly when C moves the shared direction**. The coordinate swap works. Every composition of the original generators preserves that direction. This is a direct application of [recovery on fibres](file:///Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean) to a declared trace reading.

The calculation supplies a prospective test for a unified realization. Identify a permitted encounter that moves the preserved direction using the available wiring, before reading its response. Supplying the swap proves detectability. Deriving that encounter internally is still open here. The calculation concerns rational transport and exact trace access. It establishes no particle statistics or physical measurement law.

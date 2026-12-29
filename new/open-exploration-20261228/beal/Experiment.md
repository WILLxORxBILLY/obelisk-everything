# From enacted F18 turns to the conditional infinite law

**The December 21 target** is −log₂ d(m) = m²/2 + O(m log m). Here d(m) is the least total variation discrepancy from the infinite reference law, with the request count chosen independently of the actors, from 0 through 2m. Exact attainment of the conditional law would improve this to equality with the tail probability.

## Visible evidence

The [thread](../../../recovery-20261228/reports/RECOVERED-THREADS.md.parts) runs mostly backwards in this part of the recording. The [later ledger, B00–B06](../../../beal-pickup-20261223/LEDGER.md) helps order it. The early progression from 6:44 separates the force judgment, reversible traces, selection, and the cost of meeting a prescription. Neither a rank nor uniform counting of compatible completions enacts a turn.

T03-B0221–0216 gives the independent actor experiment, equilibrium, positive and alternating modes and mixed counts. B0215–0212 moves to simultaneous cancellation at fixed order k with 2k+1 lengths in the last 4k slots. B0211–0206 moves to growing k, error at most 2^(−m²/4+O(m)), and rounded versus sampled probabilities. B0198–0196 and ledger §20–21 record the sharper 7:43 result and 35 exact successes at 5 and 7 through 40. B0194–0183 applies this to lost and regained questions. The isolated OCR blocks omit parts of the equations, the attached proofs and the original weight vectors. We reproduce the mathematical certificates independently. We cannot compare the weights byte for byte.

[December 23 §3–5](../../../beal-pickup-20261223/NEW-RESULTS.md) already recovered the exceptional cases by linear programming and ran through 24. Its [transcript](../../../beal-pickup-20261223/f18_mixture.out) supplies the supports we use through nine. The earlier failures at 2, 3, 4 and 6 were failures of one choice of lengths.

## The permitted experiment

Take m independent positive pairs, silent across pairs, over the binary field. R is the span of the first members. Start W=R. Choose each actor v uniformly and independently among all 4^m profiles including zero, independently of the count T. Apply [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) to W, using the same actor on the whole subspace. One requested turn counts even if it acts silently. Record J=dim(W∩R). Under the comparison pairing both W and R are maximal totally silent subspaces. Selection, retention and the cost convention are specified data.

Write q=2^(−m). From J=j the probabilities of down, stay and up are

    1−2^(−j),    (2^(−j)+q)/2,    (2^(−j)−q)/2.

Indeed an actor outside (W∩R)⊥=W+R destroys one shared dimension and cannot produce another, since a new shared vector would put the actor in W+R. Inside W+R it preserves the intersection. Modulo the intersection, the two halves have a perfect pairing in dimension m−j. For v=w+r in these halves, a new shared direction arises precisely when B(w,r)=1, by applying the turn to w. The chance is (1−2^(j−m))/2 conditional on being inside. This gives the chain P. Its stationary generating polynomial is ∏ from i=1 to m of (2^i+z)/(2^i+1), by detailed balance.

Let D₀=1, Dⱼ=∏ from i=1 to j of (2^i−1), C=1/Σ(1/Dⱼ) over all j, and πⱼ=C/Dⱼ. This is the infinite product limit, since the unnormalized product F satisfies F(2z)=(1+z)F(z). The target τ is π conditioned on 0≤J≤m. It differs from the stationary finite product.

For any law μ on these positions,

    TV(μ,π) = π(J>m) + Σ_{j=0}^m max(πⱼ−μⱼ,0).

Thus equality only requires domination. Matching τ is sufficient and stronger. Since Dⱼ/2^(j(j+1)/2) converges to a strictly positive constant, the tail has negative base-two logarithm (m+1)(m+2)/2 + O(1).

## Independent certificates

[Certificates.py](Certificates.py) solves in exact integers and rationals for the unnormalized target Dₘ/Dⱼ. For m≥10 set tᵢ=2m+2−4i for i=1,...,⌊m/2⌋. Use the following columns, where Lₜ denotes the law after t turns.

* L₂ₘ and each L at tᵢ.
* L at t₁+1. For i≥2 use L at tᵢ−1 plus 4^i times L at tᵢ+1.
* For odd m add L₀.

This gives m+1 unknowns and a nonnegative expansion in allowed lengths when the solution is positive. The pairs of odd lengths share one unknown. The second check evaluates the integer probability polynomial backwards by Horner's rule, counting all 4^m actor choices at each step. It checks every consecutive target ratio and total mass. No irrational approximation enters. [Results](certificates.log) cover all 35 reported successes and every omitted size through 40. The larger support can always be reduced to m+1 by eliminating affine dependencies of probability vectors up to the first weight reaching zero.

Run with Python 3.12 and python-flint 0.9.0, using `python3 -B Certificates.py` or `python3 -B Certificates.py weights 40` for the full integer numerators and common denominator in hex. The denominator is a representation cost of this construction, distinct from sampling entropy and from the number of turns.

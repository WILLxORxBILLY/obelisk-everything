# What changed across the Obelisk branches

[Home](README.md) · [64 programs by question](programs/README.md) · [Discussions and branches](conversation/README.md)

The strongest shared question is how much a machine must retain when the person choosing its next task can change. The answer depends on who selects a command, when the question is revealed, which observations remain available, and whether the machine can discard history. Four experiments in this archive separate those effects.

## 1. Choosing a generator and running it

The [original noisy parity result](programs/01.md) minimizes information shared with a latent label whose conditional output distribution is a product. The [later reductions](obelisk-reductions-20261220/join.md) ask what happens when a controller can choose any supported label at every step. Even a rare label can then be selected repeatedly.

For an ensemble of conditional laws, generation uses its prescribed mixture weights. The proposed execution theorem maximizes mutual information over input weights. The archive's three-bit example at signal 0.0001 has Wyner cost 0.000291 bits. Running a Wyner optimizer costs about 1.859151 bits per update in the stated model. Another generator admits execution at 0.004664 bits per update. That last number is a feasible upper bound. The open problem is the exact optimum through the weak-signal regime.

The [abelian argument](obelisk-reductions-20261220/qary.md) and [ordered finite-group argument](obelisk-reductions-20261220/group.md) widen the candidate paper. The claim for generation depends only on group order and terminal count. That claim does not establish the analogous invariance for execution. Keep the binary proof independently citable while the wider proofs receive review.

## 2. Choosing a question after compression

[J17](obelisk-audit522/Findings.csv) treats 62 independent studies with 175 demands. The [independent evaluator](obelisk-revised-20261220/bank.py) rebuilds the conflict graphs from the [original studies](Pass62/studies) and checks their colorings and matching cliques against the [stored certificates](BlindSpots62/joint.json).

| Contract | Fixed bits |
|---|---:|
| First designated question per study | 66 |
| Worst question chosen before encoding | 67 |
| Question chosen after encoding, separate observations | 84 |
| Question chosen after encoding, pooled observations | 25 |

The 17-bit difference isolates the timing change. Pooling gives the decoder different observations. The corrected product is 3¹⁸ × 2⁵⁵. The historical exponent 53 would give 82 bits.

The [six-point graph example](obelisk-reductions-20261220/graph.md) adds another distinction. With two updates the static problem takes 12 labels and the reversible problem takes 13 states. An equal exponential rate can hide a real difference at finite horizon.

## 3. Paying for an implementation

[F02](programs/F02.md) counts reusable records. [U2](programs/U2.md) prices fresh preparations. [F03](programs/F03.md) measures entropy under a specified activation law. [F08](programs/F08.md) measures nonlinear gates. [11](programs/11.md) and [D11](programs/D11.md) examine the physical memory needed to support future tests and transitions. Each comparison requires a common experiment or an explicit reduction.

For [last-command readout](obelisk-reductions-20261220/rate.md), the proposed optimal growth rate is the maximum Holevo information of the output ensemble. It permits arbitrary reversible control, charges the clock, and uses one terminal read with vanishing worst-case error. Continual output, bounded control circuits and fully stateful experiments are different problems. See the [menu theorem](obelisk-reductions-20261220/menu.md) and the [review record](obelisk-reductions-20261220/checks.md) for assumptions and proof status.

## 4. Logical symmetry forces a memory lower bound

A full invertible binary logical action carries a single nonzero logical Z test through all nonidentity Z parities. With sufficiently long words, the [later Pauli argument](obelisk-reductions-20261220/sharp.md) gives exact simulation dimension 2ᵏ and a robust lower bound with error. This is simulator dimension. The code length problem remains separate.

For B03a the corrected scaling is $k=\Theta_\varepsilon(\sqrt{\log n})$ and $d\ge n^{1-\varepsilon}$ for fixed $0<\varepsilon<1$. The [source report](b03a-frontier-20261220/Report.md) distinguishes the written construction, the [conditional Lean result](b03a-frontier-20261220/Gauge/Result.lean), its [two inputs](b03a-frontier-20261220/Gauge/Inputs.lean) and the [ordinary-product converse](b03a-frontier-20261220/Converse.md). The unrestricted optimum remains open.

## Publication consequences

1. Keep [B03a](programs/B03a.md) and [S1](programs/S1.md) independent. Each has an identifiable external problem and its own proof obligations.
2. Review the finite-group extension before fixing the final scope of the noisy-parity submission. The [later research strategy](obelisk-reductions-20261220/strategy.md) supersedes the original packaging recommendation.
3. Develop reversible execution, generation versus execution, and future-test memory together. The [foundations review](obelisk-revised-20261220/Foundations.md) retains the critical exponentials, the missing-word obstruction and the P versus NP criterion.
4. Keep the [failed nine-mode extension](programs/16.md), the [open circuit lower bound](programs/16c.md), and the [P versus NP equivalence](programs/F06.md) explicitly marked. Historical screen counts do not imply independent proof checks.

The 64 scores are a historical assessment. Later arguments are linked here as research developments. Their written proofs and finite checks still require independent mathematical review.

# Evidence and boundaries of the result

[Proof](Proof.md) · [Interactive tests](index.html) · [Summary](check.log)

## What changed after the source pass

The two PDFs were extracted locally, with page delimiters, via [sources.py](sources.py). Citations here are to PDF page numbers. The work used the mathematical definitions and leads relevant to this reduction. It does not audit the census or reverify all studies mentioned in the PDFs.

- [ArkenOS transcript](/Users/will/Downloads/arkenos%20.obl.pdf), pp. 10–11, 16–19, 25–29, 36–42 and 51. The author separates execution and selection from static comparison, defines fusion by disagreement and requires each additional operation to earn its place. The transcript distinguishes mechanical and trace equality and rolls back beyond F22. See [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md), [F14](../../../ArkenOS/qntm-oblsk/obelisk/spec/F14/text.md), [F22](../../../ArkenOS/qntm-oblsk/obelisk/spec/F22/text.md) and the [register](../../../ArkenOS/qntm-oblsk/obelisk/STATUS.md). Thus matching density matrices, equal behavior in the four contact channels, and equality of all retained ports are three separate claims. A circuit with an irrevocably discarded label cannot substitute for the reversible return when the label is accessible.
- [Volume VIII](/Users/will/Downloads/08-Whole-Computer-Multi-Agent-and-Frontier-Synthesis.pdf), pp. 3, 8–9 and 12–14. The alternating-pair and force results motivate an explicit two-dimensional reduction and collision test. The C76 and completion sections motivate testing the retained return and pricing the unobserved branches. The volume reports results with differing scopes. A one-bit repair in a different detector menu is not permission to import that detector.
- [Twisted projector study](../../../open-probs/character-weighted-projector-identity-under-twisted-gauging/EXTENSIONS.md) and [discrete torsion](../../../open-probs/character-weighted-projector-identity-under-twisted-gauging/obelisk_study/Stage4DiscreteTorsion.lean). The local order-two character sum is (I−X)/2. It is a projector by X²=I, X*=X. The broader gauging work shows why projector form and a physical implementation must be checked separately. In particular, the normal-subgroup statement cannot be extended naively to twisted data. The [Stage 5A and 5B work](../../../open-probs/character-weighted-projector-identity-under-twisted-gauging/obelisk_study/Stage5AnomalyGrandUnification.lean) distinguishes equal coarse gauging records from a separating transfer. Here the matched two-use statistic is blind to the two port lifts, while the single return separates them. This is a parallel recovery argument, with no identification of the four positions with C76.
- [Reciprocal sewing](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/unrooted-output/RECIPROCAL_SEWING.md) makes the adjoint and common cut algebra explicit. A reverse traversal is not automatically a Hilbert adjoint. [Channel rigidity](../../../open-probs/gauging-kramers-wannier-symmetry-in-critical-ising-model/channel-rigidity/POST.md) treats shallow local channels on large periodic rings. This study assumes access to one whole four-position orbit and the needed joint comparison. It supplies no uniform shallow implementation on those rings.
- [Frozen port relations](../../obelisk-v7/core/Obelisk/Readings/PortRecovery.lean), [central word](../../obelisk-v7/core/Obelisk/Readings/ClosureMemory.lean), [reuse at Γ](../reuse-01a290db/Report.md) and [v8 return contracts](../../obelisk-v8/SPEC.md#L100). The reciprocal Boolean transport motivates the central exchange. The immediate retry obstruction persists without the additional position cut. Reading individual paths before interference destroys the required coherence.
- [Earlier realization](../reference-01a2915b/Proof.md) gives the original E and the scope of the four fixed channels. This study replaces a supplied real preparation channel by either an explicit isometry using the tested port or a repeatable operation with a quantified cost. Its weaker model deliberately allows an open environment. The stronger construction restores the preparation workspace after the specified use.

## How the tests are grounded

[Canon queries](canon.sh) read the frozen guide, guard and rival routes. [Calibration](proof/canon-calibration.log) and [conjugation](proof/closed-conjugation.log) caution against unearned phase conventions. [Replays](proof/replays) compare all 369 collected predecessor checked requests with their expected digests and saved result payloads. [Selection](replay.py) includes the prior reference and reuse studies and the pinned composition set. This is a targeted replay, not a census of every Obelisk fixture.

[Probe.lean](Probe.lean) proves the port-word correspondence, binary recoverability, route identity and nonaffinity with the frozen library. [Axioms](proof/lean.log). General unitary, channel, and lower-bound proofs are written mathematics. The discrete cases are exact executable checks.

The two source programs use the [dictionary prototype](../fundamental-9d56c052/DICTIONARY.md) with existing binaries and cache. Its finite table certificates check coverage and refutation. Independent output checks establish the claimed values and compare the compiled permutation with native Boolean execution. Neither source claims a built-in instruction for an arbitrary quantum transformation.

| Subject | Calculation | Evidence |
|---|---|---|
| Conditional retry | [Routing.obl](Routing.obl) | [Values](Routing.json) · [Lean](Routing.lean) · [Certificate](Routing.cert.json) |
| Permutation and inverse | [Sew.obl](Sew.obl) | [Values](Sew.json) · [Lean](Sew.lean) · [Certificate](Sew.cert.json) |
| Unknown phases, disagreement cut, imbalance | [sort.py](native/sort.py) | [Log](native/sort.log) · [Paired return](native/sort.receipt.json) · [Readout](native/readout.receipt.json) |
| Echo and hidden bit | [testcut.py](native/testcut.py) | [Log](native/testcut.log) · [Two lifts](native/echorepair.receipt.json) · [Hidden return](native/hidden.receipt.json) |
| Full preparation | [lift.py](native/lift.py) uses the actual compiled Sew table in both directions | [Log](native/lift.log) · [Native channel](native/lift.receipt.json) |
| Independent real implementation | [echo.py](native/echo.py) uses a different permutation extension on unused labels | [Log](native/echo.log) · [Real channel](native/real.receipt.json) |
| Renewal and rejected controls | [study.py](native/study.py) | [Log](native/study.log) · [Immediate](native/immediate.receipt.json) · [Renewal](native/retry.receipt.json) · [Choice](native/wiring.receipt.json) |

All complex finite grids use fourth roots of unity with common factors removed, or Gaussian rational matrices. Continuous statements come from the proofs. The interactive view evaluates analytic probabilities and rounds the displays. [Node checks](test.cjs) exercise the controls using a document stub. No browser screenshot or laboratory experiment is claimed.

## Reproduction

Run from this folder on the existing machine. The default replays the 14 new native requests from their generators, checks current artifacts against their certificates, and tests the visualization. The full option also reruns frozen-guide queries, predecessor receipts, individual Lean checks and the two compiler certification steps. No builds are performed.

```sh
bash verify.sh
bash verify.sh full
```

[Driver](verify.sh) · [Environment](env.sh) · [Audit](audit.py) · [Native launcher](native/launch.py) · [Protocol](../SIDE_STUDY_PROTOCOL.md)

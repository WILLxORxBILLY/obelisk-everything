# Evidence and reproduction

[Main argument](Report.md) · [Interactive experiment](explorer.html) · [All verification stages](audit/verification.log)

## What was checked

The prelaunch context pass used the [previous synthesis](../whole-board-01a290db/Board.md), the [original works and corrections](../whole-board-01a290db/Works.md), the frozen sources below, the [study protocol](../SIDE_STUDY_PROTOCOL.md), and the saved canon and closed-route searches in [audit](audit). The six earlier calculations were compared with their saved outputs. Their diff files are empty. The earlier [display checker](../whole-board-01a290db/check_display.cjs) also ran. One important warning is the [link-scale counterexample](/Users/will/Developer/obelisk-v7/OPEN.md#L3842).

Thirty separate SOL 6.2 medium assignments were interleaved across the three topics, with three live workers at a time under the concurrency limit. The [common brief](Brief.md) separated worker deductions from the parent calculations. Their standalone reports below use different coordinate charts. The main argument fixes all indices. In particular b06 numbers slots from 1, whereas the integrated code numbers them from 0. The main report and b04 use the corrected positive antisymmetric eigenvalue. The b10 constraints have been corrected to c=a⊕b and d=1. The later packing, reflected placement and two-letter reuse results are in the main report.

Run the following from this study folder on this workspace with Python 3, NumPy, Node and the cached Lean toolchain.

    bash verify.sh

This reruns the native protocols, exact integer checks, six worker checks, the Lean probe and the display tests. It refreshes outputs only in this study. The verification log records 50 successful native request/replay pairs. The optional preview script is separate. Open explorer.html locally with transfer.svg and cycle.svg beside it. No remote data is needed.

### Native Obelisk

[Launch adapter](native/launch.py) calls the checksum-verifying [core launcher](../obelisk-core/obelisk) with run. Each request has a result, a replay with its expected digest and a receipt. The [local launcher](../obelisk-local/obelisk) was separately used for the square and sector problems. The binaries compute exact rational probabilities and finite recovery. The surrounding Python constructs representations, prepares the finite cases and tests operator identities. A digest verifies repeatability of a request. It does not prove its model assumptions.

| Calculation | Inputs and result |
|---|---|
| Demand repair, minimum panels and algebra collision | [Protocol](native/protocol.py) · [Native receipt](native/discover.receipt.json) · [Local output](native/full.local-output.json) |
| 12-strand path generators, four-letter search, arbitrary occupancy | [Paths](native/paths.py) · [Search](native/route.log) · [64 cases](native/occupied.log) · [Exact collision](native/rivalRepair.receipt.json) |
| Real product parity, one-shot effects and restricted resources | [Game](native/game.py) · [Native](native/game.log) · [Local](native/sectors.local-output.json) |
| Transport of both commuting signs | [Words and matrices](native/bundle.py) · [24](native/parallelDecode.receipt.json) · [26](native/cornerDecode.receipt.json) · [Partial traces](native/bell.py) |
| New encounter and minimum exterior interaction | [Interior](native/reuse.receipt.json) · [Operator calculation](native/echo.py) · [Left](native/echoDecode7.receipt.json) · [Right](native/echoDecode11.receipt.json) |
| Conditional contact | [Classification](Cycle.md) · [Native receipt](native/cycle.receipt.json) · [All 16 side rules](native/cycle.log) |
| Exterior invariant and sharp reflected words | [Construction](native/mirror.py) · [Independent counting and tests](native/compare.py) · [Results](native/compare.log) |
| Browser-independent computational checks | [Display test](check-view.cjs) · [Output](audit/display.log) · [Vector diagram source](native/figure.py) |

The occupancy protocol batches four cases per native request after a larger input exceeded the engine's JSON structure limit. The count remains 4 prior sectors × 4 challenges × 4 receiver X states. For complex U=R+iH with real states and real symmetric effects the probabilities equal those of the real two-Kraus calculation RρRᵀ+HρHᵀ. The discarded term is imaginary and skew. This conversion is used **only for those statistics**. The operator identities and full density-matrix checks keep both components. The explorer propagates the complex state, omitting one known scalar phase per letter. Its 2,176 prefixes cover four input choices, four challenges, four receiving states, two middle orders and 17 prefix lengths.

### Formal verification and scope

[Probe.lean](proof/Probe.lean) imports the frozen Obelisk library. [check.sh](proof/check.sh) invokes Lean 4.36 directly with the existing cache. [Axiom report](proof/verify.log) contains 19 local results and the existing Obelisk recovery theorem. The checked pieces are the expanded cross and resultant identities, hidden crossing and tensor factorization, a planar obstruction, the generic flip criterion by recovery on fibres, the two-bit phase criterion, block exchange, disjoint order and braid identities, exterior-count arithmetic, and the fresh sign collision, two decoders, the cyclic increment, the double application and injectivity. There are no new axioms or proof placeholders. The general endpoint support argument, the minimax bounds, gate optimality and the general rank theorem are written proofs. The complete physical interpretation is outside the Lean check.

### Frozen inputs used for definitions

- [Vocabulary](/Users/will/Developer/obelisk-v7/ontology/vocabulary.md), [ExteriorField](/Users/will/Developer/obelisk-v7/core/Obelisk/ExteriorField.lean), [SharedPorts](/Users/will/Developer/obelisk-v7/core/Obelisk/SharedPorts.lean)
- [CodePair](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/CodePair.lean), [RamondSign](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Forms/RamondSign.lean), [LagrangianSquare](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/LagrangianSquare.lean)
- [MagicSquare](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/MagicSquare.lean), [TwoCells](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/Games/TwoCells.lean)
- [Ising charges](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/Pairing/PairingIsingCharges.lean), [Ising braid](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/PairingIsingBraid.lean), [Horizontal gluing](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/PairingHorizontalGluing.lean)

## Independent investigations

### Formation of wiring

- [A01 · Native words and the six determinant reflections](studies/a01/Report.md)
- [A02 · Real two-cell turns and their oriented crossing](studies/a02/Report.md)
- [A03 · What two disjoint cells determine](studies/a03/Report.md)
- [A04 · The hidden crossing](studies/a04/Report.md)
- [A05 · The Ising braid and the hidden crossing](studies/a05/Report.md) · [Check](studies/a05/check.py) · [Result](audit/a05.log)
- [A06 · A real rotor from a conjugated Ising crossing](studies/a06/Report.md)
- [A07 · Recovering relative volume from pair comparisons](studies/a07/Report.md)
- [A08 · Four crossings transfer the coherent pair](studies/a08/Report.md)
- [A09 · Sixteen adjacent crossings are necessary and sufficient](studies/a09/Report.md)
- [A10 · The exact transferable algebra on twelve vacuum strands](studies/a10/Report.md)

### Emergence of a witness

- [B01 · When the partial square determines a probe](studies/b01/Report.md) · [Check](studies/b01/check.py) · [Result](audit/b01.log)
- [B02 · Two disjoint requirements leave a six-cycle](studies/b02/Report.md) · [Check](studies/b02/check.py) · [Result](audit/b02.log)
- [B03 · Two copies recover parity statistics from word readouts](studies/b03/Report.md)
- [B04 · Swap and planar cups have the same one-shot parity limit](studies/b04/Report.md)
- [B05 · Exact visibility threshold for one-shot parity](studies/b05/Report.md)
- [B06 · Reading the crossing in the raw Ising coordinates](studies/b06/Report.md)
- [B07 · A shared rebit makes this relative sign locally readable](studies/b07/Report.md)
- [B08 · Native parity reads the unused corner and leaves one bit](studies/b08/Report.md)
- [B09 · A matched parity measurement needs one bit of reference](studies/b09/Report.md)
- [B10 · A reversible echo replaces the measured reference](studies/b10/Report.md)

### Persistence and renewal

- [C01 · Closed reversible storage for the attach-and-turn machine](studies/c01/Report.md) · [Check](studies/c01/check.py) · [Result](audit/c01.log)
- [C02 · When losing possibilities costs reversible storage](studies/c02/Report.md)
- [C03 · A relative reading needs a surviving comparison](studies/c03/Report.md)
- [C04 · A parity measurement renews the contact](studies/c04/Report.md)
- [C05 · Coherent turnover with a recycled phase eigenstate](studies/c05/Report.md)
- [C06 · Turnover across five-strand blocks](studies/c06/Report.md)
- [C07 · Coherent phase along clockless rebit routes](studies/c07/Report.md)
- [C08 · The turnover braid retains an even carrier mask](studies/c08/Report.md) · [Check](studies/c08/check.py) · [Result](audit/c08.log)
- [C09 · Transport through occupied banks](studies/c09/Report.md) · [Check](studies/c09/check.py) · [Result](audit/c09.log)
- [C10 · A local scheduler for occupied block handoffs](studies/c10/Report.md)

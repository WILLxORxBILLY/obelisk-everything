# 47 · The return experiment

[Theorem](../REPORT-47.md) · [Interactive laboratory](index.html) · [Eight vector plates](evidence/plates.pdf) · [Twelve literal programs](complete-native.zip) · [Releases](../releases/README.md)

Open the downloaded HTML directly. Everything runs locally. Change the bank, rotate either projection, choose an occupied point, advance one call, inspect rival operations and export a vector drawing or the exact data. The controls drive a previously verified transition table. To execute the native programs use the replay below.

| Plate | Experiment to make | Independent check |
|---|---|---|
| 1 · 24-cell | Press Start, then U. Select the opposite point and compare its overlap. A projection of a polytope is a display of the additive quotient | [Orbit](orbit.py), [elimination and 576 overlaps](proof.py) |
| 2 · Live rails | Switch bank and walk through all 34 attempts including rollback. Watch both offsets | [Literal outputs](runs.json), [word minima](seek.py) |
| 3 · Cross term | Read the same point on both banks. Different tap formulas give the same triple. Try H, Z and U in succession | [Exact certificate](certificate.json), [native controls](controls) |
| 4 · Three lifts | Preserve, erase or reverse the first response. The old trits coincide | [Frame proof](Custody.md), [Lean order-six equivalence](formal/README.md) |
| 5 · Blind read | Change six steps to eight, including a zero-colour frame. Uniqueness of a signed point and of a whole frame differ | [Fixed words](walk.py), [comparison readers](anon.py), [decoder](read.py) |
| 6 · Wiring | Compare depth two in E and U. Inspect the two extra triples on U | [Static assignments](wire.py), [graphs](routing.py), [future refinement](feedback.py) |
| 7 · Tour | Choose a block. Its first eight calls identify the state at entry. The next block certifies the endpoint | [Tour and spoof](tour.py), [full generator](complete.py), [prices and digests](complete.json) |
| 8 · Drift | Hide the names, move to cut 17 and then show audited labels. Inspect cut 46 for full restoration | [Exact substitutions](drift.py), [E](controls/EDriftGraph.obl), [U](controls/UDriftGraph.obl) |

## The ninth experiment

[Open the 64 histories](seam.html) · [Proof and compiler](Continuity.md) · [Sheet](evidence/seam.pdf) · [Native costs](prices.json) · [Exact gluing](formal/Seam.lean)

Toggle the third switch. All local typed views survive. The joint reply at cut 16 changes, the opening-frame d becomes zero and the final grades are restored. Toggle the first switch as well. The parity at 17 recovers while the history differs. In the compiled replacement no internal switch is possible. The verified scope requires an observed actual contact and complete typed comparison at each step. This is an alternative to the bounded machine experiment in plate 7.

## Dependence and limits

~~~mermaid
flowchart TD
 A["Supplied E or U bank, actual operands and ordered calls"] --> B["54 cuts, trits and moving offsets"]
 B --> D["17 calls give the specified U on the whole menu"]
 D --> E["Live taps and one paid change return d"]
 E --> F["H, Z, U continuations give 12 response classes"]
 D --> G["24 oriented points"]
 J["Supply opposite cancellation and neutral three cycles"] --> K["Additive rank four, CU = I + H"]
 G --> K
 K --> L["Same skew root and nonreal ratio"]
 F --> M["Exact quadratic identity on the orbit"]
 L --> M
 B --> P["Complete anonymous 28-pair sweeps"]
 P --> Q["Six moves for the point, eight for the cut"]
 Q --> T["One continuous transition test"]
 S["Ordered actual replies, deterministic size bound"] --> T
 T --> V["Future behaviour up to one isomorphism"]
 V --> W["Common finite service with rollback"]
 M --> W
 Y["Hidden route or independent relabelling"] --> X["Restoration can hide wrong d"]
 Z["Signed contact covariance plus sign read"] --> R["Independent echo experiment"]
~~~

The arrow into the sweeps requires actual access and complete coverage. The signed echo is a separate conditional test. The scalar field describes a representation of calibrated returns. Neither a probability rule nor an operational tensor extension is used. The tested machine can be classical. The [projection in 46](../quantum/Calibration.md) requires an additional same-carrier connection to apply this ray to an unknown external transformation.

[Dictionary and foundation locations](../quantum/ATLAS.md) · [Actual algorithm §4.1](../quantum/peer/ALGORITHM.md#41-the-protocol) · [Exact pins](pins.tsv) · [Peer branch snapshot](heads.tsv) · [Origin 80](peer/Origin80.md) · [Origin 81](peer/Origin81.md)

| Original rules | Application in this experiment |
|---|---|
| D1–D3, F1–F4 | Supply the items, ordered bank and predicate. Form disagreement only from actual replies |
| F5–F8 | The three-colour plane and two radical directions are calculations in the supplied closed chart |
| D4–D7, F9–F11 | One nonlinear product gates the sign. The count recurrence charges its own products. Formal signed sums are additional operations |
| F12–F14 | Cases, observations, target, permitted words and costs change between panels. A cut, a triple, a ray and an event have different equality tests |
| F15–F17 | Force the answer on a joint attained fibre. Changing the route can leave two answers at one view |
| F18–F19 | Offer a contact and update the recipient. Signed crossing in the [echo](audit/README.md) needs its own premise |
| F20–F22 | Order, reversals and permitted continuations fix the observable quotient. Restored grades omit historical identities |

| Words | Executable or mathematical role |
|---|---|
| `model`, `port`, `line`, `case` | E/U installation, accessible slots, connection, joint alternative. Supplied |
| `word`, `bit`, `read`, `compare` | Ordered calls, verdict, actual tap access, evaluated pair. Access and delivery supplied |
| `other`, `change`, `branch`, `turn` | Disagreement, paid gating, conditional choice if offered, conditional F18 update. The main tape is fixed |
| `braid`, `produce`, `witness`, `compose` | Conditional signed interchange, computed code, separating bit, one roster for all continuations |
| `compile`, `enact`, `covers`, `force` | Emit the schedule, evaluate it in the interpreter, test fibre containment, determine the answer. No occurrence axiom |
| `switch`, `perp`, `cancel`, `derive` | Vary routing, find the radical of the four-slot restriction, test opposite cancellation, construct d |
| `reuse`, `reversible`, `build`, `encode` | Extend by any legal word, restore the live stock, install the external test, encode each count with two bits. The verifier retains evidence |
| `decide`, `perp_inf`, `prove`, `refute` | Classify the finite cases, identify permanent blindness of the ray service to a joint sign, prove the stated implication, reject wrong readings |

## Replay

Download the source archive from [releases](../releases/README.md), extract with hidden directories and run `bash REPLAY.sh` at its root. The release includes the locked Rust source, the repository stand-in core, vendored dependencies, pinned texts and twelve uncompressed literal programs in `complete-native/`. See `README.txt` for host tools. The scientific replay requires no Git checkout. Results are rebuilt in the printed temporary directory.

To replay in this source directory set B to the absolute path of that Rust release evaluator and run `bash verify.sh`. Optional `CHECK_REFS=1` also reads the original Git objects. In a checkout containing the source pins and cached Cargo dependencies, `bash package.sh /absolute/fresh.zip` exports the committed revision. [Build](build.py) and [browser replay](render.py) rebuild the visualization from the same evidence, run interaction and layout tests and compare the regenerated plate text. PDF binary timestamps can vary.

| Evidence | Scope |
|---|---|
| [Formal log](evidence/formal.log) | 66 declarations. Group calculation, additive implication in both directions and abstract gluing. No physical occurrence result |
| [Echo](evidence/audit.log) | Two native models, 14 individual reversals and 1,310,720 signed assignments audited |
| [Older c-ray test](native/README.md) · [Log](evidence/native.log) | 60 panels plus two cycles, 388 flipped judgments and 20 causal prefixes. Signed decoding across launches is external |
| [Main run](evidence/core.log) | 106 direct or anonymous models, four drift controls, two tour runs and two full receivers. 228 individual reversals in this group |
| [Link controls](evidence/joins.log) · [Bypasses](evidence/bypass.log) | Ten further native models and 20 reversals. Finite role classes, complete history counts, shortest paths, 30 local rewrites and 2,268 compiler trials |
| [Visual log](evidence/visual.log) | 48 layouts, both banks over 48 occupied inputs, drift, slider, keyboard and export checks. Additional 128 switch settings and six layouts |

Total 188 native model runs and 650 reversed judgments, apart from prefix checks. Operations within one compiled schedule are separately priced in [Custody](Custody.md). A reversed judgment is a negative control. Literal restoration is tested by executing the inverse calls.

# Continued reciprocity in the dormant writer preparation

The unchanged eleven-port carrier has no legal send. A generated profile acquires a new role when it is admitted as a twelfth port. Within that finite trial family, requiring the enlarged carrier to support at least one indefinite reciprocal F19 schedule forces an added occurrence. There are several ways to meet that requirement. In particular, the occurrence can supply a comparison witness for an existing pair and never act in the resulting schedule. Requiring every subsequent legal send to sustain the schedule gives a different verdict.

## Exact first-action census

The original comparison rows are `(790,781,3,2,1,512,1536,256,131,99,64)` in low-bit-first order. Closure under positive products reaches all 1,023 nonzero profiles. Eleven already have ports, leaving 1,012 generated profiles for one-port trials. The extension uses each profile's comparisons as its new row and column. Every old reading agrees across the trials. A local send requires a positive comparison, a leaf neighboring the receiver, and exactly one common neighbor of lower degree than the sender. An enacted send adds the source to the target over the binary profile space, updating all reciprocal comparisons. [Original preparation and guard](../../gamma-query-01a2913b/Report.md) · [Independent enumeration](analyze.py).

For a positively comparing pair with profiles (a,b), the ordered F19 factors cycle as ((a,b),(a+b,a),(b,a+b),(a,b)). After three physical sends the contents of the two fixed port slots swap. After six they return, and all carrier comparisons return with them. The check tests both initial orders at every step and uses the local guard anew. This proves indefinitely repeatable execution of the tested schedule. [F19](../../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md).

| Requirement after adding one profile | Number of profiles | Consequence |
|---|---:|---|
| Immediately support an indefinite pair | 1 | 576 supports (6 ↔ 9) |
| Open an indefinite pair that was absent, by some legal first send | 14 | Each uses (11 → 9) and opens (0 ↔ 1) |
| Open an absent indefinite pair by every legal first send, with at least one legal first send | 3 | 1856, 1859, 1984 |
| Reach a state with an indefinite pair by every legal first send, allowing that pair already to exist | 4 | The last three and 576 |
| Reach a state with an indefinite pair by some legal first send, allowing that pair already to exist | 15 | The fourteen writers and 576 |

The fourteen writers are 833, 834, 835, 960, 961, 962, 963, 1856, 1857, 1858, 1859, 1984, 1985 and 1986. Eleven have competing first actions that fail to open an indefinite pair in one step. Of the fourteen, six retain permission for an immediate writer inverse, and one gives an exclusive initial handoff. The competing first actions and the permissions after the qualifying send are recorded for every viable row. [Full case ledger](Cases.json).

Profile 576 is (p_5+p_{10}). Its comparison mask contains just ports 6 and 9. Adjoining it permits an indefinite old-port crossing without any writer action. Its initial legal menu is exactly (6 → 9) and (9 → 6). Both lead to reciprocal successors. Holding the generated expression and all old comparisons fixed, the same system with no separately admitted port has an empty menu. Thus the demand for an infinite continuation forces participation as an occurrence in this family, but enacted participation by that occurrence requires an additional condition. Among the fourteen profiles that **open** a new pair by one action, that condition holds and the action is forced. [Marker execution](MarkerTurns.obl).

## Indefinite schedules and legal branches

Every one of the fifteen successful profiles admits a finite legal path from its reciprocal entry to an empty menu. The shortest such paths range from two to six turns. Consequently none of those fifteen guarantees recurrence along every maximal legal trace. The same current carrier can have both a six-turn repeatable orbit and an admitted terminating continuation.

- At 576, the branch (9 → 6,0 → 6,0 → 8) terminates. Its two-turn prefix already removes all indefinitely repeatable pairs.
- At 1859, the menu immediately after (11 → 9) contains only (0 → 1,1 → 0). After (0 → 1), the legal (11 → 0) removes every indefinite pair and the legal (11 → 8) preserves (0 ↔ 1). Immediate exclusivity therefore fails to extend through the orbit. A terminating branch from the reciprocal entry is (1 → 0,11 → 8,1 → 0,11 → 9,9 → 8,9 → 0).

The one-send horizon matters. For example, 739 has no immediate reciprocal pair and no one-send reciprocal successor. Six legal preparation turns (11 → 0,11 → 1,7 → 0,7 → 1,11 → 6,5 → 6) reach a carrier supporting indefinite (0 ↔ 1). The arbitrary-length preparation family is left open. [Writer execution](WriterTurns.obl) · [Delayed execution](DelayedTurns.obl) · [Independent native guard circuits](OrbitGuards.obl).

## Exact repair of the immediate permission record

The fifteen reciprocal cases have fifteen distinct records of the initial legal menu and the menus after qualifying first actions, with the qualifying action named. Thus a decoder of that permission target needs fifteen attained labels, or at least four binary answers. The four comparisons of the generated profile to (p_0,p_1,p_7,p_{10}) attain the bound. Enumerating the four-coordinate choices among eleven named comparison bits gives this unique four-coordinate repair. Decode by the unique matching row and then evaluate the local guard. The same bits recover the entire continuation menu within this trial family because they recover the profile, and each future carrier update is determined by its enacted turn. These bits recover which trial was chosen. The indefinite-existence requirement leaves that choice free. [Permission ledger](Cases.json) · [Native three-bit ablations](PermissionLabels.obl).

The census and the terminal-path search use exact integer arithmetic. The native graph runs check physical turns for matched marker, writer and delayed examples. The native Boolean circuit checks all directed guard values at those recorded states and the fixed pair's reciprocal orbit criterion. Admission of a profile as a port is supplied in the model. Run `PYTHONDONTWRITEBYTECODE=1 python3.12 native.py` from this directory to regenerate and replay the artifacts. [Receipts](Native.log).

# OB-BANK-5 cards

Nothing was run. Statuses are the files' own. Column counts and graph decoding were done by reading the literal rows as text.

## 3-studies/exchange-and-witnesses/witness-29078
- **What the programs are:** 9 of the study's files. `Peer2, step3, Peer4, step5, Peer6` are one program over five graphs. `Restore0-3` are one program over four inputs. Form: `model`, `case`, `read`, `other`, `change`.
- **What is declared:** Each Peer/step file has 90 cases (the ordered pairs of 10 vertices) and 45 edge rows. Position 0 is the sender, position 1 the receiver. The rows decode with no mismatched bit to graphs g2, g3, g4, g5, g6 of `Relay.lean` (22, 23, 21, 23, 21 edges). Each Restore file has 1 case and 24 literal bits.
- **What is built:** Peer/step: 409 `other` and 262 `change` (paid). It adds up degrees in binary, then forms `enabled`: adjacent, the receiver touches a degree-one vertex, and exactly one common neighbour has lower degree. Then 8 flip bits say which contacts the receiver toggles. Restore: 7 `other` for the third deleted column, 1 for the I-J contact, 1 `change` for "H acts" (HD and JD), 1 `other` for JD afterwards.
- **What is judged:** Nothing. There is no `prove`, `refute`, `force`, `covers` or expected value. [001-011]
- **In Lean:** no Lean file on this list.
- **What result of the study this carries:** `Read.md`: "A sends to B if adjacent, B touches a degree-one vertex, and exactly one common neighbor has smaller degree than A." The Peer programs write this law as one expression but check nothing. Restore: "Restore3 performs the relevant reads." It does less than the surrounding claim: one column and one entry of C, no check.
- **What the programs show that the report does not say:** `Read.md` never mentions the Peer or step files. `Peer_i` equals `step_i` (and `Reborn_i`) byte for byte in text for i = 0, 1, 2, 4, 6. No contradiction found. Expressions were not evaluated, so agreement with `Relay.lean`'s moves is unchecked.
- **Not read:** step3, Peer4, step5, Peer6 were compared with Peer2 by script; differences lie only in edge-row lines 4-42.

## 3-studies/memory-and-records/history-control-29159
- **What the programs are:** `Control.lean` (80 lines). The `.obl` files are outside this list.
- **In Lean:** No import, `sorry` 0, `axiom` 0, `native_decide` 0. (1) `reachCover`: for any world, controller and permission, the output is allowed after every word if and only if there is a memory-world relation that holds at the start, forces an allowed output and survives every step. (2) `legalForever`: the two-bit Replay machine is always allowed. (3) `profileStepSafe`: storing the world and emitting `1 + x` is always allowed. (4) `lastRead`: the next output is `b + s(1+u)`. Proofs use `decide`. [012-014]
- **What result of the study this carries:** `README.md`: "The proof of profileStepSafe and lastRead checks the two algebraic claims for arbitrary histories and arbitrary codes respectively." Same.
- **What the program shows that the report does not say:** `profileStep` gives the same function as `world`, written another way. So (3) says the world's own `1 + x` is always permitted. Lines 1-58 are `Machine.lean` verbatim.
- **Not in Lean:** the gate counts, "changes the earlier choice only at 00", and the written proof that no finite autonomous machine works.

## 3-studies/memory-and-records/history-replay-29159
- **What the programs are:** `Machine.lean` (58 lines). The `Trace*.obl` files are outside this list.
- **In Lean:** No import, `sorry` 0, `axiom` 0, `native_decide` 0. `reachCover` (as above) and `legalForever`: from any of the 4 worlds and after any word, the machine `u' = v + s(u+v)`, `v' = u + s(1+v)` emits an allowed answer. The invariant: memory is not 11, and either the world is 00 or memory is the start code of that world. [015-016]
- **What result of the study this carries:** `README.md`: "Machine.lean incorporates the existing reachCover theorem and instantiates it with the actual Boolean equations." Same.
- **Less than the report:** Lean does not prove that three memory values or two bits are needed, that the two updates are reversible, or that histories AA/BA and BA/AB separate.

## 3-studies/otherness/force-return-29199
- **What the programs are:** 5 single-`model` files with host-made columns: `Action`, `Collision`, `Enact`, `Ends`, `Preserve`.
- **Declared and built:**
  - `Collision`: 2 cases, no paid step.
  - `Ends`: 2 cases (requirement off or on), family [4,7,9,22], 5 actions. OR is built from `other` and `change`.
  - `Preserve`: 4,346 families, 41 literal columns, 185 `other`, 115 `change`.
  - `Action`: 17,384 pointed cases, 13 literal columns, 9 `change`, 3 `other`.
  - `Enact`: 17,384 cases, 9 literal columns, 5 `change`, 1 `other`.
- **What is judged:**
  - `Collision` (5): shape 3296 leaves `must` free; shape does not cover `must`; shape plus one bit does; that bit forces banned (0) and must (1). [017]
  - `Ends` (8): five "must and forbidden never both"; the interaction record does not cover `must` for delay 4; it is free until the requirement forces it. [018]
  - `Preserve` (10, all force 0). [019-020]
  - `Action` (16): 7 force 0, 2 force "free", 4 `covers`, 3 refuted `covers`. [021-023]
  - `Enact` (7): 5 force 0, 1 `covers`, 1 refuted. [024-025]
- **Report:** `Read.md`. Same: `Collision` ("No zero-extra-bit decoder of this record can work"), `Enact` (final row: 1,306 grants, none forbidden, one per family), `Ends`.
- **What the programs show that the report does not say:**
  - `Preserve` judges no count (1,300 / 2 / 2,477 / 567). Six of its ten judgments are identities (`k and not k`). Only "undelayed covers implies each delay covers" (4) can fail. `Ends` has five such identities.
  - `Read.md` never names `Action.obl`. Its `must` has 830 ones, forbidden 2,490. That matches the stricter question ("all four originals ... forces 830 delays"); this link is my inference. There the shape record alone gives 834 grants, no forbidden one, one per family. Pairs give 481 forbidden grants, third-contact bits 51.
  - The report's table row "1,310 grants, 1 forbidden" is for the other target. No file here checks it.
- **Not read:** the middle of the long data lines (literal rows of 4,346 or 17,384 entries) in `Action`, `Enact`, `Preserve`. `Probe.lean`, `Pulse`, `Return` are not on this list.

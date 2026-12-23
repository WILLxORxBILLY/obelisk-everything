Note for all four parts. There are no `.obl` programs in this list. Every file is Lean 4 (Lean 4.36.0 per the reports). The Lean files model the exchange law directly: `change` is the XOR write (v_b becomes v_b xor v_a), `contact` or `positive` is the alternating binary comparison with rows 102,121,193,130,34,211,167,108, and `Obelisk.recovery_iff_constant_on_fibres` is the Lean form of the recovery test (what `covers` does in `.obl`). The Lean name `covers` is a different thing: it lists sets of three disjoint positive contacts (matchings). The 20 listed files hold only 10 distinct contents (checked by hash). Every file has 0 `sorry` and 0 `axiom`.

Distinct contents: compulsory Probe (27 theorems, imports Obelisk); dec18 Probe (13, Obelisk+Supply); order-gate Probe (18, Obelisk+Supply); exclusion Probe (26, Obelisk+Supply); witnesses Probe (31, Obelisk+Supply); origin Probe (22, Obelisk+Supply); supply Interference (10 theorems, 14 `native_decide`, imports Endogenous); cancellation Fixtures (no theorems, 17 `#eval`, imports Obelisk); cancellation Probe (32, Obelisk+Supply); capacity Probe (36, Obelisk).

## 3-studies/exchange-and-witnesses/admissible-operations/blocking
- **What the programs are:** 7 Lean files, all under `replay/`. None is a blocking program. Each is a byte-identical copy of a file of another study: compulsory Probe, dec18-synthesis Probe, order-gate Probe, exclusion Probe, witnesses Probe, origin Probe, supply Interference. The files that carry the blocking study itself (`blocking/Probe.lean`, `compiled/`) are not on my list.
- **What is declared:** the same eight-slot frame as the other studies: masks 1,2,4,10,16,32,68,128 at A.
- **What is built:** see the compulsory, cancellation and capacity parts; the same text.
- **What is judged:** only what those copies judge, for example no decoder reads the next command from the frame (order-gate, ids 011-013) and the supply collision (028-030). Nothing on blocking patterns.
- **In Lean:** 0 `sorry`, 0 `axiom`; 14 `native_decide` in the Interference copy only.
- **What result of the study this carries:** `blocking/RESULT.md` says copying has a blocking pattern that no charge can realize, and names `representation`, `makeShears`, `fromTable`, `sixRequired` and "38 new theorems". None of those names is in my 7 files. So the listed programs state none of the blocking result. The report says it used "local copies of the two earlier proofs"; these are those copies.
- **What the programs show that the report does not say:** nothing on this list.
- **Not read:** `blocking/Probe.lean`, `compiled/Capacity.lean`, `compiled/Generation.lean`, `replay/Probe.lean`, `replay/capacity/Probe.lean`. They exist in the folder but are not on the list.

## 3-studies/exchange-and-witnesses/admissible-operations/cancellation
- **What the programs are:** 3 Lean files. `Fixtures.lean` is the old definitions plus 17 `#eval` checks (evaluated, not proved). `Probe.lean` is the new proofs and imports Supply. `control/witnesses/Probe.lean` is a copy of the earlier "Where can the dual live?" probe (31 theorems).
- **What is declared:** a seven-slot start graph and finish graph (Fixtures); the eight-slot seed; matchings of the six slots left after two query slots are set aside (`even` = 0,2,4,5,6,7; `odd` = 1,3,4,5,6,7).
- **What is built:** Probe: a toggle identity (an exchange flips a block of two candidate matchings together), local one-bit control, a leaf-trimming rule (`fromA`, `fromB`, `trimmed`), and matchings `A`,`B` that alternate. No cost counting; the extra-bit cost is the recovery theorems.
- **What is judged:** about 12 recovery or impossibility claims, for example one extra comparison suffices and none less (`minimum`, `oneLinkRepair`) [035-037]; no fixed word of attempts trims blindly (`noBlindTrim`); every raw final contact is needed (`allEdgesRequired`). 6 are by kernel decision, the rest by case split. Fixtures judges 17 evaluations [032-034].
- **In Lean:** Probe has 32 theorems; Fixtures has none; imports Obelisk (and Supply for Probe).
- **What result of the study this carries:** `cancellation/RESULT.md` says cancellation of the last matching is possible, reversible and never compulsory, with 15 raw contacts all essential. The Lean states the local pieces and a general form of the 15-edge claim, but not the number 15 nor the size-bound, the rank argument, the 100,350-transition policy or the 10,935-input count. Less than the report.
- **What the programs show that the report does not say:** the report's sentence "32 new declarations" matches exactly. No contradiction found.
- **Not read:** the `witnesses/RESULT.md` beyond its first lines; the Python and logs.

## 3-studies/exchange-and-witnesses/admissible-operations/capacity
- **What the programs are:** 9 Lean files. `Probe.lean` is the study's own (36 theorems, imports only Obelisk). 8 under `replay/` are copies of other studies' probes (compulsory, dec18, order-gate, exclusion, witnesses, origin, supply).
- **What is declared:** any symmetric comparison `B` with false diagonal on a type `C`; a four-bit paired model; the eight-slot rows.
- **What is built:** a quartet test `live` (four rows nonzero and distinct), `scene`, `room`, `passes`, `shape`; a shear on rows and columns; `copy`; a four-slot fibre `badFibre`.
- **What is judged:** a passing quartet test is equivalent to `shape` (the new row is the old row or old row plus actor row) [038]; the span of rows is carried over by the shear in both directions [039]; copying fails [`copyFails`]; a genuinely new answer must be XOR (`creative`); two bits repair the loss (`lower`, `attain`); one probe separates the 64 and 81 branches [040]. Counted: 36 theorems, 10 by kernel decision.
- **In Lean:** hypotheses are named: symmetry, zero diagonal, a positive pair, `room`, plus for `creative`: completeness, separation, naturality, novelty, orbit.
- **What result of the study this carries:** `capacity/RESULT.md` ("When does an exchange conserve distinguishability?"). The program states the same theorem list the report names, and the "36 new theorem statements" count matches. The counts 28/35/1 of graphs, the 120 pairs and 112 trials are Python, not here.
- **What the programs show that the report does not say:** nothing extra; the proof of `characterization` needs `room`, which the report says only by "qualifying quartet".
- **Not read:** the other 8 files' reports (only their heads and the shared hash).

## 3-studies/exchange-and-witnesses/admissible-operations/compulsory
- **What the programs are:** 2 Lean files. `Probe.lean` (27 theorems, imports Obelisk) and `replay/dec18-synthesis/Probe.lean` (13, Obelisk+Supply).
- **What is declared:** frames A and E (masks 1,2,4,10,16,32,68 or 70,128); edges r=(1,6), u=(6,2), v=(6,7), c=(1,2), d=(6,3), f=(6,5).
- **What is built:** `step` (guarded exchange: fires only if the contact is positive), `run`, `legal`, `early`, `late`, a pentagon word [r,u,c,r,u]. No paid step; the extra bit is the recovery cost.
- **What is judged:** two legal orders reach two different frames and c turns each into the other [001]; the pentagon returns to A, both ways, through five distinct frames; at the return, direction cannot be read [002]; at A the six eligible writes leave no free successor [003]; v is silent in all six orders; no fixed common word separates early from late. In the dec18 file: the two histories share a signature and differ on a third test; one bit suffices; the 24-row parent class (13/10/1) [006-008].
- **In Lean:** 27 and 13 theorems; 0 `sorry`, `axiom`, `native_decide`.
- **What result of the study this carries:** `compulsory/RESULT.md` says "No in the supplied eight-participant system", and reports "27 kernel theorems". Same count. The program states the facts the report names (`noneNext`, `cyclePriority`); the numbers 128 subsets, 35 cases and the signed lift are not here.
- **What the programs show that the report does not say:** `cyclePriority` is only the arithmetic fact that three strict inequalities in a cycle are impossible.
- **Not read:** `dec18-synthesis/RESULT.md` beyond its first paragraph.

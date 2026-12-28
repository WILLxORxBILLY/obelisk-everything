# Report L-withheld-001

## What this pack is
Three Codex session files, recovered from the saved .js copies. Dates run from 2026-12-17 to 2026-12-20.
- Session 18, "P VS NP" (01a29159): the main body. 2026-12-20, about 02:48 to 12:48 UTC. Two answers (18.1.628 and 18.1.8197) follow requests that were hidden as [withheld].
- Session 20 (01a288cc): one answer from 2026-12-18 that reviews the P vs NP thread.
- Session 21, "P VS NP" (01a2847e): only Billy's requests, 2026-12-17 and 18. Mostly "ATTACK" commands.

All 67 claims are in `claims/L-withheld-001.jsonl`. The line field holds the message key.

## What it says the algorithm is and how it is used
- No one clean definition is given. The "Obelisk algorithm" is used as a working move. Take the otherness (difference) of a reading, then the otherness of that, and ask what survives and what it costs (L-withheld-001-019, -027, -036).
- Billy's own instructions to run it: "FORCIBLY USE OBELISK ALGORITHM TO DERIVE NEW MATHS, ELSE REDUCE OR FALSIFY OR GENERALIZE OR UNIFY" (-018). A routine: find what is reducible, compile and compose, use workarounds, never an empty turn, think in counterfactuals (-063). He also wants the work put in .obl and tied to the 32 words (-038).
- A stated closure loop (-019): begin with the constant and one Boolean reading, apply every permitted turn, add the new distinctions, repeat until nothing new appears. It yields three costs: what is recoverable, minimum memory, and the nonlinear cost to prepare.
- The December 20 answers run this loop on circuits and claim exact AND-gate counts: preparing all futures versus one decision (-021, -023), factored and graph-controlled cases (-026, -028), six-edge case 24 (-029), eighteen edges 72 (-033), a written universal m plus n proof (-035). The key invariant is that all selector differences on one path factor through the same state readings (-036).
- Orthogonality is read two ways. Finite observational orthogonality gives P and NP the same complement, so it cannot split them. The asymptotic version is the real test: P equals NP iff their asymptotic complements coincide (-052, -053). A formal equivalence for P not equal NP is stated through a sequence that every fixed polynomial observer eventually cannot see (-004, -005). Its required sequence is not shown to exist.
- The 32 words are tabulated in 18.1.7994 (-041). My count of the table is 32. The answer says no new word was added (see the table row for `switch`, `decide`, `perp_inf`). Words `other` and `change` build everything in the machine (-040).
- Memory is "which past distinctions must persist". The machine has three overlapping records, and the world alone does not fix them (-042). A deterministic seed with no random input can force unboundedly many distinguishable states (-046).

## What it adds, changes or corrects
Latest on this date is session 18, 2026-12-20.
- It corrects Gemini's handoff: the final Lean theorem does not prove all 14 profiles excluded; it counts a list after removing entries by hand (-001, -002, -007).
- Cycle 14's degree argument is wrong as stated (-006).
- The span alone does not fix scalar cost (-025). The earlier 1 plus 2L cost is not forced (-045).
- A counting method fails for three configurations, then is replaced by a directed count and then a rank invariant (-032, -033, -035).
- Recovery bridge: reference-bit loss and repair appear in several separate studies (-008, -009, -013). Orientation and entropy are separate (-011).
- Billy's Dec 12 question on the critical binary exponential is tied to 2 to the d minus 1 reports (-012). The same answer warns that this count is not a gate cost.
- Session 20 (Dec 18) adds the recursive cost-sensitive derivation, build/encode/decide requests, and two corrections: the polar-rank charge is false, and the rank-six folding proof missed a column (-054 to -058).
- Session 21: Billy asks about Obelisk's own algebra; the reply says it already has several and that the Boolean and Clifford algebras differ, so a cost-preserving translation needs proof (-065, -066).

## Contradictions and tensions
- 18.1.628 treats the orthogonality route and the circuit route as separate but equal. Later turns push the circuit route and call results "breakthroughs" (-029, -035). Each is flagged as linear in input size, so none separates P and NP (-037).
- 18.1.8197 says P vs NP is unresolved and declines an original hardness result. In the same minutes Billy asks to solve it (-050, -051).
- The proof status is repeated as written proof only. Lean covers lemmas, not whole arguments (-034). None of this was rechecked by me.
- Dec 18 quadratic-charge claim was false (-057) and the three-configuration collision inequalities could not force the saving (-032). Older "bounds" in these sessions need caution.
- Billy-pasted text at 21.1.7588 is AI-written in style; I marked it billy-pasted (-064).

## Not read or not settled
I read every line of the pack in order. I did not open the linked Lean, .obl or Python files, so none of the "Passed", "kernel checked" or count claims were checked. The withheld request texts themselves are not in this pack. The 32-word count is mine from the table. The answer in 18.1.8185 relies on three helper agents whose output is not here.

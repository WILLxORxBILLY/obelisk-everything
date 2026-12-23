# OB-WITN-1 cards

Nothing was run. Ids are short for OB-WITN-1-NNN. Table comparisons below were made by reading the files as text.

## 3-studies/exchange-and-witnesses/seed-return-29159
- **What the programs are:** one Lean file, `Oscillator.lean`. No `.obl`.
- **What is declared:** states (n,k) of natural numbers, two symbols A and B, one step rule. [001]
- **What is built / judged:** none in `.obl`.
- **In Lean:** six theorems, no hypotheses beyond those named. Running a+b steps composes; counting down works for t ≤ k; every (n,n) is reached from (0,0); from (n,n) the first B is at offset n; so different diagonals have different futures. [002, 003] 0 sorry, 0 axiom, 0 native_decide. Imports Std.
- **What result this carries:** the folder has no report. The prose is in `history-control-29159/README.md`: "The standalone proof checks reachability and pairwise future separation." Same.
- **Not in the file:** the README's "at least ceil(log2 N) bits", "no finite machine", and the mod-4 permission impossibility are written arguments only.
- **Not read:** nothing.

## 3-studies/exchange-and-witnesses/witness-29078
- **What the programs are:** 20 listed `.obl`, 5 listed Lean. Cases-and-reads form with `derive`, `build`, `covers`. `Local.lean` certifies `Local.obl`; `Trace.lean` certifies `Trace.obl`.
- **What is declared:** 1 case (Act, Only, Enact), 4 (Local, Trace, Derive0, Learn), 7 attained steps (Compile, Shared), 256 rewirings (Domain, AllDirect).
- **What is built:** `Act`: go = de and not df, then go AND each of 9 edge bits (H's send). [014-016] `Enact`: 14 flip formulas pasted unshared, 38 `change` each; inputs are the codes of steps 0-6 of the report's table. [021-023] `Shared`: the same 14 with one `change`. [029] `Only`/`AllDirect`: go = H qualifies, extra = go AND bg. [017, 027, 028] `Domain`: 24 given columns, one `change`. [020]
- **What is judged:** Compile 14 `prove derive`. [018] Derive0, Learn, Trace: each 1 prove derive, 2 refute derive, refute build 0, prove build 1 (15 in all). [019, 024, 030] Local: 2 refute covers, refute build 0, prove build 1. [025, 026] Act, Enact, Only, AllDirect, Domain, Shared: no judgments.
- **In Lean:** `Relay`: 7 step theorems (unique sender, exact next graph, step 6 returns to graph 3) and `indist` (same first seven vertices, H ready only later). [006-008] `Carry`: 4 theorems; XOR difference kept; two laps cancel; five codes succeed each other; any backward-faithful readout merges F and I. [009, 010] `Local` 4 theorems, `Trace` 5, matching their `.obl`. [004, 005, 011, 012] `check.lean`: definitions only, no theorem. [013] 0 sorry/axiom/native_decide. Relay and Carry import Std; Local and Trace import ForceDictionary, StandardComplexity.
- **Report (`Read.md`):** "Trace.obl derives BE ⊕ change(EG,BE)". Same. `Relay`/`Carry` state what it claims.
- **Programs less than report:** no listed file judges that `Shared` equals the `Compile` tables, that the 14 flips need a product (Read argues by parity), that the 256-row encoding is injective, or links `Carry.next` to the graphs. No contradiction found.
- **Not read:** long columns in Domain and AllDirect (counted by script). Unlisted siblings (Act2,4-6, Enact6-7, Only4-6, Peer, Reborn, step, Restore) not studied. `FinalTrace.lean` is byte-identical to `Trace.lean`.

## 3-studies/memory-and-records/history-control-29159
- **What the programs are:** 27 listed `.obl`: Profile0-5, Replay0-5, Terminal1-5, ten Seed parts. Controller series extend one wiring; Seed parts of one width share it.
- **What is declared:** controllers: x, y, selectors s0.., unit; 2^(L+2) cases, 4 to 128. Seed cells: all pairs 0≤k≤n<2^w, w=1..5: 3, 10, 36, 136, 528 cases (checked complete).
- **What is built:** `other` and `change` circuits. Paid steps at horizon L: Profile 2L [031], Replay 1+2L [033], Terminal 2L [035, 036]. Seed cell: 3w. [037]
- **What is judged:** only `prove force(unit,1,other(wire,table),0)`: wire equals a literal table. 172 judgments: Profile 21, Replay 33, Terminal (1-5) 20, Seed 98. [032, 034, 038-057]
- **In Lean:** `Control.lean` is not on my list (read anyway: cover theorem plus `legalForever`, `profileStepSafe`, `lastRead`).
- **Report (`README.md`):** gate counts match the files. "preserves all old actions": Replay and Terminal output tables are identical. Profile "changes the earlier choice only at 00": its tables differ from Terminal only in rows with x=y=0. Same.
- **Programs show, report does not:** every Seed cell's first borrow is `change(g1,unit)`, a paid AND with constant 1. [037] So 3w−1 products would do; the 256-tick AND totals (3836, 2816) each include 256 such products. The `.obl` files never judge permission legality itself; that rests on Lean.
- **Not read:** long columns in the larger files (compared by script).

## 3-studies/memory-and-records/history-replay-29159
- **What the programs are:** Trace0-5, one growing wiring, 0 to 5 turns.
- **What is declared:** x, y, s0.., unit; 4 to 128 cases.
- **What is built:** v=xy, u=x+v; each turn two `change`. 1+2L paid steps. [058, 059]
- **What is judged:** u, v and report b at every time, by `force`: 3(L+1) each, 63 in all. [058-063]
- **In Lean:** `Machine.lean` not listed (read anyway: `reachCover`, `legalForever`).
- **Report (`README.md`):** "1 AND and 3 XOR initially, then 2 AND and 5 XOR ... per tick". Same. Its b tables equal Replay's and Terminal's; its final u, v equal Replay's.
- **Not read:** long judgment columns (compared by script).

## 3-studies/whole-picture-and-reviews/concord-29159
- **What the programs are:** 11 local `.obl`, 1 listed strict `.obl`, 6 Lean. Two forms: cases-and-reads; and port/compare/turn/compile/reversible/compose/reuse (Policy, Profile, Partial).
- **What is declared:** cases: Observe 2; Hyperedge 3; Orientation, Permission, Policy, Profile, Switch 4; History 6; Partial 6 lines; Signs 8; Conjugate, Lift 64.
- **What is built and judged** (99 local judgments, as the README says): Conjugate 4 (turn conjugation; also T_a twice is identity) [074, 075]; History 8 [076]; Hyperedge 11 [077, 078]; Observe 8 (only the eightfold product sees the bit) [079, 080]; Orientation 20 [081, 082]; Partial 7 [083]; Permission 7 [084]; Policy 16 (permission vector costs one `change`, legal choice zero; four future classes) [085-087]; Profile 8 (three classes) [088]; Signs 6 [089]; Switch 4 [090]. Lift: 1, H XOR table forced 0, 7 `change`. [091, 092]
- **In Lean:** `Cover`: history machine safe on all words iff a closed cover exists. [064] `Exact`: budget 0 impossible, 1 suffices, emitted claim false, four force values, safe selection iff each fibre has a common action (uses Classical.choose). [065-067] Certificates: Orientation 23 theorems, Profile 12, Partial 8, Switch 4; import ForceDictionary, StandardComplexity. [068-073] No sorry, axiom or native_decide in any.
- **Report (`README.md`):** "Its generated theorem changes the width-one budget-zero rejection into a budget-one rejection." Confirmed. [068]
- **Programs show, report does not:** the `Partial.cert.lean` theorem for `refute compose(bc, ab)` is only `(2 : Nat) ≠ 0`. [069] It names the mismatched ports but no line or composition. `History.obl` judges legality and memory-only dependence, not that turns keep the six pairs closed; "2 states cannot" is not in `.obl`. Conjugate's involution check is unmentioned.
- **Lift:** `pnp-ceiling/README.md` pads f into H with MC(H) ≤ MC(f)+n+1; Lift has 7 = 2+5 products. The original `pnp-ceiling/Lift.obl` uses `covers`, which would also accept the complement; this strict copy uses `force`.
- **Not read:** the other 72 strict files (not listed).

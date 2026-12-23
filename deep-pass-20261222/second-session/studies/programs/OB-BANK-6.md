# OB-BANK-6: exact source files of the BANK package

Agent-written. Nothing was run. Statuses are the files' own. Record ids below are OB-BANK-6-NNN.

## 3-studies/otherness/force-return-29199
- **What the programs are:** Two in this list: `Pulse.obl` (804 lines) and `Return.obl` (LARGE, 406 lines, 571 KB). Form: `model / case / read / prove`. The report says columns and wiring are host-made.
- **What is declared:** Pulse: 2 cases (delay 104, delay 127); 8 literal columns; four seed columns all 1. Return: 4,346 cases; 41 literal columns (`unit`, `p0` to `p39`: 5 actions, 2 cycle phases, 4 seeds).
- **What is built:** Pulse: 391 `change` lines and 349 `other` calls wire three generations. Only 9 `change` lines feed the judgments (26 reads in all). The delay-104 arm is `change(delay104,zero)`. Return: per action, "all four seeds return in some phase" and "in both phases", then must, forbid, free. 146 of 156 `change` lines feed judgments; `free` is never judged.
- **What is judged:** Pulse, 3 `prove force`: pulse equals `change(step2x16,step2x121)`; forced 0 on delay 104; forced 1 on delay 127 [001, 002]. Return, 14 `prove force` and 2 `refute covers`: must and forbid never coexist (10); in the some-phase test, a working delay 1 to 4 implies no-delay works or that delay is mandatory (4); the two feasibility columns do not determine each other (2) [003 to 005].
- **In Lean:** none in this list.
- **What result this carries:** `Read.md`. "Pulse.obl computes all three steps on both alternatives, with the verified relational table compiled into the wiring": the program states less for 104. It does not derive that no parent pair makes 104. "Return.obl tests two stricter questions", with counts 830 / 1,380 / 2,136 and 652 / 16 / 818 / 2,860: the program states less. No judgment states a count. Each group of totals sums to 4,346; not recomputed.
- **What the programs show that the report does not say:** Return judges, for the stricter test, that at most one delay works when no-delay fails [004]. It does not judge that no-delay working implies all delays work. No contradiction found.
- **Not read:** Return's long lines were cut; values counted, not read.

## 3-studies/otherness/interference-29078
- **What the programs are:** `Grade.lean`, `Quotient.lean`. No `.obl` file on this list.
- **What is declared:** 8 write masks and 8 duals, as numbers.
- **In Lean:** Grade, 3 theorems: identity pairing of masks and duals; 245 is the only odd functional among 256 [006]; a general integer entry identity for anticommuting with the grade [007]. Quotient, 4 theorems: transport along walks; `forced`; `factor` (f(x) = f(p x) when u is injective and p is idempotent and reached in n steps) [008]; `t^10 = t^6` gives an idempotent `t^8` [009]. Both import only `Std`. 0 `sorry`, 0 `axiom`, 0 `native_decide`.
- **What result this carries:** `Read.md`. "Lean checks the inverse table and that exactly one linear functional is odd on every mask": same. "[Lean proof](Quotient.lean) verifies this general implication": same. "Therefore T^8 is idempotent": Lean states it for a self-map of a type. "Arbitrary complex entries" is proved in prose; Lean has integers, as the report says.
- **What Lean does not state:** that the masks are the enabled writes, the 512 edges, or that p itself advances injectively (so the "finest" claim is not in Lean; the report cites `verify.py`).
- **Not read:** the `.obl` files of the folder (not on this list).

## 3-studies/whole-picture-and-reviews/concord-29078
- **What the programs are:** 5 Lean files. `Proof.lean` is the generated certificate with a false row. `Checked.lean` is the certificate without that row. `Corrected.lean` is `Proof.lean` with the row replaced. `Budget.lean` is that row alone. `Exact.lean` is independent.
- **What is declared:** 4 cases (00, 01, 10, 11).
- **In Lean:** Proof 21, Checked 20, Corrected 21 theorems: force values, one derive collision and one formula, a zero-product refutation of joint, circuit outputs, two `covers`. These three import `ForceDictionary`, `StandardComplexity`. Budget 1 theorem [010]; Exact 4 [014, 015]; no imports. All five: 0 `sorry`, 0 `axiom`, 0 `native_decide`. The false row is `og_one_gate_feasible_13 = false` [016]; by reading, gate x AND y is in the search, so it cannot hold. The replacement says width 1 at zero products is impossible [012, 013].
- **What result this carries:** `Read.md`: "[Proof.lean, rejected line 132](Proof.lean#L132) asserts a false proposition": same. "Corrected.lean replaces the faulty generated obligation": same. "At least N tests are necessary": Lean states less (only N = 4, only "at most one deletion per test" [015]).
- **What the files show that the report does not say:** The positive `encode` theorems also drop width and budget. They state only `Covers` of a given table [011]. Zero cost is visible only in neighbouring circuit definitions, and no theorem ties those outputs to the panel table. So the local fix repairs the negative row only.
- **Also:** `concordance-29199/Audit.lean` is byte-identical to this `Proof.lean` (compared).
- **Not read:** the folder's `.obl` files are not on this list (I looked at four of them to match certificate rows).

## 3-studies/whole-picture-and-reviews/concordance-29199
- **What the programs are:** one Lean file, `Selection.lean`.
- **In Lean:** 4 theorems, no imports, 0 `sorry` / `axiom` / `native_decide`. `least`: a record-reading rule that grants all of M grants everything with a record equal to one in M. `policy`: such a legal rule exists iff that saturation is legal [017, 018]. `conflicts`: legality means no forbidden record matches M, and two same-family positions matching M are equal. `refinement`: a finer record gives a smaller saturation.
- **What result this carries:** `Read.md`, "Least grant theorem. A local rule exists iff C_b(M) avoids F and contains at most one candidate in each family": same. Lean is more general (any types, not four candidates) and the rule is a proposition, not a computed Boolean. M and F are premises.
- **Not read:** the other files of the folder.

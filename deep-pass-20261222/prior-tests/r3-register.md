# r3-register: Billy's register, D1 to F22

Agent-written, 2026-12-23. Quotes are in `r3-register.jsonl` (`r3-register-NNN`, shown here as numbers). "My reading" marks inference.

## Findings first

1. **All 29 items carry one status: `supplied`, with `lean: []` and `tests: []`.** "Derived" below is what the item's own text claims, inside its assumptions. Many texts report brute-force checks ("session cell N", shown as c3, c5 and so on). No test is attached.
2. **Nothing in D1 to F22 is dropped by the newest work.** Only F23 and F24 are withdrawn, and F24's quantity is back in the built language (60).
3. **The newest work changes or narrows the use of a few items:** F18 (a uniqueness argument added), F19 (a positive guard added), F21/F22 (permission and refusal go into the view), and D7's `recover` (renamed in the 32-word language).
4. **The register disagrees with itself in one place that matters.** D5 says constant 1 is available. F4 and F17 say it is an extra assumption (9, 20, 42).

## The table

"Built from" is my reading unless the text names it. "Earlier" means the evidence name in `status.yaml`. Dates: in place by Dec 18.

### Decisions (D)

| Item and title | Plain meaning | Key law, copied | Built from | Text status; earlier evidence | Dec 20-23 |
|---|---|---|---|---|---|
| D1 One kind of expression: the query | Everything is a yes/no question | `q : X \rightarrow \{0,1\}` | start | given; none | uses |
| D2 One recursive constructor: otherness | Ask whether two queries disagree | `\operatorname{other}(p,q)(x) = p(x) \oplus q(x)`; `other(p,p)` is constant 0 | D1 | given; `Terms.only_bit` | uses as `other` |
| D3 The complete grammar | Only `input` and `other` | `query := input \| other(query, query)` | D1, D2 | given; none | extended by D5 |
| D4 One preservation rule | What is kept must still fix the answer | `R(x)=R(y)\implies q(x)=q(y)` | D1 | given; c3; `recovery_iff_constant_on_fibres` | uses, as the core |
| D5 One additional operation for nonlinear computation | Add AND; it is the paid step | `\operatorname{change}(p,q)(x) = p(x)\,q(x)` | D1, D2 | given; c5, c7; `crossing_eq_and` | uses; repeats the constant-1 limit (66) |
| D6 What gets removed | Charge, turn, crossing, state and so on are not primitives | "Neither is a consequence of static comparison alone." | D1-D5 | given; owes derivations | uses |
| D7 The resulting language | Grammar plus one outside test | `recover(record, query)` | D3-D6 | given; none | grammar kept; word `recover` retired in the build (61) |

### Foundation, objects, computation (F1-F11)

| Item and title | Plain meaning | Key law, copied | Built from | Text status; earlier evidence | Dec 20-23 |
|---|---|---|---|---|---|
| F1 Existence | There are items | "Items have no required internal representation" | start | given; none | uses |
| F2 Otherness | A comparison of two items | `D(a,a) = 0`; `D(a,b) = D(b,a)`; `∃a,b: D(a,b) = 1` | F1 | assumed (17); `Terms.only_bit` | uses; still assumed (57, 58) |
| F3 The query | Fix one item; ask about others | `q_a(x) = D(a, x)` | F2, D1 | definition; none | uses |
| F4 Recursion | Compare queries without limit | `[p, q](x) = p(x) ⊕ q(x)` | F3, D2 | given; consequences c11; none | uses |
| F5 The four distinctions | One positive pair gives is, isn't, both, neither | profiles `A` 01, `B` 10, `[A,B]` 11, `[A,A]` 00 | F2-F4 | derived, names need a frame; c13; `Cell.all_four` | uses |
| F6 Neutrality | Comparing a thing with itself is silent | `0 = [p,p]` | F4 | derived; none | not named in newest Drive text; editions cite F5-F8 |
| F7 Fusion | Combining is disagreement; profiles form a space | `V = \operatorname{span}_{\mathbb F_2}\{D(a,-) : a \in U\}` | F4, F6 | derived; c11; `verify.py` census | uses |
| F8 Comparison between generated queries | Extend comparison to built queries | `B(Σ r(a_i), Σ r(b_j)) = ⊕ D(a_i, b_j)`; `B(u,u) = 0` | F2, F7 | derived by extension; c17; `Terms`, `Cell.pairing` | uses heavily |
| F9 The nonlinear operation: change | AND needs a controlled resource | `change(p,q)(x) = p(x)·q(x)`; `B(pA, qZ) = pq` | F8, D5 | assumes R1; c19; `crossing_eq_and` | uses |
| F10 Ordinary logic emerges | The usual gates, with their cost | `OR` = `[[x,y],x*y]` | F4, F9, constant 1 | derived; c20; none | uses |
| F11 A program | Named steps; a shared result is paid once | cost = number of distinct `*` nodes | F9, F10 | definition; c20; none | uses (adder tests) |

Exact F8 display line: `B\Big(\sum_i r(a_i), \sum_j r(b_j)\Big) = \bigoplus_{i,j} D(a_i, b_j)`.

### Formulations, Force, execution (F12-F22)

| Item and title | Plain meaning | Key law, copied | Built from | Text status; earlier evidence | Dec 20-23 |
|---|---|---|---|---|---|
| F12 Formulation | State the problem before claiming a result | `𝓕 = (X, S, T, 𝒜, C)` | F1-F11 | definition; none | uses; a sixth field `E` is proposed |
| F13 Derivation | Same answer can have a different build history | `[[a,b],b]      // same profile as a: (a+b)+b = a` | F11, F12 | definition; c22; none | uses |
| F14 Equivalence | Six kinds of "equal" | "A compiler must establish the equality required by the formulation" | F13 | definition; none | uses |
| F15 The preservation principle | Every needed difference survives in the record | `R \vdash q \iff \forall x,y,\; R(x)=R(y) \Rightarrow q(x)=q(y)` | D4 | definition, general outcomes; c27; `recovery_iff_constant_on_fibres` | uses, central |
| F16 Force | Given one record value: none, 0, 1, or open | `R=r \Vdash q=y \iff F_r \neq \varnothing \wedge \forall x\in F_r,\ q(x)=y` | F15 | derived; charge translation only proposed; c30 | uses, central |
| F17 Derivability | Determined means buildable | `S \vdash_{\mathrm{derive}} q \iff q \in S^{\perp\perp}` | F9, F15 | theorem needing constants; c33; `LogicOfSigns.completeness` | uses |
| F18 The turn | If two compare positively, one adds itself to the other | `T_a(x) = x + B(a,x)\,a`; `T_a² = I`; `B(T_a x, T_a y) = B(x, y)` | F8 | derived transformation, not a law; c35; `universal_symplectic_transvection_ybe` | uses; adds uniqueness (56) |
| F19 The crossing | Swap order while keeping the total effect | `T_a T_x = T_{T_a(x)} T_a` | F18 | derived rewrite; running it needs admission; c37 | changes: positive guard (63, 64) |
| F20 Trace | History is an ordered list of acts | `h = a₁a₂⋯aₙ`; `h' = ha` | admitted actions (A1) | definition; none | uses |
| F21 Trace becomes a query | A history is what future requests would see | `h \sim h' \iff \forall t,\ Q_h(t) = Q_{h'}(t)` | F20, F15, a supplied `view` | derived (Myhill-Nerode); c39; `memory_iff` and others | refines: view includes refusal (65) |
| F22 State emerges | State is histories with the same futures | `\mathrm{State} = \mathrm{Trace}/\!\sim`; `Q_{ha}(t) = Q_h(at)` | F21 | derived; converse open; c39 | uses; weak converse claimed (67) |

### Rolled back, and the admissions

| Item | Plain meaning | Key law | Status | Dec 20-23 |
|---|---|---|---|---|
| F23 Memory is state | Memory is retained outputs; the smallest is state | `R(h) = (q_1(h), \ldots, q_k(h))`; must be update-closed | withdrawn Dec 18 (52-54) | stays withdrawn (59); update closure is used under `reuse` (my reading) |
| F24 Minimum memory | How many bits are needed | `M = \lceil \log_2 N \rceil`; `K = \max_r \lvert q(R^{-1}(r)) \rvert` | withdrawn (55) | built `covers` returns `⌈log₂ m⌉` (60) |
| A1 Execution law (D7) | What can happen | must be a function of record and interaction | not admitted | form of F18 argued; occurrence not derived |
| A2 Selection mechanism (D7) | Which permitted act happens | total function of the record, fixed tie-break | not admitted | who acts is settled; next act open |

A settlement record says an AI reply named "A1" and "A2" (68). The need for a law and a selector is in the D6 amendment.

## Every law and invariant, in one list

**Comparison (F2 onward)**
1. Self-silence: `D(a,a) = 0`; lifts to `B(u,u) = 0`; for any anchor set, `tᵀDt = 0`.
2. Reciprocity: `D(a,b) = D(b,a)`.
3. Witnessed distinction: some pair has `D = 1`.
4. `B` is bilinear and non-degenerate on profiles. Rank is even and at least 2; `|V| = 2^r`.

**Algebra (D2, D5, F7)**

5. `other`: commutative, associative, self-cancelling, identity 0.
6. `change`: commutative, associative, idempotent, distributes over `other`, `change(p,0) = 0`.
7. Without constant 1, every expression is 0 where all inputs are 0.

**Preservation, Force, proof (D4, F15-F17)**

8. `R ⊢ q` iff `q` is constant on each record class.
9. Closure: preserved queries stay preserved under `other` and `change`; tuples and post-processing too.
10. Force: infeasible, forced false, forced true, undetermined. Unknown belongs to the checker.
11. Determination equals finite derivability (finite cases, finite readings, constant 1, R1).

**Minimality**

12. The coarsest sufficient record is the split by the answers (D4, F15).
13. State is the smallest deterministic machine for the futures (F21, F22).
14. Cost: `other` free, `change` 1, each distinct node once. No claim of fewest changes in general (F17).

**Turn and crossing**

15. `T_a² = I`; `T_a` linear; `B` preserved; three turns on the charge plane give all six permutations.
16. Crossing identity; braid relation `σ₁σ₂σ₁ = σ₂σ₁σ₂`.

**Trace**

17. Traces form a free monoid. Equivalent traces stay equivalent when extended. `[h]·a = [ha]`.

**Determinism and honesty of rewrites**

18. Finite trees, total evaluation.
19. A law has no unspecified choice; selection is total with a fixed tie-break; randomness only as a recorded seed.
20. Canonical equality, no floating point; canonical counterexample (least pair).
21. Single assignment, acyclic names; textual order for traces.
22. No silent rewriting; a replacement needs the required equality.
23. Unknown is measured in deterministic units, never wall-clock time.

The unified edition also lists 18 numbered "Invariants" tests (scope, grounding, availability, closure, preservation, equality, cost, determinacy, witness, admission, viability, causality, identity, history, disclosure, continuation, proof fidelity, uncertainty). These are its proposals, not register items.

## How this connects (my reading)

- **One spine.** F2 to F8 build the objects. D4, F15, F16, F17 are one test seen four ways. F18, F19 give reversible moves. F20 to F22 turn that same test onto histories. The open gap sits exactly between F19 and F20: algebra gives moves; a trace needs moves that were admitted and chosen.
- **Self-silence does double work.** It makes "nothing is other than itself" and it makes the turn undo itself. F18 says so.
- **The guard matters.** Unguarded F19 swaps silent neighbours. The newest exact memory theorem is for the guarded law, so it is not a theorem about F19 as written (63, 64).
- **Two different "fours".** F5's four profiles and F16's four statuses use the same bit strings for different things. F16 itself says the names must not be identified.
- **Still owed from D6.** No item discharges Charge, Graph or Quantum operations. F5 to F8, F16, F18, F19 and F21 discharge the other owed derivations, under assumptions.

## For the write-up

Version 15 should say: (a) every register item is `supplied` with no Lean or tests attached, though earlier Lean names are listed; (b) constant 1 is contested inside the register; (c) the newest memory result uses a guarded F19; (d) F21/F22 are now used with refusal inside the view.

## What I could not check

- No proof or program was run.
- `tools/gen_status.py` is not in the collection, so what `supplied` formally means is not confirmed.
- I did not check each earlier theorem against its item. A name search found some in the collection, not the `Comp13.universal_*` names.
- "Not named" rests on a search of the newest Drive text, the Dec 20 conversation and editions. It is not proof of non-use.
- Drive studies in the recursive addendum have no date of their own.
- I read the newest Drive package by keyword, not in full.

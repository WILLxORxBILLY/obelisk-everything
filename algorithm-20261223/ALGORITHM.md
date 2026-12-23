# The Obelisk algorithm: every dimension, how it is invoked, what it did, how to run it

Agent-written, 2026-12-23, for Billy. One document in four parts, plus templates in this folder.

**How to read the evidence.** Ids in backticks (`Q35`, `ov-fork-005`, `r3-cost-024`) are checked claims in `deep-pass-20261222/`. Each holds an exact quote, a file, a line and a date. "Q" numbers are `WRITE-UP-Q…` in `deep-pass-20261222/claims/WRITE-UP.jsonl`. The table "Sources" at the end gives the file, line and date for every id used here. Where I quote a file directly, the path is given in place. `zip!member` means a file inside a zip. `drive:` means a file on Billy's Drive that is not in this repo; its quote comes from the deep-pass claims.

**Status words.** "Lean-checked" and "proved" mean that the source says so. I re-ran no Lean and no program from the collection. "My check" means my own program, `checks/algorithm_check.py`, written from the source text and run here (output in `checks/algorithm_check.log`; 13 of 13 pass). "My reading" marks my own interpretation.

**Order.** Newest material counts most. Material from before about 2026-11-26 is early. Who wrote a text gives it no weight by itself.

---

## In one page

The centre is one judgment. Fix the admissible cases, what is kept of each case (the record), and the answer that is required. If two cases have the same record and need different answers, the answer is not forced, and that pair is the result. If there is no such pair, the answer is forced, and a decoder exists. In Lean:

```lean
theorem recovery_iff_constant_on_fibres (read : X → Y) (target : X → Z) :
    (∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x) ↔
    (∀ x x', read x = read x' → target x = target x')
```

(`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core/Obelisk/Recovery.lean`, carried from v5 "Proofs unchanged", `Q15`, `Q16`.) In plain words: a decoder exists exactly when equal records always come with equal answers.

On Dec 13 a session said the complexity question "is about **one procedure that reads both outcomes**" (`Q129`). Billy, 19:10 UTC: "ALGORITHM IS THAT PROCEDURE" (`Q130`). The same day he asked for it "in its entirety" with "the quantum, memory, composition and dynamics machinery" (`Q127`), and again: "i said in its entirety." (`Q128`).

So the algorithm has a centre and a whole:

| Dimension | What it is | Where it lives |
|---|---|---|
| Judgment | equal records force equal answers | D4, F15, `covers`, the Lean theorem |
| Force | the judgment on one record value: Is, Isn't, Both, Neither; Unknown if the check ran out | F16, `force` |
| Certificate | a formula when it passes, the least colliding pair when it fails | F17, `derive`, `prove`, `refute` |
| Minimum repair | the least added distinction that resolves a collision (three different measures exist) | F24 (rolled back), `covers` width, Core `finite` probes |
| Stripping | name what was supplied; remove each premise and retest | F12, D7, `CANON.md` |
| Histories and futures | state is the histories with the same futures; memory is what futures can still expose | F20 to F22, `compile`, `reuse` |
| Composition | run the test again after things are put together | Dec 18 step 6, `compose`, `reuse` |
| Cost | `other` free, `change` paid; reading Force on compact inputs decides SAT | D5, F11, `build`, `encode`, `switch` |
| Geometry and quantum | the comparison form is the commutation form of signed words; the cone is a chart of the test | F8, F18, Core `Sign.swift` |
| Limit | it does not choose the question and does not choose the next step | D6 amendment, A1, A2, `Q13` |

Why it works, in one line (my reading, tested in section 1.12): the claimed "two mathematical structures" behind its results are one. The commutation form is the record that otherness supplies, and the "radical index" is the number of fibres of that record. Everything the algorithm proved is the fibre test applied to a record that someone stated exactly.

---

# Part 1. Every dimension of the algorithm

## 1.1 The judgment

**The register's form.** D4: "What distinctions must survive?" with the boxed rule `R(x)=R(y) ⟹ q(x)=q(y)`, and "`R` is what survives; `q` is what must remain determinable." (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D4/text.md`, by Dec 18). F15 makes it general for any answer type: `R ⊢ q ⟺ ∀x,y, R(x)=R(y) ⇒ q(x)=q(y)`, "Every distinction required by the outcome must survive in the record." (`spec/F15/text.md`). D7 keeps it outside the grammar as `recover(record, query)` (`Q18`, `Q89`).

**The built form.** The 32-word dictionary does the test with `covers`: "Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$." (`fundamental-9d56c052/DICTIONARY.md`, word 19). The parser retires `recover`: "unified under 'covers(W, q)' and 'force(W, w, q)'" (`Q68`).

**Earliest named form.** Dec 12 glossary: "The verifier used here tests whether a requested answer is constant on each class of cases with the same available record." (`Q1`). Dec 13, a session told to use only the algorithm: "If two cases share a record and require different answers, that record is insufficient." (`Q2`).

**Why the judgment is cheap and the work is not** (my reading). The Lean proof is ten lines. The judgment is decided "by one grouping pass" on finite cases (`spec/F15/text.md`). The work is in stating the cases, the record and the answer exactly. That is why the algorithm is mostly a discipline of formulation (section 1.5).

**Properties the register checked by brute force** (finite checks, "session cells"; `spec/D4`, `spec/F15`):
- Closed under construction: if `R ⊢ p` and `R ⊢ q` then `R ⊢ other(p,q)` and `R ⊢ change(p,q)`. "Consequence: checking the leaves (probes) suffices to check every program." (D4, D5.)
- Tuples: a multi-output program passes exactly when each output passes (F15).
- Unique minimum: "the coarsest sufficient record for q is the partition by q itself" (`Q114`).

## 1.2 Force: the four answers, and Unknown

Force is the judgment read at one record value. F16: compatible cases `F_r = {x : R(x) = r}`, and `R=r ⊩ q=y ⟺ F_r ≠ ∅ ∧ ∀x∈F_r, q(x)=y` (`spec/F16/text.md`).

| Compatible answers | F16 name | Built name (`ForceVal`, `Q74`) | Newest name (Dec 21, UI 10:15 to 10:42 AM, `ov-chain-008`) |
|---|---|---|---|
| none | Infeasible | `Infeasible` | Neither: "Supplied conditions admit no realization" |
| only 0 | Forced false | `ForcedFalse { least_false }` | Isn't: "Compatible realizations exist and none satisfies it" |
| only 1 | Forced true | `ForcedTrue { least_true }` | Is: "Every compatible realization satisfies question" |
| both | Undetermined | `Free { least_false, least_true }` | Both: "Satisfying and nonsatisfying coexist" |

**Unknown is not a fifth answer.** F16: "A checker that runs out of resources reports **unknown**." and "Unknown is a property of the checker under C, not of (R, r, q); the spec must keep the two apart in traces." Its bound is counted "in deterministic units (evaluation steps, cases examined), never wall-clock time". Overnight: "Unknown is a separate computational status, not a truth value" (`ov-beal-006`).

**Unknown is not Free.** Both (Free) is a proved result: two cases with the same record and different answers exist, and the built `force` names the least of each. Unknown means no result. The last saved session said it plainly: "A deterministic calculation can prove that the available information permits both answers. There is no inconsistency in that." (`conversation/main.md`, Dec 21, 00:11 UTC, section IV).

**The test is Force on every value.** F16: "`R ⊢ q` iff no retained value r is Undetermined." My check confirms the equivalence on 3,000 random cases (check 3).

**Two readings of the same four names.** The four profiles of F5 (is, isn't, both, neither from one positive pair) and the four Force answers are different objects. The register says "the names must not be identified" (`mp-peer-005`). See "Contradictions".

## 1.3 The certificate: proof or collision

F17 boxes the statement that determination is equivalent to finite derivability, with `S ⊢_derive q ⟺ q ∈ S^⊥⊥` and `S^⊥ = {(x,y) : ∀s∈S, s(x)=s(y)}` (`spec/F17/text.md`). "F17 states that the semantic judgment `recover` and the syntactic judgment "has a derivation" coincide." (`mp-register-013`). The assumptions are load-bearing: finite cases, finite readings, the constant 1, and R1. "Without the constant, the closure falls short of `S^⊥⊥` in 324 of 400 cases" (`mp-register-012`).

The built word `derive`: "Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$." (`DICTIONARY.md`, word 24). So every run of the test ends in a checkable object: a formula built from the readings with `other` and `change`, or the least pair that breaks it. `perp` lists every pair the readings cannot separate (word 22). `prove` and `refute` ask for the positive or the negative verdict and emit a Lean certificate with a SHA-256 receipt (words 31, 32).

**A "no" is a result.** Dec 17 referee note: "A "no" with a witness, followed by an exact statement of what must be added, is the designed output of the method." (`Q36`). `CANON.md`: "The collision and exact minimum repair together are a positive result." (`pt-algorithm-018`).

**Canonical witness.** D4 already asked: "If the checker emits counterexamples, which pair it returns must be fixed (e.g. least pair in a fixed order of X), or the trace will vary." (`spec/D4/text.md`, O4.5). F15 fixes it: "the least pair of `Δq \ ΔR` under a fixed order on X". This matters in practice; two engines differ (section 4.6).

## 1.4 The minimum repair

The working method asks for more than a collision. Dec 18: "5. Derive the least additional distinction that separates them." (`Q35`). Dec 21, 00:11 UTC: "The Obelisk algorithm is supposed to do more than exhibit a collision. It should determine exactly what must survive to resolve it." (`Q3`). Overnight: "We then investigate the smallest additional distinction that would force the answer." (`ov-beal-002`).

**The register does not keep this item.** It keeps only the coarsest sufficient record (`Q114`). Its least-supplement item, F24, was taken out on Dec 18 at Billy's request: "Rolled back from SPEC.md (2026-12-18, author request: "roll it back to f22")" (`Q117`). F24 read: "For an existing record R that must also recover a target q, the minimum supplementary alphabet size is" `K = max_r |q(R⁻¹(r))|`, and "the necessary additional binary memory is `⌈log₂ K⌉`" (`spec/archive/F23-F24-rolled-back.md`).

**The built `covers` still returns it.** On a collision the Rust kernel counts the most distinct answers behind one record value (`supplement_labels`), and the dictionary states "supplement repair width `⌈log₂ m⌉` bits (`0` iff `Determined`)" (`gap-providers-001`, `gap-providers-002`). That is the F24 quantity with the old record kept fixed.

**Three different measures carry the same name.** My check 4 shows they differ often:

| Measure | Source | What it counts |
|---|---|---|
| Frozen supplement | F24, `covers` | bits added to the kept record: `⌈log₂ K⌉` |
| Re-encoding | F24's own note | bits for a fresh code of record and answer together. F24: "Keeping R fixed and adding `⌈log₂ K⌉` bits is not always optimal overall. In 84 of 400 cases," a fresh code is smaller (`Q116`) |
| Fewest probes from a menu | Core `finite`, `protection` in `Finite.swift` | how many supplied probe columns must be added. Core: "Optional probes give minimum repair." (`Q69`) |

In my random sample of 1,500 cases, the frozen supplement was larger than re-encoding in 576, and the fewest-probe count was larger than the frozen bit count in 255 (`checks/algorithm_check.log`). F24 itself said the formulation "must state whether the existing record is **frozen** ... or **re-encodable**".

**What the minimum does not say.** Dec 21, 00:11 UTC: "The lower bound concerns information. **It does not establish the need for an external authority, a random generator or a separately stored bit.**" (`pt-algorithm-006`). The repair is a count. Where the missing distinction comes from is a separate question.

**My reading.** The working method means the minimum repair; the register means the coarsest record. They answer different questions: how small can a record be and still work, against how little must be added to this record. A run must say which one it computes, and, if it adds, from what menu. Billy has not ruled on this.

## 1.5 Stripping what was supplied: forced against supplied

Billy, Dec 21, 00:27 UTC: "Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling." (`Q8`). Dec 20, 23:59 UTC: "Do not smuggle claims or definitions in here that are not sourced to actual provenance" (`gap-billy-008`).

**The formulation makes every premise visible.** F12: "A formulation specifies the problem being asked: `𝓕 = (X, S, T, 𝒜, C)`", with X the admissible cases, S the available queries, T the required outcomes, 𝒜 the permitted constructions and interactions ("home of A1 (execution law) and A2 (selection)"), and C the resource accounting. "Assumptions are no longer global: constant availability, R1, finiteness, the execution law and selection are _components of a formulation_. A result holds relative to its 𝓕." (`mp-register-011`). F14 proposes a sixth field, the required equality `E` (`spec/F14/text.md`, O14.1).

**D7 says what may be supplied.** "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." (`Q88`).

**`CANON.md` turns stripping into a test** (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md`, Dec 17 or later):
1. "What is forced? Give the theorem and the smallest premises used. Remove each disputed assumption in turn and record whether the conclusion survives."
2. "What is supplied? Name each choice. For each failed implication give admissible x and y with the same record and different targets."
3. "What is the minimum repair? Prove a lower bound against every permitted rival and give an attaining construction at that cost. Mark unmatched bounds open."
4. "What is the next irreducible reduction? State the remaining implication with its quantifiers and the obstruction that survives the repair."

So stripping is the judgment applied to the claim itself (my reading): the cases are the models that meet the remaining premises, and the answer is the conclusion. A premise is "supplied" exactly when removing it lets in a model where the conclusion fails.

**The result of stripping is a split.** Every report says what was forced and what was supplied. The newest synthesis: "The overnight research progressively removed supplied structure from these questions." (`Q110`). The register, run on itself, sorts into two lists (`pt-supplied`): forced by the register alone are the algebra, the four profiles from one positive pair once a frame is chosen, the turn, the smallest deterministic state once actions are given, and the impossibility results. Still supplied are which question is asked, which step happens, in what order, how often, with what weight. "**Weights are part of the premise.**" (`Q113`).

## 1.6 Histories and futures: state and memory

The test applied to histories is the theory of state.

- **Dec 17, 07:23 UTC.** "Two distinguishable histories can merge while preserving every future distinction." (`Q106`), with "Let \(P(h)\) represent every answer that can still arise from a history under every permitted continuation." (`Q107`).
- **Register F21.** `Q_h(t) = view(ht)`: "The trace now defines a query." Two traces are equal when all future answers agree. F22: `State = Trace/~`, and the update `Q_{ha}(t) = Q_h(at)`. "Determinism of state update is a theorem, not an assumption." (`pt-supplied-027`). F21: "the D4 "State" row is now a theorem, not a definition" (Myhill–Nerode, checked on 300 random machines).
- **Memory as a closure, overnight.** "**An expression’s memory is the structure of distinctions that its possible interactions can still expose.**" (`ov-chain-009`, UI 1:00 AM, Dec 21). The replacement test: a record "preserves the entire continuing ability of $A$, across every possible future addition of expressions, exactly when" (`ov-chain-010`).
- **The all-length memory theorem.** Dec 20 settlement: "**Two preparations have identical replies for every finite request word exactly when their final cuts and all within-block tables agree.**" (`A-obl-002-029`, `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/contacts/Theorem.md`). The procedure: "Merge neighbors whenever any original comparison across their two intervals is positive. Repeat. Retain the final cuts and every comparison inside each final block. Erase the remote rectangles." (`mp-editions-015`). Its limit, Dec 23: "Architecture has a true all-length predictive record under an explicitly admitted action family. It is not a derivation of that family from naked comparison." (`pt-supplied-001`).
- **Words.** `compile` finds the smallest machine for all futures; `reuse` "Tests refusal-aware continuation congruence"; `reversible` tests both directions (`DICTIONARY.md`, words 17, 25, 26). Overnight: "The exact definition of `reuse` in the existing dictionary even reduces the entire issue to `covers`." (`ov-fork-009`).
- **Refusal is part of what is kept.** An early note: "permission to perform an action must itself count as observable." (`gap-providers-012`). The Dec 20 blueprint: "A compiler may erase only distinctions that every authorized use can afford to lose." (`gap-providers-014`).
- **Quantum case.** "For a specified experiment, the irreducible predictive object is the class of histories with the same future answers. If all projective tests of a pure quantum system are allowed, that class is a ray." (`r3-asks-032`).
- **Conservation.** "The original state determines the transcript and successor. The transcript and successor together reconstruct the original state." (`mp-mainearly-015`, Dec 20, 21:57 UTC, reported Lean-checked).

Core's `finite` does the same on finite tables: with actions and a composition table, `closePartition` refines the record until it is stable under every context, and returns "the smallest observation-preserving finite quotient under the supplied contexts" (`Q17`; `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Finite.swift`).

## 1.7 Composition

Dec 18: "6. Repeat after composition." (`Q35`). This is the only numbered text with the repeat. The reasons it must be repeated, from the record:

- **Closure helps.** What a record determines is closed under `other`, `change`, tuples and post-processing (D4, D5, F15). So composing determined answers gives determined answers.
- **Composition can still break a record.** "Consequently, **preserving comparison is insufficient to guarantee preservation of identity.** The compiler must respect the full promised observation boundary." (`ov-chain-012`). The compression defect measures what composition loses (section 3, item "compression defect").
- **Words.** `compose` "Eliminates shared port $q$ via quadratic compilation" and can be undefined; `reuse` checks that a record stays sufficient after a step (`DICTIONARY.md`, words 16, 25).
- **Where expressions compose.** "Two expressions can directly interact precisely through a shared port on the fusion boundary." (`mp-editions-006`). Early form, Dec 8: "Two expressions sharing outer ports $(x, y)$ **compete**; expressions factoring $(x, k) + (k, y)$ **compose**" (`Q61`).

## 1.8 Cost

**Gates.** `other` is free and `change` is paid. D5: under "XOR free, product costs 1", every non-affine two-input function costs exactly 1 (`spec/D5/text.md`). F11: a program is a DAG and "cost = number of distinct `*` nodes. A named result is paid once." The record names the standard count: "At width one, this equals multiplicative complexity." (`r3-cost-023`). Why the split is not arbitrary (my reading, with the write-up's check `deep-pass-20261222/tools/math_check.py`): in Core's signed product, bits add by XOR and only the sign records order, and the crossing that moves the sign is AND (`Q156`, `Q45`).

**Force on compact inputs costs as much as SAT.** "The switch is forced false precisely when the formula is unsatisfiable." (`r3-cost-024`). So "An efficient all-input decision of switch forcedness would also decide SAT by complementing its answer." (`r3-cost-040`). The built word `switch`: "`ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`" (`DICTIONARY.md`, word 21). My check 7 confirms the equivalence on 400 random 3-CNFs over three variables.

**Three costs, not one** (`r3-cost`): gates (above); requests, "We charge one per request including restoration." (`r3-cost-020`); and memory, the size of the smallest record. "Cost of obtaining one distinction is not cost of retaining all distinctions." (`r3-cost-057`). The Dec 21 Reductions answer adds that the layers "cannot generally be collapsed into a single scalar." (`gap-portfolio-004`).

## 1.9 Geometry

- **The comparison form is a commutation form.** F8: "(V, B) is a symplectic space over GF(2) of even dimension r (F7)." (`Q157`). "The table is exactly the commutation table of single-qubit Paulis" (`Q158`), marked by the register "not yet source-checked" (`Q159`); the write-up's own check confirms it against Core's product rule.
- **The turn.** F18: `T_a(x) = x + B(a,x)a`, with `T_a² = I` and `B` preserved. "It is a candidate *ingredient* of the execution law (A1), but not yet a law" (`Q140`). Under stated conditions it is the only nontrivial change: "With full comparison preservation and no additional reference beyond the actor, exactly identity or the actor’s turn." (`mp-implfork-007`).
- **The cone is a chart of the test.** Overnight, UI 6:48 AM: on the cone "Every attained record forces the answer", outside it "At least one distinction remains unresolved", on the cylinder "The record is independent of the binary answer" (`gap-geometry-019`). Billy, UI 4:57 AM: "The geometry will never “establish” any “dynamics”. Use obelisk algorithm and ground yourself in .obl. The geometry itself is emergent from combinatorics." (`gap-geometry-028`).
- **When angles exist.** "There is one positive inner product on V preserved by every action." (`Q161`) exactly when repeated action never brings two different cases together (`Q162`). "Exact recovery alone does not produce this inner product" (`Q163`).

## 1.10 What it does not do

- **It does not choose the question.** "The requested answer is an input to the verifier." (`Q12`). "It cannot select the requirement by itself." (`Q13`). "A question is not derivable from the transition relation merely because evaluating it is deterministic." (`Q151`).
- **It does not choose the next step.** D6 amendment: "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone." (`mp-peer-015`). The newest synthesis: enactment and selection "is not implied by any of the first five" layers (`Q101`). Where a law is supplied, the algorithm reads it exactly, but "The forward and reverse laws are individually deterministic. The existing primitives do not choose between them." (`mp-peer-018`).
- **It does not say whether nature supplies something.** "The algorithm tests determinacy relative to supplied records and answers, not whether nature supplies a proposed operation." (`Q37`).
- **Symmetry gives silence.** "Yet deterministic exchange symmetry forces silence." (`r3-asks-007`). See section 3, item 1.

## 1.11 The algorithm turned on time and choice

The last saved session ran the algorithm on direction itself (Dec 21, 00:11 and 00:40 UTC, `conversation/main.md`). It found the exact edge of what is forced. The fused profile of a positive turn is forced in either direction; which participant changes is not; exactly one of two new comparisons must become positive. The direction "is already there whenever the relevant asymmetry is already there. The Obelisk algorithm can recover it, establish the minimum record required to preserve it, and certify precisely when the expressions genuinely permit more than one direction." (`Q86`). The open question it left: "does the expression's existing construction force which one is enacted next, or is the complete collection of available interactions itself the required result?" (`Q22`). This is the worked example of Part 4.

## 1.12 Why it works: testing the "two mathematical structures" claim

**The claim.** A Dec 19 overview: "The original question — why the Obelisk algorithm discovers theorems — has a partial answer now: it is repeatedly constructing the same two mathematical structures (fibre factorization + commutator radical index) across domains that did not know they shared them." (`4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Full-Picture-19Dec.md`, line 170; Dec 19, about 05:58 CST; `gap-portfolio-017`). Its Theorem A is the recovery theorem. Its Theorem B is "the Pimsner–Popa complete index $$2^{\dim V - \dim \mathrm{rad}(B)}$$ of an alternating bilinear commutator form B." (same file, lines 111 to 128).

**What I found: the two are one structure.** My checks 5 and 6 (`checks/algorithm_check.py`):

1. Read each element v of V by its commutation with every element, `R(v) = (B(s,v))_{s∈V}`. The number of distinct records, that is the number of fibres, is exactly `2^(dim V − dim rad B)` on every one of 200 random alternating forms. So the "radical index" is the fibre count of the commutation record.
2. Read only by a set S of probes. A commutation target `t(v) = B(w,v)` passes the test exactly when `w` lies in `span(S) + rad(B)`. This held for every w on 145 random forms. That is F17's `S^⊥⊥` written for the commutation form.

So Theorem B is Theorem A applied to one particular record: the record that otherness supplies. This fits the register, where comparison is the fundamental operation and the records of F3 are comparisons with anchors (`mp-register-006`, `mp-register-007`).

**Why this explains the results** (my reading). The algorithm forces every claim into a finite statement: cases, a record, an answer. In the Obelisk material, records are almost always built from comparison, and comparison is the commutation form of signed words (section 1.9). So the obstructions that appear are fibres of commutation records: radicals, ranks, kernels, cosets. The algorithm finds the same object across fields because it reduces each field to one question: which pairs does this commutation record fail to separate? Paid cost enters the same way: F9 gets the product `B(pA, qZ) = pq` from the form with input-dependent operands (`spec/F9/text.md`).

**Limits of this test.** I checked the identity in finite linear algebra only. I did not check the outside results the Dec 19 overview lists under each theorem (the APW Conjecture 33 refutation, SIC separations and others). Results that are not about a commutation record still use Theorem A alone: Force-to-SAT, the all-length memory theorem, the prime power-mean result. So the "two mathematical structures" are better read as one test and one record that keeps recurring.

---

# Part 2. How it is invoked

Every form found, newest first. "Who" is who wrote the form. The form's weight comes from what it does, not from who wrote it.

## 2.1 Spoken orders

| Date (UTC unless UI) | Form, exact words | Source |
|---|---|---|
| Dec 21, UI about 3:46 AM | "do not smuggle in your own definitions forcibly ground your output in .obl and use obelisk algorithm" | `gap-billy-004` |
| Dec 21, UI after 6 AM | "PURSUE ATTACK FIND THE PRECISE MAX ENT BOUNDARIES IN OBELISK MODEL DERIVE REDUCE UNIFY GENERALIZE FORCIBLY USING OBELISK ALGORITHM" | `gap-geometry-018` |
| Dec 21, UI 4:57 AM | "Use obelisk algorithm and ground yourself in .obl. The geometry itself is emergent from combinatorics." | `gap-geometry-028` |
| Dec 21, 00:27 | "THEN ATTACK THAT. Does the complete operative expression ALREADY contain the distinction that forces the direction of interaction? Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling." | `conversation/main.md` line 3276, `Q8` |
| Dec 20, 23:59 | "Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm. Do not smuggle claims or definitions in here that are not sourced to actual provenance and do not use language that is not .obl approved (if using an adjacent word, say so)." | `conversation/main.md` line 2552, `Q78` |
| Dec 20, 09:29 | "FORCIBLY USE OBELISK ALGORITHM TO PROVE REDUCE OR UNIFY" (the brief for this document says it went to about 13 sessions; I did not count them) | `Q133` |
| Dec 19, 03:15 | To Grok: "i want it to be done using obelisk algorithm's force logic" | `gap-providers-026` |
| date unknown (December), Antigravity | "FORCIBLY USE OBELISK ALGORITHM FOR THIS TASK. DO NOT STOP UNTIL BREAKTHROUGH." | `gap-providers-024` |
| Dec 18, 08:39 | "Use the full native Obelisk algorithm to prove that T+Q forces a rank or alternating-decomposition contradiction across gates 16–30 in every unrestricted 31-AND DAG, or construct a counterexample." | `r3-cost-025` |
| Dec 17 to 18, pasted task | "Goal: Run the Obelisk algorithm (`Obelisk.recovery_iff_constant_on_fibres` ...) on tonight's harvested minimum-repair conditions" | `pt-algorithm-016` |
| Dec 13, 14:08 to 19:10 | "package the obelisk algorithm in its entirety ... include the quantum, memory, composition and dynamics machinery."; "i said in its entirety."; "ALGORITHM IS THAT PROCEDURE" | `Q127`, `Q128`, `Q130` |
| Dec 13, 18:07 | "compile the actual Obelisk algorithm from binary × sign in its entirety. Make it composable, deterministic, and secure" | `Q50` |
| Dec 12 | "now a doc of some sort that shows which and how MAJOR formulas equations laws etc that the obelisk algorithm recovers combinatorially." | `pt-algorithm-024` |
| Sept 22 (early) | "put the different arguments in question next to each other and assess them relatively, algorithmically loop through that process" | `Q54` |

The shape of the order is stable from Dec 20 on (my reading): a verb from {prove, reduce, unify, derive, generalize, attack}, the word "forcibly", the algorithm by name, and a grounding rule ("ground ... in .obl", "no smuggling", "strip everything supplied"). The grounding rule is Billy's: "NO NEW NATIVE RULES." (`gap-billy-016`).

## 2.2 Written procedures

| Date | Form | Steps, exact | Source |
|---|---|---|---|
| Dec 21, UI 7:43 AM | Beal governing test | "We seek two admissible realizations with the same retained record and different answers to that question. If we find them, the claimed implication fails. We then investigate the smallest additional distinction that would force the answer." | `ov-beal-002` |
| Dec 21, UI 7:43 AM | Beal checklist for every connection | "existing definition, constituent expressions, dependency edges, supplied assumptions, retained record, query, force judgment, counterexample, minimum repair, verification." | `ov-beal-008` |
| Dec 20, 02:21 | Four moves (Billy: "Pretty solid. Good work.", `Q67`) | "Find the distinctions it preserves. Find the distinctions it collapses. Determine whether the collapse changes a required consequence. Establish what additional information would repair it." | `Q66` |
| Dec 18, 19:23 | Six steps: "The entire algorithm follows." | "1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition." | `Q35` |
| Dec 17, 17:10 | Four mandatory report sections | "End your report with the four mandatory Obelisk sections: (1) What the record forced, (2) What it did NOT force (exact collision witnesses + supplied choices), (3) Exact minimum repair, (4) Next foundational reduction." | `Q32` |
| Dec 17 or later | `CANON.md` four questions, "Assumption stripping and collision loop" | What is forced? What is supplied? What is the minimum repair? What is the next irreducible reduction? (full text in 1.5) | `Q4` to `Q7`, `Q42` |
| date unknown | A Lean file names three parts | "`Finite.swift:collision`, SOS-DP `protection` minimum-probe repair, and `closePartition` Moore/Myhill-Nerode quotient closure" | `Q40` |
| Dec 20, A1 section | A different "four questions" | "There are four questions hiding inside A1. 1. What is the result of a comparison?" (then the induced change, which are admissible, what makes one occur). Not the `CANON.md` list. | `pt-algorithm-009` |

## 2.3 In code: Core's `finite` (Dec 13)

`3-studies/apps-and-tools/earlier/obelisk-core/Sources/Compiler.swift`, line 32: `"finite": Entry("Compile a finite decoder or return a collision. Optional probes give minimum repair. Actions and both slots of a composition table give the stable observation quotient."` The body is in `Finite.swift`:

- `collision(ids, targets)` scans rows in order and compares each row with the first row of its record class. It returns the first conflict it meets.
- `Decision.compile` builds a decision graph when there is no collision. Each branch is evaluated through `Exchange.choose`, Core's if-then-else built from the crossing.
- `protection(record, answer, columns)` finds the fewest probe columns that remove every collision, by a subset dynamic programme, and returns "minimum", "optimal_count", the chosen probes and a decoder.
- `closePartition(observations, contexts)` refines the record until it is stable under every action and both slots of a composition table, and compiles the quotient's observe, action and compose maps.

Core does not run a loop by itself. The caller picks the operations and their order (`deep-pass-20261222/WRITE-UP.md`, "How the versions relate"). Core also runs the force procedures of Dec 13: `force_compile`, `force_graph`, `phase_fold`. "Both decide individual instances exactly within their work limits. Neither resolves \(P\) vs. \(NP\)." (`Q131`).

## 2.4 In `.obl`: the words that invoke it

Definitions copied from `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md` ("Deterministic Operational Rule" column; the Rust text in `rust/src/dictionary.rs` is worded differently):

| Word | Rule, exact | What it is in the algorithm (my reading) |
|---|---|---|
| `covers` | "Checks $\forall i<j,\; W(i)=W(j) \implies q(i)=q(j)$; emits first-appearance decoder or least collision $(i_0,j_0)$." | the test |
| `force` | "Scans fibre $W^{-1}(w)$ in order `0..N-1` into the 4-valued Force Lattice with least witnesses." | Force on one record value |
| `derive` | "Constructive `proof_or_collision`: synthesizes folded `Formula<k>` if `covers`, else returns least twin $(i_0,j_0)$." | the certificate |
| `perp` | "Enumerates hidden twin pairs $S^\perp = \{(i,j) : i<j \land \forall s\in S, s(i)=s(j)\}$ and bidual $S^{\perp\perp}$." | every pair the record cannot separate |
| `reuse` | "Tests refusal-aware continuation congruence $\operatorname{Covers}((W, a), \operatorname{map}(W, \delta(\cdot, a)))$." | the test after a step |
| `switch` | "3-CNF switch $\operatorname{Extend}(F,s) \iff (s=0 \lor \operatorname{SAT}(F))$: `ForcedFalse(0)` iff `UNSAT`, `Free(0, mask)` iff `SAT`." | Force on satisfiability |
| `prove` | "Emits standalone `.cert.lean` importing `ForceDictionary`/`UnifiedDots` and checks exit `0` + SHA-256 receipt." | ask for the positive verdict |
| `refute` | "Certifies negation via least collision, empty fibre, Borel trap, backward collision, or shared-lift rank witness." | ask for the negative verdict |

Related words: `compile` (smallest machine for all futures), `reversible` (both directions), `build` and `encode` (the paid cost), `cancel` (parity obstruction), `decide` and `perp_inf` (the P versus NP statements).

**The trusted core.** The proposed "finite-1" slice: "One explicit nonempty ordered case bank. Supplied aligned Boolean columns and unit only if declared. Ordered records, named acyclic terms, XOR, paid AND, signed requests for coverage or force." (`obl-complete-edition/Blueprint.md`, line 308; quoted in `deep-pass-20261222/WRITE-UP.md`). The midnight compiler of Dec 21 accepts "finite named cases, binary and multivalued reading columns, other, change, covers, force, prove and refute." (`ov-fork-011`). As words: `case`, `read`, `other`, `change`, `covers`, `force`, `prove`, `refute`. That is D7 with its outside judgment brought inside (my reading, agreeing with the write-up). finite-1 is proposed, not built (`r3-architecture-016`, `r3-architecture-017`).

**How it looked in a real run** (Dec 21, 00:11 UTC, `conversation/main.md`, section VII):

```obl
prove force(r12,1,ac,"free")
refute force(r12,1,ac)
refute covers(
  [r01,r02,r03,r12,r13,r23],ac
)
refute derive(
  [r01,r02,r03,r12,r13,r23],ac
)
```

## 2.5 In the outside-problem dossiers

These sessions wrote their own wrappers around the same middle (a collision, then the smallest repair). They change the start and the end.

| Form | Steps | Source (all packaged Dec 21 or 22) |
|---|---|---|
| Five-stage loop (fourth moment) | "1. **Quotient / Symmetry Reduction First (Never Brute-Force Ambient Space)**" 2. "Adversarial Falsification of Naive Relaxations" 3. "Exact Rational / Integer Certification" 4. "Formal Lean 4.36.0 Encoding & Axiom Purity" 5. "Cryptographic Receipts & Information-Theoretic Probes" | `4-outside-problems/obelisk_fourth_moment_all_n_session_dossier.zip!obelisk_fourth_moment_all_n_session_dossier/01_ARC_OF_REASONING/01_METHODOLOGY_OBELISK_ALGORITHM.md`, lines 7 to 23; `F-outside-048-002` to `006` |
| Four steps (cone3d) | "`1. What is forced?` → `2. What collides?` → `3. Minimum repair & complete index` → `4. Inhabitance & next irreducible reduction`" | `F-outside-047-001` |
| Four steps (Sibson) | "Obelisk 4-Step Assumption-Stripping, Fibre-Collision & Minimum-Repair Algorithm", with collision as step 3 and repair as step 4 | `F-outside-047-002`, `F-outside-047-006`, `F-outside-047-007` |
| Split, Map, Force, Check, Repair (quadratic codes) | "`Split -> Map -> Force -> Check -> Repair`" | `F-outside-049-001` |
| Another set of "four Obelisk Canon questions" | Q1 the hidden space, Q2 the observation map, Q3 constancy on fibres, Q4 the certificate | `F-outside-049-003` to `007` |
| Conjecture loop (24-cell) | "formulate a sharp structural conjecture, probe it ... collide any failure or unexpected witness against algebraic invariants" | `F-outside-045-001` |

**The Antigravity lanes.** In a set of Antigravity studies (date unknown, December): "The mathematical line common to the studies is that a coarse observation can identify distinct states with different answers. The relevant theorem identifies either a sufficient repair or the size of the fibre that any repairing observation must distinguish." (`gap-providers-025`, `3-studies/whole-picture-and-reviews/verbatim-29199/agy.md`).

## 2.6 What the forms share

Every form keeps the same middle: fix cases, record and answer; find two cases with one record and two answers; report the repair. They differ in four places: whether they start by stripping premises (`CANON.md`, Dec 21) or by fixing the admissible set (Dec 18); whether the repair is "derived" (Dec 18), "investigated" (Dec 21) or proved with a lower bound (`CANON.md`); whether they repeat after composition (only Dec 18); and how they certify (Lean and receipts in the dossiers, `prove`/`refute` in `.obl`). The protocol in Part 4 keeps the middle and makes each of the four choices explicit.


# Part 3. What it achieved

Newest first. For each result: what it says, how the algorithm produced it (which step did the work), its status, and the evidence. Status words: **Lean** (the source reports a Lean check), **written** (a written proof), **finite** (an exhaustive or sampled computation), **refuted** (a counterexample), **open**. "Mine" means I reproduced it in `checks/algorithm_check.py`.

In every line below the algorithm's contribution has the same shape (my reading): a claim was turned into cases, a record and an answer; then either a collision was found, or the absence of one was proved, and the premises that made it work were named.

## 3.1 Advances

| # | Result | How the algorithm produced it | Status | Evidence |
|---:|---|---|---|---|
| 1 | **What a frame turn fixes, no record resolves.** "A reusable record Q fails to determine the orientation χ precisely when some nonzero simultaneous frame turn fixes Q everywhere." And a repair must be a new read: "A new label computed solely from r can never distinguish an already-collided pair." | The test run over all 4,096 menus of one experiment; every collision matched a symmetry: "The 184 unresolved menus coincide exactly with the menus fixed by some nonzero frame turn: 180 fixed by exactly one, 4 fixed by all three." | written; finite replay (Dec 23, on Drive) | `Q164` (sealed by Dec 21, 00:39 UTC), `Q165`, `Q166` |
| 2 | **Prime power means.** "for prime p≥5, 0<m<p(p−1)/2, p∤m, equality of ordinary power means through degree p−1 forces all entries equal." | A decoder from moments exists exactly when equal moments force equal lists; proved "directly using the existing `Obelisk.recovery_iff_constant_on_fibres` theorem" | Lean reported (UI 10:41 to 10:47 AM, Dec 21); "a historical report until the actual file is recovered and independently replayed" | `gap-results-024`, `gap-results-026`, `ov-beal-018`, `gap-results-025` |
| 3 | **Quarter turn under stated premises.** Supply Force (two readings fix the next), Coverage (all four pairs attainable) and Reachability; then exactly one four-step cycle, `T(a,b) = (b, 1 XOR a)`. "Nothing about angles, orthogonality, entropy, Hilbert space or spatial dimension has been stipulated." | Force applied to the next reading; uniqueness by the recovery theorem: "This uniqueness result now passes Lean verification against Obelisk’s existing recovery theorem." | Lean reported; premises supplied: "Whether that reachability follows from a more primitive Obelisk requirement remains open."; mine (the 4-cycle) | `pt-supplied-012`, `pt-supplied-013`, `ov-beal-011`, `ov-beal-012`, `gap-results-028` |
| 4 | **Exact paid cost** for a shared-computation family: the count of `change` steps, with "arbitrary sharing and reuse of intermediate computations". "Using the original binary expression operations, with `other` free and `change` paid, the following equality is now machine-checked" | Cost dimension: lower bound against every rival plus an attaining construction (`CANON.md` question 3) | Lean reported, UI 8:27 to 8:36 AM; "The reported Shared.optimal itself remains a source recovery obligation." Not a P versus NP result | `ov-beal-015`, `ov-chain-016`, `r3-cost-007`, `r3-cost-008`, `r3-cost-002` |
| 5 | **The observer inside the system.** "Once the observer belongs to the same fixed, linear F18 system, the external m+1 advantage disappears; if direct access is also excluded, cost doubles again." | Stripping: the outside controller was a supplied premise; removing it changes the cost | written | `ov-beal-016` |
| 6 | **Three aims, not one.** "Exact force, entropy reduction and successful prediction are three distinct optimization problems that can diverge enormously inside the same underlying system." | Separating what the record forces from what a weight supplies | written | `ov-beal-014` |
| 7 | **P versus NP, characterised inside stated models.** "This is genuine mathematical progress within the specified models. The unrestricted P versus NP question remains open." | Force-to-SAT chain (item 22) plus eventual blindness of fixed questions | characterisation; "not a proof of P≠NP" | `ov-fork-021`, `ov-chain-017` |
| 8 | **The compression defect.** "**The minimum number of additional linear dimensions required to preserve repeated application of this distinction is exactly the rank of its compression defect.**" "If D is nonzero some state leaves the retained subspace, which explains why compressing the first step can destroy a distinction that matters to the second." | Step 6 of Dec 18, "repeat after composition": the test after a second operation; the minimum repair is a rank | written, partly Lean (write-up); UI 6:48 AM | `O-blueprint-036`, `ov-chain-013`, `O-newest-008` |
| 9 | **One obstruction, five readings.** "a single unresolved distinction, an orthogonal direction, a unit of worst-case conditional entropy, a compression defect and an unavoidable requirement for additional representational capacity can all be readings of the same mathematical obstruction." | Unification: one collision read in five measures | written, in one declared model (UI 8:17 AM) | `O-fork-090` |
| 10 | **The cone as a chart of the test,** and the cone derived from combinatorics. Cone: "Every attained record forces the answer"; exterior: "At least one distinction remains unresolved"; cylinder: "The record is independent of the binary answer". Chain found: "the chain from a combinatorial law to the cone exists in the corpus, as Lean text, without the fusion 2-category." | Force read on each point of the chart; Billy's scope rule "The geometry itself is emergent from combinatorics." | written (UI 6:48 AM); the chain as Lean text, not built; the fusion 2-category join open | `gap-geometry-019`, `gap-geometry-028`, `gap-geometry-007`, `gap-geometry-008`, `gap-geometry-009` |
| 11 | **Maximum entropy at both ends forces one reversible wiring.** "maximal entropy at both ends of an interaction can, under the existing signed port operation and finite cylinder constraint, force a unique, deterministic, reversible wiring." A self-return was refuted in the same answer. | Force on the wiring; then the same test on a self-return gave a collision | written, UI 5:47 AM; "The entropy condition itself forces a particular utterance or occurrence" is "Unestablished" | `ov-fork-019`, `O-fork-055`, `ov-fork-020` |
| 12 | **Force extended to taking part.** "Force Logic now determines when participation itself is forced, when abstention is forced, when either remains possible, and when no admissible local response exists." | Force with "participate" as the answer | written, UI after 1:07 AM | `ov-chain-004` |
| 13 | **Memory as a closure.** "An expression’s memory is the structure of distinctions that its possible interactions can still expose." | The test with all future additions as the answer | written, UI 1:00 AM | `ov-chain-009`, `ov-chain-010` |
| 14 | **Only two interaction laws.** Under binary, alternating, bilinear and name-free comparison only silence or the parity of shared incidence remain; one positive meeting rules out silence. "The comparison structure alone still admits silence." | Stripping: list every law meeting the premises | written, UI about 1:00 AM; bilinear and name-free are supplied | `pt-supplied-022`, `ov-chain-011`, `pt-supplied-023` |
| 15 | **XOR forced at the fusion boundary.** "If we remove XOR as a stipulated fusion operation, can the requirement that information survive fusion itself force XOR to emerge?" Answer: yes, XOR or its complement. "We did not have to supply the common function u in advance. Its existence follows from the requirement that an informative exterior distinction survive." | Stripping a primitive: XOR removed as a premise and recovered from the survival requirement (the test across fusion) | written, UI 12:35 AM; a Lean version at 12:53 AM (write-up); assumes "independent variation over the complete product of these coordinates" | `ov-fork-005`, `pt-supplied-021`, `pt-supplied-020` |
| 16 | **Vocabulary reduced.** "There is no need to introduce a 33rd word for permission."; "contact may itself be an emergent description."; `reuse` reduces to `covers`. | Stripping applied to the language: each word must earn its place | written, UI 1:18 to 1:25 AM | `ov-fork-008`, `ov-fork-024`, `ov-fork-009` |
| 17 | **Direction, Dec 21, 00:40 UTC.** Bare comparison cannot select an actor ("**Refuted**"). The ordered transformation keeps the order. "Strict containment of forced-question sets determines the unique direction of new answers" ("**Proved**"). Exactly three ordered factorizations preserve a positive turn. Minimum records: 4 bits to decide new answers, 7 bits to decide whether a transfer completes, in the four-question model. | Stripping, then the test on direction, then the minimum record (`CANON.md` question 3) | 19 Lean theorems reported; 6,561 ordered pairs checked (finite); three factorizations mine (n=2, n=4) | `conversation/main.md` lines 3280 to 3985; `Q85`, `Q87`, `mp-lastturns-017` |
| 18 | **Determinism and its edge, Dec 21, 00:11 UTC.** D7 queries and Force evaluation are deterministic ("**PROVED**"). "The present comparison graph always determines which continuing expression changes" is "**REFUTED**". Exactly one of two new comparisons must become positive. The repair is one bit. | The worked example of Part 4 | Lean reported (15 results); refutation by a native collision; mine | `conversation/main.md` lines 2552 to 3268; `Q23`, `mp-peer-018` |
| 19 | **The all-length memory theorem.** "Two preparations have identical replies for every finite request word exactly when their final cuts and all within-block tables agree." | The test with every finite future word as the answer; the record is the merged blocks | written (Dec 20 settlement); later: "not a derivation of that family from naked comparison" | `A-obl-002-029`, `mp-editions-015`, `pt-supplied-001` |
| 20 | **The turn as the only nontrivial change** under stated conditions. "**Nonidentity for a visible actor** selects the turn under those hypotheses. It is effective exactly on positive comparisons." | Stripping: list every change that preserves all comparisons | Lean reported; admission and occurrence not derived | `mp-editions-012`, `mp-implfork-007` |
| 21 | **The bounded seed.** "**We have a constructive answer to the bounded-seed question, under explicit assumptions.**" "The initial description and operating rules remain bounded. The occupied substrate grows." | Counting fibres: "A finite deterministic closed system with \(N\) complete states can have at most \(N\) different autonomous futures." | written, Dec 20, 13:01 UTC; "Its rule, seed and supply of cells are inputs." | `r3-physics-027` to `r3-physics-030` |
| 22 | **The Force-to-SAT chain.** "The switch is forced false precisely when the formula is unsatisfiable." So deciding Force on compact inputs decides SAT. | Force applied to one switch bit over all assignments | Lean source reported (Dec 13, 19:07 UTC; first found Dec 12); mine on 400 formulas | `r3-cost-039`, `r3-cost-024`, `r3-cost-040` |
| 23 | **Saturation with little entropy.** "the critical binary exponential can be fully saturated while the Shannon entropy of the surviving information grows only logarithmically in the critical width." | Separating the record count from a supplied weight | written, Dec 20, 13:11 UTC; "This is a result about the stipulated independent activation law" | `r3-cost-012`, `r3-cost-014` |
| 24 | **A choice from history.** Twins at a fork; "An equivariant deterministic selector supplied only swap-invariant inputs must give them the same answer." The past breaks the tie, and "This regenerates the mark for the next fork." | The test on the selector: symmetric inputs collide; the history mark is the minimum repair | written and run (sealed by Dec 21, 00:39 UTC); pulse, readiness and host supplied | `Q145` to `Q150` |
| 25 | **When a geometry exists.** "There is one positive inner product on V preserved by every action." exactly when no two cases coalesce under repeated action. | The test on all future participation: "Equality means indistinguishability under all future participation." | written (sealed by Dec 21, 00:39 UTC) | `Q161` to `Q163`, `Q168` |
| 26 | **Histories that merge.** "Two distinguishable histories can merge while preserving every future distinction." | The test applied to histories | written, Dec 17, 07:23 UTC | `Q106`, `Q107` |
| 27 | **The register's own reductions.** Charge, fusion, turn, crossing, state, memory and Force are "not primitives" (D6); state is a theorem (F21); determination equals finite derivability (F17). | Stripping applied to the foundations (Dec 18): "IS ALL OF THIS NECESSARY? STRIP OUT EVERYTHING THAT HASN'T EARNED A SPOT" | finite ("session cells"); every item's status file still says `supplied` | `spec/D6`, `spec/F17`, `spec/F21`; `Q118`, `Q119` |
| 28 | **31-AND target S4.** A parity argument gives at least 31; no 31-AND circuit and no proof of 32. | Minimum repair as a gate count: lower bound against every rival | written lower bound; open | `r3-cost-028`, `r3-cost-027` |
| 29 | **Fixed questions go blind.** "Every fixed question eventually becomes blind to the distinction." | The test along an infinite sequence | Lean for the general theorem; "Its complexity application is a written proof." (Dec 12) | `r3-cost-054`, `r3-cost-053` |
| 30 | **Three charges are enough.** "One binary distinction is insufficient. Two independent binary distinctions recover all four charge states." "Three nonneutral charges suffice. Two provably cannot implement NAND, even with arbitrarily many hidden ports." | The test on the charges, then the minimum width | written, Dec 12 | `r3-cost-052`, `r3-cost-051` |

## 3.2 Breaks and corrections

A no with a witness is a designed output (`Q36`). These are the ones the record shows, newest first.

| # | What broke | Witness or correction | Evidence |
|---:|---|---|---|
| 1 | The present comparison graph forces its own successor | Two directions with the same initial graph and different AC; native collision (0,1) | `conversation/main.md` section VII (Dec 21, 00:11); mine |
| 2 | A blueprint suggestion that every interaction needs a supplied direction bit | "I would withdraw the suggestion that the architecture generally requires an independently supplied direction bit." | `mp-lastturns-016` |
| 3 | A universal order-four turn law | "Each individual turn has order two. Their product has order three. This is already a counterexample to a universally compulsory order four." | `gap-results-030` |
| 4 | The novelty of a four-dimensional counterexample | "Its historical novelty does not survive." (Callan 1976) | `gap-results-031` |
| 5 | A displayed sixth-moment difference | "The earlier displayed 26403 and 26396.8 ... are \textbf{not correct}." Correct value 48/7 | `gap-results-033` |
| 6 | A proposed code rate | "proposed unrestricted rate2^(2−t) refuted by affine blocks t/2^t for t≥5" | `gap-results-006` |
| 7 | A d=9 sporadic SIC construction | recorded as falsified (only a quasi-SIC) | `gap-results-037` |
| 8 | The nine-mode entropy extension | "fails **240 of 283** stored multiplier lists after both corrections" | `gap-results-003` |
| 9 | A generated certificate | "Failed synthesis sends every negative through `EncodeRefutedOneOne`, whose payload drops both source parameters." The archived program "passed runtime and was rejected by Lean after translation." | `mp-editions-019`; `obl-blueprint-20261220/implementation/Source-Audit.md` line 78 |
| 10 | One least collision across engines | "the Fundamental `covers` kernel scans first index then second and returns collision `(0,3)`. v8 pushes the first conflict encountered during an arrival scan and returns `(1,2)`." | `mp-editions-018`; mine (Core's scan gives (1,2) too) |
| 11 | A line witness | "With A=B the inner commutator vanishes and the implementation sets the shared-port flag for every C." | `Source-Audit.md` section 4 |
| 12 | Obligation and permission layers the AI had added | "I then promoted that proposed mechanism into a foundational architectural requirement" (withdrawn) | `mp-editions-005`, `mp-implfork-002` |
| 13 | The claim that non-invertible symmetry forces memory | "The broad claim that non-invertible symmetry itself forces persistent memory is false at the channel level." | `r3-physics-039` |
| 14 | Indivisibility from fusion | "the indivisible shadow of the defect came from its signs, not from its fusion rule. A closed route." | `r3-physics-038` |
| 15 | A Gemini four-value arithmetic | "it loses a distinction between the formal defect and the combined support of the two invertible labels." | `gap-providers-020` |
| 16 | A universal pair-product obstruction (K11) | "Seed 716651 refutes the universal pair-product obstruction" | `gap-results-014` |
| 17 | P versus NP statements in a Dec 17 report | "not proved here, and not checked by anyone. They should be marked as imported and unverified, or removed." | `gap-results-020` |
| 18 | APW Conjecture 33 (an outside problem) | "refutes APW Conjecture 33"; "two states in one output fibre with different coherent information" | `Obelisk-Full-Picture-19Dec.md` lines 93 and 117 (Dec 19); not checked here |
| 19 | Identifying the F18 turn with the geometric quarter turn | "I will also keep the enacted F18 turn distinct from the geometric quarter turn. The former is an involution." | `O-beal-b-013` |

## 3.3 What the ledger shows

From the results search (`deep-pass-20261222/prior-tests/gap-results.md`) and my reading of the tables above:
- It is good at finding where a claim breaks, and at turning a supplied setup into a small exact result.
- It has closed no famous open problem. The 31-AND bound, K11, P versus NP and the unrestricted entropy inequalities stay open.
- In every line the result that matters is what had to be supplied. The newest synthesis: "No general endogenous selection law, all-size efficient SAT solver, P vs NP settlement, or physical dynamics follows." (`Q152`).
- Atlas totals (2,660) count graded assessments, not verified theorems (`gap-results-048`).


# Part 4. How to run it going forward

A protocol for a person or an AI session. It is written in the terms of `.obl` and the register, and it adds no new word and no new rule. Each step names the register item or the word it uses. Where the record leaves a choice open, the protocol says "declare" instead of choosing; those are Billy's calls.

Templates in this folder:
- `TEMPLATE-internal.md`: the report, in plain sections.
- `TEMPLATE.obl`: the same run in the trusted eight words.
- `WORKED-EXAMPLE.md`: the example below, filled in both forms.

## 4.1 The protocol

**Step 0. Ground.** Use only words and items that exist: the 32 words, the register D1 to D7 and F1 to F22, and named results with their files. Any other word is "adjacent language" and must be marked as such. This is how the Dec 21 run did it: "Executable `.obl` words appear in `code`. ... Mathematical notation and explanatory English are adjacent language. ... I have introduced no new `.obl` primitive." (`conversation/main.md`, 00:40 UTC). Billy's rule: "NO NEW NATIVE RULES." (`gap-billy-016`).

**Step 1. Formulate (F12).** Write `𝓕 = (X, S, T, 𝒜, C)` and a required equality `E` if a rewrite is involved (F14).

| Field | Say | `.obl` |
|---|---|---|
| X, cases | the admissible cases, in a fixed order `0..N-1`; finite, or say how they are bounded | `case` |
| S, readings | what is kept of each case; each a Boolean or multivalued column; the constant 1 only if declared | `read` |
| T, target | the answer that must be fixed | `read` (target column) or an `other`/`change` term |
| 𝒜, constructions | which constructions and interactions are allowed: `other`, `change`, and any admitted law (A1) or selector (A2) | named terms |
| C, cost | `other` free, `change` 1 per distinct node; the work bound for Unknown, in steps or cases; the repair measure (4.2) | stated in the report |

**Step 2. Strip.** List every premise. For each, ask: does the conclusion survive without it (`CANON.md` question 1)? A premise is supplied if removing it admits a case that breaks the conclusion. Name that case.

**Step 3. Test (`covers`).** Run `covers(S, T)`. One of two things comes back:
- `Determined`: no two cases with one record and two answers. The answer is forced.
- `Collision(i₀, j₀)`: the least such pair under the fixed order. The answer is not forced on that pair.

**Step 4. Force (`force`).** For each record value that matters, run `force(S, r, T)`. Report Is, Isn't, Both or Neither, with the least witnesses. Report Unknown only if the work bound ran out, and give the bound. Never write Unknown for Both, or Both for Unknown.

**Step 5. Certificate (`derive`, `prove`, `refute`).** For a pass, `derive` emits a formula from the readings. For a fail, it returns the least twin. State each verdict with `prove` or `refute`. Note that `derive` gives a correct formula, not a cheap one (F17: "no optimality claim"; see 4.4).

**Step 6. Repair.** If there is a collision, find the minimum repair, and say which measure (4.2). Give a lower bound against every permitted rival and a construction that meets it (`CANON.md` question 3). Say where the added distinction could come from, or say that the count does not tell you (`pt-algorithm-006`).

**Step 7. Repeat after composition.** If the result will be composed with another expression, or a step will be applied, run the test again after it: `reuse` for one step, `compile` for all futures (F21, F22). A pass before composition says nothing about after (`ov-chain-012`).

**Step 8. Report.** Four sections, in this order (`Q32`, `CANON.md`):
1. What is forced: the result, the smallest premises, and the certificate.
2. What is supplied: each premise, each collision witness, each choice.
3. The minimum repair: the measure, the lower bound, the construction.
4. The next irreducible reduction: the remaining implication with its quantifiers.

**Step 9. Outcome.** Billy's order names three outcomes: "PROVE REDUCE OR UNIFY" (`Q133`). In terms of the run (my reading):
- **Prove**: the test passes under the stated 𝓕, with a certificate.
- **Reduce**: a premise is shown to be unnecessary (stripping), or a word is shown to reduce to another (as `reuse` to `covers`, `ov-fork-009`).
- **Unify**: two results are shown to be one test on one record (as section 1.12, or the five readings of one obstruction, `O-fork-090`).
- A **refutation** with a witness is a fourth, equal outcome (`Q36`).

**Step 10. Scope and replay.** State the exact file and hypothesis of every "proved" and "Lean-checked". Keep receipts. Run twice. See 4.3.

## 4.2 Choices the record leaves open (declare them)

| Choice | Options in the record | Default to state (my suggestion) |
|---|---|---|
| Repair measure | frozen supplement `⌈log₂ K⌉` (F24, `covers`); re-encoding (F24 note); fewest probes from a menu (Core) | name it in C; report all that apply |
| Least collision order | first index then second (Rust `covers`); arrival scan (Core, v8) | the register's: least pair under a fixed order (F15, D4 O4.5) |
| Constant 1 | available (D5) or an added assumption (F4, F17) | declare it in S |
| Force names | Is, Isn't, Both, Neither (Dec 21); Forced true, Forced false, Free/Undetermined, Infeasible (F16, built) | give both, once |
| Required equality | six kinds (F14) | name the one a rewrite must keep |
| `model` | needed by the existing reader to open a file; ordered out by Billy (`mp-after-016`) | use it only as file scope, and say so |

## 4.3 Known failure modes, with the record's own witness

| Failure | What happened | Guard |
|---|---|---|
| **Smuggled premise** | An AI added "accepted obligation" and promoted it "into a foundational architectural requirement, introducing grants, mandates, acceptance events" (`mp-editions-005`). Billy: "do not smuggle in your own definitions" (`gap-billy-004`). | Step 0 and Step 2. Every word in the report is either a dictionary word, a register item, or marked adjacent. |
| **Claim not scoped to its file and hypothesis** | The fifth Drive synthesis concludes that every "compiled" statement must be scoped to its exact file and hypothesis (write-up, "The proof bank"). The prime-mean result is "a historical report until the actual file is recovered and independently replayed." (`gap-results-025`). | Step 10. Quote the declaration, its file, and its hypotheses; print its axioms. |
| **Certificate generator that dropped its parameters** | "Failed synthesis sends every negative through `EncodeRefutedOneOne`, whose payload drops both source parameters. The generated Lean theorem concerns width one and budget one." (`mp-editions-019`). | Check that the certificate states the same domain, width, budget and claim as the run. A Lean check of a different statement proves nothing about this one. |
| **Two engines disagree on the least collision** | For `R=[0,1,1,0]`, `q=[0,0,1,1]`: Rust `covers` gives (0,3); v8 and Core give (1,2) (`mp-editions-018`; mine). In my random sample the witnesses differed in 255 of 2,050 collisions, while the verdicts always agreed. | Fix the order in the formulation (4.2). Compare verdicts across engines, and compare witnesses only under one order. |
| **Unknown confused with Free** | F16 keeps them apart: Undetermined (Free, Both) is a property of the cases; Unknown is "a property of the checker". The built dictionary text blurs it: "budget-capped or open asymptotic queries return `Undetermined`" (`DICTIONARY.md` section 1, item 6). | Report Both only with its two least witnesses. Report Unknown only with the bound that ran out. |
| **Weights treated as forced** | "**Weights are part of the premise.**" (`Q113`). Equal partitions with different weights give different results (`pt-supplied-007`). | Any entropy, probability or measure goes in the premise list. |
| **Profiles confused with Force answers** | "the names must not be identified" (`mp-peer-005`). | Say which of the two readings a name is. |
| **A geometric reading taken as a derivation** | "I will also keep the enacted F18 turn distinct from the geometric quarter turn." (`O-beal-b-013`). | Treat a geometric match as a reading until a construction joins it. |
| **A lower bound on information read as a mechanism** | "It does not establish the need for an external authority, a random generator or a separately stored bit." (`pt-algorithm-006`). | Report the count and, separately, where the bit could come from. |

## 4.4 The worked example, from the record

**Source.** `conversation/main.md`, Dec 20, 23:59 UTC request and Dec 21, 00:11 UTC answer (sections V to X). The program as run is `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-forced-29580/Direction.obl` (same text in `obl-direction-29580/`); its recorded output is `obl-direction-29580/Direction.json`. I did not run the collection's evaluator. I reproduced every number below with my own code (`checks/algorithm_check.py`, checks 8 to 11).

**The question.** Billy: "Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm." (`Q78`). The claim under test: the present comparison graph alone forces the next graph.

**Formulate.**
- X: the two admitted directions of one positive turn across BC on the chain A – B – C – D: `bc` (B acts on C) and `cb` (C acts on B).
- S: the six comparisons before the turn: AB, AC, AD, BC, BD, CD. They are the same in both cases: 1, 0, 0, 1, 0, 1.
- T: AC after the turn.
- 𝒜: the F18 turn on the graph: when i acts on j, `G'_jk = G_jk ⊕ G_ik` for every other k (`conversation/main.md`, section IX).
- C: `other` free, `change` 1; repair measured in bits.

**Run.**

| | AB | AC | AD | BC | BD | CD |
|---|---:|---:|---:|---:|---:|---:|
| Before | 1 | 0 | 0 | 1 | 0 | 1 |
| B acts on C | 1 | **1** | 0 | 1 | **0** | 1 |
| C acts on B | 1 | **0** | 0 | 1 | **1** | 1 |

(Table from `conversation/main.md`, section VII; mine, check 8.)

**The program, as recorded** (`obl-forced-29580/Direction.obl`, exact):

```obl
model Direction { case [bc,cb] }
read r01 = [1,1]
read r02 = [0,0]
read r03 = [0,0]
read r12 = [1,1]
read r13 = [0,0]
read r23 = [1,1]
read direction = [0,1]
read ac = [1,0]
read bd = [0,1]
prove force(r12,1,ac,"free")
refute force(r12,1,ac)
refute covers([r01,r02,r03,r12,r13,r23],ac)
refute derive([r01,r02,r03,r12,r13,r23],ac)
prove covers([r01,r02,r03,r12,r13,r23,direction],ac)
prove derive([r01,r02,r03,r12,r13,r23,direction],ac)
prove force(direction,0,ac,1)
prove force(direction,1,ac,0)
prove force(direction,0,bd,0)
prove force(direction,1,bd,1)
prove force(r12,1,other(ac,bd),1)
prove force(r12,1,change(ac,bd),0)
```

**Recorded results** (`Direction.json`), with my reading:

| Judgment | Recorded evidence | Meaning |
|---|---|---|
| `force(r12,1,ac)` | `"status":"free"`, least_true 0, least_false 1 | Both: AC after is not forced |
| `covers([six],ac)` | `"collision":[0,1]`, `"supplement_labels":2` | the two directions share every record and differ on AC; repair width `⌈log₂ 2⌉ = 1` bit |
| `derive([six],ac)` | `"least_twin":[0,1]` | no formula exists; the twin is the certificate |
| `covers([six, direction],ac)` | `"status":"determined"` | one added bit, the direction, repairs it |
| `force(r12,1,other(ac,bd),1)` | forced true | exactly one of AC and BD becomes positive: forced |
| `force(r12,1,change(ac,bd),0)` | forced false | they never both become positive: forced |

**Report.**
1. Forced: the fused profile of a positive turn is the same in either direction (section V of the answer, reported Lean-checked); and AC ⊕ BD = 1, AC · BD = 0. "**Exactly one of the two new comparisons must become positive.**"
2. Supplied: the direction. Witness: cases 0 and 1 (bc, cb), same record, AC = 1 against 0. Verdict on the claim: "**REFUTED**, for the claim that the complete present comparison graph alone forces the next comparison graph whenever either positive direction is permitted."
3. Minimum repair: one bit, by all three measures (mine, check 11). "One additional bit is necessary and sufficient to distinguish the two admitted directions in this example." And: "The lower bound concerns information. **It does not establish the need for an external authority, a random generator or a separately stored bit.**"
4. Next reduction: "**Does the distinction determining where that forced result participates next already exist somewhere in the complete operative expression?**" Billy's next order at 00:27 UTC attacked exactly that (`Q8`), and the 00:40 answer is item 17 of Part 3.

**What the example teaches.**
- The algorithm did not answer a plain yes or no. It split the claim into what is forced (the profile, the parity of AC and BD) and what is supplied (which side changes), with a witness and a one-bit repair.
- The recorded `derive` certificate for the repaired record is correct but not cheap: 1,074 characters with 20 `change` nodes (counted from `Direction.json`), where `other(bit(1), direction)` gives AC with no paid step (ac = [1,0], direction = [0,1]). That is F17's "no optimality claim" in practice. If cost matters, search for the cheapest formula as a separate step (`build`, `encode`).

---

## What I could not check

- I ran no Lean, no Rust, no Swift and no Python from the collection. Every "Lean-checked", "proved" and "verified" above is the source's own word, except where marked "mine".
- Drive files (`drive:`) are not in this repo. Their quotes come from the deep-pass claims, which were checked against those files by earlier sessions, not by me.
- The overnight work of Dec 21 is rebuilt from screen recordings. 121 gaps remain open (`deep-pass-20261222/WRITE-UP.md`, "The Codex recovery count"). I did not unpack the split recovery zips; I relied on the deep-pass claims for them.
- I did not count the sessions that received the Dec 20 order "FORCIBLY USE OBELISK ALGORITHM TO PROVE REDUCE OR UNIFY".
- I did not check the outside results that the Dec 19 overview lists under its two theorems, including the APW Conjecture 33 refutation.
- My check of the "two mathematical structures" claim is finite linear algebra over GF(2) with up to 6 dimensions and random forms. It is not a proof, though the identity it checks is standard.
- The 26,000 claims in `deep-pass-20261222/claims/` were searched by keyword, not read in full. Some uses of the algorithm may be missing from Part 2.
- The two sibling documents (`framework-20261223/FRAMEWORK.md`, `obl-20261223/OBL.md`) were not on the remote when I looked, so I could not align with them.
- The five Dec 22 to 23 syntheses on Billy's Drive were read only through the write-up's quotes.

## Dimensions the starting list missed

1. **The certificate and its canonical form.** Proof-or-collision (F17, `derive`), the least-pair rule (D4 O4.5, F15), receipts and double runs. The algorithm is only as deterministic as its witness order.
2. **Unknown as a resource contract.** The work bound is part of C, counted in steps or cases (F16).
3. **The repair has three measures,** not one (section 1.4).
4. **The commutation record.** Most Obelisk records are comparisons, so most obstructions are radicals of the commutation form (section 1.12).
5. **Refusal is observable.** What may be erased depends on what every authorized use can lose; permission and refusal belong in the view (`gap-providers-012`, `gap-providers-014`).
6. **Who asks, and when.** "The strongest shared question is how much a machine must retain when the person choosing its next task can change." (`gap-portfolio-015`). Timing of the question changes the memory cost.
7. **Layers that do not collapse.** Existence, sufficiency, transition, memory, acquisition, enactment (the Dec 22 spine, `Q99` to `Q101`); the Reductions answer lists ten (`gap-portfolio-004`). Each has its own minimum.
8. **Symmetry as the source of collisions.** What a frame turn fixes, no record resolves (`Q164`); bare exchange symmetry gives silence (`r3-asks-007`).
9. **Direction from asymmetry of what is forced.** "Strict containment of forced-question sets determines the unique direction of new answers" (`Q87`), and three-valued records (free, forced 0, forced 1) per question.
10. **Weights as premises** (`Q113`). Entropy enters only with a supplied law.
11. **The algorithm applied to its own language.** Words removed or reduced: permission, contact, `reuse` to `covers`, `recover` to `covers` and `force`.
12. **Inner product as a condition.** Angles exist only when nothing coalesces under repeated action (`Q161` to `Q163`).

## Where the record contradicts itself

1. **The four names.** F16 proposes both = forced true, neither = forced false, is and isn't = undetermined, and says the names "must not be identified" (`mp-peer-005`). The Dec 21 naming gives the Force answers the profile names Is, Isn't, Both, Neither (`ov-chain-008`). The 31-word design orders the answers in Belnap's knowledge order, "`Free -> {ForcedFalse, ForcedTrue} -> Infeasible`" (`gap-providers-016`), which in Belnap's usual naming would swap both and neither (`gap-providers` reader's inference).
2. **"Undetermined".** In F16 it means both answers occur (Free). In `DICTIONARY.md` "budget-capped or open asymptotic queries return `Undetermined`", which is F16's Unknown. `VerdictVal` lists `Undetermined` beside `Proved`, `Refuted`, `Infeasible`.
3. **Minimum repair.** The working method adds the least distinction (Dec 18, `CANON.md`, Dec 21). The register keeps only the coarsest record and rolled F24 back (`Q114`, `Q117`). The built `covers` still returns F24's width (`gap-providers-001`). Core returns a probe count from a menu (`Q69`). Three measures, one name.
4. **Least collision.** Rust `covers` and v8 (and Core) return different least pairs on the same rows (`mp-editions-018`). Each calls its own pair canonical.
5. **The constant 1.** D5 treats it as available; F4 and F17 treat it as an added assumption (`r3-register`; `mp-register-012`).
6. **"Four questions".** `CANON.md` has four (forced, supplied, repair, next). The A1 section of Dec 20 has four different ones (`pt-algorithm-009`). The quadratic-codes dossier has a third set of "four Obelisk Canon questions" (`F-outside-049-003`).
7. **The step lists.** Six steps (Dec 18), four moves (Dec 20), four questions (`CANON.md`), a ten-item checklist (Dec 21), and four dossier variants all carry the name and differ at the start and the end (Part 2).
8. **`model`.** Billy ordered it out (`mp-after-016`). The built dictionary keeps 32 words with `model`; the 31-word version was never built (`Q20`); the blueprint keeps it as file scope only (`mp-editions-003`). The worked example still opens with `model Direction { case [bc,cb] }`.
9. **Derived or supplied.** Register texts say "derived" for many items; every status file says `supplied`, with no Lean file and no test attached (`r3-register`; `spec/F15/status.yaml`).
10. **Recovery as the centre.** An Observatory answer of Dec 21, 00:15 UTC: "I made the mathematics of recovery, retention and transfer the organizing principle of the whole undertaking. **Both of these sessions had already identified why that was insufficient.**" (`O-newest-063`). The Dec 22 spine organizes around keeping and cost again (`O-newest-002`). Neither answers the other.
11. **What the quarter turn needs.** One overnight answer says "Nothing about angles, orthogonality, entropy, Hilbert space or spatial dimension has been stipulated." (`pt-supplied-013`). Another, about the same line: "We still supply a real linear rank condition and a common weighted record." (`pt-supplied-014`). Both can be true of different steps, but the reports do not say which step needs which.
12. **"Zero `Classical.choice`".** `DICTIONARY.md` claims zero `Classical.choice` for its kernel. The recovery theorem it rests on uses `Classical.choose` in its proof (`Recovery.lean`), and `CANON.md` allows `Classical.choice` among the permitted axioms. These are different files, so this is a tension in wording, not a false statement I could show.

## Sources

Every id used above, with its file, line and date as recorded in `deep-pass-20261222/` (`claims/`, `prior-tests/`, `missing-pass/`). The exact quote for each is in that id's `.jsonl` line. `drive:` files are on Billy's Drive and not in this repo.

| Id | File and line | Date |
|---|---|---|
| `Q1` | `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md`:5 | 2026-12-12 |
| `Q2` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45`:4185 | 2026-12-13 12:31 UTC |
| `Q3` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3086 | 2026-12-21 00:11 UTC |
| `Q4` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md`:19 | 2026-12-17 or later |
| `Q7` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md`:22 | 2026-12-17 or later |
| `Q8` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3276 | 2026-12-21 00:27 UTC |
| `Q12` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45`:4218 | 2026-12-13 12:31 UTC |
| `Q13` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45`:4220 | 2026-12-13 12:31 UTC |
| `Q15` | `6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean`:5 | 2026-12-05 or earlier |
| `Q16` | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean`:2 | 2026-12-15 or earlier |
| `Q17` | `3-studies/apps-and-tools/earlier/obelisk-core/README.md`:34 | 2026-12-13 |
| `Q18` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md`:22 | by 2026-12-18 |
| `Q20` | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md`:73 | 2026-12-21 |
| `Q22` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3976 | 2026-12-21 00:40 UTC |
| `Q23` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3920 | 2026-12-21 00:40 UTC |
| `Q32` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/29`:5716 | 2026-12-17 17:10 UTC |
| `Q35` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28`:10704 | 2026-12-18 19:23 UTC |
| `Q36` | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md`:112 | 2026-12-17, 03:45 |
| `Q37` | `3-studies/whole-picture-and-reviews/grand-synthesis-1218-d/Turns.tsv`:65 | 2026-12-17 |
| `Q40` | `3-studies/outside-problems/lane3-dynamic-ports-noisy-synthesis-and-approval/lean/ObeliskAlgorithmForcedSynthesis.lean`:13 | date unknown |
| `Q42` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md`:19 | 2026-12-17 or later |
| `Q45` | `3-studies/apps-and-tools/earlier/obelisk-core/README.md`:33 | 2026-12-13 |
| `Q50` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js`:22.1.6373 | 2026-12-13 18:07 UTC |
| `Q54` | `6-older/20261222-repo-obelisk-theory/theory/sources/l3-closure/ORIGINAL-DIALOGUE.md`:2011 | 2026-09-22 |
| `Q61` | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/retired-2026-12-08-gameplan/obelisk_v4_master_gameplan.md`:34 | 2026-12-08 |
| `Q66` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6`:2185 | 2026-12-20 02:21 UTC |
| `Q67` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6`:2437 | 2026-12-20 02:30 UTC |
| `Q68` | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs`:214 | date unknown |
| `Q69` | `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Compiler.swift`:32 | 2026-12-13 |
| `Q74` | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs`:966 | date unknown |
| `Q78` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:2552 | 2026-12-20 23:59 UTC |
| `Q85` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3922 | 2026-12-21 00:40 UTC |
| `Q86` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3982 | 2026-12-21 00:40 UTC |
| `Q87` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3928 | 2026-12-21 00:40 UTC |
| `Q88` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md`:17 | by 2026-12-18 |
| `Q89` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md`:22 | by 2026-12-18 |
| `Q99` | `drive:THE-OPERATIONAL-SPINE.md`:27 | 2026-12-22 23:06 UTC (Drive time) |
| `Q101` | `drive:THE-OPERATIONAL-SPINE.md`:32 | 2026-12-22 23:06 UTC (Drive time) |
| `Q106` | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26759-4efe-76b1-b0b8-2292d8568d7c.js`:35.1.8852 | 2026-12-17 07:23 UTC |
| `Q107` | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26759-4efe-76b1-b0b8-2292d8568d7c.js`:35.1.8852 | 2026-12-17 07:23 UTC |
| `Q110` | `drive:HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md`:3 | 2026-12-23 00:50 UTC (Drive time) |
| `Q113` | `drive:Codex-Obelisk-recursive-foundations-exact-source-addendum-20261223.zip!README.md`:9 | 2026-12-23 00:54 UTC (Drive time) |
| `Q114` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md`:13 | by 2026-12-18 |
| `Q116` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/F23-F24-rolled-back.md`:38 | 2026-12-18 |
| `Q117` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/archive/F23-F24-rolled-back.md`:1 | 2026-12-18 |
| `Q118` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a288cc-d32f-75f3-a792-fdf4486cb123.js`:20.2.1806 | 2026-12-18 20:31 UTC |
| `Q119` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a288cc-d32f-75f3-a792-fdf4486cb123.js`:20.2.1913 | 2026-12-18 20:38 UTC |
| `Q127` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js`:22.1.155 | 2026-12-13 14:08 UTC |
| `Q128` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js`:22.1.880 | 2026-12-13 14:44 UTC |
| `Q129` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js`:22.1.7452 | 2026-12-13 19:07 UTC |
| `Q130` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js`:22.1.7461 | 2026-12-13 19:10 UTC |
| `Q131` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js`:22.1.7862 | 2026-12-13 19:23 UTC |
| `Q133` | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a266e7-3e80-7882-aeef-aa69f9fac4bc.js`:9.1.32610 | 2026-12-20 09:29 UTC |
| `Q140` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md`:22 | by 2026-12-18 |
| `Q145` | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md`:34 | by 2026-12-21 00:39 UTC (sealed archive) |
| `Q150` | `3-studies/exchange-and-witnesses/compose-contact-29199/Join.md`:20 | by 2026-12-21 00:39 UTC (sealed archive) |
| `Q151` | `drive:RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md`:19 | 2026-12-23 02:52 UTC (Drive time) |
| `Q152` | `drive:RESEARCH-TRAJECTORY-AND-RECURSIVE-CONTACT.md`:44 | 2026-12-23 02:52 UTC (Drive time) |
| `Q156` | `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Sign.swift`:118 | 2026-12-13 (Core) |
| `Q157` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md`:25 | by 2026-12-18 |
| `Q158` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md`:27 | by 2026-12-18 |
| `Q159` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md`:27 | by 2026-12-18 |
| `Q161` | `3-studies/exchange-and-witnesses/metric-29078/Read.md`:24 | by 2026-12-21 00:39 UTC (sealed archive) |
| `Q162` | `3-studies/exchange-and-witnesses/metric-29078/Read.md`:21 | by 2026-12-21 00:39 UTC (sealed archive) |
| `Q163` | `drive:PROOF-BANK-AND-MEMORY-LAW.md`:54 | 2026-12-23 03:49 UTC (Drive time) |
| `Q164` | `3-studies/exchange-and-witnesses/frame-query-01a290db/Result.md`:5 | by 2026-12-21 00:39 UTC (sealed archive) |
| `Q165` | `drive:PROOF-BANK-AND-MEMORY-LAW.md`:22 | 2026-12-23 03:49 UTC (Drive time) |
| `Q166` | `drive:PROOF-BANK-AND-MEMORY-LAW.md`:26 | 2026-12-23 03:49 UTC (Drive time) |
| `Q168` | `3-studies/exchange-and-witnesses/metric-29078/Read.md`:9 | by 2026-12-21 00:39 UTC (sealed archive) |
| `A-obl-002-029` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/contacts/Theorem.md`:9 | 2026-12-20 |
| `F-outside-045-001` | `4-outside-problems/24cell_contextuality_dossier_p1_p15/24cell_dossier_sources_lean4_ontology_and_code.zip!24cell_contextuality_dossier_p1_p15/01_MONOLITHIC_HUMAN_AND_AI_DOSSIER.md`:41 | 2026-12-22 |
| `F-outside-047-001` | `4-outside-problems/obelisk_cone3d_2adic_session_dossier.zip!obelisk_cone3d_2adic_session_dossier/docs/01_SESSION_CHRONICLE_AND_REASONING_ARC.md`:3 | 2026-12-21 |
| `F-outside-047-002` | `4-outside-problems/obelisk_em_p7_sibson_chain_rule_complete_dossier.zip!obelisk_em_p7_sibson_chain_rule_complete_dossier/01_MASTER_DOSSIER_DOCS/OBELISK_SIBSON_COMPLETE_DOSSIER.md`:6 | 2026-12-21 |
| `F-outside-047-006` | `4-outside-problems/obelisk_em_p7_sibson_chain_rule_complete_dossier.zip!obelisk_em_p7_sibson_chain_rule_complete_dossier/01_MASTER_DOSSIER_DOCS/OBELISK_SIBSON_COMPLETE_DOSSIER.md`:180 | 2026-12-21 |
| `F-outside-047-007` | `4-outside-problems/obelisk_em_p7_sibson_chain_rule_complete_dossier.zip!obelisk_em_p7_sibson_chain_rule_complete_dossier/01_MASTER_DOSSIER_DOCS/OBELISK_SIBSON_COMPLETE_DOSSIER.md`:181 | 2026-12-21 |
| `F-outside-048-002` | `4-outside-problems/obelisk_fourth_moment_all_n_session_dossier.zip!obelisk_fourth_moment_all_n_session_dossier/01_ARC_OF_REASONING/01_METHODOLOGY_OBELISK_ALGORITHM.md`:9 | 2026-12-21 |
| `F-outside-049-001` | `4-outside-problems/quadratic_ecc_obelisk_master_dossier_phases1_to_13.zip!quadratic_ecc_obelisk_master_dossier_phases1_to_13/00_MASTER_INDEX_AND_DOSSIER/MASTER_DOSSIER.md`:5 | 2026-12-21 |
| `F-outside-049-003` | `4-outside-problems/quadratic_ecc_obelisk_master_dossier_phases1_to_13.zip!quadratic_ecc_obelisk_master_dossier_phases1_to_13/05_VERBATIM_CODE_PROOFS_AND_RECEIPTS/OBELISK_PHASE12.md`:5 | 2026-12-21 |
| `O-beal-b-013` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!10-sprint30f/Beal-late-F18-chronology.md`:146 | date unknown |
| `O-blueprint-036` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md`:271 | 2026-12-21 |
| `O-fork-055` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0527-to-0547-reconstruction.md`:749 | 2026-12-21 |
| `O-fork-090` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Fork-Blueprint-arc.md`:179 | 2026-12-21 |
| `O-newest-002` | `drive:THE-OPERATIONAL-SPINE.md`:7 | 2026-12-22 |
| `O-newest-008` | `drive:THE-OPERATIONAL-SPINE.md`:46 | 2026-12-22 |
| `O-newest-063` | `drive:Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!sources/SRC-42766e6c14292d52-POST-CUTOFF-EXACT.jsonl#entry-221.md`:1 | 2026-12-21 |
| `gap-billy-004` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Native-rate-Fork-geometry-and-pivot.md`:138 | Dec 21, about 3:46 AM UI |
| `gap-billy-008` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:2552 | 2026-12-20 23:59:24 UTC |
| `gap-billy-016` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/1`:2426 (key 1.1.7608) | 2026-12-20 18:48:05 UTC |
| `gap-geometry-007` | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/03_third_pass_whole_picture.md`:33 | 2026-12-22 |
| `gap-geometry-008` | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/03_third_pass_whole_picture.md`:95 | 2026-12-22 |
| `gap-geometry-009` | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/03b_update_after_reading_the_rest.md`:52 | 2026-12-22 |
| `gap-geometry-018` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md`:178 | 2026-12-21 UI after 6:48 AM |
| `gap-geometry-019` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md`:112 | 2026-12-21 UI 6:48 AM |
| `gap-geometry-028` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/OCR-S09-all-registered.md`:6259 | 2026-12-21 UI 4:57 AM |
| `gap-portfolio-004` | `4-outside-problems/20261222-repo-obelisk-research-20261220/conversation/Reductions.md`:963 | 2026-12-21T00:33:46Z |
| `gap-portfolio-015` | `4-outside-problems/20261222-repo-obelisk-research-20261220/Synthesis.md`:5 | 2026-12-20 |
| `gap-portfolio-017` | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-Full-Picture-19Dec.md`:170 | 2026-12-19 |
| `gap-providers-001` | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md`:44 | 2026-12-19 (dictionary of Dec 19 11:09 UTC per FINDINGS) |
| `gap-providers-002` | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs`:1053 | date unknown |
| `gap-providers-012` | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/lang.pdf`:p.2 | about 2026-12-08 to 12-10 |
| `gap-providers-014` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/Blueprint.md`:32 | 2026-12-20 |
| `gap-providers-016` | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md`:62 | 2026-12-18 to 12-21 (packaged 12-21) |
| `gap-providers-020` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Atlas-morning-supplement.md`:86 | 2026-12-21, about UI 8:42 AM |
| `gap-providers-024` | `3-studies/whole-picture-and-reviews/verbatim-29199/agy.md`:13 | date unknown (December) |
| `gap-providers-025` | `3-studies/whole-picture-and-reviews/verbatim-29199/agy.md`:15 | date unknown (December) |
| `gap-providers-026` | `3-studies/whole-picture-and-reviews/verbatim-29199/grok.md`:939 | 2026-12-19 03:15:54 UTC |
| `gap-results-003` | `4-outside-problems/20261222-repo-obelisk-research-20261220/Top-25.md`:337 | 2026-12-20 |
| `gap-results-006` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Atlas-arc.md`:49 | 2026-12-21 (UI about 9:50 AM) |
| `gap-results-014` | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v6/audit-8d-2026-12-18/THEOREMS_LEDGER.md`:137 | 2026-12-18 |
| `gap-results-020` | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-harper-rank8-fullchain-referee.md`:77 | 2026-12-17 |
| `gap-results-024` | `drive:THE-OPERATIONAL-SPINE.md`:80 | 2026-12-22 |
| `gap-results-025` | `drive:THE-OPERATIONAL-SPINE.md`:80 | 2026-12-22 |
| `gap-results-026` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md`:712 | date unknown |
| `gap-results-028` | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md`:41 | 2026-12-21 |
| `gap-results-030` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md`:32 | 2026-12-21 |
| `gap-results-031` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md`:115 | 2026-12-21 |
| `gap-results-033` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/latex/Beal-arc.tex`:1747 | 2026-12-21 |
| `gap-results-037` | `4-outside-problems/sporadic_sics_full_dossier_waves1_7.zip!sporadic_sics_full_dossier_waves1_7/06_CONJECTURES_DEAD_ENDS_AND_FRONTIERS.md`:30 | 2026-12-21 |
| `gap-results-048` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Atlas-arc.md`:49 | 2026-12-21 |
| `mp-after-016` | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md`:73 | date unknown (turn 32 of a session whose first turns are 2026-12-18); dossier packaged 2026-12-21 |
| `mp-editions-003` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/Report.md`:293 | 2026-12-20 21:57 UTC |
| `mp-editions-005` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1850 | 2026-12-20 23:42:52 UTC |
| `mp-editions-006` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1910 | 2026-12-20 23:55:59 UTC |
| `mp-editions-012` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-final-20261220/Report.md`:97 | 2026-12-20 21:57 UTC |
| `mp-editions-015` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-settlement-20261220/Settlement.md`:127 | 2026-12-20 20:43 UTC |
| `mp-editions-018` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md`:63 | 2026-12-20 18:44 UTC |
| `mp-editions-019` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md`:78 | 2026-12-20 18:44 UTC |
| `mp-implfork-002` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1850 (message 7197) | 2026-12-20 23:42:52 UTC (supersedes implementation.md 22:57:04) |
| `mp-implfork-007` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md`:36 | 2026-12-20 (Blueprint.md edition date; delivered 22:39 UTC) |
| `mp-lastturns-016` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3954 | 2026-12-21 00:40:38 UTC |
| `mp-lastturns-017` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3776 | 2026-12-21 00:40:38 UTC |
| `mp-mainearly-015` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:1173 | 2026-12-20 21:57:26 UTC |
| `mp-peer-005` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md`:29 | by 2026-12-19 |
| `mp-peer-015` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md`:27 | by 2026-12-18 |
| `mp-peer-018` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3159 | 2026-12-21 00:11 UTC |
| `mp-register-006` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F3/text.md`:3 | by 2026-12-18 |
| `mp-register-007` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/_layers/01-foundation.preamble.md`:3 | by 2026-12-18 |
| `mp-register-011` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md`:14 | by 2026-12-18 |
| `mp-register-012` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md`:12 | by 2026-12-18 |
| `mp-register-013` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md`:15 | by 2026-12-18 |
| `ov-beal-002` | `5-conversations/20261222-codex-recovery-additions/new-in-1.69GB-version.zip!12-sprint30h/Beal-native-rate-fill-ins.md`:7 | 2026-12-21 local (report gives no date), inside the UI 7:43 AM answer (G00440) |
| `ov-beal-006` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md`:28 | 2026-12-21 local (report gives no date), early morning, clock footer not visible |
| `ov-beal-008` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!10-sprint30f/Beal-late-F18-chronology.md`:248 | 2026-12-21 local (report gives no date), UI 7:43 AM |
| `ov-beal-011` | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md`:61 | 2026-12-21 local (report gives no date), after the UI 9:55 AM footer |
| `ov-beal-012` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!05-sprint30-completion/Beal-morning-supplement.md`:438 | 2026-12-21 local (report gives no date), UI about 9:58 AM |
| `ov-beal-014` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!08-sprint30d/Beal-0853-to-0935-visible-provenance.md`:83 | 2026-12-21 local (report gives no date), UI 9:05 AM |
| `ov-beal-015` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md`:467 | 2026-12-21 local (report gives no date), UI 8:27 to 8:36 AM |
| `ov-beal-016` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md`:409 | 2026-12-21 local (report gives no date), UI about 8:10 AM |
| `ov-beal-018` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Beal-arc.md`:699 | 2026-12-21 local (report gives no date), near UI 10:47 AM |
| `ov-chain-004` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!07-sprint30c/Native-rate-S09-appendix.md`:211 | 2026-12-21, UI after the 1:07 AM footer |
| `ov-chain-008` | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/T02-language-memory-reconstruction.md`:26 | 2026-12-21, UI between 10:15 and 10:42 AM |
| `ov-chain-009` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:355 | 2026-12-21, UI 1:00 AM answer |
| `ov-chain-010` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:217 | 2026-12-21, UI 12:53 AM |
| `ov-chain-011` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:413 | 2026-12-21, UI about 1:00 AM |
| `ov-chain-012` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:457 | 2026-12-21, UI about 1:00 AM |
| `ov-chain-013` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md`:536 | 2026-12-21, UI 6:48 AM |
| `ov-chain-016` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/VERBATIM-LOAD-BEARING-EXCERPTS.md`:552 | 2026-12-21, UI 8:36 AM |
| `ov-chain-017` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md`:43 | 2026-12-21, UI 8:17 AM |
| `ov-fork-005` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:251 | Dec 21 overnight, UI 12:35 AM (phone display) |
| `ov-fork-008` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:212 | Dec 21 overnight, UI 1:18 AM (phone display) |
| `ov-fork-009` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:212 | Dec 21 overnight, UI 1:18 AM (phone display) |
| `ov-fork-011` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:426 | Dec 21 overnight, UI 12:19 AM and 12:35 AM (phone display) |
| `ov-fork-019` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0527-to-0547-reconstruction.md`:161 | Dec 21 overnight, UI 5:47 AM footer (phone display) |
| `ov-fork-020` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0527-to-0547-reconstruction.md`:901 | Dec 21 overnight, UI 5:47 AM footer (phone display) |
| `ov-fork-021` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Fork-load-bearing-excerpts-sprint30.md`:364 | Dec 21 overnight, UI 8:17 AM footer (phone display) |
| `ov-fork-024` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!06-sprint30b/Fork-0118-to-0124-contact-permission.md`:894 | Dec 21 overnight, UI 1:25 AM (phone display) |
| `pt-algorithm-006` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:3110 | 2026-12-21 00:11 UTC |
| `pt-algorithm-009` | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`:657-661 | 2026-12-20 UTC (session of Dec 20-21) |
| `pt-algorithm-016` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/14`:3 | 2026-12-17 |
| `pt-algorithm-018` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md`:34 | 2026-12-17 or later |
| `pt-algorithm-024` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Five-01a289a3/Proofs/recovered/7c56133e5e43dd5d.md`:166 | 2026-12-12 |
| `pt-supplied-001` | `drive:EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md`:section III | 2026-12-23 01:27:59 UTC (Drive modified time) |
| `pt-supplied-007` | `drive:Codex-Obelisk-recursive-foundations-exact-source-addendum-20261223.zip!common-29199-Result.md`:33 | study date not given; added to Drive 2026-12-23 00:54 UTC |
| `pt-supplied-012` | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md`:35 | 2026-12-21, UI about 9:58 AM |
| `pt-supplied-013` | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md`:41 | 2026-12-21, UI about 9:58 AM |
| `pt-supplied-014` | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md`:17 | 2026-12-21, UI 9:55 AM |
| `pt-supplied-020` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:266 | 2026-12-21, UI 12:35 AM |
| `pt-supplied-021` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md`:317 | 2026-12-21, UI 12:35 AM |
| `pt-supplied-022` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:396 | 2026-12-21, UI about 1:00 AM |
| `pt-supplied-023` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!02-current/Midnight-foundation-excerpts-sprint30.md`:413 | 2026-12-21, UI about 1:00 AM |
| `pt-supplied-027` | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md`:13 | register in place by 2026-12-18 |
| `r3-architecture-016` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md`:304 | 2026-12-20 |
| `r3-architecture-017` | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-implementation-edition/Blueprint.md`:1038 | 2026-12-20 |
| `r3-asks-007` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/9`:34355 | 2026-12-20T12:52:29Z |
| `r3-asks-032` | `3-studies/exchange-and-witnesses/wave-function-01a288f9/synthesis-final/output/pdf/Obelisk-Foundations.pdf`:p.1 | date not in file |
| `r3-cost-002` | `drive:THE-OPERATIONAL-SPINE.md`:line 60 | 2026-12-22 23:06 UTC (Drive) |
| `r3-cost-007` | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md`:line ~516 (G00311) | Dec 21, UI 8:27 AM (add 3h for UTC) |
| `r3-cost-008` | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!13-sprint30i/Beal-middle-native-rate-reconstruction.md`:line ~526 (G00311) | Dec 21, UI 8:27 AM (add 3h for UTC) |
| `r3-cost-012` | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29199-f285-7a13-8fa2-fbbe89cf00d2.js`:key 9305 | 2026-12-20 13:11:18 UTC |
| `r3-cost-014` | `3-studies/exchange-and-witnesses/exponential-29199/Read.md`:last paragraph | 2026-12-20 (sealed by Dec 21 00:39 UTC) |
| `r3-cost-020` | `3-studies/observatory-NOT-AUTHORITATIVE/GrandFinal/Inquiry.md`:model section | 2026-12-20 (Dec 20 GrandFinal folder) |
| `r3-cost-023` | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/provenance_sources/upstream_transcripts/feasibility_transcript.md`:line 7519 | 2026-12-18 |
| `r3-cost-024` | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/provenance_sources/upstream_transcripts/feasibility_transcript.md`:line 7506 | 2026-12-18 |
| `r3-cost-025` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js`:key 21025 | 2026-12-18 08:39:38 UTC |
| `r3-cost-027` | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md`:line 1042 | 2026-12-18 |
| `r3-cost-028` | `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint83/REPORT83.md`:line 21 | 2026-12-18 |
| `r3-cost-039` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js`:key 7440 | 2026-12-13 19:07:02 UTC |
| `r3-cost-040` | `3-studies/computation/force-complexity-01a288cc/README.md`:section 'The standard complexity definitions' | Dec 18-20 (undated) |
| `r3-cost-051` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a267b6-5db1-7e20-b07c-ece0ee34678b.js`:key 8343 | 2026-12-12 21:25:47 UTC |
| `r3-cost-052` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a267b6-5db1-7e20-b07c-ece0ee34678b.js`:key 8142 | 2026-12-12 21:18:31 UTC |
| `r3-cost-053` | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26848.md`:after message 4231 | 2026-12-12 14:42:39 UTC |
| `r3-cost-054` | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26848.md`:message 4231 | 2026-12-12 14:42:39 UTC |
| `r3-cost-057` | `drive:Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip!BREAKTHROUGH-READING-MAP.md`:section 2 | 2026-12-22 (Drive) |
| `r3-physics-027` | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5`:5777 (key 5.1.16045) | 2026-12-20 13:01:45 UTC |
| `r3-physics-030` | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!10-sprint30f/foundation-other-editions/obl-complete-edition/Blueprint.md`:981 | 2026-12-20 or 21 (edition, no time) |
| `r3-physics-038` | `2-core-and-proofs/20261222-repo-obelisk-v6/blueprint/src/dynamics.tex`:184 | by 2026-12-22 (repo copy) |
| `r3-physics-039` | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-audit522/register.csv`:6365 | unknown |

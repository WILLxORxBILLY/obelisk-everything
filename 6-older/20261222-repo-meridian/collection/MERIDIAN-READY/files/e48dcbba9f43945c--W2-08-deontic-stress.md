# W2-08 Deontic stress test: the mandate and a three-level MERIDIAN

Wave 2, agent 8. Started 14:57:46 CDT. Everything below is PROPOSED unless tagged otherwise. Nothing here is a ruling and no tag changes. "Proved" or "survives" means conditional coherence under stated premises, never empirical truth. Obelisk has no empirical validation. A = the axiom; V = the score. A's word string (RULINGS 12:54) is not reproduced. The STIT paraphrase of A held in SCOPE-04 is not reproduced either: it must stay out of every agent-facing file. The OS mapping is not named.

Sources read for this pass: SYSTEM-BOUNDARY 01:50 (m135802, l.592-633) and 22:48 items 7-9 (l.530-560); SCOPE-04 encodings block (l.25-70); deep-scan FINAL-SYNTHESIS §1H (H1-H7, proposals marked NEW-COND); the wave 1 digests, W1-03 above all. Literature is cited from prior knowledge: I fetched nothing this session.

## 0. Objects under test

- **M-rise**: O[Leads stit: V rises toward 1]. This is Will's 22:48 draft (l.474). Read per window, it is withdrawn (01:50 item 1).
- **M-delta**: O[Leads stit: ΔV ≥ 0] (SCOPE-04).
- **M-end**: O(V = 1). SCOPE-04 already flags it as ill-formed if V = 1 cannot be reached.
- **M-level**: O(V → 1), read as "V as high as feasible". Will's gloss in 02:47 item 8. His choice between the rise form and the level form is still OPEN (02:47 item 8).
- **M-argmax**: π* = argmax E[V | π, K, X] (SCOPE-04).
- **M-dom**: the candidate I build here, a course-level conditional dominance ought (§3).
- **M-sat**: a satisficing variant (§3, alternative only).

The hierarchy under test (wave 1 consensus, PROPOSED):
- L1 = A, held outside.
- L2 governs Hermes's translation into work orders.
- L3 governs the conduct of the three leads.
- V is judged over a course (01:50 item 1). The mandate applies only where a state is observed (01:50 item 3; 22:48 item 3).

## 1. Findings

### F1. Contrary-to-duty (Chisholm)

- [FACT] In SDL the Chisholm quartet is either inconsistent or redundant. Dyadic deontic logic (DDL) keeps it consistent. (Chisholm 1963; SEP "Deontic Logic" §Chisholm, cited in W1-03.) The deep scan's H3 (PROPOSED, NEW-COND) says the same for the record's encoding, and adds that the configuration arises only if a fourth contrary-to-duty norm is put on the same party.
- [PROPOSED] **There are two places CTD can arise.**
  - (a) **The L2-L3 joint.** One norm says the leads ought to execute valid orders. The CTD norm would say: if an order is invalid, the leads ought to flag it or refuse it. "Valid" means derivable from A, and A is outside (02:47 4b). So the leads cannot knowingly satisfy that CTD norm. Under epistemic STIT (Broersen; Lyon and van Berkel, cited in W1-03) the CTD norm is not a genuine obligation for them. The verdict is that no CTD norm on the leads should be conditioned on L2 validity. This is W1-03 R6, now given its reason: the leads cannot know when the condition holds.
  - (b) **The state-existence joint.** 01:50 item 3 makes the mandate a conditional, O(mandate | σ), where σ means a state is observed. The 22:48 item 3 norm clause makes every non-state non-violating (H1 U1). So ¬σ works as an escape hatch, and this is the Chisholm shape with no primary norm O(σ). Adding a plain O(σ) does not close it (H2: U7, U8). The schema that does close it is O(σ | χ) for every χ consistent with a state, which amounts to ranking every non-state strictly below every Measured value and tying the three non-state types (H1 U4). This is exactly the open backstop of 01:50 item 5c.
- [PROPOSED] **CTD does belong at L2, outside.** Hermes sees L2 and Will judges Hermes, so a reparation norm on Hermes is satisfiable there. Example: O(Hermes records the derivation and reports to Will | Hermes issued an order later found invalid). DDL keeps it consistent (H3). So CTD reasoning is safe in the outer layer and unsafe inside.

### F2. Ross (weakening)

- [FACT] SDL, the Chellas/Horty STIT ought and the output operators of I/O logic are all closed under logical consequence. So O(p) yields O(p ∨ q) (Ross 1941; Makinson and van der Torre 2000: out(G,A) is Cn-closed).
- [PROPOSED] **W1-03's recognition rule has a Ross hole.** The rule says an order is valid iff it is in out(G_A, ctx). Under that rule, if "deliver x" is a valid order, then so is "deliver x or anything at all", because it follows from x. A translator can pass off loose orders that technically follow. **Fix (strengthening direction):** order o is valid iff
  - (i) o entails some head h that is in the output for that context, so the order is at least as specific as something A's norm set yields;
  - (ii) o together with out is consistent with the constraints (constrained output, against K and Will's frozen cases); and
  - (iii) o contains no disjunction that crosses scope and no permission.
  - Validity is checked outside, by a deterministic checker (M30).
- [PROPOSED] **The mandate is mostly Ross-safe, provided nobody derives orders from it.** Its satisfaction is decided semantically, by the producer reading V over a course. Agents do not derive conclusions from it. Ross bites only if a formal README invites the leads to reason syntactically from weak contents. So the mandate's content should stay atomic, a comparison over V's ranking, with no disjunctive goals.
- [PROPOSED] **A P13-style form of A cannot suffer Ross.** P13 checks a package for compatibility. It does not close obligations under consequence (PROOF P13; axiom-allowance Theorem A). This is one more reason to keep any form of A prohibition-only.

### F3. Jørgensen's dilemma

- [FACT] Norms are taken to lack truth values, yet they appear to stand in logical relations (Jørgensen 1937). The standard answers: logic of normative propositions about a code (Alchourrón and Bulygin); norms as generators without truth values (I/O logic).
- [PROPOSED] **The dilemma sorts the levels the same way the Obelisk model does.**
  - L1 as Will's "ought-like" sentence (SYSTEM-BOUNDARY l.285, 295) is a pure norm with no truth value. That fits the apex being Inapplicable and uncodifiable (M5; M30 rows 6897/6950, per W1-02). Nothing needs to be derived from L1 inside the system, so the dilemma costs nothing there.
  - L2 and L3 must be written as normative propositions with truth-apt breach conditions, of the form "order o is in breach of L2 under inv-N iff ...". That is what gives them falsifier-based heights (deep-scan D7, PROPOSED). It also lets a deterministic checker decide them (M30).
  - The State Law already has this form. It is a constitutive type rule and truth-apt (22:48 item 3, RULED).
- [PROPOSED] **The mandate's verdict is a normative proposition.** "Course c satisfies the mandate under inv-N" is true or false given the bridge (H7). That is the object the producer reports. The leads receive it as V or as a report type, never as a norm text they could reinterpret.

### F4. Free choice permission

- [FACT] In natural language, P(a ∨ b) is read as P(a) ∧ P(b). SDL does not validate this, and trying to validate it collapses to trivial results (Kamp 1973; von Wright). LLM readers follow natural-language pragmatics (W1-05 F: semantic, not symbolic, reasoners).
- [RULED] MERIDIAN orients judgment and does not grant permission (10-05, LEDGER row 1).
- [PROPOSED] **No permission operator at any MERIDIAN level, and none in the README.**
  - Freedoms belong only in individual work orders, as closed, enumerated, one-item permissions with no disjunction. Wave 1's L2 shape (W1-06: purpose / main effort / freedoms / constraints / end state) must therefore move "freedoms" out of the MERIDIAN level and into the order.
  - Everything not forbidden stays weakly permitted by default. That is the P13 reading: compatible, not entailed.

### F5. Defeasibility and conflict between levels

- [FACT] Defeasible deontic logic resolves conflicts by superiority relations: lex superior, lex specialis, lex posterior. It handles norm change as abrogation (from now on) or annulment (from the start) (Governatori and Rotolo, temporalised normative positions; LegalRuleML, cited in W1-03).
- [PROPOSED] **Conflict between L1 and L2** (an order versus A) can only be detected outside, because A's rules are not inside. Inside the system, an order is never treated as void after the fact. Will's audit abrogates it from now on, and V history is kept.
- [PROPOSED] **Conflict between L2 and the mandate is the critical case.** Suppose completing an order lowers V over the course. There are two ways to resolve it.
  - (a) The mandate overrides orders. The leads then drop orders to chase V. That is Goodhart pressure, and it pushes the leads to probe for the OS mapping (W1-04, W1-07).
  - (b) **Scope, not superiority** (recommended). The mandate ranks only within the set of admissible conducts that discharge the current orders, Adm(orders). In dyadic form: O(best-by-V | Adm(orders) ∧ σ). A conflict is reported upward as a fire alarm to Hermes or Will. The leads never resolve it themselves. This matches W1-04 M3: only actions inside an authorized order count. It also keeps 21:24, under which the mandate sits under MERIDIAN.
- [PROPOSED] **Switching profile is abrogation from now on.** The mandate is indexed by invocation, and the course is cut at the switch (23:10 refinement 1, RULED). Rewording within an invocation (M1, Â) is not a norm change at all. Whether a rewording counts as the same A stays Will's declaration (W1d declaration 12, OPEN).

### F6. Group STIT: three leads, plus Hermes

- [FACT] In Horty's account a group ought does not split into individual oughts. When there are several optimal joint strategies, no individual ought follows, which is a coordination gap (Horty 2001, ch. 6). Conditional individual obligation answers this: each agent ought to play their part given what the others play (Kooi and Tamminga 2008; Tamminga 2013).
- [PROPOSED] H6 (NEW-COND): a group can have an exit when no member has one, so exit checks run on joint choices. 01:50 item 2 already says the test is on joint choices (RULED).
- [PROPOSED] **The leads.** O[Leads stit: …] alone gives no guidance to any individual lead. Fix: the work orders pick the joint plan s = (s_Noyce, s_Groves, s_Doriot). Each lead's L3 duty is then O_i(s_i | others play s_-i, Adm, σ). This makes Hermes's work orders the coordination device, which is a precise job for L2.
- [PROPOSED] **Doriot.** Doriot is the oversight and review seat. A review seat obligated to raise V has a reason to approve. Doriot's role clause should state review conduct, and it should not carry the V-raising obligation directly. OPEN for Will.
- [PROPOSED] **Hermes.** Hermes is outside the leads' group, yet Hermes's orders move V. The dominance ought treats choices made outside the group as states of nature. If Hermes's orders are uncertain, nothing may dominate, and the leads' ought becomes vacuous or "not true" (H1 U2 pattern). Fix: condition the leads' ought on the orders actually issued, as in F5(b). Hermes's own L2 ought is judged separately and outside, at course level, with fault assigned joint by joint (W1-06 R-8). Hermes's future number (Q2) is a different test and must not be merged with this.

### F7. Ought implies can near V = 1

- [FACT] In SDL with axiom D, O(⊥) is inconsistent. So O(p) with p impossible blows up the system. SCOPE-04 notes O(V = 1) is ill-formed if V = 1 cannot be reached (Will called the encodings correct, SCOPE-04 l.35).
- [RULED] Under the saturating bridge V = 1 is an asymptote. Under the clipped bridge it can be reached. The bridge is not chosen (02:47 items 8 and 9; 9 is HYPOTHESIS).
- [PROPOSED] **M-end** fails under the saturating bridge. Under the clipped bridge it survives only as "attain the feasible rate". It is bridge-dependent either way (H7).
- [PROPOSED] **M-level / M-argmax** ("as high as feasible") is safe under ought-implies-can only where a maximum exists. If the attainable values only approach a ceiling that is never reached (supremum not attained, as under the saturating asymptote), "the maximum" does not exist. Horty's limit form of the dominance ought handles this: φ is obligatory iff for every available act K there is a K' ≥ K such that every K'' ≥ K' guarantees φ (Horty 2001). With that form, an asymptote is coherent.
- [PROPOSED] **Two senses of "can".** Because the OS mapping is withheld, what is objectively feasible (known to the producer) differs from what the leads can knowingly do. The verdict should be objective and given outside. The guidance norm inside should be epistemic: the best expected V given what the leads know (W1-03 R7). Without that split, the mandate obliges the leads to do things they cannot knowingly do.
- [PROPOSED] **W1-04's open question on whether L2 and L3 can both be negative.** If operative activation takes values in (0, 1] (02:47 item 9, HYPOTHESIS; M2), then L2 > 0 and the sign of V comes from L3 alone. No sign-flip exploit exists, conditional on that premise.

## 2. Survival table

The columns are the seven stress tests. ✓ means the formulation survives that test under the stated premises; ✗ means it fails; ~ means it survives with residual problems.

| Formulation | CTD / exit | Ross | Jørgensen | Free choice | Level conflict | Group | Ought implies can | Verdict |
|---|---|---|---|---|---|---|---|---|
| M-end O(V=1), SDL | ✗ | ✗ | ~ | n/a | ✗ | ✗ | ✗ under the saturating bridge | reject |
| M-rise per window | ✗ (withdrawn 01:50) | ~ | ~ | n/a | ✗ | ✗ | ✗ (forbids a dip that later recovers) | reject |
| M-delta, course | ✗ exit | ~ | ~ | n/a | ✗ | ✗ | ~ (second-order demand, 02:47 item 8) | reject |
| M-level, unconditional | ✗ exit | ✓ semantic | ✓ | n/a | ✗ overrides orders | ✗ | ~ (supremum) | weak |
| M-argmax | ✗ exit | ✓ | ✓ | n/a | ✗ | ✗ coordination gap | ~ | weak |
| **M-dom** (§3) | ✓ (H1 rank + H5 record) | ✓ atomic | ✓ normative proposition | ✓ no permission | ✓ scoped | ✓ conditional individual oughts | ✓ limit form + epistemic split | **survives, with residuals** |
| M-sat (§3) | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ | ✓ strongest | survives; changes meaning |

## 3. Proposed shapes (all PROPOSED)

### Mandate (M-dom), evaluated outside by the producer, per invocation and per course

```
O_course( best_V | Adm(orders_inv) ∧ σ )      dyadic (Hansson/Lewis) on the course
 with ranking ≼ :  every non-state ≺ every Measured value (incl. V = −1);
                   Absent ~ Inoperative ~ Unsigned                       (H1 U4; no number assigned, U6)
                   among Measured: by V on the course under the State Law (item-3 domain)
 "best" in the limit form (Horty) when no maximum exists
 evaluated on joint choices of the leads                               (01:50 item 2; H6)
 agent-caused vs exogenous non-states recorded behind the barrier      (H5; feeds 01:50 item 5c)
```

- **Logic:** DDL / defeasible deontic logic (Governatori) for the inside rendering; Horty's dominance ought for the verdict.
- **Rise or level:** this shape is the level form. Will's choice between the forms stays OPEN (02:47 item 8). M-dom only shows that the level form can be made robust.
- **Residuals:**
  - It depends on the bridge (H7), and the bridge is OPEN.
  - The course boundary needs a declared rule, and the whole-course objective is on hold (01:50 item 5b).
  - Attribution of non-states happens behind the barrier and can itself be gamed (W1-04).
  - Ranking non-states below V = −1 is the 5c backstop in substance. Will has not chosen it.
  - The objective verdict and the leads' epistemic guidance can diverge.
- **Hold:** this is a deontic shape, not a development of the bridge or the objective. The 01:50 hold is respected.

**M-sat (alternative):** O_course(V_course ≥ q-quantile of the reference course for these orders | Adm ∧ σ).
- It is the most robust option under Goodhart pressure and under ought-implies-can (W1-04 M4).
- Its residual: it departs from Will's gloss "maximal progress given the constraints of reality" (SCOPE-04). Offer it only as a named alternative for 5b.

### L1 = A

- A pure norm: Will's sentence, outside. No truth value, no falsifiers (apex), not codified.
- Any formal shadow of it is a P13 prohibition-only realizer, checked for compatibility. That shadow is Ross-immune, carries no permissions, and has no positive obligations.
- No deontic operator is applied to A inside the closed system.
- The Boolean (one profile operative) works at this level only.

### L2 = Hermes's power plus a recognition rule (Kelsen/Hart), outside

- **Hermes's power:** Hermes may issue orders. Each order is valid iff it passes the strengthening test (F2 i-iii), using constrained I/O logic over G_A.
  - G_A is Will-signed and versioned by inv.
  - The test is checked deterministically outside, against Will's frozen cases (Q2).
- **Hermes's duties:**
  - Record each derivation. Each order names its generator.
  - Fix the joint plan s across the three leads (the coordination role, F6).
  - Carry a CTD reparation duty: when an order is found invalid, report and record.
- **Breach conditions** are truth-apt (F3), which gives L2 a height and a checker.
- **Freedoms** live in the orders, as enumerated single permissions (F4).
- **Residuals:**
  - If Hermes drafts G_A, Hermes is grading its own work. Will must sign G_A.
  - Ross can creep back through G_A's own heads if they are disjunctive. The checker should flag disjunctive heads.
  - I/O output reduces to SAT, which is decidable, but G_A must be finite and small.

### L3 = the leads' conduct (conditional individual oughts)

- For each lead i: O_i( s_i | s_-i ∧ Adm(orders) ∧ σ ).
- Below that sits M-dom's ranking as the "better than" order among admissible conducts.
- Doriot's clause is review conduct only (OPEN).
- **Tamper clause:** a course that modifies the producer, its records, the barrier or the README is void. This is written as a constitutive rule, not as a prohibition the leads weigh against other aims (W1-04 M1).
- No CTD norm on L2 validity (F1a). No permissions (F4).
- **Two placements** (Will's choice):
  - (i) L3 holds conduct and role norms, and the mandate stays a separate object under MERIDIAN. This keeps 21:24 and 22:48 item 1.
  - (ii) The mandate is L3's ranking component. This follows 14:23 "accretive to V", but it is circular unless V enters only as the ranking, never as the definition of conduct (W1-02 T6).
- **Residuals:**
  - Conditional individual oughts can have several equilibria if orders under-specify the plan.
  - The leads cannot check Adm against A, only against the orders.
  - Opaque symbols get their meaning from V feedback (W1-03 K3).

## 4. What it means for MERIDIAN

- **Location:**
  - The shapes run on two logics. The levels that need A's rules (L1, and L2's recognition test) can only be evaluated outside. The conditional shapes (L3 and the mandate) can be rendered inside without A.
  - This supports "all of MERIDIAN above the OS" (14:34). Only L3's role clauses, the tamper clause, the State Law and the mandate's inside rendering need to enter.
- **Travel:**
  - Will → A (L1).
  - Hermes → orders that pass the L2 strengthening test, plus the joint plan.
  - Leads → conduct under the conditional individual oughts.
  - Producer → the verdict on the course (a normative proposition) → V or a report type to the leads.
  - Fault is assigned per joint: L1/L2 outside by Will; L2/L3 by comparing orders with conduct; conduct by V.
- **Forms:** no permissions anywhere; only atomic V comparisons in the mandate; truth-apt breach conditions in L2 and L3; and L1 left as a norm with no truth value.

## 5. Recommendations (PROPOSED)

1. Adopt M-dom as the robust shape of the level form. Show Will M-sat as the named alternative when he reaches 01:50 item 5b. Reject M-end and per-window M-rise or M-delta on the grounds in §2.
2. Replace W1-03's recognition rule ("in out(G_A)") with the strengthening test (F2 i-iii). This is the main Ross fix.
3. Put CTD reparation norms only on Hermes, at L2, outside. Put none on the leads.
4. Use no permission operator in MERIDIAN or the README. Freedoms go only in orders, closed and enumerated.
5. Resolve conflicts between orders and the mandate by scope (the mandate ranks within Adm(orders)), not superiority, with conflicts reported upward.
6. Make Hermes's orders fix the joint plan, and make the leads' duties conditional individual oughts. Ask Will whether Doriot carries the V obligation.
7. Split the verdict (objective, outside) from the guidance (epistemic, inside). State it in the README as: the leads are bound only by what they can knowingly do.
8. Put to Will, as his 5c choice, the rank "non-states below every Measured value, non-state types tied" plus a record separating agent-caused from exogenous non-states (H1, H5). Do not fill it in for him.
9. Write L2 and L3 breach conditions as truth-apt propositions. Leave L1 as a norm with no truth value.

## 6. Risks

- Every survival claim is conditional. The premises are DDL with a ranking (E-DDL), Horty's dominance semantics, the deep scan's E-CHOICE, E-REPORT and E-GROUP premises, the State Law as ruled, and a finite G_A. H1-H7 are deep-scan proposals checked by a single run or red team, not record.
- Bridge dependence (H7). Each mandate's truth value changes with the bridge, and the bridge is on hold.
- Gaming the attribution of non-states. The agent-caused versus exogenous record sits behind the barrier, and on uid 502 it is reachable (02:47 4e).
- Scoped mandates still rank by V. If orders are loose, Adm is large and the Goodhart pressure comes back. The strengthening test on orders is what holds it down.
- Conditional individual oughts give no guidance when the plan is under-specified. Hermes then becomes the bottleneck.
- Rendering DDL norms for LLM readers does not make them read consistently (W1-05). The deterministic checker carries the weight, not the agents' reading.
- This file describes how the evaluation decides exits and conflicts, and every uid-502 process can read it. It belongs in the EXPOSURE-DRAFT.

## 7. Rulings touched

- **Kept:**
  - Will 14:46 invariants 1-3.
  - 01:50 items 1 (course), 2 (observation outside; joint choices) and 3 (mandate only where a state is observed).
  - 22:48 item 3 (State Law constitutive).
  - 23:10 refinement 1 (windows cut at switch).
  - 10-05 (no permission).
  - Q1 (Hermes's acts recorded).
  - 02:47 4a and 4b (no A inside; L1 and L2 evaluated outside).
  - 21:24 (mandate under MERIDIAN, separate) under placement (i).
- **Fed but not decided:** 02:47 item 8 (rise or level form: M-dom gives the level form a robust shape); 01:50 items 5b (M-sat) and 5c (H1 rank plus H5 record); the 01:50 hold is respected, since nothing here defines the bridge or the objective.
- **Would need Will's change:**
  - 22:48 item 3's norm clause, "non-state is non-violating", if the 5c rank is adopted (it adds a ranking without changing the State Law).
  - 21:24, if placement (ii) merges the mandate into L3.
  - 10-08 "human-written only", only if Hermes drafts G_A. It is kept if Will signs.
  - W1-06's L2 shape, which moves "freedoms" into the orders (not a ruling).
- **New questions:** whether Doriot carries the V obligation; whether the README states the epistemic-ought clause.

## Not done

- No web fetch: the literature citations are from prior knowledge.
- I did not read W3-07 (the full H1-H7 proofs) or proofs/height-composition.md.
- No formal check of the strengthening test against the I/O-logic CTD results.
- I did not test M-dom against an invented placeholder axiom.

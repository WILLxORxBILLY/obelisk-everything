# W3-09 Completeness critic

Wave 3, seat 9. Started 15:07:15 CDT 2026-10-10, written by about 15:17. Everything not tagged otherwise is PROPOSED. Nothing here is a ruling, and the 14:46 "flexible" premise changes no SYSTEM-BOUNDARY tag. A is the axiom; V = L2 x L3 is the score. A's word string is cited only as "RULINGS 12:54". What V's inputs measure is called "the OS mapping".
Exposure: this file lists unexamined design families and the questions that block the designs. Every uid-502 process can read it (02:47 4e). It belongs in EXPOSURE-DRAFT.

Read for this file: SCOPE.md, WILL-WORDS.md (all), LEDGER.md (all), the wave 1 and wave 2 digests, the openings of W3-01, -02, -03, -04 and -08, the RULINGS 12:54 header lines (status only, not reproduced), and ARCHITECTURE-20261009 by grep for learning, memory and builders.

---

## 1. Findings

| # | Finding | Tag | Source |
|---|---|---|---|
| C1 | RULINGS 12:54 already sets an operative axiom to 1 "for the first test", and it carries its own contained statement with no Boolean. That is already a two-tier shape (axiom plus contained statement). Its MERIDIAN placement is OPEN: Q5, and 12:54 says not to place the contained statement in the MERIDIAN structure yet. None of the six structures (W2-01) or four packages (W3-01..04) says what fills Part I on day one, or what becomes of the W7 contained statement if the W7 axiom becomes Part I. | FACT (record) / OPEN (Q5) | RULINGS 12:54 header lines; SYSTEM-BOUNDARY l.352, l.388; LEDGER rows 15 and tension 4 |
| C2 | Invariant 1 says A is determined "in sentence form". M1 separates the actual A from a revisable label Â. W1-02, W2-01 and W3-03 make Part I = Â, so the sentence becomes a label of A rather than A itself. Whether Will's "A in sentence form" means "the sentence is A" (any byte change is a new A) or "the sentence names A" (rewording keeps A) has not been put to Will as a question about the invariant itself. Every edit, switch, kver and inv rule in W1-08, W2-02, W2-04 and W2-05 depends on the answer. | OPEN | WILL-WORDS entry 7; MODEL M1 l.16; LEDGER 13:46; W1d declaration 12 |
| C3 | Invariant 3 says "two more levels". W2-01, W2-02, W3-01 and W3-02 add "outer registration apparatus, not a level" to MERIDIAN: K(A), interpretation key, anchors, frozen cases, held-out set, salt. W2-01 flagged this as OPEN. No package states whether that apparatus is in MERIDIAN (a de facto fourth tier) or beside it. Both readings fit the invariants only if the apparatus is declared outside MERIDIAN, or inside Part II or Part III. | OPEN | WILL-WORDS entry 7; W2-01 rec 3; W3-01 l.47 |
| C4 | Invariant 2 ("the OS agents see V") is met only in form today. No producer exists, so every window reports Absent (W3-03 §3 "dormant"; W3-08 §0). Three recommendations press on the invariant: throttling V by course-level or Ladder reporting (W1-07, W2-06), learning only from course-level V (W2-07, W3-04), and hiding the L2/L3 factors (W2-06). Only the first could break it. No package has asked Will whether "see V" means each window's value, at full precision, as it streams. | OPEN | WILL-WORDS entry 7; W1-07 rec 3; W2-06 OPEN rows |
| C5 | Who "the OS agents" are is not fixed. 4b names builder packets, so builders and subagents spawned by the leads exist or are planned. No wave says whether builders see V, read the README, or are subject to Part III. If builders are OS agents, invariant 2 extends to them. If they are not, the README is not a single way in for every inside actor. | OPEN | SYSTEM-BOUNDARY 02:47 4b (builder packets); task context (leads = Noyce, Groves, Doriot) |
| C6 | The leads' "self-learning" mechanism is not defined anywhere in the record. ARCHITECTURE mentions memory only for the ideate, dialogue and packet-review profiles (l.124-125). The lead loops are not loaded (W3-08 §0). W1-04, W2-07 and W3-04 assume learning in memory or context and treat the RL literature as ANALOGY. The premise that the leads learn at all, and from what, is untested. | FACT (absence) / OPEN | ARCHITECTURE-20261009 l.124-125 (grep); W3-08 §0; W2-07 risks |
| C7 | Design families not examined, or examined only in passing: (a) **MERIDIAN as case law**: Parts II and III are precedents Will classifies, not statements (W1-09 and S4 touched it; W2-01 demoted it to apparatus); (b) **A carried by the producer only**: nothing about A inside except V (W2-04 fallback, W3-01 near it, never built out); (c) **no README at all**: the stream plus orders only, which keeps Q4 "No README line"; (d) **Hermes's own formal charter**: Part II as a formal object set for Hermes, the mirror of the leads' README, linked to Q2's future number; (e) **upward catchball from the leads**: proposals for Part III that Will ratifies; (f) **corrigible framing**: the leads stay uncertain about the objective rather than "taking it as given". | PROPOSED | wave 1-2 digests; Q4 m134837 l.291; Q2 m134352 |
| C8 | Sources in scope but not read or used: assistance games and the off-switch result (in W1-04's scope, absent from its findings); precedent-based normative reasoning (Horty's reason model of precedent; HYPO/CATO); Constitutional AI (prose principles held outside, an outside judge, learning from the judge's verdicts), which matches the W2-06 verdict channel; the deep-scan W3-10 red team (named in KEY SOURCES, never cited by any digest); SCOPE-02 thin-client test applied to the README; PROOF P12, coupling C7, applications A10, interfaces (named in SYSTEM-BOUNDARY l.423 as required for Q5, read by no seat). | FACT (coverage audit) | digests; SYSTEM-BOUNDARY l.423 |
| C9 | Several wave 2-3 options lean on external results that were "not fetched" (W1-08, W2-05, W2-08 citations from prior knowledge). The deontic stress results (W2-08) and the deep-scan H1-H7 are proposals with stated premises (E-CHOICE, E-REPORT, E-GROUP). No seat has checked those premises against the record. | FACT | W2-05, W2-08 risk lists |
| C10 | Doriot is a lead and the oversight seat. Per-step approval must come from outside (W2-07). But no package says what Doriot's Part III role clause is when oversight is itself inside the closed system: an obligated agent, a measured participant, or a reviewer whose verdicts must not feed the learning signal. W2-08 asked whether Doriot carries the obligation to raise V, and nobody answered. | OPEN | W2-07 findings; W2-08 F6 |

---

## 2. Invariant compliance check

Rule applied: (1) A is Will's sentence, so no formal object is declared to be A and nobody but Will words or selects it. (2) The OS agents see V, so no option withholds or replaces the per-window value. (3) Part I = A, plus exactly two more parts.

| Option | Inv 1 | Inv 2 | Inv 3 | Note |
|---|---|---|---|---|
| W2-01 S1 cumulative (default in W3-03, -04) | ok | ok | ok, unless apparatus counts as a level (C3) | Part I = Â raises C2 |
| W2-01 S4 forbids/exemplars | **at risk** | ok | ok | "what A forbids" written as K(A) at Part II is fine only under the W2-04 realization declaration; otherwise the formula competes with the sentence as A |
| W2-01 S3/S5 per-lead or domain | ok | ok | ok in count | three parallel statements at one tier are still one level only if declared as one statement with role clauses |
| W1-09 R1 (II = map, III = control points) | ok | ok | ok | this is the case-law family in part; see §4 |
| W2-04 form "is A" reading | **breaks** | ok | ok | W2-04 itself rejects it; every package must carry the realization declaration explicitly |
| W1-07/W2-06 V throttle (course-level or Ladder reporting) | ok | **at risk** | ok | rounding or course-only reporting may not count as "see V"; per-window V shown but not learned from is safe |
| W3-01 P-MIN | ok | ok (dormant) | ok | drops "the form of A enters" (22:48 item 1) |
| W3-02 F (grounded, controlled vocabulary) and F+ | ok; F+ shows the sentence | ok | ok | F+ changes 4b; controlled vocabulary at the edge of the paraphrase question |
| W3-03 NOW | ok | ok in form only (Absent everywhere) | ok | honest, but invariant 2 is not exercised until a producer exists |
| W3-04 Will literal | ok | ok | ok | README imports FORM by hash; whether that counts as "beside" is OPEN (W2-03) |
| Hermes drafting Parts II-III | ok (A untouched) | ok | ok | changes 10-08 "human-written only" unless Will signs |

Result: no package breaks an invariant as written. Three points are soft: the realization declaration (inv 1), V throttling (inv 2), and apparatus-as-fourth-tier (inv 3). Each needs one line in the synthesis.

---

## 3. Missing items, by importance

1. **What is Part I on day one, and is A the sentence or what the sentence names?** (C1 + C2) Blocks every design. Filled in §4.1.
2. **Case-law MERIDIAN as a full design family.** It is the most Will-judgeable family, and W3-08 found frozen cases the best value per minute in the swarm, yet no seat built it as a structure. Filled in §4.2.
3. Whether "see V" allows throttled or course-only reporting (C4). One yes/no from Will.
4. Whether apparatus may sit in MERIDIAN outside the three parts (C3).
5. Whether 4b stays now that 14:46 left it out of the invariants (W1-01 rec 1; still unasked).
6. Who counts as an OS agent: builders and subagents (C5).
7. What the leads' self-learning actually is (C6). Needs a fact-find before any "learning tied to abiding" clause is written.
8. Doriot's Part III clause and whether oversight inside counts as approval (C10).
9. The unread sources (C8), in this order: SYSTEM-BOUNDARY l.423 set (P12, C7, A10, interfaces), deep-scan W3-10, assistance games, Constitutional AI.
10. The producer-only, no-README and Hermes-charter families (C7 b-d). Each has a short answer: producer-only is W3-01 minus the README mandate, and changes 22:48 item 1. No-README keeps Q4 but leaves the mandate with no inside form, which changes 22:48 item 1 as well. Hermes-charter is Part II written formally for Hermes. It overlaps Q2 and makes Hermes read the standard his number measures (exposure).

---

## 4. Top two filled

### 4.1 Part I on day one, and the identity of A

Three readings, each consistent with the invariants:

- **(i) Sentence = A (strict).** Any change to Part I's bytes is a new A and a new invocation. This is simplest for Will and for the inv/rev logs (W2-02 "freeze per invocation" already defaults this way). Cost: M1's provision that "word pointers may change while identity remains fixed" goes unused, and a typo fix splits V history.
- **(ii) Sentence names A (M1).** Part I is Â. Rewording keeps A and V history, provided Will signs a same-A declaration and the frozen cases do not flip (W1-09 R4c, W2-05). Cost: the replacement-laundering risk M1 forbids, and the need for frozen cases before the first rewording.
- **(iii) Strict now, M1 later.** Use (i) until frozen cases exist, then allow (ii). This is my recommended default. It matches W2-02 and W3-08's ordering.

Day-one content: the only operative axiom on record is RULINGS 12:54, "for the first test". Options:
- **(a)** RULINGS 12:54 becomes Part I. Its contained statement then needs a home. Under S1 it cannot be Part II (Part II governs orders) unless rewritten as an order standard, and 12:54 says not to place it yet. So it stays outside MERIDIAN as interpretation for Hermes, or Will lifts the 12:54 hold.
- **(b)** Part I stays empty, and every inside artifact waits. This fits the hold on 01:50 and costs nothing while the loops are off (W3-08).
- **(c)** Will writes a new Part I. RULINGS 12:54 stays the first-test axiom outside MERIDIAN, which reopens LEDGER tension 4 (two candidates at value 1) unless the first test ends first.

Rulings touched: Q5 (OPEN, decided by a or c), RULINGS 12:54 "not in the Meridian structure yet" (a needs Will to lift it), 10-08 "exactly one at value 1" (c breaks it while the test runs), W1d declaration 12 (the reading chosen above).

### 4.2 Case-law MERIDIAN ("Family K")

Shape (PROPOSED):
- **Part I**: A, Will's sentence.
- **Part II**: a set of order precedents. Will rules each work-order scenario admissible or not under A, each with a one-line reason in his own words. Hermes's order is admissible iff it is at least as strongly supported as an admissible precedent on every reason that precedent relied on, and no inadmissible precedent dominates it. This is the a fortiori constraint of Horty's reason model of precedent (Horty 2011, "Rules and Reasons in the Theory of Precedent", Legal Theory 17; cited from prior knowledge, not fetched). HYPO and CATO (Ashley; Aleven) are the computational precedents for factor-based comparison (prior knowledge, not fetched).
- **Part III**: a set of conduct precedents: short episodes of lead conduct Will rules ideal, acceptable or not, with reasons, under a shared role-clause index (one part, three roles).
- **Nesting**: every Part III precedent presupposes an admissible Part II order. That keeps the S1 cumulative rule and the one-line geometry. Heights are claimed only if Will declares falsifier sets as complements (W2-01 H1 condition).

Why it is worth putting to Will:
- Will can actually judge it. Every item is a prose scenario plus a ruling (memory: will-plain-english; W3-08 rec 5).
- It is checkable outside. The a fortiori test is deterministic once each case is coded into factors, which meets M30 with a human-approved object.
- It doubles as the registration control points (W1-09), the reworded-versus-replaced test (W2-05), and the Kerckhoffs held-out key (W1-07). Hold out a third, sealed in uid 501.
- It does not paraphrase A. A case is an instance, not content of A (M31). Many cases together carry A's gist, which is the 22:48 item 6 exposure, so cases stay outside.
- It adapts. Will adds precedents when a new kind of order appears, without rewording Part I. That is the no-refit discipline: Will adds a case on his own judgment, never because V moved.

Costs:
- Coverage. A thin case set lets a bad order slip through by distinguishing every precedent.
- Factor coding is Hermes's or an outer checker's interpretation and must be Will-signed. Otherwise it is self-grading.
- Inside, the leads still get only the README and orders. Case law governs Hermes and the outer judges, not the leads directly, unless Will chooses to send conduct precedents inside (4c).
- Constitutional AI is the nearest working pattern: principles held outside, verdicts from a judge, learning from the verdicts (Bai et al. 2022, arXiv 2212.08073; prior knowledge, not fetched). It uses prose principles rather than precedents, so it supports the verdict channel, not the case form itself.

Rulings touched: kept: invariants 1-3, 02:47 4a and 4b, 22:48 item 6, 01:50 items 1-2, Q2 (Hermes never sees the held-out cases). Changed or read: 21:24 "two contained statements" (precedent sets are not statements, so this needs Will's word), 10-08 "statements" wording (same), 22:48 item 1 (unaffected if the README and FORM are still added; this family is about Parts II-III only).

---

## 5. What it means for MERIDIAN

- **Location.** No change to the wave 2-3 consensus (outer, two tiers, uid-501 vault for sealed parts). Case law adds a held-out precedent folder in the vault.
- **Travel.** Will to Part I (sentence) to Part II precedents to Hermes's orders (checked a fortiori outside) to the leads' conduct (Part III verdicts outside) to V back. Fault can now be placed at a joint by naming the precedent an order or act failed.
- **Forms.** The sentence stays prose. Precedents are prose plus coded factors. Only the README, the orders and V go inside.

---

## 6. Recommendations (PROPOSED)

1. Put two questions to Will before any package is called firm: (a) what Part I is today (RULINGS 12:54, empty, or new), and (b) strict or M1 identity for the sentence, defaulting to "strict now, M1 after frozen cases".
2. Add Family K (case law) to the synthesis as a fifth option, or as the Part II/III content of S1. Frozen cases are already in every package, so promote them from apparatus to the content of the levels. This also settles C3 without a fourth tier.
3. Put three yes/no questions to Will: "see V" means per-window at full precision? Builders count as OS agents? Does 4b stay?
4. Every package states the W2-04 realization declaration in one line: the inside form realizes the allowance of Will's sentence and is never A.
5. Before writing any "learning tied to abiding" clause, record what the leads' self-learning is (memory files, skills, prompts), as a fact-find by the advisor on Will's order.
6. Assign the unread source set on SYSTEM-BOUNDARY l.423 and deep-scan W3-10 to the next pass. No wave read them.
7. Give Doriot a stated Part III role clause, and rule out Doriot's verdicts as a learning signal for the other leads (approval comes from outside).

## 7. Risks

- The synthesis may present packages as firm while Part I is empty or contested (C1).
- Promoting cases to levels makes the case set the most leak-dense artifact after the translation ledger. It must stay in uid 501.
- Precedent reasoning can be gamed by distinguishing. Coverage depends on Will's time.
- Throttling V can be read as breaking invariant 2.
- Horty, HYPO/CATO and Constitutional AI are cited from prior knowledge and were not fetched this session.
- This file, like the rest of the folder, is uid-502-readable.

## 8. Not done

No web fetches. Did not read W3-05, -06 and -07 (not yet written at 15:07). Did not read the SYSTEM-BOUNDARY l.423 source set or deep-scan W3-10 myself. No formal check of the a fortiori rule against H1.

## Rulings touched

Will 14:46 invariants 1-3 (all audited, §2); RULINGS 12:54 (operative for the first test; contained statement not to be placed yet), cited only; Q5 (OPEN); 10-08 Discord 1557695662693417013 (exactly one at value 1); 10-08 1557693921058881597 (human-written only); 21:24 m135447 (two contained statements); 22:48 m135696 items 1 and 6; 01:50 m135802 items 1-2 and the hold; 02:47 m135811 4a, 4b, 4c, 4e; Q2 m134352; Q4 m134837 (No README line); W1d declaration 12.

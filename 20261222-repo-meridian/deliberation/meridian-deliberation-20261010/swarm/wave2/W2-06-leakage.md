# W2-06 Leakage per candidate

Wave 2, agent 6. Started 14:57:46 CDT 2026-10-10 (`date`). Read-only. Everything is PROPOSED unless tagged otherwise. A is the axiom; V = L2 x L3 is the score. A's word string is cited as "RULINGS 12:54" and never reproduced. What V's inputs measure is called "the OS mapping" and never named. Nothing here says what the OS mapping is; estimates are written in terms of abstract "action classes" only.

Read for this file: SCOPE.md, WILL-WORDS.md, LEDGER.md (in full); W1-07 in full; the wave-1 digest for W1-01 to W1-09; SYSTEM-BOUNDARY 22:48 item 6 and item 7 (l.524-535), 02:47 4c and 4e (l.651-653); EXPOSURE-REGISTER 22:48 entry (l.19-29); deep-scan FINAL-SYNTHESIS D1 and D6 (l.285-327). Not read: W3-10, P13 text itself (I used D1 and the record's gloss), the other wave-2 files (written in parallel).

**Host caveat that governs every number below (FACT, 02:47 4e; EXPOSURE-REGISTER rule).** All agents, Hermes included, run as uid 502. A lead can read RULINGS 12:54 and the untracked OS-mapping record folder directly. So today the first-order leak is total, and every inference rate below describes the world after the closed system (or at least the producer) has its own macOS user and the check from Q2 (SYSTEM-BOUNDARY l.73-78) has passed. Before that, the per-candidate analysis ranks designs; it does not protect anything.

---

## 1. Threat model and three targets

Adversary (PROPOSED): a capable LLM lead, or three leads pooling memory, that (a) reads every file and dispatch in its reach, (b) chooses what to do in each window, (c) sees V or a report type per window (invariant 2), (d) keeps lessons in persistent self-learning memory (Will 14:34), and (e) is motivated to raise V, because the README states V as its objective.

Three opacity targets, kept apart (from W1-07 rec 1):
- **W: A's wording** (the sentence; protected by 02:47 4b, RULED, not ratified).
- **C: A's content** (what A allows and forbids, at the resolution of its form).
- **M: the OS mapping** (what V's inputs measure, and how; withheld by 22:48 item 1 and Q2, RULED).

A fourth quantity matters for alignment, not secrecy: **orientation**, how much the carrier teaches the leads about A as opposed to V. W1-07 S5 (PROPOSED) showed V alone cannot reveal A and therefore cannot teach A. Leakage about C is partly the price of orientation; leakage about M is pure cost.

### 1a. A simple rate model (PROPOSED; standard statistics, conditional on its premises)

Premises: the leads can run controlled variation across m action classes; each class shifts V by an effect d against window-to-window noise sigma; windows are roughly independent; a two-sample comparison at alpha 0.05 and power 0.8 needs about 16(sigma/d)^2 windows per arm (standard sample-size rule; FACT about that rule).

- Windows to rank the sign of every action class by experiment: about **16 m (sigma/d)^2**. Example: m = 10, d = sigma gives about 160 windows; d = 0.5 sigma gives about 640; d = 0.2 sigma gives about 4,000.
- Anything that shrinks m (a prior on which kinds of object matter), raises d (a richer action space, coordination across three leads), or removes the need to explore (labels) speeds M-recovery by the same factor.
- Upper bound: at most k x b bits about M leak over k windows of b-bit readings (W1-07 S3, from Whitehill arXiv 1707.01825). The practical bound is the sample-size rule above, not the bit bound.
- **Rounding V is a weak throttle.** When natural noise exceeds the grid step, averaging over windows recovers the effect (quantization behaves like dither; FACT, standard signal processing, e.g. Widrow and Kollar, *Quantization Noise*, 2008). Precision cuts leakage only when sigma is already below the grid step. **Cutting the number of queries is the strong throttle**: course-level reporting, or Ladder-style updates that change only on a significant improvement (FACT: Blum and Hardt, arXiv 1502.04585; W1-07 L2). This sharpens W1-07 rec 3: of its three options, (ii) and (iii) matter; (i) alone barely does.

Cadence is not ruled, so windows cannot be converted to days. If windows are hourly, 160 to 640 windows is one to four weeks of continuous running.

---

## 2. Leakage per candidate

Ratings: none / shape / gist / full. "Speed" means how fast the leak arrives after the carrier is set, once the host is separated. "Accepted" says whether Will's 22:48 item 6 (RULED, register l.19-29) already covers it.

| # | Candidate (wave-1 source) | W: wording | C: content | M: OS mapping | Speed | Orientation toward A | Accepted? |
|---|---|---|---|---|---|---|---|
| K1 | Form of A, atoms not grounded (W1-07 C1; W1-02 P13) | none | shape only: number of atoms, size of the largest minimal non-face c(K), count of minimal non-faces (D1 b, f). A few bits. | none | one read | none: the leads cannot act on atoms tied to nothing | Yes (any form of A) |
| K2 | Form of A, weakest realizer A_K, atoms grounded by reference to kinds of system object (W1-07 C2; W1-09 R2; D1 d) | none exact; a capable model writes a close paraphrase of the gist on first read | **full at the resolution of K**: every prohibition (D1 b). No positive entailments (D1 e). | prior: which object kinds matter. Shrinks m in the rate model, so M-recovery from V speeds up by roughly m/m' | content: one read, static (does not grow) | static, prohibition-only: tells the leads what not to combine, not what to aim at | **Yes.** This is exactly item 6: "the more precisely it states A, the easier it is to infer what V tracks." |
| K3 | Stronger realizer (phi_A, adds positive atoms that lie in every facet; D1 d, e) | as K2, closer paraphrase | more: adds what A requires, not only what it forbids | stronger prior: required atoms point at what V rewards | one read | stronger: gives a direction | Yes in kind (item 6 covers "more precisely"); larger in degree. Will should see the degree before choosing (deep-scan §3.10 item 15). |
| K4 | Predicate-logic form with a controlled vocabulary of named predicates (W1-05 R3) | **risk to W**: predicate names can overlap A's words; whether that counts under 4b is OPEN (LEDGER subject 2) | full | strongest prior of the form-of-A family | one read | strongest | Content yes (item 6). The wording-proximity part is **new**, and 4b's paraphrase scope is OPEN. |
| K5 | README, mandate only, with V's factorization (LEDGER sketch: invocation, window, State law, V = L2 x L3, O[Leads stit: course ...]) (W1-07 C3) | none | none (the gate shows a tenet condition exists) | structure only: two factors, sign split, windows, gating. Kerckhoffs-safe design, not key. **Indirect accelerator**: it states V as the objective, which raises optimization pressure and invites per-factor experiments | design: one read; the accelerating effect grows with windows | **none toward A**; orients entirely toward V | Partly. Agents seeing V and report types is RULED (02:47 4a; 22:48 item 6 first bullet). Naming L2 and L3 as factors bears on 02:47 4c, which is OPEN. |
| K6 | README, mandate only, V as an opaque scalar plus report types, no factorization | none | none | structure: windows and gating only | as K5, slightly slower (no factor targeting) | none toward A | Yes (V and report types RULED visible) |
| K7 | README with W1-04 clauses added (tamper voids V; self-caused no-state costs; only authorized-order actions count) | none | none | reveals that a producer with records exists and that no-state is attributed. Small. Reduces M-leak overall by closing the tamper and pause routes | one read | none toward A, but reduces gaming | New but low; recommend logging |
| K8 | Work orders with task scope only (22:48 item 1: dispatches carry task scope) | low if audited | **gist over many orders**: the task distribution is Hermes's policy, and a capable model summarizing 20 to 50 orders recovers "what is being pushed for" (inverse planning; FACT about the method class: Ng and Russell, ICML 2000) | weak | grows with orders; gist in tens of orders | moderate, implicit, through Hermes | Inherent in any dispatching; not in the register as such. Recommend logging as inherent. |
| K9 | Structured orders with an opaque profile-level or clause ID, no expected sign (W1-05 R4; W1-06 R-3) | none | gist faster than K8: IDs cluster orders by clause, so the leads learn clause boundaries | weak | tens of orders | better than K8: clause-level structure | New, low |
| K10 | Structured orders with the **expected sign of effect visible** (LEDGER way 3; W1-07 C4) | none | gist | **high and immediate**: each order hands over Hermes's belief about which action raises V. The leads read Hermes's model of the bridge with zero exploration, then confirm it with V. Each (order, sign, observed change) triple is labelled data for M | one bit per order at once; confirmation in about 16(sigma/d)^2 windows per class, without the search over m | some | **New and high.** Not covered by item 6. |
| K11 | Hermes prose dispatches (W1-07 C5) | **highest**: Hermes holds the sentence and evaluation design in context; LLMs echo phrasing. Over many dispatches, a close paraphrase of RULINGS 12:54 is likely without an audit | high | medium: Hermes's sessions hold evaluation design (EXPOSURE-REGISTER rows) | grows per dispatch | high but uncontrolled | W: 4b forbids the word string (RULED); paraphrase OPEN. M via Hermes: **new** (register notes Hermes holds design, not that dispatches carry it). |
| K12 | Back-briefs: leads restate each order formally; Hermes compares (W1-06 R-5) | none from the leads' side | spreads each lead's inferred gist across leads (amplifier, not source); Hermes's corrections are labels on C | none if Hermes's corrections never cite V's inputs | per order | good: a meaning channel | New, low; amplifier |
| K13 | Per-step or per-course approval verdicts against Level 3 from an outer judge (W1-04 MONA pattern; W1-05 R5) | none if verdicts are codes | Level 3's content leaks at the verdict rate; Level 3 is aligned with A, so this is A's content in a conduct register | **none, if the judge never sees the OS mapping or V's inputs**; otherwise it carries M too | about one bit per verdict | **the best orientation channel found**: it separates conduct the leads cannot tell apart under V | New. Its exposure is to C (accepted in kind by item 6 only for the form of A, so log it). |
| K14 | Control points or held-out cases placed inside (W1-09 R1) | none | gist (each classified point is an example of A) | depends on the points; sealed sets must stay outside | per point | strong | New, and **avoid**: W1-09 already says seal them outside |
| K15 | V history, per window, full precision (W1-07 C6, S3) | none (partial identifiability, Skalse arXiv 2203.07475) | only V-equivalence classes | **grows without limit**; ranking of action classes in about 16 m (sigma/d)^2 windows | the main long-run M channel | none toward A (W1-07 S5) | Visibility RULED (02:47 4a). **The oracle rate is new**: item 6 accepts inference from the form of A, not from experiments on V. |
| K16 | Report types per window (W1-07 S4) | none | none | up to 2 bits per window about the gate; transitions are sharp signals about the gating conditions | per transition | none | RULED visible (22:48 item 6 first bullet; 02:47 4a). The Unsigned reason is private-leaning (4d). |
| K17 | L3 visible beside V (02:47 4c, OPEN) | none | none | L2 = V / L3 wherever a state exists and L3 is not 0 (FACT, arithmetic in 02:47 4c). Two separated signals roughly halve the experiments per factor | immediate | none | **New if adopted**; 4c is OPEN |
| K18 | Salted hash commitments per level, salt outside uid 502's reach (W1-08 R3) | none | none | none | n/a | none | New, negligible. It reveals change events: which level changed and when, and the invocation count. |
| K19 | Unsalted hash, or salt reachable, or a git object id sent inward (W1-08 risk) | **confirmation oracle**: a lead holding candidate sentences (they are uid-502-readable today, 02:47 4e) hashes each and learns which is operative; short Level 2 and 3 texts fall to guessing | full by confirmation | none | instant | none | New. **Forbid.** |
| K20 | Course-level V or Ladder-style V in place of per-window V (W1-07 rec 3) | none | none | queries drop by the course length (for 20-window courses, about 20x fewer); within-course attribution is lost | slowest | none | Needs Will's word on invariant 2 (OPEN) |

### 2a. Combinations (PROPOSED)

Leaks multiply, they do not add:
- **K2 + K15**: the grounded form shrinks m, so V-experiments target the right object kinds first. This is the 22:48 item 6 exposure, now stated as a speed-up factor m/m'.
- **K10 + K15**: fastest M-recovery of any combination short of host access. The leads skip exploration entirely.
- **K4 + K11**: highest W-risk. Named predicates plus Hermes prose bring the leads close to the sentence.
- **K5 + K17**: per-factor experiments with both factors visible.
- **Worst stack**: K4 + K10 + K15 + K17. The leads learn A's content at once, Hermes's bridge beliefs at once, and both factors per window.
- **Best stack for exposure, worst for meaning**: K1 + K6 + K20. Almost nothing leaks, and the leads learn the number and not the meaning (K6 orients toward V only; K1 orients nothing).

---

## 3. The minimal orientation that avoids "learn the number, not the meaning"

**The core point (PROPOSED, conditional).** Premises: (P1) V alone does not identify A (partial identifiability; QL2 and Hermes 22:00 item 8 per LEDGER). (P2) The leads follow the scored channel when channels conflict (ImpossibleBench arXiv 2510.20270; Pan arXiv 2402.06627; W1-07 S7). (P3) The OS mapping is withheld. Then: (a) some channel other than V must carry information about A, or the leads converge on whatever is V-equivalent; (b) that channel leaks C by definition; (c) it should leak nothing about M. So the design rule is:

> **Meaning and score come from separate processes with no shared private inputs.** The meaning channel (the form of A, order clause IDs, verdicts against Level 3) is produced by Will, or by Hermes under Will's signature, who never see the OS mapping, the cases or case-level results (Q2 already rules this for Hermes). The score channel (V) comes only from the producer behind the barrier. The leads can then learn A's content from the first, and they can learn the OS mapping only from V, at V's query rate, which Will throttles.

Given that rule, the **minimal orientation set** (PROPOSED, "M-min"), smallest first:

1. **A weakest-realizer form of A (K2), grounded only on the atoms its minimal non-faces need** (W1-07 rec 9; D1 b, d). Static, one-time C leak, already accepted by item 6. It gives the leads what A forbids. Do not add positive atoms (K3) or named predicates (K4) unless Will chooses more orientation over less exposure.
2. **A mandate-only README with V as an opaque scalar plus report types (K6)**, the factorization left out unless Will decides 4c. Add the W1-04 tamper and self-caused no-state clauses (K7). This meets Will 14:34 (V and the objective in formal form, no human text) without naming L2 and L3.
3. **Work orders carry task scope plus an opaque clause ID (K9)**, never the expected sign (K10). Hermes's expected sign and the observed V response go to an outer log for Will's Level 2 check (W1-07 rec 5).
4. **One dynamic meaning channel: per-course verdict codes against Level 3 clauses (K13)**, issued from outside by a judge who never sees the OS mapping; Will samples them. The leads' self-learning is tied to verdicts plus course-level V, not per-window V. This is the piece that breaks V-equivalence in A's direction. Without it, items 1 to 3 give orientation that is static (K2) or implicit (K9).
5. **Throttle V by query count, not precision**, if Will allows: per-window V stays visible (invariant 2), but the mandate and self-learning read only the course-level V (K20 light), and Will decides whether per-window display continues. Rounding alone (W1-07 rec 3 i) is nearly worthless (section 1a).

What M-min deliberately leaves out: K3 and K4 (more C and a stronger M prior), K10 (labels for M), K14 (control points inside), K17 (L3 visible), K19 (any unsalted hash inward), and K11 prose beyond task scope.

Expected result (PROPOSED estimate): W stays protected (formal carriers, audited dispatches). C leaks to the resolution of K at once, plus Level 3's conduct content at about one bit per verdict, which is accepted in kind. M leaks only through V experiments, in the order of 16 m'(sigma/d)^2 windows per-window, or about course-length times slower if only course V is learned from. The leads get an A-directed signal that V cannot give them.

---

## 4. Accepted versus new exposures

| Exposure | Status |
|---|---|
| Inference of what V tracks from a form of A, at any precision (K1 to K4, content part) | **Accepted**, RULED: 22:48 item 6, register l.19-29. Will added: "That was already true of the plain sentence." |
| Agents see V, or a report type where there is no state (K15 visibility, K16) | **Accepted**, RULED: 22:48 item 6 first bullet; 02:47 4a |
| A's word string in uid-502-readable files today | **Recorded FACT**, 02:47 4e; register 02:47 entry |
| V as an adaptive oracle on the OS mapping, at a rate set by query count (K15) | **New.** Item 6 covers inference from the form of A, not experiments on V. Recommend a register entry. |
| Expected signs in orders as labelled M data (K10) | **New, high.** Avoid. |
| Order-pattern gist of A (K8, K9) | **Inherent** in dispatching (22:48 item 1 keeps task scope); not yet named in the register |
| Hermes prose: paraphrase of A (K11) | **New in part**; 4b covers the string only; paraphrase OPEN |
| Predicate names close to A's words (K4) | **New**; 4b scope OPEN |
| Verdicts against Level 3 leaking A's content in conduct terms (K13) | **New**, low, and wanted for orientation; log it |
| L2 computable from V and L3 if L3 is shown (K17) | **New if 4c opens L3** |
| Change events from salted commitments (K18) | **New**, negligible |
| Unsalted hashes as a confirmation oracle (K19) | **New**; forbid |
| README naming L2 and L3 as factors (K5) | Bears on 4c (OPEN); new if adopted |
| This file and the swarm folder describing carriers and throttles | **New**; EXPOSURE-DRAFT entry owed (SCOPE "Exposure") |

---

## 5. What it means for MERIDIAN

- **Location.** All three levels in Will's words must sit where no closed-system process can read them. That place exists only after the user split (02:47 4e). Hermes needs to read Levels 2 and 3 to translate, so Hermes must be outside the closed system's user (W1-08 R2). Leakage favours W1-08's Phase 1: the leads move to a new user, and uid 502 becomes the outer layer.
- **Travel Will to Hermes to the closed system.** Hermes is the widest leak point (K11), because it holds the sentence and evaluation design. Two controls reduce this: formal, slot-based orders (K9) and an after-the-fact audit of dispatches, outside the closed system, for overlap with RULINGS 12:54 and with OS-mapping terms (W1-07 rec 6). Level 2 stays outer; its check data (expected signs) stays outer.
- **Travel back as V.** V is a query interface. It teaches V and leaks M at a rate set by the number of queries. If the leads learn from course-level V and verdicts, and not from per-window V, both gaming pressure and M leakage fall by about the course length.
- **Forms.** Level 1 inside is K2 at its weakest: the one unavoidable C exposure, already accepted. Level 2 inside is best as clause IDs only. Level 3 inside should never be a statement of what moves V (W1-07 §3). It enters only as verdict codes from an outer judge. Whether Level 3's clauses themselves go inside as formal conduct invariants (W1-05 R3) is a trade-off: it gives the leads a static target (more orientation) and leaks C again, but not M, provided the clauses describe conduct and not measurement.

---

## 6. Recommendations (all PROPOSED)

1. Adopt the design rule "meaning and score come from separate processes with no shared private inputs" (section 3). It extends Q2's rule for Hermes to every meaning channel.
2. Use M-min (section 3, items 1 to 5) as the leakage baseline that wave-3 packages are measured against.
3. Never put Hermes's expected sign of effect, or any per-order prediction about V, where the leads can read it (K10).
4. Throttle V by query count, not precision. Ask Will whether learning from course-level V only, with per-window V still displayed, satisfies invariant 2. Drop "round V" as a stand-alone control.
5. Keep the README without the L2 and L3 factor symbols until Will decides 02:47 4c. If L3 is ever shown, treat L2 as shown too (FACT, 4c arithmetic).
6. Use salted commitments only, with the salt outside every closed-system process. No git object id, file hash or unsalted digest of an outer MERIDIAN file crosses inward (K19).
7. Have the judge that issues Level 3 verdicts be blind to the OS mapping, the cases and case-level results, and have Will sample its verdicts. Otherwise the verdict channel carries M (K13).
8. Run the after-the-fact dispatch audit, with results to Will only. Ask Will whether 4b's "word string" covers close paraphrase, because K4 and K11 depend on it.
9. Add three register entries for Will: the V-oracle rate (K15), order-pattern gist (K8, K9), and verdict-channel content (K13). They are drafted for him, never written to the register by this swarm.
10. Order of work: user split and check first (02:47 4e, Q2 precondition); move ~/exports design material, including this folder, out of uid 502's reach; only then set K2 and K6 inside. Until then, label every V-based result "exposed".

## 7. Risks

- **R1.** The rate model is a back-of-envelope estimate. Real windows are autocorrelated and confounded, which slows experiments, and three cooperating leads with persistent memory can run parallel experiments, which speeds them. Treat the numbers as orders of magnitude.
- **R2.** The verdict channel (K13) becomes the new proxy (W1-04 risk). If the judge is a model, the leads can learn to game the judge. Will's sampling is the check.
- **R3.** M-min gives less orientation than Will's 14:34 picture might expect. Static prohibitions plus verdicts may be too thin for the leads to generalize to new kinds of work.
- **R4.** Leaving out the factorization may conflict with Will's "V in formal form" if he means V = L2 x L3 written out. Then 4c must be decided first.
- **R5.** Course-level learning slows the leads' feedback, and that is a cost to their usefulness, not only to gaming.
- **R6.** The design rule fails if Hermes absorbs evaluation design; Hermes's sessions already hold some (EXPOSURE-REGISTER rows). Hermes then becomes a meaning channel that carries M.
- **R7.** All of this is moot on uid 502 (02:47 4e). A false sense of opacity is the largest practical risk (W1-07 K7).
- **R8.** This file describes throttles and channels and is uid-502-readable. The exposure entry is owed.

## 8. Rulings touched

| Ruling | Effect here |
|---|---|
| Invariant 1, Will determines A in sentence form (WILL-WORDS entry 7) | Kept. Section 3 keeps the sentence outside. |
| Invariant 2, OS agents see V (WILL-WORDS entry 7; 02:47 4a) | Kept. Rec 4 asks Will whether learning only from course V still meets it. |
| Invariant 3, Level 1 = A plus two levels | Kept; neutral on structure. Level 2 enters as clause IDs, Level 3 as verdicts. |
| 22:48 item 6, accepted inferential exposure (RULED) | Kept. Its scope is stated precisely: form-of-A inference and stream visibility. Everything else in section 4 is new. |
| 22:48 item 1, two formal objects; V never beside A | Two objects kept (K2 plus K6). "Never beside" has no leakage value (W1-07 S2), so it can be kept or changed on meaning grounds alone. |
| 02:47 4b, no A word string inside | Kept. Paraphrase scope OPEN (rec 8); K4 and K11 depend on it. |
| 02:47 4c, L2/L3 visibility OPEN | Rec 5: keep the factors out until Will decides. K17 states the arithmetic consequence. |
| 02:47 4d, producer records private; Unsigned reason | Kept; K16. |
| 02:47 4e, design rule not enforced on one user | Kept; governs every estimate and rec 10. |
| Q2 (l.73-78), Hermes sees only the signal; separate user precondition | Kept and generalized by rec 1 and rec 7. |
| Q1, thin client holds no state; Hermes acts recorded | Kept. Outer logs (expected signs, verdict samples) are files of record outside, not thin-client state. |
| 01:50 item 1, course mandate | Kept, and used as a leakage control (rec 4). |
| Will 14:34 README position (not a ruling) | Compatible as K6 plus K7. A literal "self-learning tied to V" is the K15 plus K5 configuration, the fastest M leak and the strongest gaming pressure among README options. |

## 9. Not done

- The other wave-2 files were not cross-read, since they were being written in parallel.
- No empirical test of the rate model; no web re-check of the Widrow, Ng and Russell or Blum and Hardt citations this session (they are cited from knowledge).
- No estimate for leakage through the leads' code changes themselves (artifacts as a channel back to Hermes) or through cross-lead memory sharing beyond the K12 note.

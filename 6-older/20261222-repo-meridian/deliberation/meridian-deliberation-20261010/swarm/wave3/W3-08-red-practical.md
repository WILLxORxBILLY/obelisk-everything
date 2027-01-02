# W3-08 Red team: practicality

Agent: wave 3, seat 8. Started 15:04:00 CDT 2026-10-10. Everything here is PROPOSED unless tagged otherwise. Nothing is a ruling. A is the axiom; V = L2 x L3 is the score. This file never quotes A's word string (cite RULINGS 12:54) and never names what V's inputs measure (cite "the OS mapping").

Exposure: this file prices checks, names where they fail silently and says which guards will not be run. Every uid-502 process can read it (02:47 4e). It belongs in the EXPOSURE-DRAFT entry for this folder.

Question asked: for each wave 2 design, what does it cost Will per week, what does it cost Hermes per dispatch, what has to be built, what can fail without anyone noticing, and does it survive the fact that the lead loops are off today? Then rank by realistic value per unit of effort.

---

## 0. Host facts that set the price (checked 15:04)

- [FACT] The lead loop jobs are not loaded. `~/Library/LaunchAgents/ai.canonicle.loop.os.plist` and `ai.canonicle.loop.product.plist` exist (dated Oct 9 23:09), but `launchctl print gui/502/ai.canonicle.loop.os` returns "Could not find service". `launchctl list` shows only the Hermes gateway and remote-backend. No oversight (Doriot) loop plist exists. (launchctl, ls on host)
- [FACT] Hermes is running as uid 502 (Hermes.app plus the `hermes ... gateway run` and `serve` processes). (ps on host)
- [RULED] No producer exists and nothing streams. The bridge, the course objective and the disengagement backstop are on a record-only hold. (SYSTEM-BOUNDARY 02:47 item 4c; 01:50 item 5 and HOLD)
- [FACT] The separate macOS user for the producer (or for the closed system) does not exist. Everything runs as uid 502. (02:47 4e; W1-08 and W2-02 host checks)
- [FACT] uid 501 (williammiller) folders at mode 700 are a real boundary against uid 502 today, and that is the only one. Using it means Will working in the williammiller session. (W1-08 F2; W2-02 F2; memory: mac-mini-accounts)
- [FACT] Will cannot choose from jargon, and a preference is not a ruling until he says yes. (memory: will-plain-english; WILL-WORDS entry 3)

What follows from these four facts:
1. **V does not exist today, and it will not exist when the loops are first loaded either.** Until a producer is built, every window reports Absent. Any design whose value comes from V (the mandate form, the throttles, Stage B learning, V-vs-audit sentinels, the M-recovery rate model) delivers nothing now. It also delivers nothing in the first weeks after the loops come back.
2. **The only agent working in the MERIDIAN path today is Hermes.** So anything that checks Hermes (the L1 to L2 joint) can produce value today. Anything that checks the leads cannot.
3. **Will's attention is the scarcest input, and so far the record shows it going to deliberation, not to recurring audits.** A design that needs recurring classification, signing or sampling by Will will decay without anyone noticing unless the recurring part is close to zero.

---

## 1. Findings: per-design pricing

Scale for Will's cost: per week in steady state, after setup. Hermes's cost: added work per dispatch. "Loops off" means: does it give value with the lead loops unloaded and no producer?

| W2 design | Will setup | Will / week | Hermes / dispatch | Must be built | Silent failure modes | Loops off? |
|---|---|---|---|---|---|---|
| **W2-01 S1** cumulative layer standards (part 2 = order standard; part 3 = part 2 plus one conduct statement and role clauses) | 2-4 h to write or approve parts 2-3 in plain words; a further ~1 h if falsifier sets must be declared as complements over an Omega | ~0 (edits are rare) | reads part 2 when translating (already does this informally) | nothing; it is text | part 3 wording does not actually nest, and nobody checks, because Omega is undeclared and no checker exists | **Yes**: it gives Hermes a standard to translate against today |
| **W2-02 Design B** (uid-501 vault plus uid-502 Hermes tier) | ~1-2 h: folders, allowed_signers, first salt; FIDO2 key purchase (~$50-100 x2) plus ~1 h setup | 0 if nothing changes; 10-20 min per switch or held-out refresh, in the williammiller session | none (reads a cache) | uid-501 checker script plus launchd job; signing config | checker job dies or is never run, and drift is reported to no one; the Hermes tier is fully lead-readable but gets described as "hidden"; Time Machine snapshot readability is unverified (W2-02 H4) | **Partly**. Signed history and the sealed held-out set are useful now. Commitments protect nothing until something reads them inside. |
| **W2-02 Design C** (3-4 macOS users) | ~half day of admin via williammiller, plus the mode tightening of ~/exports, ~/meridian, ~/.hermes, /Users/founder (W2-02 D2) | ~0 | none directly; Hermes's path in must be re-tested | users, groups, moved checkouts and runtime, re-plumbed launchd jobs for the new user | a new user left in group `staff` reads ~/exports, so the split looks real and is not (W2-02 D2); launchd jobs for the loops silently fail to start under the new user | **Yes, and best done while the loops are off**: nothing running has to be migrated live |
| **W2-03 README a-min plus (c)** (formal mandate, report codes, tamper clause, typed work-order schema, opaque clause id kappa, back-brief) | 1-3 h for Will to approve symbols he cannot read without a gloss; Will must also answer three questions (standard notation as human text? course boundaries? commitment beside V?) | small, unless every kappa map change needs his signature | **high**: fill a typed schema per order (role, scope, deliverable type, kappa, course), restate the README hash and inv, keep the expected sign in an outer log only | README text; kappa map (outer, signed); an order schema validator (outer); receipt signing | Hermes stops filling kappa or fills it lazily (one kappa for everything), and no validator runs; an LLM fills the empty Phi slot with "maximize" (W2-03 s.1.4); the README drifts from its receipt and the check is not run | **No**. No lead reads it, and with no producer the mandate clause is vacuous: every window is Absent. |
| **W2-04 form of A** (weakest realizer A_K over opaque typed atoms; outer key; checker that reports) | **very high**: K(A) has to be derived from Will's sentence. P13 gives no procedure from sentence to K (axiom-allowance Theorem A), so Will must judge forbidden combinations he can only see in notation. Then he must choose a realizer (deep-scan 3.10 item 15). | per K change: new kver plus review | none if code computes the atoms; otherwise someone judges atoms per order | atom anchors as code over system objects; a SAT or compatibility checker; key versioning. The generator, height reader and base-plane instrument are unbuilt (M15, M30). | mis-formalization: K parses and misses Will's meaning, and only a prose round trip to Will catches it (W2-04 risk); atoms needing judgment default to Hermes's judgment | **No**. It needs leads and system objects to evaluate atoms over. |
| **W2-05** drift kit (no-refit rule; translation ledger; frozen-case audit; back-brief; two-sided round trip; flags; fault attribution) | no-refit: one sentence. Frozen cases: 1-2 h to classify 20-40 cases (W2-05 table). | audit ~15 min per period; back-brief ~15 min; round-trip report ~5 min; fault walk ~20 min per course. **~30-60 min/week** at a weekly period | ledger entry: a few lines (W2-05 mech. 1), or ~30 s of Hermes tokens; the hash chain is scripted | ledger appender with hash chain; uid-501 holder for the held-out set; round-trip runner on the Doriot one-shot pattern (exists: mini/run.py); kappa/CUSUM script | Hermes skips or templates ledger entries (self-report, W2-05 risk 2); Will skips audits and Hermes's reading becomes Level 2 by default (W2-05 risk 6); round-trip flags treated as scores, so Hermes writes for the checker | **Yes, the most of any design**. Hermes is live and translating now. |
| **W2-06 M-min** (weakest A_K; opaque-V README; orders with kappa; per-course verdicts from an outer judge blind to the OS mapping, Will sampling; V throttled by query count) | inherits W2-03 and W2-04 setup; plus choosing and configuring an outer judge | **high**: sampling the per-course verdicts. If Will does not sample, the judge becomes the proxy (W2-06 risk). | as W2-03 | the outer judge seat (another model family, own user: this is the Q2 2B seat, not built); a throttle in the producer (not built) | judge drift; throttle parameters never set because the producer does not exist | **No** |
| **W2-07 two-stage loop** (Stage A: learning tied to abiding; Stage B: course V after the rulings) | answering 01:50 item 2 (are the obligated leads the measured participants?) | Stage A needs outside per-step verdicts. If Hermes issues them, the cost lands on Hermes per step, not per dispatch. | **highest**: a verdict per lead step against part 3 (MONA pattern). Doriot cannot do it (it is a lead). | verdict channel; inv-keyed memory with quarantine; outer audit of lessons; minimum-course-length rule | per-step approval collapses into rubber-stamping under load, so the approver becomes the proxy (W1-04 risk 2); memory audit never runs | **No**. No lead loop is running. Its rules can be written now. |
| **W2-08 M-dom** (course-level dyadic dominance ought; H1 rank; H5 attribution record; joint choices; strengthening test for orders) | reading and saying yes to a formula he cannot evaluate; ruling on 5c | 0 | the strengthening test per order (entails an output head, consistent, no disjunction or permission). Only practical with a checker, and G_A must exist in machine form. | the H5 agent-caused versus exogenous attribution record behind the barrier (needs the producer); a G_A in I/O form; the checker | attribution gamed or simply absent, so the rank is never applied | **No**, but the rule "no permission operator; freedoms only enumerated in orders" costs nothing and works today in Hermes's orders |
| **W2-09** test of "formal reads more consistently than prose" | ~1-2 h writing K_S (the spirit key) for an invented sentence | one-off | 0 (Hermes is excluded) | test harness; ~1,440 calls, tens of dollars, about a day (W2-09 s.6) | runs on uid 502 and becomes gaming material; fidelity scored only by LLMs becomes circular (W2-09 risks) | **Yes**. It is offline and independent of the loops. |

### Cross-cutting findings

- [PROPOSED] **The full wave 2 stack is about 20 distinct artifacts.** Counted from the designs above: L1, L2 and L3 texts; profiles; OPERATIVE; INVOCATIONS.log; RECEIPTS.log; salts; held-out set; registration map; kappa map; K(A) and atom anchors; checker; uid-501 job; README; order schema; translation ledger; verdict channel; attribution record; outer judge; throttle; memory quarantine. Roughly half have no consumer until the producer exists and the loops run. Each unconsumed artifact is maintenance with no feedback, and those are the ones that rot without anyone noticing. (count from W2-01 to W2-08)
- [PROPOSED] **Every design that reports drift needs someone to read the report, and the default reader is Will.** The designs add up to six separate report streams to Will: the checker, receipts, audit kappa, round trip, drift flags, verdict sampling. Above about two, the realistic outcome is that none get read. (W2-02 risk 3; W2-05 risk 6)
- [PROPOSED] **Hermes's cost per dispatch is the hidden budget.** Ledger entry, kappa, README hash restatement, expected sign in an outer log, schema conformance, strengthening test: six extra duties per order, all self-reported. Each one Hermes skips or templates fails silently, because the only checker of Hermes's dispatch hygiene is Hermes. Practical ceiling: two mechanical duties per dispatch, done by script where possible, with one independent check by sampling.
- [PROPOSED] **Cryptographic commitments are elegant on paper and worth nothing in practice today.** A salted commitment inside the README protects nothing while nobody inside reads it (loops off). Its hiding property only matters after the user split, because the leads can read the Hermes tier anyway (W2-02 table: "Hides L1-L3 text from the leads ... --"). Its integrity role overlaps with the signed outer history. Build it on the day Design C goes live, not before. (W1-08 R3; W2-02 s.2; W2-04 R1)
- [PROPOSED] **Anything that needs the producer is not a MERIDIAN design decision this month.** The throttles (W2-06), the H5 attribution record (W2-08), the producer-side map (W2-02 C), Stage B (W2-07) and the V-vs-audit sentinel (W1-09, W2-05 mech. 6) all wait on the producer and its own user (Q2 precondition). They can be written as declared slots and nothing more.
- [PROPOSED] **The parts Will must judge in notation are the practical bottleneck, more than any build item.** K(A), the realizer choice, the kappa map, the M-dom formula, the README symbol table: each asks Will to approve something he cannot read in his own terms. Under the plain-English constraint that means one of two things. Either Hermes or an advisor glosses it, and the gloss becomes the thing Will actually approved, which is a registration risk. Or Will signs without understanding, which makes "Will-signed" empty. Designs that keep Will's approvals in prose (S1 parts 2-3, frozen-case classifications, back-brief comparison) are the ones where his signature means something. (memory: will-plain-english; 22:48 item 1 "I supply its interpretation")
- [PROPOSED] **Frozen cases are the best value per minute of Will's time in the whole swarm.** One 1-2 h session gives four uses: the Level 2 audit of Hermes (W2-05 mech. 2), the reworded-versus-replaced test for Level 1 edits (W1-09 R4c, W2-05), the control points for registration (W1-09 R1), and the Kerckhoffs held-out key (W1-07). They are written in prose, so Will can actually judge them.
- [FACT] The two-sided round trip can run today with no new infrastructure: the tool-free one-shot seat pattern exists (`mini/run.py --seat`; `/Users/founder/Developer/canonicle-oversight/README.md` l.5, per W2-05). The open cost is choosing a model family other than Hermes's (W2-05 F, Panickssery 2024).

### Elegant on paper, unworkable now (verdicts)

1. **W2-04 grounded A_K with code-computed atoms.** No procedure exists from Will's sentence to K. The atoms need code over system objects that do not exist while the loops are off, and those same anchors approach the OS mapping. Unworkable until the leads run and Will has chosen a realizer. Keep "the form of A is a realization, not the axiom" (W2-04 R1), because that is a declaration and costs nothing.
2. **W2-07 per-step approval issued from the outer layer.** There is no approver who is outside, foresighted, cheap and not Doriot. Hermes per step would multiply Hermes's load by the number of lead steps per dispatch, and would make Hermes translator, approver and conduit at once. Workable variant: approval per course or per deliverable, sampled.
3. **W2-06 per-course verdicts by an outer judge, sampled by Will.** This is the Q2 2B evaluator seat in another form. It needs its own user and another model family, and neither exists. Defer it to the Q2 build.
4. **W2-08 strengthening test per order.** It is correct (it closes the Ross hole), but it needs G_A in machine form plus a checker. Workable now as a manual rule: orders contain no disjunctions and no permissions, only enumerated scope.
5. **W2-02 hardware-key signing on every L2 or L3 edit.** Fine for L1 switches, which are rare. For L2 and L3 iterations it adds friction at the machine for someone who often works from his phone through Discord (W2-02 Design E "gains"). Practical: sign at switches and at ratification of a profile, not on every draft commit. The uid-501 head-hash anchor covers the time between signatures.
6. **The full W2-03 README before the loops run.** Writing it now fixes symbol choices before the W2-09 test can say whether opaque symbols work. If the test says they are inferior, the work has to be redone.

---

## 2. What it means for MERIDIAN

- **Location.** Practically, MERIDIAN today is a plain text profile (L1 sentence; S1 parts 2-3 in plain words) outside every repository, plus frozen cases sealed in uid 501. The remaining W2-02 machinery (receipts, commitments, inside registration line) has no consumer until Design C exists. Best timing: do the user split while the loops are off, because nothing live has to migrate.
- **Travel.** The only live hop today is Will to Hermes (H0 to H1, W2-05). The hops from Hermes into the closed system, and back as V (H3 to H6), are not live: no lead loop runs and there is no producer. So the joint that can be checked now is exactly the one V could never see (W1-06; W2-05 s.1). That is lucky timing, and the practical plan should use it.
- **Forms.** No form decision has to be made before the W2-09 test, and none can be validated before the loops run. Forms Will can judge in his own terms (prose parts 2-3, frozen cases) can be fixed now. Forms he cannot judge (A_K, kappa map, README symbols, M-dom) should be drafted and held, not ratified.

---

## 3. Ranking by realistic value per unit of effort (PROPOSED)

Value counts only what is delivered while the loops are off, plus the first month after they come back. Effort is Will's time first, Hermes's load per dispatch second, build third.

| Rank | Item | Why |
|---|---|---|
| 1 | **No-refit rule** (W2-05 mech. 0; W1-02 T5) | one sentence; prevents the commonest slow drift; zero build |
| 2 | **Frozen cases, 20-40, with a held-out third in a uid-501 700 folder** (W2-05 mech. 2; W1-09) | one 1-2 h session; four uses; in prose, so Will's judgment is real |
| 3 | **S1 parts 2-3 in plain words, Will-written or Will-approved** (W2-01) | gives Hermes the Level 2 standard today; meets invariant 3; no build |
| 4 | **Do the user split (Design C, with the D2 mode tightening) while the loops are off** (W2-02) | half a day; the precondition for every exposure claim in the swarm; cheapest now because nothing live has to migrate |
| 5 | **W2-09 Stage 1 test, run off uid 502** | about a day and tens of dollars; decides whether the README can be symbols-only before anyone writes one |
| 6 | **Closed-book back-brief from Hermes, monthly** (W2-05 mech. 3) | ~15 min; Will's own 21:24 check; works today |
| 7 | **Minimal translation ledger**: inv, order hash, the part-2 clause served, a one-line rationale. Appended by script, outside repositories. (W2-05 mech. 1, trimmed) | cheap for Hermes; makes the audit possible; drop the expected-sign field until a producer exists, since there is nothing to compare it with |
| 8 | **Manual order hygiene**: no disjunctions, no permissions, task scope only, no paraphrase of A (W2-08 F4; 22:48 item 1) | zero build; closes the Ross and free-choice holes in practice |
| 9 | **Two-sided round trip on 5 sampled orders per month** (W2-05 mech. 4) | uses the existing one-shot seat; one probe answers both the fidelity question and the 4b-paraphrase question |
| 10 | **Signed outer history at switches only, plus a uid-501 head-hash anchor** (W2-02 B, trimmed) | integrity at low friction; buy the key when convenient |
| 11 | **a-min README with tamper and "only authorized acts count" clauses**, set on the day the loops are reloaded, with report codes only | the leads need something when they come back; keep it minimal until the producer exists and W2-09 has run |
| 12 | Stage A learning rules written as a policy (W2-07) | write now, apply at reload; per-course approval, not per-step |
| defer | A_K and atoms (W2-04); kappa map; M-dom formula and H5 record (W2-08); throttles and outer judge (W2-06); Stage B; inside commitments; per-step outer approval | each needs the producer, the Q2 seat, a realizer ruling, or running leads; drafted only, not ratified |

**A "Phase 0 kit" that is one week of Will's effort:** items 1-4 and 6, which is about one day of Will's time in all, mostly the half-day user split. Hermes's added load is under a minute per dispatch (items 7-8). The ongoing cost is about 30 min/month for the audit, back-brief and round-trip reading. Everything else waits for a named trigger: the loops reloaded, the producer built, or the W2-09 result.

---

## 4. Recommendations (PROPOSED)

1. Separate "write now" from "build now". Write: S1 parts 2-3, frozen cases, no-refit rule, order hygiene rules, Stage A policy. Build now: only the user split and the trimmed ledger. Draft and hold: README symbols, A_K, kappa map, M-dom.
2. Put every deferred mechanism on an explicit trigger list (loops reloaded; producer exists; Q2 evaluator seat exists; W2-09 result), so deferral is visible and not just forgotten.
3. Cap Will's recurring load at one monthly session of about 30 min, covering the audit kappa, back-brief comparison and round-trip report together. Anything that needs more than this should be cut, or moved to a script that reports only on a flag.
4. Cap Hermes's added load at two scripted duties per dispatch (ledger line; clause id). Add no self-graded duties.
5. Keep every approval Will gives in prose, or in prose plus a frozen-case check. Where a formal object must be approved, approve it by its behaviour on the frozen cases (checker verdicts match Will's classifications), not by reading the notation. This makes "Will-signed" mean something under the plain-English constraint and meets M30's human-approved formal object.
6. Do the user split now, while the loops are unloaded. Re-plumb `ai.canonicle.loop.*` for the new user before reloading. Verify with a read attempt from the new user against ~/exports, ~/meridian and ~/.hermes (W2-02 D2).
7. On reload, set the minimal README (item 11) and state in Hermes's dispatch routine that every window is Absent until the producer exists. Do not let the leads treat an absent V as permission to optimize anything.
8. Run W2-09 Stage 1 before anyone writes README symbols.

---

## 5. Risks

- Under-building: by deferring the formal machinery, the leads may come back with a thin README and drift in meaning. Mitigation: order hygiene plus the round trip, and a minimal README at reload.
- The ranking assumes the loops stay off for weeks. If they are reloaded soon, items 4 and 11 become urgent at once.
- The time estimates are judgment, not measured. Will's real time for frozen cases could be double.
- The trimmed ledger is still leak-dense and lead-readable until the user split (02:47 4e). Item 4 should come before item 7 if the order matters.
- A monthly cadence may be too slow to catch fast drift in Hermes. If the round trip flags something, move to weekly.
- Approving formal objects by their behaviour on frozen cases is only as good as how well the cases cover the ground. A narrow case set lets a mis-formalization pass (W2-05 risk 7).
- This file names which guards are deferred and where silent failure is likeliest. It is uid-502-readable and is material for gaming; an exposure entry is owed.

---

## 6. Rulings touched

- Will 14:46 invariants 1-3 (WILL-WORDS entry 7): kept. L1 is Will's sentence, V is shown to the leads once it exists, and there are two further levels (S1).
- SYSTEM-BOUNDARY Q1 (m134326/m134352), thin client and Hermes's acts recorded: kept. The trimmed ledger implements the recording.
- Q2 (m134352), the evaluator seat and separate-user precondition: kept. The outer judge and blind re-translation are deferred to it.
- 21:24 (m135447), one axiom and two contained statements: kept under S1 if "contained" means nested; Will's reading needed. Will's check of Hermes's internalization at intervals (his proposal) is operationalized as the monthly back-brief.
- 22:48 item 1 (m135696), two formal objects with V never beside A: neither kept nor broken now. It is deferred, because the form of A is draft-and-hold. The minimal README carries no form of A.
- 22:48 item 4c: kept. The ledger stays outside repositories.
- 22:48 item 6: kept. The exposure applies when the form of A enters, which is deferred.
- 01:50 items 1-2 and 5 HOLD (m135802): kept. No objective, bridge or backstop is filled. Item 2 (measured participants) is flagged for W2-07.
- 02:47 4a, 4b: kept. 4e: drives the order of work (user split first). Item 5 (registration): kept, with frozen cases as the first registration apparatus.
- 10-08 "human-written only" (Discord 1557693921058881597): kept if Will writes or approves S1 parts 2-3 in prose.
- ARCHITECTURE l.29 root MERIDIAN.md and l.32 README line: unchanged until the README is set at reload; then Will's word is needed (as W2-02, W2-03).
- Q4 m134837 "No README line": needs Will's confirmation at reload.

Not done: no web survey (this seat prices designs; external cost data was not needed); W2-04, W2-06 and W2-08 not reread in full beyond the digest and grep; time estimates not checked with Will.

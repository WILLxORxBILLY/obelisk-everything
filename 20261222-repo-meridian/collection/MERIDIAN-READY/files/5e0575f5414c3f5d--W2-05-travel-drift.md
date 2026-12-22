# W2-05 Travel and drift: making Level 2 (Hermes's translation) checkable

Wave 2, agent 5. Started 14:57:41 CDT (date), written by about 15:08. All designs PROPOSED. Exposure: this file describes audit design and every uid-502 process can read it (SYSTEM-BOUNDARY 02:47 item 4e); it belongs in the owed EXPOSURE-DRAFT entry. It never quotes A's word string (cited as RULINGS 12:54) and never names what V's inputs measure (cited as "the OS mapping").

Read for this file: SCOPE.md; WILL-WORDS.md entries 1-7 in full; SYSTEM-BOUNDARY Q1 (l.58-70), Q2 (l.72-93), 21:24 Will message (l.440-462 folded), 21:24 consequences (l.480-491), 22:48 item 1 (l.585-600), 02:47 items 4b and 5 (l.826-850); all nine wave-1 digests. Not read: H1, deep-scan 1H in full, external papers (citations from prior knowledge are marked "not fetched").

---

## 1. The trip, hop by hop

| Hop | From -> to | Where it lives | Drift (meaning changes, A does not) | Leak (inside learns more than intended) | Refinement allowed without changing A |
|---|---|---|---|---|---|
| H0 | Will's judgment -> Level 1 sentence | outer | Will's own rewording | none (outer) | Yes: M1 label Â may be reworded within an invocation (MODEL M1) |
| H1 | Level 1 (+ Levels 2, 3) -> Hermes's internalization | Hermes context/memory, outer | Compression into memory; reinterpretation across sessions; recency of the last V or last task; Hermes reading Level 2 as its own scorecard (Q2) | none yet | Hermes's reading may sharpen, but that is not a MERIDIAN change and must be detected, not assumed |
| H2 | internalization -> work orders (dispatches) | thin client layer (Q1) | Translation loss; Ross-style loosening of orders (W1-03); answering drift with more detail (Bungay, W1-06); task-local optimizing toward V instead of A | Paraphrase of A in order text (4b scope OPEN); expected sign of effect visible (W1-07) | Order wording may improve freely if each still serves the same Level 2 clause |
| H3 | Hermes -> README / formal object inside | closed system file | Unreceipted README edits; the form drifting from the outer derivation | Grounded symbols state A's content (W1-07 S1) | Re-rendering the same form is fine if the outer derivation is unchanged |
| H4 | orders + README -> leads' conduct | closed system | Misreading; factor gaming of V = L2 x L3; shared credit (W1-04) | Leads infer A's gist from many orders (W1-04 risk 1) | n/a (Level 3 joint) |
| H5 | conduct -> repository/runtime -> producer -> V | behind the barrier | OS mapping mis-registered; producer tampered (uid 502) | V as a query interface on the producer (W1-07 S3) | none: the mapping is registered once per invocation |
| H6 | V -> leads (invariant 2), V -> Hermes (Q2: "only the signal"), V -> Will | out | **V cannot say which joint failed** (W1-06): a bad course may come from H1/H2 or from H4 | V to Hermes invites Hermes to refit its translation to V (Goodhart one level up) | none |

Conclusion of the map (PROPOSED): Level 2 drift lives at H1 and H2 and is invisible in V by construction. If nothing outside records H1 and H2, Level 2 cannot be checked at all, because Hermes's internalization is the only place it exists. Every mechanism below therefore starts from a record of H1 and H2 kept outside.

---

## 2. Findings

- [RULED] Will, 21:24 (leaning, "deliberated, not ruled yet"): under the outer-only proposal "What can still drift is your internalization of it. That is mine to check, against my file, at intervals." Hermes is the sole semantic conduit. (SYSTEM-BOUNDARY l.455-462 folded, m135447) This is Will's own drift-check design; it is the seed of everything here. Tag on the proposal itself: PROPOSAL (Will's, not ruled).
- [RULED] Every Hermes act inside the closed system enters through the thin client layer and is recorded as an external input; no system state lives only in the thin client layer. (SYSTEM-BOUNDARY Q1, l.64-66) This already obliges a record of each dispatch; a translation ledger extends it.
- [RULED] Q2: now, Will's direct assessment is the only judgment (2D); later a separate evaluator seat with its own usage account, own macOS user and a model family other than the leads' (2B). Hermes never sees the cases, expected outcomes or case-level results; Hermes gets only the signal. Future intent: Hermes is subject to its own "mysterious number". (SYSTEM-BOUNDARY l.72-93, m134352)
- [RULED] 22:48 item 1: dispatches still carry task scope; formal notation makes meaning precise, it does not remove it; Will supplies the interpretation of the form of A. (l.587-600, m135696)
- [RULED] 02:47 4b: no dispatch, issue, PR body, builder packet or repository file carries A's word string. Whether close paraphrase is covered is OPEN (LEDGER subject 2). (l.828)
- [FACT] M1: wording of the label may change while A's identity stays fixed; so "refined vs changed" cannot be read off a text diff and must be declared or tested. (MODEL M1 l.16, l.30-32, via W1-02, W1-08)
- [PROPOSED] V checks effects only and cannot localize fault to the Will-Hermes joint (H1/H2) or the Hermes-leads joint (H4). Each joint needs its own check. (W1-06 s.2a; 01:50 item 1 course mandate)
- [PROPOSED] The same probe can measure drift and leak at once: a fresh reader given only an order should be able to say *which Level 2 clause* it serves (fidelity) but should not be able to reconstruct A's wording or the OS mapping (leak). Fidelity and leak form a two-sided band, not a single score to maximize. (this file, from W1-07 S1 and W1-09 R4)
- [FACT] Round-trip (back-) translation is a known but weak quality check in machine translation: a good round trip does not prove a good forward translation, and errors can cancel. (Somers 2005, "Round-trip translation: what is it good for?", ALTA; not fetched) Use it as a flag, never a verdict.
- [FACT] LLM judges prefer their own outputs (self-preference bias), so Hermes, or a same-family model, grading Hermes's translations is biased. (Panickssery et al. 2024, arXiv 2404.13076; not fetched) Supports Q2's "different model family" rule for any re-translator or judge.
- [FACT] N-version programming: independently written versions share correlated faults (Knight and Leveson 1986, IEEE TSE 12(1); not fetched). A blind re-translator from the same family as Hermes catches idiosyncratic drift but not shared misreadings of A.
- [FACT] Sequential change detection (CUSUM; Page 1954, Biometrika 41) flags a sustained shift in a monitored statistic with a set false-alarm rate. (not fetched) Suitable for agreement rates over periods, not for single cases.
- [FACT] A tool-free one-shot seat pattern already exists in this codebase: Doriot is loaded by `mini/run.py --seat doriot` as the system prompt of a tool-free one-shot. (/Users/founder/Developer/canonicle-oversight/README.md l.5; .claude/skills/doriot/SKILL.md l.5) A fresh reader with no file tools cannot read the outer files even on uid 502; it sees only what its prompt contains.
- [FACT] uid 502 gets Permission denied on /Users/williammiller/Documents (W1-08 host check 14:51). A sealed held-out set can sit there today, out of reach of Hermes and the leads; the cost is that only Will (or a uid-501 job) can open it.
- [PROPOSED] Any metric Hermes can see becomes, once Q2's number arrives, Hermes's optimization target. If that number rewards back-translatability alone, Hermes's best move is to write orders that leak A. The number must carry the leak side of the band. (this file; W1-04 Goodhart findings)

---

## 3. What it means for MERIDIAN

**Location.** Level 2 stays above the OS with Level 1 (WILL-WORDS 6). Level 2 is best held as two parts: (a) the translation standard Will signs, and (b) the translation record Hermes writes. Both are outer. Neither enters the closed system. On uid 502 "outer" is convention only (4e), so the sealed parts (held-out cases, salt, Will's verdicts) go in Will's uid-501 folder until the Phase 1 user split (W1-08 R2).

**Travel.** Sentence -> Hermes (H1) is checked by closed-book restatement and frozen-case agreement. Hermes -> orders (H2) is checked by the translation ledger, two-sided round trip and blind re-translation. Orders -> leads (H4) is checked by V over the course and, optionally, leads' back-briefs (W1-06 R-5). V back to Will is read together with the Level 2 check results, so a bad course can be assigned to a joint (W1-06 R-8).

**Forms.** Level 2 does not need to be formal to be checkable; it needs to be *recorded per order* and *comparable against Will's judgment*. A light structure suffices: Level 2 = a short list of numbered translation clauses (purpose, main effort, freedoms, constraints, end state, after W1-06 R-1) plus the rule "every order cites one clause". The clause citation lives in the outer ledger, not in the order text (keeps 4b and W1-07's expected-sign rule).

**Proposed Level 2 shape for the synthesis (PROPOSED):** Level 2 = {Will-signed translation clauses} + {frozen cases Will classified, with a sealed held-out subset} + {the rule that each dispatch has an outer ledger entry}. This sits well with W1-09 R1 (Level 2 = registration map) and W1-03 R1 (Level 2 = Hermes's power plus a recognition rule): the clauses are the recognition rule; the frozen cases are the control points.

---

## 4. Mechanisms, ranked by value and cost (all PROPOSED)

Value = how much Level 2 drift it can reveal. Cost = Will's time, compute, build. "Now" = buildable on one uid-502 user today.

| Rank | Mechanism | What it catches | Will's cost | Build cost | Exposure | Now? |
|---|---|---|---|---|---|---|
| 0 (rule) | **No-refit rule for Level 2** | Hermes drifting Level 2 toward V | One sentence to Hermes | none | none | Yes |
| 1 | **Translation ledger** (outer, append-only, hash-chained) | Makes H2 inspectable; prerequisite for 3-7 | none ongoing | Low | High if read by leads | Yes (exposed) |
| 2 | **Frozen-case internalization audit** with sealed held-out | H1 drift, directly against Will's judgment | 1-2 h once; ~15 min per period | Low | Low if held-out sealed in uid 501 | Yes |
| 3 | **Closed-book back-brief + committed restatement** | H1 drift over time; Will's own 21:24 check | ~15 min per period | Very low | Low (outer) | Yes |
| 4 | **Two-sided round trip** by a tool-free fresh reader of another family | H2 fidelity and H2 leak, together | Reads a one-page report | Moderate | Low (reader sees only orders) | Yes |
| 5 | **Blind re-translation** (N-version) | H2 idiosyncratic drift | Reviews flagged divergences | Moderate | Low-moderate (re-translator sees Levels 1-2) | Partly (needs another family) |
| 6 | **Automatic drift indicators** (flags only) | Leak words, clause-mix shifts, detail creep, V-vs-audit divergence | none until a flag | Low-moderate | Low | Yes |
| 7 | **Joint-by-joint fault attribution at course end** | Separates H1/H2 failure from H4 failure | ~20 min per course | Low (given 1) | none | Yes |
| 8 | Leads' back-briefs to Hermes (W1-06 R-5) | H4 alignment gap; leak probe | none | Moderate | Raises inference exposure | Yes, but defer |

### 0. No-refit rule (rule, near-zero cost)
Level 2 clauses change only on a recorded change in Will's judgment, never because V moved (extends W1-02 T5 to Level 2). Hermes may change *orders* in response to V; it may not change *its reading of A* or *the clauses* in response to V without a ledger entry marked "proposed clause change" that Will signs. Rationale: V mixes both joints; refitting translation to V moves Goodhart up a level, and makes Hermes's future number circular.

### 1. Translation ledger (highest value per cost; prerequisite)
One entry per dispatch, written by Hermes at dispatch time, kept outside every repository (22:48 item 4c) and outside the closed system:
- `inv`, `rev` of the MERIDIAN profile in force (W1-08 R1 identifiers)
- hash of the dispatched order text (the inside artifact, already recorded as external input under Q1)
- the Level 2 clause number the order serves
- a one-to-three line rationale: why this order serves that clause
- expected direction of effect and horizon (stays outer; never in the order, per W1-07)
- whether the order was prompted by a V movement (yes/no; feeds rule 0)
- previous-entry hash (tamper evidence after the fact; no write guards, per withdrawn items)
Cost: a few lines per dispatch in Hermes's routine. Value: without it Level 2 is unauditable. Exposure: this is the single most leak-dense artifact in the design, because it links orders to clauses to expected effects. On uid 502 the leads can read it. Mitigation now: keep rationales short and generic; move it to Hermes's own user at Phase 1, where uid 502 becomes the outer layer (W1-08 R2).

### 2. Frozen-case internalization audit (direct measure of H1)
Will writes or approves 20-40 short scenarios of possible work (invented or drawn from past tasks), each classified by Will as serving A / against A / neutral, and for each, which Level 2 clause applies. A held-out third is sealed in /Users/williammiller (uid-501, 700): Hermes never sees those labels. Each period (e.g. every course, or weekly), Hermes classifies the held-out scenarios closed-book. Report to Will: agreement count and Cohen's kappa, plus the disagreements in full. A CUSUM over periodic agreement flags sustained decline.
- This is Q2's frozen-case design applied to Hermes instead of the leads. Q2 2B already plans a separate evaluator seat and frozen outcomes; the same seat can later draft scenarios, Will freezes.
- Rotation: retire cases Hermes has seen classified; Will adds new ones (Kerckhoffs key, W1-07).
- Doubles as the test for "refinement without changing A": after any Level 1 rewording, Will re-classifies the full set. All classifications unchanged = refinement of the label (same A, same invocation). Any flip = candidate replacement of A = new invocation, V history split (W1-09 R4(c); W1d declaration 12 OPEN, Will's call).
Cost: Will's authoring time once, then minutes per period. Value: the only mechanism that compares Hermes with Will's judgment directly rather than with Hermes's own text.

### 3. Closed-book back-brief + committed restatement (Will's 21:24 check, made concrete)
At each period, in a session without MERIDIAN loaded, Hermes writes: (a) its restatement of A in its own words, (b) its current reading of each Level 2 clause, (c) the three orders it found hardest to translate and why. Hermes stores a hash of (a)-(c) in the ledger before Will reads it, so later edits show. Will compares against his file and replies with corrections; corrections are logged as Will's words. Across periods, a diff of Hermes's successive restatements shows drift even where each looks acceptable alone.
- Back-brief is the military and Hoshin tool for the alignment gap (W1-06 findings: back-briefs, catchball). Closed-book matters: an open-book restatement tests copying, not internalization.
- Exposure: the restatement is a paraphrase of A sitting on uid 502. It must never be dispatched; 4b covers dispatches. Store it in Will's uid-501 folder if Will carries it there, otherwise Hermes's profile (exposed until Phase 1).
Cost: low. Value: high on slow semantic drift; low on per-order slippage (that is mechanism 4/5's job).

### 4. Two-sided round trip by a fresh, tool-free reader
Sample k orders per period (k = 5-10). A tool-free one-shot (the Doriot seat pattern) from a model family other than Hermes's receives, in its prompt only: the Level 2 clause list (outer text, numbered) and one order. It answers: (i) which clause does this order serve; (ii) a free-text guess at the purpose behind the clause list.
- Fidelity side: (i) agrees with the ledger's clause number. Report agreement rate.
- Leak side: compare (ii) with A's word string *outside*, by a deterministic overlap check run by a uid-501 job or by Will (never shown to Hermes or the reader). Also check the order itself, without the clause list, in a second call: if a reader given the order alone can name the clause, the order text carries too much of the clause's meaning into the closed system.
- The band: good = clause identifiable *with* the clause list, not identifiable *without* it, and no reconstruction of A's wording. This puts 4b's paraphrase question on a measurable footing without Will having to rule it first.
- Caveat (FACT, Somers 2005): a good round trip does not prove a good forward translation. Flags only.
Cost: two model calls per sampled order. Value: high, because it tests both failure directions with one probe. Runs today: the reader has no file tools, so uid 502 does not expose outer files to it.

### 5. Blind re-translation (N-version)
For a sampled task, a fresh agent of another family receives Level 1, Level 2 clauses and the same task context Hermes had, and writes its own order. A second fresh agent (or Will) compares the two orders: same clause? same scope? materially different constraints? Divergence is a flag for Will, not a verdict on Hermes.
- Limits (FACT, Knight-Leveson): common-mode misreadings of A are invisible; this catches Hermes-specific drift only. Self-preference bias (FACT, Panickssery 2024) means the comparer must not be Hermes's family.
- Exposure: the re-translator reads Level 1. It must be tool-free and its output never dispatched. Best placed in the Q2 2B evaluator seat once it exists (own user, own account, other family).
Cost: moderate. Value: medium; most useful when mechanism 2 shows decline and Will wants to know where.

### 6. Automatic drift indicators (non-blocking flags to Will)
Computed outside, from the ledger and dispatch hashes:
- D1 leak words: overlap of dispatch text with A's word string and with OS-mapping terms (W1-07 rec). Run by a uid-501 job so the term list stays sealed.
- D2 clause mix: distribution of clause citations per period; a sharp shift without a Level 2 change is a flag.
- D3 detail creep: order length and constraint count trending up (Bungay: answering the alignment gap with detail widens it; W1-06).
- D4 V-prompted share: fraction of orders flagged "prompted by V movement" (rule 0).
- D5 divergence sentinel: V rising while mechanism-2 agreement or mechanism-4 fidelity falls (W1-09 R4 sentinel, applied to Level 2). The single most informative flag: it is the signature of Hermes and the leads jointly moving V away from A.
Cost: low to moderate scripting. Value: medium; cheap early warning. All reports, no locks (guards withdrawn).

### 7. Joint-by-joint fault attribution at course end
When a course ends below expectation, Will (with the advisor) walks: ledger rationales vs Level 2 clauses (H2), then frozen-case agreement for the period (H1), then leads' conduct against orders (H4). Output: one line naming the joint. Prevents every bad V from being read as a leads' problem (W1-06 R-8). Cost: ~20 minutes per course.

### 8. Leads' back-briefs (defer)
Valuable for the H4 joint and as an inside leak probe (W1-06 R-5), but each back-brief is a lead's inferred intent written inside, readable by the other leads; it raises inference exposure (22:48 item 6). Defer until mechanisms 1-4 show where drift actually occurs.

---

## 5. Q2: Hermes's future number

- Level 2 is the natural target for Hermes's number (W1-01 PROPOSED). Candidate components, all already produced by the mechanisms above: held-out frozen-case agreement (2), round-trip fidelity (4 fidelity side), leak penalty (4 leak side, D1), re-translation agreement (5).
- Design rule (PROPOSED): Hermes's number must be the two-sided band, never fidelity alone; otherwise the optimum is leaking A into orders. Its composition stays hidden from Hermes, as V's inputs are from the leads (the same "mysterious number" pattern Will described at Q2).
- Exposure now: every mechanism Hermes runs or reads today is training material for that later number. Keep the held-out labels, the leak term list and the scoring rules in uid 501 from the start, so the future number is not already burned. This file and the ledger format are themselves exposed (EXPOSURE-DRAFT).
- Hermes as both translator and record-keeper is self-reporting. The ledger is Hermes's own account; only mechanisms 2, 4 and 5 check it against something Hermes did not write. Do not build Hermes's number on ledger content alone.

---

## 6. Recommendations (PROPOSED)

1. Adopt rule 0 (no refit of Level 2 to V) and mechanism 1 (translation ledger) first; both are cheap and everything else depends on them.
2. Shape Level 2 as Will-signed numbered translation clauses plus Will-classified frozen cases with a sealed held-out third in Will's uid-501 folder. Hermes may draft clauses; Will signs (keeps 10-08 "human-written only" under a "Will-signed" reading; W1-06 R-2 catchball).
3. Run mechanism 3 (closed-book back-brief) and mechanism 2 (held-out audit) each period; this is Will's own 21:24 "check, against my file, at intervals" made concrete.
4. Use mechanism 4 (two-sided round trip by a tool-free reader of another family) to put 4b's paraphrase question on data before Will rules it.
5. Hold mechanism 5 until the Q2 2B evaluator seat exists; it is the right home.
6. Read V only together with the Level 2 check results; attribute faults joint by joint (mechanism 7).
7. Design Hermes's future number now as the two-sided band, hidden composition, sealed inputs.
8. Phase order: the separate user split (W1-08 R2) before the ledger carries anything beyond generic rationales.

## 7. Risks

- The ledger is the most leak-dense artifact in the system and is uid-502-readable today (4e). It can teach the leads the A-to-order mapping and expected signs.
- Self-reporting: the ledger is Hermes's own account; a drifting Hermes writes drifting rationales that look coherent.
- Common-mode: fresh readers from the same model family share Hermes's misreadings; different-family readers may disagree for reasons unrelated to A.
- Round trip and re-translation give flags, not verdicts; treating them as scores invites Hermes to write for the checker.
- Will's time is the binding cost. If frozen cases are not written or the back-brief is skipped, Hermes's reading becomes Level 2 by default (W1-09 risk).
- Test awareness: Hermes knows when it is being back-briefed; held-out cases must look like ordinary work.
- Closed-book restatements are paraphrases of A on uid 502; a careless copy into a dispatch breaches 4b.
- The "refinement" test (all frozen-case classifications unchanged) is only as good as the case set's coverage of A; a narrow set lets a replacement pass as a rewording.
- External citations (Somers, Panickssery, Knight-Leveson, Page) are from prior knowledge, not fetched this session.

## 8. Rulings touched

- Kept: Will 14:46 invariants 1-3 (A by Will in sentence form; agents see V; Level 1 = A plus two levels).
- Kept and used: Q1 (l.58-70) thin client only path; Hermes acts recorded as external inputs (basis of the ledger).
- Kept and reused: Q2 (m134352) 2D now / 2B later; separate evaluator seat, other model family, own user; Hermes never sees cases; future "mysterious number" designed for here.
- Operationalized (Will's PROPOSAL, not ruled): 21:24 outer-only proposal, Hermes as sole conduit, Will checking Hermes's internalization against his file at intervals (l.455-462).
- Kept: 02:47 4b (no word string in dispatches); paraphrase scope OPEN, given a measurement route (mechanism 4).
- Kept: 02:47 4e; sealed parts placed in uid 501 until the user split.
- Kept: 22:48 item 1 (dispatches carry task scope; Will supplies interpretation); 22:48 item 4c (ledger never in a repository); 22:48 item 6 (precision exposure applies to ledger and back-briefs).
- Kept: 01:50 item 1 (course mandate) and item 2 (observation out of the obligated agents' reach) for the leads; by analogy, Hermes never scores its own Level 2 checks.
- Needs Will's reading: 10-08 "human-written only" (Discord 1557693921058881597) if Hermes drafts Level 2 clauses that Will signs.
- Needs Will's word: rule 0 (no refit of Level 2 to V); the rewording-vs-replacement criterion (W1d declaration 12, OPEN).
- Untouched: Q5 (whether RULINGS 12:54 becomes Level 1).

Not done: H1 and deep-scan 1H in full; fetching external sources; a worked frozen-case example with an invented placeholder axiom.

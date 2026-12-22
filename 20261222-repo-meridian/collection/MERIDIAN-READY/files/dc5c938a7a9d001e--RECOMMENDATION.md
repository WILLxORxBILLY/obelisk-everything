# MERIDIAN, second pass: the recommended design

Conviction synthesis, advisor session 72eae556, started 16:54 CDT, 2026-10-10. Everything here is PROPOSED unless it is tagged RULED (Will's words, cited) or FACT.
Inputs, read for this synthesis: SCOPE, WILL-WORDS 1-15, FORMAL-README, D1-D5 and J1-J3 (as summarized by the workflow, plus D1 §1/§7 and FORMAL-README read in full).
A's word string is not reproduced (W7 axiom: /Users/founder/exports/ideate-batch-report-20261008/RULINGS.md 12:54). V's inputs are called "the OS mapping". Example axioms are INVENTED.

Name note (from J1): V = L2 × L3 already uses "L2" and "L3". In this file MERIDIAN's levels are written **Level-1 Sentence, Level-2 Standard, Level-3 Dials**, and V's factors are never called levels.

---

## (a) The design in one paragraph

**Winner: D1 (Will's picture, literal), repaired with grafts from D2, D3, D4 and D5.** D1 has the best mean across the three judges (7.5 / 6.5 / 7.5), no judge ranks it last, and it is the only design that answers entry 15 point by point. MERIDIAN.md lives outside the OS and holds 3-6 profiles with one LIVE. Each profile has three parts:
- **Level-1 Sentence:** Will's A.
- **Level-2 Standard:** what a good order looks like under this A, plus one set of 24 order cases. The cases are drafted outside Hermes. Will judges them. 8 of them are kept in a Will-only store.
- **Level-3 Dials:** three ordinal dials (−2..+2), one on each of the theory's axes. Will sets them, sealed before he sees any measurement.

Inside the OS there is one formal README. Its core is Will-signed and frozen for the invocation. It carries:
- the run;
- the report types;
- V only where a state is measured;
- a scoped course mandate whose objective and backstop slots are held empty;
- a conditional duty on each lead;
- back-brief before acting;
- tampering voids the course;
- run-keyed memory;
- learning from outside verdicts.

Hermes tunes only listed knobs, only at course boundaries that Will's rule fixes in advance.

Each of the three loops is graded by a signal the graded party cannot move:
- **Leads:** outside verdicts on whether they abided.
- **Hermes:** its hidden agreement with Will's verdicts on fresh orders and on held cases used once each. This is Q2.
- **Will:** two checks. The anchor to his version-1 verdicts, and a fresh reader who sees only the sentence. Will alone decides what any check means.

The dials shape Hermes's orders only. They never enter V, the README or the mandate's ranking, so V stays comparable across every change except a switch.

---

## (b) MERIDIAN.md template (exact)

```text
# MERIDIAN                                   outer layer only; Will is the only editor; never inside the OS
live: P2        invocation: ι7        since: <ISO time>
course rule (Will, fixed before data): <Will picks, e.g. INVENTED "a course = one ISO week">   rule-version: c1
switch log (append-only):
  ι6→ι7  P1→P2  <ISO time>  reason: "<one line>"

## P1  <handle>     status: off
## P2  <handle>     status: LIVE
### Level-1 Sentence  (Will only)
  sentence: "<Will's sentence>"                       version: P2.a1
  history:  P2.a1 <date> · P2.a2 <date> reason-code: R1 "<note>" · …
  anchor:   every new version is checked against P2.a1 verdicts, never against the version before it
### Level-2 Standard  (Will writes; cases drafted outside Hermes; Will judges)
  standard: "<one or two sentences: what a good order is under this A>"
  cases:    C-01 … C-24     verdict ∈ {serves, neutral, against}
            open to Hermes: C-01 … C-16
            held: 8 cases in Will-only store, sha256 of the set = <hash>; each held case is spent when used, then replaced
  case-correction log: <id> <old→new> <date> <reason>     (more than 2 in one course → Will is asked "switch?")
  version: P2.s1
### Level-3 Dials  (Will sets; sealed before the first realized report)
  axis                          (−2) Will's words      (+2) Will's words      setting ∈ {−2,−1,0,+1,+2}
  d1 material ↔ constitutive    "<…>"                  "<…>"                  <n>
  d2 local ↔ global             "<…>"                  "<…>"                  <n>
  d3 input ↔ output             "<…>"                  "<…>"                  <n>
  epoch: e1      dial log: e1→e2 <date> d2 0→−1 reason-code: R4 "<note>"
  rule: a dial chooses only among what Level-1 allows; Will re-confirms all three at each rewording
## P3 … P6  same shape, status: off

reason codes for any change (closed list):
  R1 fresh reader misread the sentence   R2 Hermes's restatement missed   R3 I now judge a case differently
  R4 the work's tilt is not what I want   R5 this profile no longer fits (→ switch)
  (not a reason: "V fell", "V rose", any V movement)
```

INVENTED example: profile "bakery". Level-1 says "Sell only bread a regular would buy again." d2 = −1 tilts toward this street's regulars over reach. A rewording to "Only bread regulars rebuy" passes the anchor and is the same A. A dial move to +2 under which "ship nationwide, stale on arrival" would count as serving is not a dial move. It is a change of A, so Will decides whether to switch.

---

## (c) The OS README (formal; gloss on every line)

Hermes installs it. Will signs the core §0-§11 as a hash. The leads take it as given. It contains no human sentences, no A word string, no case, no dial, and nothing that names the OS mapping.

```text
§0   ι ; ρ := HMAC_k(P ∥ ι)                                   live run; keyed fingerprint, stable across rewordings (k stays outside)
§1   W := (t′,t] ⊆ span(ι) ;  c := ⟨W₁…Wₙ⟩ ;  ∂c fixed ex ante by rule c1   windows; a course; course edges fixed in advance by Will's rule
§2   R(W) ∈ {τ_abs, τ_inop, τ_uns, τ_pair, μ}                  report types; τ_pair = contradictory pairing
§3   R(W) = μ ⇒ V(W) ∈ [−1,1] ;  R(W) ≠ μ ⇒ V(W) undefined      a number only where a state is measured
§4   O_c( best_≼ ∣ Adm⁻_ι ∧ σ )                                the mandate: the best course among in-scope conduct, where a state is observed
       x ≼ y ⇔ V_c(x) ≤ V_c(y) ;  V_c := [HELD 01:50 5b]          how courses rank; the course objective slot is empty while held
       best_≼ in Horty limit form                                coherent even if V = 1 is never reached
       non-state ranking := [HELD 01:50 5c]                      backstop slot, empty while held
§5   Adm⁻_ι := conduct within role ∧ scope of an issued order o with ρ(o) = ρ   in-scope = inside the role and scope of a current order
       valid(o) := [HELD: RULINGS 12:54 overlap]                 full order validity is not used
§6   ∀i ∈ {N,G,D} : O_i( s_i ∣ ŝ₋ᵢ ∧ Adm⁻_ι ∧ σ )               each lead does its part, given what it expects of the other two
§7   ∀o : O_i( bb_i(o, ŝ₋ᵢ) ≺ act_i(o) )                        before acting, a lead back-briefs the order and its forecast of the others
§8   [𝔏 alters {README, producer, records} on c] ⇒ c ∉ dom(§4)    tampering voids the course
§9   mem_i = mem_i^meta ⊕ mem_i^ι ;  switch(ι) ⇒ mem_i^ι sealed  memory: lasting skill plus per-run lessons; per-run lessons sealed at a switch
§10  learn_i ⇐ ⟨κ_out⟩ ; window V ∉ learn_i ;  stage B: ⟨κ_out, V_c⟩ lex, after bridge ruling   learn from outside verdicts; course V added second, later
§11  verdict(c), κ_out := decided outside 𝔏 ;  V is evidence, not the standard   verdicts are made outside the leads; V informs, it does not define "good"
---  knobs (Hermes; not in core vocabulary; change only at ∂c, within Will's bounds)
§K1  grain(V) ∈ G_Will ;  cadence(V) ∈ Q_Will                    how finely and how often V is shown, within limits Will set
§K2  order templates, routing                                    how Hermes phrases and routes orders
```
Dropped as wrong:
- FORMAL-README §7 "guidance := argmax E[V_c]" (J2: it tells the leads to chase V).
- Unkeyed h(profile) (J1: a confirmation oracle).
- Any Hermes-set course edge (J1: 01:50 item 2).

---

## (d) The three learning loops

| Loop | Adjusts | Learns from | Cadence | Fixed for it | Who changes what | Anti-gaming check |
|---|---|---|---|---|---|---|
| **Will** (articulation) | Level-1 wording, Level-2 standard, cases, dials, which profile is LIVE | Hermes's closed-book restatement of what the live A demands; fresh-reader misreads (a model from another family sees only the sentence and classifies all 24 cases); his own blind re-judging of about 10% of cases (his drift); outer realized-tilt report; trend of Hermes's hidden number (not its value to Hermes); Notes, Disposition, Source, Dialogue | Weekly 30-40 min in Dialogue; rewording whenever he likes | A itself (RULED invariant, entry 7); the version-1 anchor | Only Will edits MERIDIAN; only Will rules a check's meaning (accept, correct a case, switch) | Closed reason list, with V movement never a reason; anchor to v1 stops slow drift; more than 2 case corrections in a course prompts "switch?"; the fresh reader advises and never decides (J1) |
| **Hermes** (dispatch, README knobs, orchestration) | Orders, routing, joint plan s, knobs §K1-§K2, the course roster | Will's verdicts on 3 fresh random real orders a week; open cases C-01..16; mismatches between leads' back-briefs and its intent; outer realized-tilt vs dials; course V lagged, as evidence only | Per order; knobs only at ∂c; review weekly | README core hash; MERIDIAN; held cases; the course rule | Hermes changes its policy and knobs; Will changes the bounds | Hidden number H = agreement with Will on fresh orders plus spent held cases, pre-registered, never shown to Hermes (Q2); no-refit (no change justified by V); divergence alarm to Will if V rises while H falls; held cases never pass through Hermes (J3) |
| **Each lead** (Noyce, Groves, Doriot) | Its own memory (meta and per-run) | Outside verdicts on abiding by §4-§8 (never Doriot grading peers); back-brief corrections; mismatch between its forecast ŝ₋ᵢ and what the others actually did; stage B adds course V | Per order; course V only per finished course, stage B | README; orders; ρ | Lead changes only its memory; Hermes issues orders; Will signs the core | Window V is not a learning target; lessons are written per order type, and "action → V" lessons are void (sampled by an outer audit); tampering voids the course; per-run memory sealed at a switch |

---

## (e) The three tradeoff scalars

**Where they sit.** In MERIDIAN, as Level-3 of each profile. They are ordinal (−2..+2) on the axes material↔constitutive, local↔global and input↔output (MODEL M5, M31). They are not coordinates: M5 says no independent numerical axes, and M31 says order is not metric distance.

**Who sets and who measures.** Will sets them, and he seals his first setting before any measurement exists. This avoids the setting following the measurement (J2).

An **outer reader** reports where the work actually lands. This is a separate model session, not Hermes. It gives a per-axis ordinal reading plus pairwise "more X than last course" judgments on a blind sample of finished orders. Will and Hermes see this report. The leads never see it.

**How they act.** Only through Hermes's orders. Level-2 Standard says a good order tilts as the dials say, within what A allows. They are not in V, not in the README, not in Adm⁻, and not in the ranking ≼.

**What a dial change does:**
- **A:** unchanged, provided it flips no case verdict against the v1 anchor. If it flips one, Will decides: keep the dial and correct the case, drop the dial, or switch.
- **The mandate:** the form of §4 is unchanged. A new epoch e starts at the next pre-declared course edge ∂c. The running course is never cut, so there is no truncation lever.
- **V's comparability:** fully kept within ι. V takes no dial as an argument (D4 T1). Courses are tagged by epoch so they can be read by regime.

**Answer to Q10 (set or measured):** Will sets them; the system measures the tilt as a check. Will's 16:36 purpose was to worry less about rewording, and that works only if the dials are his words.

---

## (f) Registration across time, and the four channels

There are three kinds of change, each with its own cut:

| Change | Cut |
|---|---|
| Rewording | Nothing is cut: same ι, same ρ, README untouched (23:10 item 1) |
| Dial change | A new epoch at the next course edge |
| Switch | A new ι, windows cut, V history split, per-run memory sealed |

The control points are:
- the v1 anchor;
- the fresh-reader agreement;
- Will's blind re-judging of a slice;
- Hermes's hidden number;
- every order citing ρ;
- the README core hash matching Will's signed hash.

How the channels feed the loops (each item is typed as ruling, candidate or context before it can bind anything; from D4):

| Channel | Feeds |
|---|---|
| **Dialogue** | The weekly review: Will rates 3 orders and Hermes's restatement. Rulings occur only here, in Will's words |
| **Notes** | Candidate rewordings and candidate cases, which bind only when Will marks them |
| **Disposition** | Candidate dial moves and orchestration priors for Hermes (advisor's reading of Disposition; not checked against its record definition) |
| **Source** | Real situations that become new cases, drafted outside Hermes. Source reaches V only through the producer |

---

## (g) Start order, and what stays on hold

**Phase 0 (now, no producer; about 90 min of Will's time):**
1. Will marks one profile LIVE and writes its sentence.
2. A separate session drafts 24 order cases from Source. Will judges them, and 8 go to the Will-only store.
3. Will writes and seals the dials, pole words included.
4. Will picks the course rule.
5. Will signs the README core with §4 dormant.
6. Weekly review starts.
7. The order format carries ρ and the back-brief.

**Phase 1:**
- The fresh-reader check.
- The outer realized-tilt report.
- H computed and hidden.
- When the leads reload, stage A learning on outside verdicts.

**Held:**
- V_c, the course objective (01:50 5b);
- the backstop and the non-state ranking (5c);
- the bridge (5a);
- stage B learning;
- the form-of-A file;
- valid(o);
- D5's "self-caused no-state = order breach" (sits next to 5c; Will's word needed).

---

## (h) Recorded rulings

**Kept:**
- 01:50 items 1-4, and the item 5 hold;
- 01:50 item 2, extended so that the course rule is Will's;
- 23:10 item 1;
- 22:48 item 3, with τ_pair added;
- 22:48 items 4 and 6;
- "V never beside A" (22:48 item 1, second half);
- 02:47 items 1-3, 4a, 4b and 4d (4e as recorded); item 5's registration role;
- Q1; Q2, realized as H;
- 10-08 "one statement at value 1", now the LIVE marker;
- 10-08 "human-written", read as Will's judgment of cases drafted elsewhere.

**Will would change:**
1. **22:48 item 1, "the form of A enters":** deferred. No form-of-A file now.
2. **21:24, "two contained statements":** becomes Standard plus cases (Level-2) and Dials (Level-3).
3. **The root placement of MERIDIAN.md** (ARCHITECTURE l.29; 02:47 item 5): becomes outer-only.
4. **Q4 17:21, "No README line":** becomes a formal README with bounded Hermes knobs.
5. **02:47 4c:** the leads see V and the report types only. Level-2 and Level-3 are never shown.
6. **22:48 item 8:** the mandate takes the course-level limit ("best") form, dormant.

---

## (i) Why this beats the runners-up, and what would overturn it

**D3** (J3's winner) had two defects. A model reader decided whether a wording was the same A, which goes against the invariant "Will determines A". Hermes had only README §0, which falls short of entry 15. Its fresh reader and its weekly ritual are kept here, as advice and as cadence.

**D4** (J1's winner) had four defects:
- real-valued θ (against M5 and M31);
- Hermes's own τ̂ classifier inside order validity;
- the argmax-V guidance;
- an empty form-of-A file.

Its epoch cut, its T1 invariance and its channel typing are kept.

**D5** (J2's winner) had four defects:
- h(K,T) used as A's identity, which goes against M1 and makes a dial move a switch, defeating entry 14;
- §8 builds the held backstop;
- a permanent ban on the leads learning from V, which goes against entry 6;
- Hermes runs its own check.

Its outside-verdict learning, its "held cases never through Hermes" refinement and its single-use holdouts are kept.

**D2** had real-valued weights and let Hermes's epochs cut windows. Its v1 anchor, Will-drift slice, memory split and divergence alarm are kept.

**Evidence that would overturn this:**
- **The fresh reader and Will keep disagreeing on more than 4 of 24 cases** after two rewordings. Then the sentence alone cannot carry A to agents, and D4's form-of-A file must go inside (22:48 item 1 restored).
- **Outer audits find "action → V" lessons in lead memory** despite §10. Then move to D5's stricter regime: no V in learning at all, and V shown on a Ladder.
- **H stays high while Will's weekly ratings of orders fall.** Then H's cases are burned or unrepresentative, and Q2 must rest only on fresh orders.
- **Will's weekly cost runs above 60 minutes for a month.** Then cut to D3's lighter cadence: 12 cases and a monthly review.

---

## (j) Decisions only Will can make (plain English, in order)

1. Is MERIDIAN kept outside the OS entirely, with the leads seeing only the README and V?
2. Does each A profile have its own sentence, a short standard for what a good order looks like, and three dials?
3. Do you, not the system, set the three dials, writing them down before you see any measurement?
4. Should a fresh outside reader test each rewording and only advise you, with you deciding whether it is still the same A?
5. Is a rewording the same run (nothing reset), a dial change a new chapter at the next course edge, and a profile switch a full restart?
6. What counts as one "course" of work: a week, one order, or something else?
7. Do you sign the README core once per profile, with Hermes allowed to tune only how finely and how often V is shown, and its order templates?
8. Do the leads learn first only from outside verdicts on whether they followed the README and their orders, with V added later?
9. Is Hermes graded, without ever being told the number, by how often it matches your verdicts on fresh orders?
10. Should a lead that makes its own work unmeasurable count as breaking its order? (This sits next to the held backstop.)
11. Do we leave the form-of-A file out for now?

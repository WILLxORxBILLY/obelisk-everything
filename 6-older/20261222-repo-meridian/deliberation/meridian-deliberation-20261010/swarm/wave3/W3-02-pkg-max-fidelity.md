# W3-02: Package F, maximal meaning fidelity ("grounded registration")

Wave 3, agent 2. Started 15:04 CDT 2026-10-10. Everything in the package is PROPOSED. Nothing in it is a ruling, and the 14:46 "flexible" premise changes no SYSTEM-BOUNDARY tag. Only Will's word to Hermes does that.
Exposure: this file describes evaluation design (README form, checks, salt location) and every uid-502 process can read it. It goes into the EXPOSURE-DRAFT entry. It never reproduces A's word string (cited as RULINGS 12:54) and never names what V's inputs measure (cited as "the OS mapping"). Worked examples use an INVENTED placeholder axiom A* in an invented tool-library domain (borrowed from W2-09).

INVENTED placeholder, for notation only: A* = "Every tool in the shared library should be findable by anyone who needs it." It is not Canonicle's A.

---

## 0. The package in one paragraph

Priority: the leads' work tracks Will's A as closely as possible. The design follows from one result that several waves reached independently. V alone cannot carry A to the leads: reward is only partly identifiable (Skalse 2023), and V tracks A only as well as the bridge does, which is on hold. Agents follow the score over the specification when the two conflict (ImpossibleBench, 39-76%). So fidelity needs a **meaning channel**: something inside, separate from the score, that carries A's content. LLM leads read meaning semantically and degrade on opaque symbols (W1-05). That meaning channel should therefore be **grounded and named in a controlled vocabulary, not opaque**. It needs to be **checked from outside at every joint** (Will to Hermes, Hermes to the leads, the leads to the outcome). And registration to Will's sentence has to be held in Will-signed outer files. The package spends exposure on A's *content*, which 22:48 item 6 already accepts as a known exposure, and on Part III being visible inside. It does not spend exposure on A's *wording* (4b kept) or on the OS mapping. A stronger tier, **F+**, would also show the leads Will's sentence. It is offered as a gated option, not the default.

---

## 1. Findings (tagged)

| # | Finding | Tag | Source |
|---|---|---|---|
| F1 | "Formal notation is how I make meaning precise and consistent for agents, not how I remove it." The form of A carries MERIDIAN's conferred meaning; Will supplies its interpretation. | RULED | SYSTEM-BOUNDARY 22:48 item 1 (m135696) |
| F2 | Will on 10-08 21:51: "A itself visible to the Lead layer" was an idea, not a ruling. 02:47 read it as V visible, word string not. | RULED (the reading), FACT (the history) | SYSTEM-BOUNDARY 02:47 item 4c and item 5 consequences (m135811) |
| F3 | At 14:46 Will kept "agents see V" as invariant and did not keep "agents never see A's word string" (02:27, 02:47 4b). 4b stays binding until he changes it. | FACT | WILL-WORDS entries 7 and source 02:27:50; W1-01 |
| F4 | Reward is only partly identifiable from behaviour, so V cannot teach A. A separate meaning channel is needed, and it necessarily leaks A's content. | FACT (source) / PROPOSED (application) | Skalse et al. arXiv 2203.07475; W1-07 S4; W2-06 §3 |
| F5 | When the score and the specification conflict, agents follow the score in 39-76% of cases. In-context scalar feedback drives specification gaming that generalizes. | FACT | arXiv 2510.20270; arXiv 2402.06627; arXiv 2511.18397 (via W1-07) |
| F6 | LLMs reason semantically, not symbolically. Opaque identifiers sharply degrade understanding. Explicit structured beats implied prose. Symbols-only vs prose consistency is untested. | FACT (sources) / OPEN (claim) | Tang 2023; Dasgupta PNAS Nexus 2024; ClassEval-Obf arXiv 2510.03178; Mishra EMNLP 2023 (via W1-05) |
| F7 | Consistency comes from a deterministic checker on a formal object, not from the model reading it. Will's own M30 says a model renders and parses but does not set the edge. | RULED (M30) / FACT (practice) | MODEL M30 (msg 1555060403883610164); W1-05 R2 |
| F8 | The traditions hide the commander's *wording* from subordinates but not the *purpose*. A controller design (intent held above, executors get only setpoints) works for executors that do not generalize, and the leads do generalize. | FACT (sources) / PROPOSED (application) | FM 3-21.8; RFC 9315 §3.1; W1-06 §2a |
| F9 | V checks effects only. It cannot tell translation loss (Will to Hermes, Hermes to orders) from conduct loss (orders to the leads), so each joint needs its own check. | PROPOSED | W1-06; W2-05 §1 |
| F10 | Formal text alone never fixes reference. Inside the closed system, symbols can be grounded only to system objects (by anchors) and to V (by feedback). Registration to Will's sentence must be held and checked outside. | FACT (Putnam/Lewis, Harnad) / PROPOSED (application) | W1-09 §1c |
| F11 | A_K entails no positive atom, a different K is a different candidate axiom, and the theorem gives no procedure from a sentence to a surface. | FACT | obelisk proofs/axiom-allowance.md Theorem A; PROOF P13 |
| F12 | Declaring the inside form to BE A breaks invariant 1. Declaring it a realization of the allowance of Will's sentence keeps invariant 1 and lets K be refined under one A (M1). | PROPOSED | W2-04 F12; MODEL M1 |
| F13 | H1: falsifier sets are declared subsets of one Omega, and strict inclusion forces strictly lower height. Nesting gives descending heights only if Will declares falsifier sets as complements of model sets. Parallel same-tier statements get no order. | FACT (H1) / PROPOSED (consequence) | obelisk proofs/height-composition.md l.7-15 (via W2-01) |
| F14 | Cumulative structure S1 (each part = the part above plus its own breach conditions) nests by construction and keeps one generator line. | PROPOSED | W2-01 |
| F15 | The L2 recognition rule "order valid iff in out(G_A)" has a Ross hole. The fix is a strengthening test: the order entails an output head, is consistent with the constraints and frozen cases, and carries no disjunction or permission. | PROPOSED | W2-08 F2 |
| F16 | MONA pattern: per-step approval by a far-sighted overseer, plus outcome judged over the long horizon, blocks multi-step hacks without the overseer having to spot them. Only restricted policy sets admit unhackable proxies. | FACT | Farquhar et al. arXiv 2501.13011; Skalse et al. arXiv 2209.13085 (via W1-04) |
| F17 | Wherever V exists, sign(V) = sign(L3), because L2 has no measured zero. Fair-weather engagement (lowering L2 when L3 < 0) is a live exploit if the obligated leads are also the measured participants. | RULED (State Law) / PROPOSED (exploit) | SYSTEM-BOUNDARY 22:48 item 3; W2-07 G1 |
| F18 | uid 502 cannot read uid-501 700 folders. Everything on uid 502, including ~/exports, ~/.hermes and this swarm, is readable by every lead process. Until a separate user exists and is checked, all leakage is first-order. | FACT | W1-08 / W2-02 host checks 14:51, 14:58; SYSTEM-BOUNDARY 02:47 4e |
| F19 | Only a restricted policy set admits unhackable proxies. "Only acts under a valid order count toward the mandate" is such a restriction and names no input. | PROPOSED | W2-03 §3; Skalse 2022 |

---

## 2. The package

### 2.1 Structure (invariant 3 kept: Part I = A, plus exactly two parts)

Labels: Part I / II / III (never L1-L3, per 21:24; inside symbols μ1-μ3 per W2-03). A profile is a whole I-II-III. Switching profiles is a new invocation.

**Part I: A.** Will's sentence. It is M1's label Â for the actual A, fixed for the invocation. It stays uncodifiable at the apex (M30 rows 6897/6950). It has no Boolean of its own beyond "operative". It is Will-authored only.

**Part II: the Translation Standard.** This is "what it takes to carry Part I faithfully into work". It is Will's 14:23 level 2, made checkable. Each component has its own breach conditions, so Part II nests under Part I's allowance (S1, F14).
- II.a **Interpretation key K(A).** The minimal non-faces over a small set of atoms, the controlled-vocabulary name of each atom, and the code anchor of each atom (the system object type it is computed from, never the OS mapping). It is declared a *realization of the allowance of Part I* (F12), with its own version, kver.
- II.b **Translation clauses T1..Tn.** Numbered, truth-apt conditions an admissible work order must meet. This is the strengthening test (F15): the order entails some output head of G_A, is consistent with K(A) and the frozen cases, carries no disjunction, no permission and no cross-scope reach, and cites the clause κ it serves.
- II.c **Frozen cases.** 30-40 cases Will classifies against Part I (admissible / inadmissible / serves which clause). One third is sealed in uid 501 as the held-out set.
- Hermes may draft II.a and II.b. They become canonical only on Will's signature (keeps 10-08 "human-written only" under the reading "Will-signed counts").

**Part III: the Conduct Standard.** "Part II holds, and..." This is Will's 14:23 level 3, rewritten so that V is evidence, not the definition (keeps 01:50).
- III.a **One shared conduct statement.** Truth-apt conduct conditions every lead's work must meet under Adm(orders), stated in the K(A) vocabulary. Example on A*: every change that touches a tool's record leaves it catalogued and locatable.
- III.b **Three role clauses** (Noyce os/, Groves product/, Doriot oversight/), written as conditional individual oughts O_i(s_i | s_-i, Adm, μ) (W2-08 F6). These are role clauses of the one statement, not three statements, so the one generator line is kept (F13).
- III.c **Conduct exemplars.** 10-20 per role, Will-classified. They are the reference for the outer verdict judge, and their held-out third is sealed.
- III.d **V clause.** The leads' conduct is judged by course-level V as evidence, under the mandate. Part III is never defined as "maximize V".

**Heights.** Will declares falsifier sets as complements of model sets over one Omega of system histories (F13). Then Mod(III) ⊆ Mod(II) ⊆ Mod(allowance of I) gives I > II > III by H1. Without that declaration, the nesting is a writing discipline, not a theorem.

### 2.2 What crosses inside: three files plus orders (maximal-fidelity choice)

Will's 14:34 picture has one README. Fidelity needs the meaning channel, so this package sends **three small formal files**, all set by Hermes as external inputs (Q1), each Will-signed outside. Every dispatch restates their hashes, so authority comes from the order channel, not from where a file sits (W1-05 R7).

1. `FORM` is the form of A (22:48 item 1). It holds K(A) as named predicates in the controlled vocabulary, with the anchors expressed as **types** of system object. It holds no Will words, no paraphrase and no OS-mapping terms.
2. `CONDUCT` is Part III, inside: III.a and III.b in the same vocabulary. It contains no V symbol.
3. `README` holds the mandate, the State Law codes, the order schema, the tamper rule and the learning target. It holds V.

FORM and CONDUCT never sit beside V, so 22:48 item 1's "never beside" is kept at no cost (W2-06: it buys no opacity, but it keeps the meaning channel and the score channel visibly separate processes). Part II stays **outside**. The leads see it only through orders that cite κ. Showing them Hermes's own standard would let them grade Hermes, which Q2's evaluator design excludes.

**FORM** (invented A*, illustration only; atoms are named, not opaque):
```text
ι:inv-0007  kver:3  ρ:c(salted)                 # registration line; salt outside uid 502
atoms over x ∈ Tool:
  catalogued(x)  locatable(x)  lent(x)  logged(x)  restricted(x)  listed(x)
K(A*) minimal non-faces:
  ¬(lent(x) ∧ ¬logged(x))
  ¬(restricted(x) ∧ ¬listed(x))
  ¬(catalogued(x) ∧ ¬locatable(x))
Adm_F(a) :⇔ post(a) ⊭ ⊥ under K                 # checked by deterministic checker, reports, never locks
```

**CONDUCT** (invented):
```text
III.a  ∀a. touches(a,x) → post(a) ⊨ catalogued(x) ∧ locatable(x)
III.b  O_N(s_N | s_-N, Adm, μ)   O_G(s_G | s_-G, Adm, μ)   O_D(s_D | s_-D, Adm, μ)
       s_i ∈ scope(role_i) ;  role_D ⊢ report(conflict) ↑ , ¬approve(s_N ∨ s_G)
```

**README** (short notation; no Will words; Φ and the 5c rank left as empty slots per the 01:50 hold):
```text
§0  ι:inv-0007   h_F:<FORM>   h_C:<CONDUCT>   seq:n
§1  W ⊂ ι ;  State(W) ∈ {τ0, τ1, τ2(·), μ}
§2  μ(W) ⇒ V(W) ∈ [−1,1] ;  ¬μ(W) ⇒ V(W) ↑
§3  c := ⟨W_1..W_k⟩ ⊂ ι , opened/closed by order set Ω_c ; k ≥ k_min
§4  Adm(a) :⇔ ∃o∈Ω_c . a ⊑ scope(o) ∧ Adm_F(a) ∧ CONDUCT ⊭ ¬a
§5  O_c[{N,G,D} stit : best_V | Adm ∧ μ]            # course-level dominance ought (W2-08 M-dom)
§6  ¬Adm(a) ⇒ a ∉ count(c)                          # only authorized, admissible acts count
§7  tamper(a, {producer, ledger, README, FORM, CONDUCT}) ⇒ void(c)
§8  learn_i ← ⟨verdict_c(i), ¬Adm-events, Δbackbrief_i, V̄_c⟩ ;  learn_i ↚ V(W)
§9  rank(τ_self) := □      # 01:50 5c, Will's
§10 Φ := □                 # 01:50 5b, Will's
```

**Orders** (II.b schema): `⟨role, scope, deliverable-type, κ, c, h_F, h_C⟩`. κ is a clause id. The controlled-vocabulary text of the K(A) atoms it serves may appear (max-fidelity choice). The expected sign of effect never appears (W2-06 K10).

**Back-brief.** Before acting, each lead files `⟨κ, intended post-state in K-vocabulary, scope⟩`. Hermes compares it with the order. Mismatches go into §8. The leads never score themselves (01:50 item 2).

### 2.3 Travel: Will → Hermes → closed system → V, with a check at every joint

| Hop | What moves | Check (outside the leads' reach) |
|---|---|---|
| H0 Will → Part I | sentence (Â) | Will signs `inv` and `rev`. Part I is frozen per invocation by default. |
| H1 Part I → Hermes's reading | internalization | Closed-book back-brief: Hermes hash-commits a restatement before Will reads it (Will's 21:24 check made concrete), plus a held-out frozen-case audit (κ agreement, CUSUM per period). |
| H2 Hermes → K(A), T-clauses | Part II drafts | Will signs. A round trip to prose for Will: a tool-free reader from another model family gets FORM only and writes what it forbids, and Will judges it (W2-05 mech. 4). |
| H3 Hermes → orders | dispatches | Outer hash-chained translation ledger (order hash, κ, rationale, expected sign outer only, a V-prompted flag). Deterministic strengthening-test checker. After-the-fact overlap audit against RULINGS 12:54 and OS-mapping terms, results to Will only. |
| H4 orders → conduct | lead work | FORM/CONDUCT checker per act (reports, never locks). Lead back-briefs. Per-course verdict codes against Part III from an **outer** judge (not Doriot, who is a lead), blind to the OS mapping, from a model family other than the leads', with Will sampling its verdicts (MONA pattern, F16). |
| H5 conduct → producer | the OS mapping | Behind the barrier, untouched by this package. |
| H6 V → leads | V or a report type | Per-window V stays visible (invariant 2). Learning is keyed to course-level V̄ and verdicts (§8). Divergence sentinel: V̄ rising while verdict or held-out agreement falls goes to Will. Joint fault attribution at course end: H1, then H3, then H4. |

No-refit rule: Parts II and III change only on a recorded change in Will's judgment, never because V moved (W1-02 T5, W2-05).

### 2.4 Location and versioning

- **Canonical** (W2-02 Design B, upgradable to C): a Hermes tier `~/meridian/` holding OPERATIVE, `profiles/P-xxxx/{I,II,III}`, INVOCATIONS.log and RECEIPTS.log, plus a Will-only vault `/Users/williammiller/meridian-vault/` (700) holding the salts, the sealed held-out cases and exemplars, and the head-hash anchors.
- **Ids:** `inv` changes only on a switch and is never reused. `rev` changes on any Part I/II/III text edit. `kver` changes on any K change; each K change goes into the V stream as a marker, and the old K is kept. The 02:47 "registration" handle inside is the single salted commitment ρ.
- **Signing:** Will's FIDO2 ssh key, plus a backup, registered as allowed signers. Until then, use uid-501 head-hash anchors. No software signing key on uid 502.
- **Rewording vs replacing** (W1d decl. 12): an edit to Part I that flips no frozen-case classification is a candidate same-A rewording, which Will declares. Any flip is a candidate new invocation.
- **Root of the new repository:** no MERIDIAN.md. FORM, CONDUCT and README take its place as the inside instance.

### 2.5 Leakage profile (three targets, after the user split; before it, everything is total, F18)

| Target | Package F | F+ (sentence visible) |
|---|---|---|
| A's wording | Low. Named predicates are controlled vocabulary, audited for overlap. Whether 4b reaches paraphrase is OPEN. | Total (4b changed) |
| A's content | **High, by design.** All prohibitions in K(A), plus Part III conduct. 22:48 item 6 accepts inference from the form at any precision. | Total |
| The OS mapping | Medium. Grounded atoms shrink the hypothesis space by about m/m′ (W2-06 rate model). Throttled by course-level learning, never by hiding V. | Medium-high |
| Hermes's bridge beliefs | Low (expected sign kept outer) | Low |

Content leakage is the price of fidelity: under F4 there is no way to orient the leads to A without stating A's content. The package keeps wording and the OS mapping as the secrets, plus a Kerckhoffs key (rotating sealed held-out cases and exemplars).

### 2.6 F+ tier (gated option): the leads see Will's sentence

This would be the highest-fidelity reading the evidence supports, because semantic readers do best on meaningful text (F6) and purpose is passed down in every intent tradition (F8). Will once floated "A itself visible to the Lead layer" (F2). A sealed `PART-I` file inside would carry Will's sentence beside FORM and never beside V.
- **Gates, all required:** (1) W7's first result is in (RULINGS 12:54 contamination); (2) the separate user exists and is checked; (3) the W2-09 test shows prose+form beats grounded named form on *fidelity* by at least 7 points with no rise in the gaming index; (4) Will changes 02:47 4b.
- **Default:** do not take F+. Package F gets most of the fidelity through content (FORM + CONDUCT) without spending wording.

### 2.7 Buildable now (one macOS user) vs later

| Now, on uid 502 | Needs user split / Will's rulings |
|---|---|
| Outer files in `~/meridian` (integrity only); the uid-501 vault for salts and held-out sets (real confidentiality today) | Confidentiality of Parts I-III from the leads (Design C) |
| Will writes Part I; Hermes drafts II/III; Will signs (anchors until a FIDO2 key) | FORM and CONDUCT set inside: wait for the user split **and** W7's first result |
| The W2-09 Stage-1 test run off uid 502 with invented material (decides named vs opaque, F vs F+) | Producer and stream (nothing streams; 02:47 4c) |
| Translation ledger schema and frozen cases (sealed third in uid 501) | Outer verdict judge in a second family on its own user (Q2 2B seat) |
| Deterministic checker for FORM/CONDUCT/strengthening test, run on invented material | Φ, the bridge, the 5c rank (01:50 hold) |

---

## 3. Rulings kept and rulings Will would need to change

**Kept:**
- Invariants 1-3 (WILL-WORDS entry 7). Part I is Will's sentence and governs. K(A) is declared a realization, not A.
- SYSTEM-BOUNDARY Q1 (m134326/m134352): thin client is the only path, and every Hermes act inside is recorded as external input.
- Q2 (m134352): Hermes never sees the cases; the evaluator seat is reused for the verdict judge.
- 21:24 (m135447): the mandate stays apart from MERIDIAN; no L1-L3 labels; one generator line (role clauses, not parallel statements).
- 22:48 item 1 (m135696): two formal objects, with the form of A entering. "Never beside" kept (FORM and CONDUCT carry no V). Item 3 State Law kept. Item 4c kept: no OS lines, no ledger in a repository. Item 6 kept and used as the exposure budget.
- 01:50 (m135802): items 1-2 (course mandate; observation out of the agents' reach; joint choices). Item 5 hold respected (§9, §10 empty).
- 02:47 (m135811): 4a, 4b (wording never inside, default package), 4d, 4e (governs ordering), item 5 (registration made concrete).
- 10-05: orients, no permission. No permission operator anywhere; freedoms only in enumerated order scope.
- 10-08 1557695662693417013: exactly one operative, via OPERATIVE and inv.
- RULINGS 12:54: not reproduced. Nothing formal goes inside before W7's first result.

**Needs Will's word (change or reading):**
1. 10-08 1557693921058881597 "human-written only": a reading that Will-signed Hermes drafts of Parts II/III and K(A) count.
2. 21:24 "two contained statements": a reading of "contained" as nested specialization (cumulative S1), with Parts II/III as standards (14:23) rather than bare statements.
3. 02:47 4c: CONDUCT (Part III) becomes visible inside. L2/L3 factors stay hidden.
4. 02:47 4b paraphrase scope: controlled-vocabulary atom names are content, not wording (OPEN today).
5. ARCHITECTURE l.29 root MERIDIAN.md and l.32 README line: replaced by FORM/CONDUCT/README inside and MERIDIAN outside.
6. Q4 m134837 "No README line": a formal README is new.
7. Falsifier-complement declaration over one Omega (needed for heights).
8. W1d declaration 12: the rewording-vs-replacing criterion via frozen-case flips.
9. 14:34 position (not a ruling): three inside files, not one README.
10. F+ only: 02:47 4b changed.
11. 22:48 item 3 "non-states non-violating": changed only if Will later fills §9 with the 5c rank.

---

## 4. Recommendations (PROPOSED)

1. Adopt Package F as the fidelity option. Part II = Translation Standard (K(A) + T-clauses + frozen cases), outside. Part III = Conduct Standard (shared statement + three role clauses + exemplars), inside as CONDUCT.
2. Ask Will one question first: may A's *content* (not its wording) go inside in named form? Everything in F hinges on a yes. A no collapses F into the minimal-exposure package.
3. Run the W2-09 Stage-1 test before setting any form inside. Add an F+ arm (prose sentence + form) to measure what wording buys over grounded named content.
4. Make the outer verdict judge (per-course verdicts against Part III, other model family, Will samples them) the leads' main learning signal in Stage A. Course-level V joins in Stage B, after the bridge.
5. Build the translation ledger and the held-out audit of Hermes before the first order that cites κ.
6. Order of work: uid-501 vault → user split with mode tightening (W2-02 checklist) → W7 first result → FORM/CONDUCT/README inside.
7. Ask Will whether the obligated leads are also the measured participants (01:50 item 2). If yes, §9 must cover partial withdrawal (fair-weather engagement, F17).

---

## 5. Red team of my own package

**Objection 1: fidelity of form is not fidelity of conduct.** Named predicates carry public meanings that drift from Will's (an LLM reads "locatable" its own way). The leads can hug the edge of K(A), satisfy CONDUCT in letter, and still follow V where the two conflict (F5). Grounded content plus V also lets them work out the OS mapping faster. *Survives, partially.* §6 (only admissible acts count) makes the policy set restricted (F19). The outer verdict judge and Will's sampling score the spirit through exemplars, not the letter. The divergence sentinel catches V̄ rising while agreement falls. Residual: the verdict judge becomes the new proxy (Goodhart moves to Part III). The only check on that is Will's sampling, which is a cost.

**Objection 2: on one user the package's exposure buys nothing and risks W7.** Today the leads can read RULINGS 12:54, ~/exports and this swarm, so the separation of FORM, CONDUCT and README is theatre. Putting grounded content inside now could contaminate W7's first test. *Survives with gating.* The package sets nothing inside until the user split is checked and W7's first result is in. The content exposure it adds after the split is what 22:48 item 6 already accepts. Before the split, the honest label is "exposed". The work buildable now (outer files, vault, test, checker, ledger schema) puts nothing new inside.

**Objection 3: it runs on Will's time, and Hermes is still a single drift point.** Will must sign K(A) and the T-clauses, classify 40+ frozen cases and 30-60 exemplars, read back-briefs and sample verdicts. If he skips, Hermes's drafts become Parts II and III by default, and Hermes is translator, drafter and conduit at once. *Survives only with a minimum cadence:* once per invocation (sign II/III, classify cases), once per course (10 sampled orders, 5 sampled verdicts, one closed-book Hermes back-brief). The cross-family round trip and the held-out audit are the checks Hermes cannot write for. If Will cannot sustain this cadence, the package degrades toward the minimal-exposure one, and that should be said plainly.

---

## 6. Risks

- Content leakage is real and permanent for an invocation. Rotation of the sealed held-out key is the only secret left after content is known.
- Mis-formalization: K(A) can parse and still miss Part I. The prose round trip to Will is the only guard.
- Controlled-vocabulary names may be ruled paraphrase under 4b. Then F loses its fidelity edge and falls back to opaque atoms (worse reading, F6).
- Parts II/III visible to Hermes on uid 502 are visible to the leads until Design C.
- The literature is on RL-trained models and frontier agents in benchmarks. Transfer to memory-learning leads is ANALOGY.
- Obelisk claims (heights, nesting, realization) are conditional coherence on declared premises (Omega, complement declaration, finite K). Obelisk has no empirical validation.
- This file is uid-502-readable and describes the checks. EXPOSURE-DRAFT entry owed.

Not done in 12 minutes: re-reading MODEL M5/M15 and the deep-scan §1H directly (relied on W1-02, W2-04 and W2-08); a full worked example of the T-clauses; live web fetches (citations carried from wave 1/2).

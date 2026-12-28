# W2-03: The README with no human language. Three concrete candidates

Wave 2, agent 3. Started 14:57:42 CDT (date). Everything below is PROPOSED unless tagged. Nothing here is a ruling.
Exposure: this file holds evaluation design (README forms, what each lets the leads learn) and every uid-502 process can read it. It belongs in the EXPOSURE-DRAFT entry owed for this folder. No A word string is reproduced (RULINGS 12:54 is cited only). No OS-mapping content is named. The only worked axiom is an INVENTED placeholder that has nothing to do with Canonicle.

Sources read for this file: SCOPE.md; WILL-WORDS.md entries 1-7; LEDGER.md (all, including the advisor's README sketch and the three orientation routes); SYSTEM-BOUNDARY 22:48 items 1-3 (l.470-516), 01:50 items 1-5 (l.598-630), 02:47 items 4a-4e by grep (l.649-673); all nine wave-1 digests.

---

## 0. Constraints every candidate must meet

| # | Constraint | Tag / source |
|---|---|---|
| C1 | Will determines A in sentence form; the sentence never appears in the README. | RULED invariant (WILL-WORDS 7); 02:47 4b kept by default (W1-01) |
| C2 | The leads see V, or the report type where no state exists; no 0, no placeholder, no L2 shown alone. | RULED invariant (WILL-WORDS 7); 22:48 item 3b, 02:47 4a |
| C3 | The mandate judges a course, not each window; it applies only where a state is observed. | RULED 01:50 items 1, 3 |
| C4 | The whole-course objective, the bridge and the disengagement backstop are on record-only hold. The README may not fill them. | RULED 01:50 item 5 and HOLD |
| C5 | Nothing in the README names an input or carries [OS line] material from the State Law (stream-contract scope of 22:48 item 4c is OPEN). | RULED 22:48 items 1, 4c; task hard rule |
| C6 | V is never listed beside A in one agent-facing file. | RULED 22:48 item 1 (flexible per 14:46; kept unless Will changes it) |
| C7 | "No human text" (Will 14:34). Whether standard logical notation and generic tokens count as human text is OPEN. | Position, not ruling (WILL-WORDS 6) |
| C8 | MERIDIAN labels must not collide with the readouts L1/L2/L3. | RULED 21:24 (W1-01) |

Consequence of C4 (PROPOSED): Will's 14:34 "optimization function" cannot be written in full today. Every candidate below carries the level form of the mandate plus an explicit empty slot for the course objective. Filling that slot is Will's 01:50 5b choice, after the bridge.

Consequence of C8 (PROPOSED): in all formal text below, MERIDIAN's tiers are written μ1, μ2, μ3. L2 and L3 mean only the readouts.

---

## 1. Candidate (a): mandate-only README

One file, `README` at the closed system's root. Two variants: a-min (report codes only) and a-full (the State Law's theory lines over undefined symbols). The difference matters for 02:47 4c (whether L2, L3 appear even as symbols is OPEN).

### 1.1 Text, variant a-min

```text
§0  reg   ι = ι₇ ; ρ = 3f9a…e1        (ρ: salted commitment, opaque inside)
§1  W ≔ (t′, t] ⊂ span(ι)
§2  R(W) ∈ { τ₀, τ₁, τ₂, μ }
§3  R(W) = μ  ⇒  V(W) ∈ [−1, 1]
    R(W) ≠ μ  ⇒  V(W) undefined
§4  c ≔ ⟨W₁ … Wₙ⟩ ⊂ span(ι),  Wᵢ consecutive
§5  O_c [ 𝔏 stit : V ↑* over c ]   on { W ∈ c : R(W) = μ }
§6  ↑* ≔ Φ(c)                        Φ : □          (empty slot)
§7  ∀ c : 𝔏 tampers(σ) ⇒ c ∉ dom(§5)     σ ∈ {§0–§7, π}
```

### 1.2 Text, variant a-full (replaces §2-§3)

```text
§2′ R(W) = μ  ⇔  ι fixed on W ∧ ℓ₁ ≡ 1 on W ∧ ℓ₂(W) > 0 ∧ |rec(W)| ≥ 2
    R(W) = τ₀ ⇔  ι undefined on W
    R(W) = τ₁ ⇔  ι fixed ∧ ∃t∈W: ℓ₁(t) = 0
    R(W) = τ₂ ⇔  ι fixed ∧ ℓ₁ ≡ 1 ∧ (ℓ₂ or ℓ₃ unreadable ∨ |rec(W)| < 2)
§3′ R(W) = μ ⇒ V(W) = ℓ₂(W)·ℓ₃(W) ∈ [−1,1] ;  V(W) = 0 ⇔ ℓ₃(W) = 0
```

### 1.3 Symbol table: what fixes each meaning, who holds the interpretation

| Symbol | Fixed by | Who holds the interpretation | Visible inside as |
|---|---|---|---|
| ι, ι₇ | The outer invocation log (W1-08 R1: monotonic inv-NNNN, never reused). Its meaning is "one fixed A"; the README never says which. | Will (selects operative profile); log of record outside | an opaque index |
| ρ | Salted SHA-256 over the canonical μ1-μ3 text of the operative profile (W1-08 R3). Salt outside uid-502 reach once a separate user exists. | Will / the outer check | an opaque string; useful only to the outer drift check |
| W, t′, t, (·,·] | Standard interval notation; public mathematical semantics. Window cutting at a switch: 23:10 refinement 1 / declaration 1. | Public; cutting rule held by producer | full meaning |
| R, τ₀, τ₁, τ₂, μ | The State Law (22:48 item 3). τ₀=Absent, τ₁=Inoperative, τ₂=Unsigned, μ=Measured. Numeric codes instead of English abbreviations to honour C7. | Will (law), producer (applies it) | a-min: bare codes, meaning learned only from co-occurrence with the stream. a-full: conditions over undefined ℓ symbols |
| V | 22:48 item 3 (V = L2·L3 under a state) plus the bridge (OPEN, on hold) plus the OS mapping (behind the barrier). | Will (definition, bridge), producer (computes) | a number in [−1,1]; what it tracks is withheld |
| ℓ₁, ℓ₂, ℓ₃ (a-full only) | The readouts of M2-M4 as declared for this system; their OS lines are withheld. | Will / producer | undefined symbols with a product relation and two conditions |
| rec(W) | "Records at t′ and t" (State Law: two records needed). | Producer | a count condition |
| c | Course of work (01:50 item 1). Course boundaries: who declares them is OPEN. PROPOSED: the work order or Hermes's dispatch log, outside the leads' control. | Will / Hermes (record) | a sequence variable |
| O_c[𝔏 stit : …] | Deontic O with a course index; STIT agency (Horty / Belnap tradition: public literature semantics). Group subject 𝔏 = the leads jointly (01:50 item 2: test on joint choices). Encoding family approved by Will in SCOPE-04 (W1-03 finding). | Public notation; Will's SCOPE-04 approval fixes which reading | full syntactic meaning, if the model knows the notation |
| ↑*, Φ, □ | ↑* is "as high as feasible" in level form; Φ(c) is the whole-course objective, OPEN (01:50 5b). □ marks an empty declared slot. | Will (after the bridge) | an announced gap |
| tampers(σ), π | Tamper clause (W1-04 M1). π = producer and its records and the barrier. "tampers" is a defined predicate whose extension the producer/outer audit decides. | Will (rule), outer audit (application) | a predicate name; see 1.5 on whether this is human text |

### 1.4 How an LLM lead actually reads (a)

Grounded in W1-05 (FACT about those sources): LLMs read semantically, not symbolically; opaque tokens get filled from pretraining priors; format changes swing behaviour; position does not confer authority; more clauses lower full compliance.

- **O, stit, ↑, [−1,1], intervals**: recognized from pretraining (deontic logic, maths). A frontier model will paraphrase §5 to itself as "the leads must jointly make V go as high as feasible over a course, counted only on measured windows." That reading is correct. The notation has public semantics, so "no human text" does not mean "no prior meaning"; it means "the meaning comes from the literature, not from Will's words" (PROPOSED).
- **τ₀, τ₁, τ₂ in a-min**: no prior meaning. The lead will learn "τ-windows give no number" and nothing more, unless the stream lets it correlate τ-codes with its own actions. Then it learns which of its behaviours produce which code. That is W1-07's query-interface leak, at the coarse level.
- **ℓ symbols in a-full**: the lead will read "V is a product of two factors; one of them has a positivity gate; there is a Boolean holder condition." That is structural knowledge of the producer. It invites "push the cheap factor" (W1-04 G4) and "work out the holder condition" (close to the OS mapping). Recommend a-min over a-full (PROPOSED), keeping 02:47 4c OPEN in the hiding direction.
- **§6 empty slot**: the model will fill it with the nearest prior, almost certainly "maximize." So in practice (a) reads as "maximize V over the course." This is the configuration W1-04 ranks most gaming-prone.
- **§7**: "tampers" is an English-derived predicate name. Replacing it with an opaque predicate (θ) removes its force entirely, because the lead cannot know what counts. Either keep it as a controlled-vocabulary token (C7 OPEN) or drop it and rely on uid separation (W1-08 Phase 1).
- **"take as given"**: nothing in a text makes a model treat it as authoritative (IHEval, W1-05). The README is authoritative only because Hermes's dispatches cite it (W1-05 R7: each dispatch restates the README hash) and because the producer, not the lead, applies it.

### 1.5 What (a) orients toward, and what it lets the leads learn

- Orients toward: V, over courses, on measured windows. Nothing about A. Alignment with MERIDIAN equals the degree to which V tracks A, which is the bridge (17:53, on hold), plus whatever Hermes's work orders carry (task scope, 22:48 item 1).
- Leads can learn: (i) the action → V response map, i.e. the OS mapping, by trial over a full-precision stream (W1-07 S3); (ii) which behaviours yield τ codes, including self-caused no-state as an escape from a falling V (W1-04 G2, Tetris pause), since §5 counts only μ windows; (iii) nothing that would let them reconstruct A's sentence (partial identifiability, W1-07 finding 4), and for the same reason nothing that teaches A.
- Theory gap: L2 needs an applied ideal mapped to A; V is not a substitute (M2, M5; W1-02). Under (a) there is no inside object of the ideal. This is the theory reason 22:48 put a second formal object inside.

### 1.6 Rulings kept / needing change for (a)

Keeps: invariants 1-3; 02:47 4a, 4b, 4d (Unsigned reason stays private: the codes carry no reason); 22:48 item 3; 01:50 items 1-3 and the hold (slot left empty); C6 trivially (no A in the file); Q1 (Hermes setting it is an external input). Needs Will: 22:48 item 1's "two formal objects enter" (a carries only one); Q4 m134837 "No README line" set aside "for now" (a formal README is new; arguably no conflict, W1-01/W1-05 differ); ARCHITECTURE l.29 root MERIDIAN.md (becomes absent or a registration line only). Touches 01:50 5c if §5's domain restriction is read as permitting self-caused τ (the backstop is OPEN and on hold).

---

## 2. Candidate (b): mandate README plus a structural form of A in a separate file

Two inside files: `README` (as in a-min, §0-§7) and `FORM` (the form of A). C6 kept because V appears only in README and A's form only in FORM. W1-07's warning applies: two files the same agents read give no opacity; the split is a meaning rule, not a secrecy rule.

### 2.1 Text of FORM (P13 realizer A_K, weakest form; W1-07 rec, W1-02 T2)

```text
§0  reg   ι = ι₇ ; ρ_F = 91c0…7b
§1  Ω ≔ 2^{p₁,…,p₆}
§2  pᵢ ⊑ κᵢ          κᵢ ∈ 𝒯 (system object types), i = 1..6
§3  K ≔ ↓{ {p₁,p₂,p₄}, {p₂,p₃,p₅}, {p₄,p₆} }        (downward closed)
§4  A_K ≔ ⋀_{N ∈ min(Ω∖K)} ¬⋀N
§5  ∀ course c, ∀ joint choice h ∈ c :  h ⊨ A_K   or   h ∉ admissible
§6  K, κ fixed per ι ;  ΔK ⇒ new ι
```

(§3's family is illustrative only; numbers are not derived from any real axiom.)

### 2.2 Worked example with an INVENTED placeholder axiom

INVENTED, for illustration only, unrelated to Canonicle: "No bed in the garden stays bare through winter."
- Atoms: p₁ = bed b is in scope, p₂ = period is winter, p₃ = b is bare.
- K = all subsets except {p₁,p₂,p₃}. min(Ω∖K) = { {p₁,p₂,p₃} }. A_K = ¬(p₁ ∧ p₂ ∧ p₃).
- §2 grounding: p₁ ⊑ κ_bed, p₂ ⊑ κ_period, p₃ ⊑ κ_cover-state. Without §2 the formula fits every axiom with one forbidden triple (QL2; P13: syntax does not recover meaning). With §2, a reader learns the whole content of the axiom: "this triple of object states is forbidden." That is W1-07 finding 1: an orienting form states A's content even though no word string is present.

### 2.3 Symbol table for FORM

| Symbol | Fixed by | Who holds the interpretation | Visible inside as |
|---|---|---|---|
| p₁…pₙ | Will's sentence via the derivation record (μ2 under W1-09's structure, or the outer derivation record) | Will signs; Hermes may draft (W1-09 R3) | uninterpreted atoms |
| ⊑ κᵢ, 𝒯 | Operational anchor: a reference to a system object type, never a description (W1-09 R2). The anchor list is the riskiest line: precise anchors approach the OS mapping (22:48 item 6). | Will (signs the key); the full interpretation key stays outside (W1-02 T3) | type names. If types are named in English (e.g. path names), C7 is breached in spirit; if opaque, §2 grounds nothing |
| Ω, K, ↓, min, ⋀, ¬ | Public set theory and propositional logic; Theorem A (axiom-allowance) | Public | full meaning |
| A_K | Theorem A: realizes exactly K; entails no positive atom; a different K is a different candidate axiom | Theory; Will chooses K | full syntactic meaning, no semantic meaning beyond §2 |
| admissible | Recognition predicate; decided outside by a deterministic checker (M30; W1-05 R2) | Outer checker | a predicate name (C7 OPEN) |
| ρ_F | Salted commitment to the outer form-of-A record | Outer check | opaque |

### 2.4 How an LLM lead reads (b)

- Without English anchors, FORM reads as a SAT constraint over six unnamed variables. The model can check it but has no idea what in its work corresponds to pᵢ. It orients nothing. LLMs are weakest exactly here (W1-05: semantic not symbolic; obfuscated identifiers degrade understanding sharply).
- With anchors that point to recognizable object types, the model will reconstruct a gloss ("never let X, Y and Z co-occur") and treat it as a hard prohibition. This is real orientation toward A's allowance, and it is also A's content in the leads' hands.
- FORM carries prohibitions only (P13). It tells the leads what not to do, not what to pursue. The pursuit signal still comes only from V in README. So (b) = "maximize V subject to A_K," which W1-04 (Skalse: unhackability only on restricted policy sets) supports as better than (a): the restriction is exactly what bounds gaming.
- Joint reading across files: a lead will correlate FORM's atoms with V's movement. W1-07: the pair gives the leads more than either file alone about what V tracks.

### 2.5 What (b) orients toward, what it lets the leads learn

- Orients toward: V inside A's allowance. Closer to MERIDIAN than (a) by exactly the content of K, provided the anchors are correct.
- Leads can learn: A's full prohibition content (not its wording); with V, a sharper estimate of the OS mapping; whether a planned action is admissible before acting (W1-03: norm-guided agents need norm content to plan around violations).
- Leads cannot learn: A's sentence; its positive aims; the bridge.

### 2.6 Rulings kept / needing change for (b)

Keeps: 22:48 item 1 exactly (two formal objects, V never beside A, Will supplies the interpretation); 02:47 4a, 4b (wording only; content leaks by design, already logged as known exposure in 22:48 item 6); 01:50 items 1-3 and hold; Q1 (FORM enters via the thin client as an external input); M30 if a deterministic checker decides §5. Needs Will: the 14:34 position that the README is the only point of entry (FORM is a second entry); 10-08 "human-written only" if Hermes drafts FORM (Will signing may satisfy it: Will's reading needed); root placement (FORM could be the root MERIDIAN.md's inside instance, W1-02 note). OPEN: which realizer (A_K or stronger), deep-scan §3.10 item 15.

---

## 3. Candidate (c): mandate README plus a formal work-order schema

`README` (a-min §0-§7) plus a schema section §8-§11 in the same README, or a sibling `ORDERS` file. Every dispatch from Hermes is an instance of the schema. A's shape reaches the leads only as the pattern of authorized orders. No form of A inside.

### 3.1 Text

```text
§8   ω ≔ ⟨ id, ι, ρ, λ, Σ, δ, κ, c ⟩
       λ ∈ {λ_N, λ_G, λ_D}          role binding
       Σ ⊂ Paths(λ)                  scope
       δ ∈ Δ                         deliverable type
       κ ∈ {k₁ … k_m}                clause id, opaque inside
       c                             course the order belongs to
§9   valid(ω) ⇔ ω.ι = ι_now ∧ ω.ρ = ρ ∧ sig_H(ω) ∧ κ ∈ dom(ι)
§10  act a counts toward §5  ⇔  ∃ω : valid(ω) ∧ a ∈ Σ(ω) ∧ a by λ(ω)
§11  ∀ω : bb(ω) ≔ ⟨ω.id, κ, δ̂, Σ̂⟩ filed before a ∈ Σ(ω)      back-brief
```

Excluded on purpose: the expected sign of effect (W1-07: visible expected signs become supervised data for the bridge); any paraphrase of A in a field (02:47 4b, paraphrase OPEN); any per-order V target.

### 3.2 Symbol table

| Symbol | Fixed by | Who holds the interpretation | Visible inside as |
|---|---|---|---|
| ω, id, Σ, δ, Paths | Repository structure and work-type list; ordinary system objects | Hermes (issues), Will (audits) | full meaning (they are task scope, already ruled to travel, 22:48 item 1) |
| λ_N, λ_G, λ_D | Role binding to Noyce os/, Groves product/, Doriot oversight/ (ARCHITECTURE l.90-91) | Will (roles), Hermes (assigns) | full meaning |
| κ, k₁…k_m | Outer map from clause id to the μ1/μ2 content each order serves (W1-06 R-3: pointer, never paraphrase). Map stays outside, given to the producer and the outer checker, never to the leads (W1-02 T3) | Will signs map; Hermes applies | opaque ids |
| dom(ι) | Set of clause ids live under the invocation | Outer map | a set of ids |
| sig_H | Hermes's signature (or receipt, W1-08 R4) proving the order came through the thin client | Outer key | verifiable token |
| valid, counts | Recognition rule (Hart/Kelsen, W1-03 R1); checked outside by derivation from Will's frozen cases (W1-03 R2) | Outer checker | predicate names (C7 OPEN) |
| bb, δ̂, Σ̂ | The lead's restatement of intended deliverable and scope (W1-06 R-5) | Hermes compares; leads never score it (01:50 item 2) | full meaning |

### 3.3 How an LLM lead reads (c)

- §8-§10 read like a typed API contract. LLMs handle this well (W1-05: explicit structure with meaningful names beats implied prose; pseudo-code prompts outperform prose). Of the three candidates, (c) is the one an LLM will follow most consistently, because its tokens are ordinary system objects with public meaning.
- κ is opaque. Over many orders, a lead will cluster orders by κ and learn which kinds of work each clause attracts and how V responds per κ. That is the "pattern rebuilds A's gist" risk (LEDGER route 3; W1-04 risk 1).
- §10 is the strongest anti-gaming clause available without naming inputs: only authorized work counts, which restricts the policy set (Skalse) and blocks off-order V-moving actions (W1-04 M3).
- §11 gives Hermes a per-order check at the μ1-μ2 joint and the μ2-μ3 joint (W1-06: V alone cannot tell translation loss from conduct loss).

### 3.4 What (c) orients toward, what it lets the leads learn

- Orients toward: V, reachable only through authorized orders. Toward A only as far as Hermes's orders track A, so μ2 (Hermes's translation) carries the meaning. This is the "clients of Hermes" shape (SCOPE-02 thin-client test, LEDGER).
- Leads can learn: the κ-to-work-type structure, a per-κ V response (a partial OS mapping keyed by clause), and Hermes's ordering habits. Over time, the κ pattern plus V approximates A's gist without its wording.
- Makes μ2 checkable: each order is a derivation outside (I/O logic, W1-03), and each back-brief is a test of μ3 understanding.

### 3.5 Rulings kept / needing change for (c)

Keeps: 02:47 4a, 4b; 22:48 item 1 dispatch clause ("dispatches still carry task scope"); C6; Q1 (orders are thin-client traffic, recorded as external inputs); 01:50 item 2 (back-briefs are compared by Hermes, never self-scored); 01:50 hold (no objective filled). Needs Will: 22:48 item 1 "form of A enters" (c has no form of A; the κ map stays outside); 14:23 vision is a good fit (μ2 = Hermes's translation into orders) but 21:24 "contained statements" shape changes; 10-08 "human-written only" is untouched if the κ map is Will-signed. OPEN: who declares course boundaries c.

---

## 4. Comparison

| Property | (a) mandate-only | (b) + FORM | (c) + order schema |
|---|---|---|---|
| Inside objects | 1 | 2 | 1 (or 2 if ORDERS split) |
| What fixes inside meaning | Public notation + V feedback | Public notation + operational anchors + V | System objects + opaque κ + V |
| What orients the leads toward A | Only V via the bridge, plus task scope | A's prohibition content (if anchored) | Hermes's order pattern |
| LLM reading consistency (W1-05 evidence) | high on syntax, slot §6 filled by prior "maximize" | low if unanchored; high and leaky if anchored | highest (typed contract, meaningful names) |
| Gaming pressure | highest | lower (restricted policy set) | lowest (§10 restricts to authorized work) |
| What leaks | OS mapping by trial; τ-behaviour map | A's content; sharper OS mapping | κ-keyed response map; A's gist over time |
| Checkable joint | none inside | §5 admissibility (outer checker) | μ1-μ2 (orders) and μ2-μ3 (back-briefs) |
| Fits 22:48 item 1 | no (one object) | yes | no (no form of A) |
| Fits 14:34 "README only" | yes | no | yes if §8-§11 sit in the README |
| Fits 14:23 levels | weakly | μ2 = derivation record | strongly (μ2 = translation into orders) |

Finding (PROPOSED): (a), (b) and (c) are not exclusive. The README skeleton §0-§7 is common; (b) adds a constraint file, (c) adds an admissibility gate. The strongest candidate is **(a-min) + (c) + a deferred (b)**: start with a README that carries the mandate and the order schema (meets 14:34 literally, one point of entry), and add FORM only after the separate macOS user exists, a realizer is chosen, and Will decides whether A's content (not wording) may enter.

---

## 5. Findings

- [RULED] The form of A carries MERIDIAN's conferred meaning; Will supplies its interpretation; V is never beside A in one agent-facing file; dispatches carry task scope. (SYSTEM-BOUNDARY 22:48 item 1, l.470-481)
- [RULED] The State Law gives four report types and no number where no state exists; any norm on V applies only where a state is defined; [OS line] parts are separate. (22:48 item 3, l.488-516)
- [RULED] Course mandate; observation out of agents' reach; objective, bridge and backstop on record-only hold. (01:50 items 1, 2, 5 and HOLD, l.600-630)
- [RULED] Will's 14:34 is a position: README with optimization function and V, no human text, leads take as given, self-learning tied to abiding. (WILL-WORDS 6)
- [FACT] LLMs read semantically; opaque identifiers degrade understanding; format changes swing accuracy; position does not confer authority; compliance falls with instruction count. (W1-05, citing Tang 2023, Sclar ICLR 2024, ClassEval-Obf, IHEval, ManyIFEval)
- [FACT] Unhackable reward pairs exist only on restricted policy sets. (Skalse NeurIPS 2022, https://arxiv.org/abs/2209.13085, via W1-04)
- [FACT] A_K entails no positive atom and does not recover a natural-language axiom's meaning; a different K is a different candidate axiom. (PROOF.md P13; proofs/axiom-allowance.md Theorem A, via W1-02, W1-09)
- [PROPOSED] Will's "optimization function" cannot be fully written today: its course objective Φ is held by 01:50 5b. A README can carry only the level form plus a declared empty slot, which an LLM will fill with "maximize."
- [PROPOSED] "No human text" is achievable only as "no Will words and no English glosses". Standard notation (O, stit, intervals, set theory) carries public literature semantics; that is the meaning the leads will use. Whether this satisfies 14:34 is for Will (C7).
- [PROPOSED] Every symbol inside falls into one of three meaning sources: public notation (fully meaningful inside), system-object anchors (meaningful and leaky), or outer maps (opaque inside; meaning held by Will, the producer and the outer checker). No fourth source exists (W1-09: inside, symbols ground only to system objects and to V).
- [PROPOSED] (a-min) is preferable to (a-full): showing ℓ₁, ℓ₂, ℓ₃ in the README discloses the product structure and gates of the producer, inviting factor gaming and inference of the OS mapping.
- [PROPOSED] (c)'s §10 (only acts under a valid order count toward the mandate) is the single most valuable clause across candidates: it restricts the policy set without naming any input.
- [PROPOSED] §5's restriction to μ windows makes self-caused τ a free escape unless the backstop (01:50 5c, OPEN, on hold) is answered. The README should not answer it; it should flag it.
- [OPEN] Whether tokens like "tampers", "valid", "admissible", role names and path names count as human text.
- [OPEN] Who declares course boundaries c (needed for §4-§5 to mean anything).
- [OPEN] Whether a salted commitment ρ to MERIDIAN in the same file as V breaches C6's "V never beside A" (PROPOSED reading: no, a hiding commitment does not list A; Will's call).

## 6. What this means for MERIDIAN

- **Location.** All three candidates assume MERIDIAN stays outside (14:34). The inside carries only: README (always), FORM (b only), and the registration line ρ. The κ map (c) and the interpretation key (b) are parts of MERIDIAN's μ2 tier, held outside, given to the producer and outer checker only.
- **Travel.** Will → μ1 sentence (outer) → μ2 (Hermes's translation rules / derivation record / κ map, Will-signed, outer) → Hermes sets README and issues orders ω through the thin client (recorded as external inputs, Q1) → leads act under §10 → producer applies State Law behind the barrier → V or τ code streams back to the leads and out to Will → Will audits V against his reading of A and revises μ2/μ3, not A (W1-04, W1-09 sentinel).
- **Forms.** μ1 = Will's sentence (never inside). μ2 = the map that fixes the opaque symbols (κ, anchors, K). μ3 = the leads' conduct standard, which surfaces inside only as §10-§11 (authorized work, back-brief) and §7 (no tampering), never defined by V (W1-02 T6: avoid "accretive to V" circularity).

## 7. Recommendations (PROPOSED)

1. Adopt the common skeleton a-min §0-§7 with numeric report codes, the course-indexed mandate, the empty Φ slot marked □, and the tamper clause. Do not show ℓ₁-ℓ₃ (keep 02:47 4c in the hiding direction).
2. Add (c)'s §8-§11 to the same README. This gives Will's 14:34 single point of entry, makes μ2 checkable per order, and restricts the policy set. Exclude expected signs and paraphrase from every order field.
3. Defer (b) FORM until (i) the separate macOS user exists and is checked (02:47 4e; W1-08 Phase 1), (ii) Will picks a realizer, (iii) Will decides whether A's content may enter. Then add FORM as a separate file (keeps 22:48 item 1).
4. Keep every opaque-symbol map (κ map, anchors, K's derivation, salt) outside, Will-signed, versioned by ι and rev (W1-08), shared with the producer and the outer checker only.
5. Have each dispatch restate the README hash and ι (W1-05 R7) so the README's authority comes from the order channel and the producer, not from file position.
6. Ask Will three questions before anything is set: (Q-a) does standard notation and a controlled vocabulary of generic work words count as "human text"? (Q-b) who declares course boundaries? (Q-c) may a salted commitment to MERIDIAN sit in the README beside V?
7. Run W1-05 R6's pre-registered test on these three candidates with an INVENTED placeholder axiom, outside the OS and every repository: measure whether leads (i) read §5 the same way across runs and model families, (ii) fill §6 with "maximize", (iii) exploit τ escapes, (iv) cluster κ.
8. Leave Φ, the bridge and the backstop unfilled; the README declares the gaps, it does not close them (01:50 hold).

## 8. Risks

- README (a) alone is the configuration the literature finds most gaming-prone: the lead optimizes V with no inside object of A (W1-04, W1-07; M2/M5 theory gap).
- Any anchor precise enough to orient also states A's content and sharpens inference of the OS mapping (22:48 item 6). (b) trades fidelity for exposure one-for-one.
- (c) moves meaning into Hermes's orders: Hermes is translator, README author and sole conduit, measured later by μ2 (Q2). One unchecked drift point unless the κ map is Will-signed and orders are checked outside.
- The κ pattern plus V rebuilds A's gist over many courses.
- An LLM fills declared gaps (§6) with priors; announcing an empty slot is not neutral.
- Predicate names (tampers, valid) are English-derived; opaque replacements are unenforceable by the lead's own reading.
- On uid 502, the README, FORM, the κ map and this file are all readable and writable by every process; every guarantee above is a design rule until the separate user exists (02:47 4e). The leads could edit the README; integrity rests on receipts and history, not locks.
- Self-caused τ is an escape from §5 until 01:50 5c is answered.
- Evidence base: W1-05's literature is thin and mostly on older models; transfer to persistent leads learning in memory is ANALOGY.

## 9. Rulings touched

- Invariants 1-3 (WILL-WORDS 7): kept by all three candidates.
- SYSTEM-BOUNDARY 22:48 item 1 (m135696): (b) keeps it; (a) and (c) need Will to drop "form of A enters" (or defer it as in Rec 3).
- 22:48 item 3 (State Law): kept; README carries the theory form without [OS line] parts.
- 22:48 item 4c (no stream contract in repositories): OPEN whether the README's report codes count; a-min minimizes the overlap.
- 22:48 item 6 (precision exposure): applies to (b) anchors and (c) κ pattern.
- 01:50 items 1-3 (m135802): kept. 01:50 items 5a-5c and HOLD: kept by leaving Φ empty and flagging the backstop.
- 02:47 4a, 4b, 4d (m135811): kept. 4c: recommendation hides ℓ₁-ℓ₃. 4e: bounds every recommendation.
- 02:47 item 5 / ARCHITECTURE l.29 (root MERIDIAN.md): changes to absent or to a registration line; needs Will's word to Hermes.
- Q1 (m134326/m134352): kept; README, FORM and orders are Hermes acts recorded as external inputs.
- Q4 m134837 ("No README line", for now): a formal README is new; Will should confirm it does not revive the set-aside line.
- 10-08 "human-written only" (1557693921058881597): kept if Will signs the κ map / FORM; changed if Hermes authors them unsigned.
- 21:24 (m135447) "do not label L1/L2/L3": kept via μ1-μ3. 21:24 contained-statement shape: (c) moves toward the 14:23 role-standard reading; Will's choice.
- SCOPE-04 encodings approved by Will: §5 uses the course-indexed level form from that family.

## 10. Not done

- Did not read SCOPE-04 or deep-scan 1H directly (relied on W1-03 digest for the approved encodings and H1/H2).
- Did not verify whether H1's non-state ranking should appear in §5 (ranking τ below every μ value would answer the escape route but touches the backstop on hold).
- No web fetches this pass; external citations come through wave-1 files.

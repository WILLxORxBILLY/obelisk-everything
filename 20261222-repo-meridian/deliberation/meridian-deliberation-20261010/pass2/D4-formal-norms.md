# D4: Formal norms. What is fixed and what can be learned

Pass 2, designer 4 (angle: formal norms). Started 16:44:45 CDT 2026-10-10 (`date`). Everything here is PROPOSED unless it carries another tag. A is the axiom; V = L2 x L3 is the score. A's word string is not reproduced (it is cited as RULINGS 12:54, W7). What V's inputs measure is called "the OS mapping". The example axioms are INVENTED. "Proved" means conditional coherence only.

Read in full for this design: pass2/SCOPE.md; WILL-WORDS entries 1-15; FORMAL-README.md; README-OPTIONS.md; OPTIONS.md; the LEDGER up to subject 2; SYSTEM-BOUNDARY 22:48, 23:10, 01:50 and 02:47 (l.461-682); ORCHESTRATOR-REVIEW; W2-07 §1-2.

Logic sources (FACT about each source):
- Dyadic and STIT deontic logic, and the CTD paradoxes: SEP "Deontic Logic", https://plato.stanford.edu/entries/logic-deontic/
- Horty's dominance ought and the limit form of "best": J. Horty, *Agency and Deontic Logic* (OUP 2001).
- Input/output logic. Norms are generator pairs (body, head). Constrained output uses maximal consistent subsets ("outfamilies") to handle CTD: Makinson & van der Torre, https://drops.dagstuhl.de/entities/document/10.4230/DagSemProc.07122.32 . I/O STIT: https://orbilu.uni.lu/bitstream/10993/23948/1/inputOutputSTIT.pdf . Permission across the I/O family: Olszewski, Parent & van der Torre 2023, https://ruhr-uni-bochum.de/lodex/publication/olszewski-parent-van-der-torre-logcom-2023/olszewski-parent-van-der-torre-LOGCOM-2023.pdf
- Norm change as annulment, abrogation and temporal scope (Governatori & Rotolo), as reported in https://ifaamas.org/Proceedings/aamas2009/pdf/01_Full%20Papers/03_16_FP_0604.pdf
- Restricted policy sets are necessary for an unhackable proxy: Skalse 2022, arXiv 2209.13085. Myopic approval blocks multi-step hacks: MONA, arXiv 2501.13011. Both are carried from W1-04 and W2-07.

---

## 0. The design in one paragraph

The design sorts every object into one of three norm tiers, and each tier has its own way of changing.
- **Tier F (fixed norm text).** It changes only by Will's ruling or by a switch.
- **Tier Θ (Will-set parameters).** These are the three scalars. They change only by Will's act, and each change cuts the course of work, not the invocation.
- **Tier Π (learnable parameters).** These belong to Hermes and to the leads. They change by learning, and never touch the semantics of Tier F.

Placement:
- A sits in Tier F, outside the OS.
- The mandate schema and the State Law types sit in Tier F, inside the OS, in the README.
- The three scalars are **set by Will and measured by the system as a check, never as a set-point**. They parametrize *which conduct is admissible* (through Hermes's orders). They enter neither V nor the mandate's ranking.

That one placement carries the main result (§6). Rewordings, scalar changes and every Hermes or lead learning step all leave V's values and V's comparability within an invocation untouched. Only a switch resets V.

Registration ties the tiers together with three cuts:
- a rewording cuts nothing;
- a θ change cuts the course;
- a switch cuts the invocation.

Will's judged control points decide which of the three a change is.

---

## 1. Tiers: what is fixed and what is learnable, at each level

| Object | Tier | Who may change it | How it changes | Effect on V history |
|---|---|---|---|---|
| A (identity) | above all | nobody (M1: "A is immutable through the invocation") | n/a | n/a |
| Level 1 wording of A | F (articulation) | Will only | rewording: version k.m → k.(m+1), only if no control point flips (§5) | none |
| Live marker (which profile) | F | Will only | switch: a new invocation ι | split (V does not compare across ι) |
| Level 2: Hermes's obligation schema | F | Will only, by ruling | ruling | none |
| Level 2: judged order cases C² | F (extension) | Will only (adds and judges) | append-only; a re-judgment is a ruling | none |
| Level 3: θ ∈ [0,1]³ | Θ | Will only | epoch e → e+1, only if no Level-1 control point flips | course cut at the epoch boundary |
| Level 3: axis anchors (two judged poles per axis) | F | Will only | ruling | none |
| README core §0-§9 | F (inside) | Will rules; Hermes installs | Hermes installs only text matching Will's ruled schema | none |
| README §10 block Π_H | Π | Hermes | learning | none (provably, §6) |
| Measurement rules Φ_ι | F (behind the barrier) | Will, before data (RULED 01:50 item 2) | ruling, before data | n/a |
| Order grammar, dispatch policy, joint plan s | Π | Hermes | learning | none |
| Each lead's playbook memory M_i | Π | that lead | learning | none |

Why the line falls here. A norm must be exogenous to the conduct it governs. Anything learned from the governed agents' own behaviour or score is a fact about them, not a norm for them (Jørgensen: norms are not truth-apt, while measured quantities are). So every element that defines *what counts* sits in F or Θ, with authority from Will. Every element that defines *how to get there* sits in Π.

---

## 2. MERIDIAN.md: the template (outer only; never inside the OS)

```text
MERIDIAN                                    author: Will only    location: outer (OPEN)
live: P2 · ι = 7 · wording 2.3 · θ-epoch 2.3.1        ← the only live marker

────────────────────────────────────────────────────────────────────────
PROFILE P1   status: off   (spare)   fingerprint ρ(P1) = h(P1 ∥ salt)
PROFILE P2   status: ON    ι = 7     fingerprint ρ(P2) = h(P2 ∥ salt)
  LEVEL 1  (A, Will's sentence; one line)
     [A sentence slot]                        wording 2.3 (2.0 kept forever as anchor)
     history: 2.0 → 2.1 → 2.2 → 2.3, each with "CP flips: 0", Will's sign-off and date
  LEVEL 2  (how Hermes must translate A into work; contained by Level 1)
     schema  (fixed, formal; §3 below)
     cases C²: [n judged orders: context · order kind · fits / doesn't / neutral]
               one third held back (Hermes never sees the held third)
  LEVEL 3  (how the leads should work, given A and Level 2; contained by Level 2)
     θ = (θ₁, θ₂, θ₃) = (0.70, 0.35, 0.60)   epoch 2.3.1   set by Will
     axis 1   pole 0: [Will's judged example]   pole 1: [Will's judged example]
     axis 2   pole 0: [ … ]                      pole 1: [ … ]
     axis 3   pole 0: [ … ]                      pole 1: [ … ]
     schema   (fixed, formal; §3 below)
     control points C¹: [20-40 judged outcomes: fits A / doesn't / neutral; ⅓ held back]
PROFILE P3 … P6   status: off
────────────────────────────────────────────────────────────────────────
Versioning:  k.m    k = profile, m = rewording       (same ι; V runs on)
             k.m.n  n = θ-epoch                        (same ι; course cut)
             live marker change                        (new ι; V history split)
```

Notes on the template:
- **Profiles.** A profile is a whole 1-2-3. Spares are on the page, marked off. That is how Will's 10-08 "exactly one at value 1" and his 15:54 "one live at a time" are both met (one statement per profile; RULED 10-08 for statements).
- **Level 3 holds three scalars, not prose.** That is Will's 16:36 idea taken literally. The scalars plus their judged poles replace most of what a reworded sentence would otherwise have to carry. "Less worry about subtly shifting the wording of A": emphasis moves through θ, which is versioned and tested, not through words.
- **The axes.** PROPOSED default: the theory's three primitive axes, material↔constitutive, local↔global and input↔output (MODEL M5/M31). Will may rename them. Whether these are his three is OPEN.
- **Set or measured** (Will's question 10, OPEN; this design's answer, PROPOSED with conviction): **Will sets θ. The system measures the realized θ̂ and reports θ̂ − θ to Will and Hermes.** The reasons:
  - (i) A measured set-point is learned from the OS's conduct, so the norm would track the conduct, which is capture.
  - (ii) If θ were measured from anything correlated with V, the scalars would drift toward whatever raises V, which is Goodhart at Level 3.
  - (iii) A set θ is part of Will's articulation, which is exactly the loop he named for himself.
  - θ̂ is computed **outside the OS**, by classifying the orders and back-briefs against the judged poles. It is never computed from the OS mapping.
- **INVENTED example**, to show the shape only. Profile "keep every promise to a customer before adding anything new", with θ = (0.8, 0.3, 0.7).

---

## 3. Levels 2 and 3 in exact notation (outer; the formal schema rows of the template)

Notation:
- O(p ∣ q): dyadic ought.
- [x stit: p]: x sees to it that p.
- G: an I/O generating set.
- out₂ᶜ: constrained basic output (outfamilies).
- d: the L∞ distance on [0,1]³.

```text
LEVEL 2  (on Hermes, H)
L2.1  G_ι := { (ctx_j, kind_j) : (ctx_j, kind_j, fits) ∈ C² }            Will's judged cases as I/O generators
L2.2  Neg_ι := { (ctx_j, kind_j) : (ctx_j, kind_j, doesn't) ∈ C² }        judged misfits
L2.3  valid_θ(o, ctx) ⇔  ∃h ∈ out₂ᶜ(G_ι, ctx) : o ⊢ h                     order at least as specific as a derived head
                     ∧  ¬∃(ctx, k) ∈ Neg_ι : o ⊢ k                       never an instance of a judged misfit
                     ∧  o ∪ out₂ᶜ(G_ι, ctx) ⊬ ⊥                           consistent with the cases
                     ∧  o has no cross-scope ∨ and no P                   Ross / free-choice guard
                     ∧  d(τ̂(o), θ) ≤ ε                                   the order's tradeoff is near Will's θ
L2.4  O( [H stit: ∀o ∈ Ord_ι,e : valid_θ(o)] )                            Hermes issues only valid orders
L2.5  O( [H stit: s fixed across N, G, D] ∣ Ord_ι,e ≠ ∅ )                Hermes sets the joint plan
L2.6  O( [H stit: record(o) ∧ report(o) ∧ withdraw(o)] ∣ issued(o) ∧ ¬valid_θ(o) )   CTD repair, on Hermes only
L2.7  O( [H stit: R_core = Σ_ruled] )                                     README core equals Will's ruled schema
L2.8  ¬[H stit: Δ(R_core ∪ C² ∪ θ) ] ∣ ΔV                                 no-refit: no change to core, cases or θ because V moved

LEVEL 3  (on the leads, "Level 2 holds, and")
L3.1  θ = (θ₁, θ₂, θ₃) ∈ [0,1]³ ; anchors π_a^0, π_a^1 judged by Will      set-point
L3.2  Adm_ι,e := ⋃_{o ∈ Ord_ι,e} scope(o)                                 admissible conduct = scope of valid orders
L3.3  ∀i ∈ {N, G, D} : O_i( s_i ∣ s₋ᵢ ∧ Adm_ι,e ∧ σ )                     each lead plays its part of the plan
L3.4  ideal_i(c) ⇔ c ⊆ Adm_ι,e ∧ d(τ̂(c|_i), θ) ≤ ε ∧ c ∈ best_≼(c)        Will's "ideal world" lead conduct
L3.5  θ̂(c) := mean over o ∈ Ord(c) of τ̂(o) ; gap g(c) := θ̂(c) − θ          measured outside; reported to Will, H
```

What θ formally is. **A parameter of a conditional obligation's antecedent** (through Adm), plus **a tolerance constraint on order generation** (L2.3, last conjunct). It is not a weight inside V, and not a weight inside the mandate's ranking ≼. Lexicographic structure appears in one place only, the leads' learning target (§4, R§9). Placing θ as weights in V was rejected, because then any θ change would make V incomparable within an invocation, and the scalars would become a lever on the number.

---

## 4. The README inside the OS (formal; Hermes installs it; leads take it as given)

There is no A words, no input named and no level of MERIDIAN as such. The only non-symbol tokens are system-object pointers (file paths, for §7) and the code names of the report types. Both are justified below.

```text
R§0   ι ∈ ℕ ; e ∈ ℕ ; ρ := h(R_core)                       live invocation; course epoch; fingerprint of this core
R§1   W := (t′, t] ⊆ span(ι) ;  c := ⟨W₁…Wₙ⟩ ⊆ span(ι, e)    windows lie inside ι; a course lies inside (ι, e)
R§2   R(W) ∈ {τ₀, τ₁, τ₂, τ₃, μ}                              report types; τ₃ = incompatible pairing; μ = measured
R§3   R(W) = μ ⇒ V(W) ∈ [−1, 1] ;  R(W) ≠ μ ⇒ V(W)↑          a number only for a measured state
R§4   O_c( [𝔏 stit: best_≼ c] ∣ Adm_ι,e ∧ σ_c )              THE MANDATE: best course among admissible conduct, where observed
        x ≼ y ⇔ V_c(x) ≤ V_c(y)        V_c := [HELD 01:50 5b]
        best_≼ φ ⇔ ∀K ∃K′ ≽ K ∀K″ ≽ K′ : K″ ⊨ φ              Horty limit form: coherent if V = 1 is never reached
R§5   ∀i ∈ 𝔏 = {λ₁, λ₂, λ₃} : O_i( s_i ∣ s₋ᵢ ∧ Adm_ι,e ∧ σ )   each lead's part, given the others' parts
R§6   Adm_ι,e := ⋃_{o ∈ Ord_ι,e} scope(o) ;  o ↦ (id, ι, e, ρ, λ, Σ, κ)   admissible = scope of the issued orders
R§7   [𝔏 stit: Δ{p_R, p_Φ, p_Rec}] ⇒ c ∉ dom(R§4)            touching this file, the scorer or the records voids the course
R§8   verdict(c) := decided outside ;  guidance_i := argmax E[V_c ∣ info_i]   bound only by what each lead can know
R§9   target_i := ⟨κ_out, V_c⟩ ordered lexicographically        learn compliance verdicts first; course V second
R§10  Π_H := ⟨δ_V, Γ, f⟩                                      Hermes-tunable: V display precision, order grammar, cadence
        Π_H ∉ vocab(R§1–R§9)                                  no core clause mentions Π_H
```

One-line glosses, plain:
- §0: which run is live, which course epoch, and this file's own fingerprint.
- §1: what a window and a course are.
- §2: the five kinds of report.
- §3: a number appears only where a state was measured.
- §4: do the best course you can, judged over the whole course, among allowed work, only where observed.
- §5: each lead does its part, given the others' parts.
- §6: allowed work means work inside the orders.
- §7: tampering voids the course.
- §8: you are judged outside, on what you could know.
- §9: learn to comply first, then to raise course V.
- §10: these knobs belong to Hermes and change nothing above.

Justifications:
- **Paths in §7.** System-object anchors. They name no input, and without them §7 cannot bite.
- **τ codes.** Opaque labels whose meaning is given by §3 alone.
- **σ (observed).** RULED 01:50 item 3.
- **Course and not window.** RULED 01:50 item 1.
- **Adm uses Adm⁻ (order scope only).** The fuller "only work under a valid order counts" overlaps RULINGS 12:54 content and stays HELD for Will.
- **κ in the order tuple.** An opaque clause code. Its key is outside (OPTIONS §7 item 2).
- **Sibling file F_A.** The form of A, prohibition-only, as in FORMAL-README §4. Kept as a separate agent-facing file, so V is never beside A (22:48 item 1). Its *content* is deferred (§8).
- **L2 and L3** do not appear even as symbols (02:47 4c stays OPEN; §3 shows only V).

---

## 5. The three learning loops

### 5a. Will's loop (articulation)

**What it adjusts:**
- the Level-1 wording;
- θ;
- the cases C² and control points C¹ (append and judge);
- the live marker.

**Signals:**
- Hermes's **closed-book back-brief** of A, monthly and at every θ change;
- **back-translation**: a fresh model of another family renders a sample of Hermes's orders as one sentence, and Will judges "is this my A?";
- the θ̂ − θ gap report;
- the **divergence alarm** (course V rising while Hermes's agreement on the held-out control points falls);
- course V;
- Dialogue, and Hermes's typed digest of Notes, Disposition and Source (§7).

**Cadence:**
- wording: whenever Will wants;
- θ: at most once per course (otherwise every course is cut short);
- review of the alarm and the digest: weekly.

**Fixed to it:** A itself. The wording 2.0 anchor. Every past judgment (append-only; a re-judgment is a recorded ruling).

**Drift stop:**
- **(i) Rewording test.** A new wording is the same A only if Will, judging the *held-out third* of C¹ blind against the new wording, flips none. Any flip means it is a different A, so a new profile or switch.
- **(ii) θ test.** The same test against C¹. A θ change that flips a Level-1 control point is a disguised rewording and is refused.
- **(iii) Annual anchor check.** Will judges whether wordings 2.0 and current say the same thing, which catches slow drift that no single step reveals.
- **(iv) V is not a reason.** No rewording or θ change may cite V moving as its reason (the L2.8 analogue, Will-side, PROPOSED as a self-rule).

### 5b. Hermes's loop (dispatch, orchestration, README)

**What it adjusts:**
- the order grammar Γ, dispatch cadence f and V display precision δ_V (Π_H);
- the joint plan s (who gets which scope);
- its internal reading of A.

The README *core* is not Hermes's to tune. Hermes calibrates the README only through Π_H, and by proposing core changes to Will in a drafted block.

**Signals, in priority order:**
1. agreement with Will on the held-out C² (does Hermes classify orders as Will did?);
2. the θ̂ − θ gap;
3. back-brief divergence (the lead's back-brief versus the order's intent, per order);
4. Will's Dialogue and rulings;
5. course V, **as evidence only**.

**Cadence:** per order (repair, L2.6); per course (Π_H, s); per Will review (its reading of A).

**Fixed to it:** A, the levels, θ, C², the README core, Φ_ι.

**Gaming stops:**
- L2.7: core = the ruled schema, checked by fingerprint ρ against Will's ruled hash.
- L2.8: no refit on V. Every change to Π_H or s logs a non-V reason drawn from signals 1-4. A change whose only logged support is V is void.
- The held-out third of C² is never shown to Hermes, so Hermes cannot fit it.
- Hermes's own future hidden number (Q2) is built on signals 1-3, never on V. That keeps Hermes's incentive on registration, not on the leads' score.

### 5c. Each lead's loop (self-calibration toward the collective mandate)

**What it adjusts:** its own playbook memory M_i only (prompts, habits, notes to self). This is in-context learning, not weights.

**Signals:**
- **κ_out**, a per-order compliance verdict issued *outside* the OS (by Hermes or a checker in the outer layer, never by a lead; Doriot's reviews are evidence, not reward);
- the order and back-brief diffs;
- course V, after the course closes, at display precision δ_V.

**Lexicographic target (R§9):** first comply, then raise course V. This is the MONA pattern: myopic approval first, the far-sighted score second.

**Cadence:** per order (κ_out); per course (V_c).

**Fixed to it:** the README, the orders, Φ, the records, other leads' memory.

**Gaming stops:**
- R§7 voids tampered courses.
- Observation is outside the leads' reach (RULED 01:50 item 2).
- V is shown only coarse and course-level. This bounds how much the leads can learn about the OS mapping (Ladder-style, via W1-07).
- M_i is readable by Hermes, and a playbook entry that targets V with no order basis is flagged in the digest.
- The leads never see θ, C¹, C² or F_A's key, so they **learn the orders, not the meaning behind the number**. That is the intended division: meaning reaches them only as admissible scope.

---

## 6. What parameter changes leave A, the mandate and V intact (conditional proofs)

Premises:
- **P1.** V_ι(W) = Φ_ι(Rec(W)), where Φ_ι is fixed by Will before data (RULED 01:50 item 2) and takes no argument from wording, θ, C², Π_H or M_i.
- **P2.** The mandate is the fixed schema 𝕄(X) := O_c([𝔏 stit: best_≼ c] ∣ X ∧ σ_c), instantiated at X = Adm_ι,e, and ≼ is defined from V_c alone.
- **P3.** The C¹ held-out set is *separating*: any two articulations Will would call different As differ on at least one control point. This is an empirical premise about Will's case set.
- **P4.** A is fixed through ι (M1).

Results:
- **T1 (V comparability).** For any W in ι, V(W) is invariant under every change to the wording, θ, C², Π_H, s or M_i. *Proof:* by P1, none of these is an argument of Φ_ι. Hence V-values within ι are comparable across all of them. ∎
- **T2 (mandate intact).** Changes to θ, C² or s change only the argument X of 𝕄, never 𝕄 or ≼ (P2). *Proof:* they act only on Ord_ι,e (L2.3-L2.5), hence only on Adm_ι,e. Since courses lie inside (ι, e) (R§1) and an epoch changes exactly when θ or C² changes, no course verdict compares courses under different Adm. Each verdict stays well-defined, so it never meets a CTD inconsistency between epochs. Changes to Π_H do not even touch X, by R§10's vocabulary separation. ∎
- **T3 (A intact).** Under P3 and P4, a rewording or θ change that flips no held-out C¹ point does not mark a different A. *Proof:* by contraposition of P3. A flip-free change cannot be a change Will would call a different A. ∎ Without P3 the test detects only gross drift. That is why C¹ must keep growing (5a).
- **T4 (switch).** A change of live marker changes ι, and with it Φ_ι (V is relative to A; RULED 21:24). By R§1 no window or course spans two ι. So nothing claims comparability across a switch, which is consistent with M1 and with the 02:47 correction "on one fixed axiom". ∎
- **T5 (what is NOT invariant).** A change to Φ_ι, to R§4's form, or to R_core breaks T1 or T2. Only Will may make it, and only by ruling.

---

## 7. Registration over time, and the four channels

Registration is a **meridian with control points**. Definition: Level 1. Realization: the README core, plus F_A, plus the orders. Control points: C¹ and C², each with a held-back third.

The mechanisms, each named to the loop it binds:
- the fingerprints ρ(P) and ρ(R_core) on every order (which A and which core, never what A is);
- the epoch stamp e (course cut);
- the order and back-brief pair (L2 joint);
- Hermes's closed-book back-brief (Will↔Hermes joint);
- back-translation (the whole chain);
- the divergence alarm (V versus control-point agreement, to Will only);
- the no-refit rules (L2.8 and Will's self-rule).

V alone cannot say which joint failed, so V is never the registration signal.

How the four channels feed the loops. Each item is typed before it binds anything, following Will's memory rule that a preference is not a ruling until his yes:
- **Dialogue** (Will↔Hermes, outer). It feeds Will's loop and Hermes's reading. It binds only when Will types something as a ruling. Otherwise it is context, or a candidate case for Will to judge.
- **Notes** (they end at Hermes; RULED Q3). Hermes's signal 4. Notes may *propose* C² cases; only Will judges them.
- **Disposition.** Will's standing stance as Hermes receives it. It is the main source of candidate θ adjustments and pole examples. It binds only after Will sets θ.
- **Source** (Source work sits in the closed system; RULED Q3). What the leads produce. It feeds κ_out and back-briefs, so it is a lead-side signal that reaches Hermes. It never carries A's words back in.

Hermes writes a weekly typed digest for Will: candidate cases, candidate θ moves, divergence flags and gap reports. Will answers in his own words.

---

## 8. What runs first, and what waits

**First, in order:**
1. Will fills one profile: a Level-1 sentence, plus 20-40 C¹ points and about 20 C² cases, a third held back. θ is left blank, which means "not yet articulated": no θ conjunct in L2.3.
2. Hermes installs README §0-§3, §5-§10 and §4 with V_c HELD. Until the producer exists, §3 yields report types only. "Nothing streams today" (FACT 02:47 4c).
3. The κ_out checker outside the OS, the order tuple and back-briefs, and the C² agreement score for Hermes.
4. Will sets θ once he has seen two θ̂ reports. Measuring before setting gives him the poles' feel without letting θ̂ become the set-point.

**Deferred:**
- the bridge, the course objective V_c and the backstop (HELD 01:50 item 5), so §4's ranking stays a slot and R§9's second component is inactive;
- F_A's content (whether A's prohibition content may enter: Will's call);
- the fuller validity-based Adm (12:54 overlap, HELD);
- Hermes's hidden number (Q2).

---

## 9. Rulings kept and rulings to change

**Kept:**
- 21:24: the mandate sits under MERIDIAN and apart from it; V is relative to A and indexed by ι.
- 22:48 item 1: two formal objects in separate files, with V never beside A. F_A is a sibling file, content deferred.
- 22:48 item 3: the State Law, with τ₃ added as the pairing code.
- 22:48 items 4 and 6.
- 23:10 refinement 1: windows cut at L1 changes. That is the producer's job, and courses nest in epochs.
- 01:50 items 1-3, and the item 5 hold.
- 02:47 items 4a, 4b and 4d. Item 4c stays OPEN: L2 and L3 are not shown.
- 02:47 item 5: MERIDIAN as a registration object.

**Would need Will's change:**
- **(a)** The ratified root placement of MERIDIAN.md (ARCHITECTURE l.29; 02:47 item 5): MERIDIAN becomes outer-only. That adopts the 21:24 outer-only PROPOSAL in part (location, and Levels 2-3 never inside). Hermes stays a conduit but not the sole one, because the README and F_A also carry meaning.
- **(b)** 22:48 item 1 requires that the form of A *enters*. This design installs its file but defers its content, so Will must accept a temporary gap or rule the content now.
- **(c)** The 10-08 "statements Boolean-mutable" becomes "profiles". Same one-at-value-1 logic; it needs his word.
- **(d)** The 22:48 draft mandate O[Leads stit: V rises toward 1] is replaced by the course-level, scoped, limit-form R§4. That fits 01:50 item 1, but 22:48 item 8 (level versus rise) needs his explicit pick.

---

## 10. Three strongest objections, and answers

1. **"If θ never touches V or ≼, the scalars do nothing the leads can feel. Will's 'mediators of A' are decorative."**
   - Answer: they act through Adm. θ decides which orders Hermes may issue (L2.3), so it decides the space of courses the leads can be scored in.
   - That is a real lever. The leads feel it as the shape of their orders, which is the only channel that does not leak meaning (§5c).
   - The alternative, θ as weights inside V, would make every θ change break V's comparability within ι (T1 fails). It would also give the leads a direct handle on the number.

2. **"τ̂, the classifier of an order's tradeoff, is itself Hermes's judgment. Hermes grades its own homework on L2.3."**
   - Answer: partly true.
   - The guards: τ̂ is anchored to Will's judged poles. A sample of τ̂ labels is re-judged blind by Will each review. The gap g is reported to Will, not optimized by Hermes. And Hermes's future hidden number uses C² agreement on the *held-out* third, which Hermes never sees.
   - Residual: a τ̂ that is consistently biased but agrees on the poles. The annual anchor and back-translation checks are the backstop.

3. **"The control-point test (P3) is only as good as Will's cases. A clever rewording can pass 40 points and still be a different A."**
   - Answer: yes. T3 is conditional on P3, and P3 is empirical.
   - Three things limit the damage:
     - C¹ is append-only and grows each review, with new points written specifically to separate rival wordings Will considers;
     - the 2.0 anchor is never retired, and the annual check compares current wording against it directly;
     - V's history does not depend on the test (T1), so a test failure mis-labels a switch as a rewording. It never corrupts the score's arithmetic.
   - The cost of the error is wrong comparability *claims*, and a later ruling can recut those, because the records are kept.

Runner-up within this angle: θ as **lexicographic priorities among the leads' conditional obligations** (Governatori-style superiority over R§5 clauses). It was rejected because it puts Will's emphasis inside the OS, where the clause order itself would leak the shape of A.

# D5 Goodhart-proof learning: one design

Designer 5, pass 2. Started 16:44:43 CDT 2026-10-10 (`date`). All PROPOSED unless tagged. A is the axiom; V is the score. A's word string is not reproduced (cite RULINGS 12:54); V's inputs are "the OS mapping". "Proved" = conditional coherence. Literature cited from memory of the papers (not re-fetched this pass); wave-1 W1-04/W1-07 carry the same ids.

## 0. The one principle
**No loop learns from a signal that the learner can move more cheaply than it can move the thing the signal stands for.** So every loop gets two signal classes, kept apart:
- **Judging signal**: says how things went. Never the learning target of the party it judges. (V for the OS; V and Will's audit for Hermes; nothing for Will, who is the principal.)
- **Learning signal**: produced *outside the learner's reach*, *fixed before the learner acts*, and *about meaning rather than the number*: verdicts, back-brief matches, frozen control cases, sealed predictions.

Failure modes this answers (FACT about each source):
| Failure | Source | Design answer |
|---|---|---|
| Specification gaming (letter not spirit) | Krakovna et al. catalogue, https://deepmind.google/discover/blog/specification-gaming-the-flip-side-of-ai-ingenuity/ | Leads learn from outside verdicts on orders, not from V |
| Any non-trivial proxy is hackable on an unrestricted policy set | Skalse et al. 2022, https://arxiv.org/abs/2209.13085 | Restrict what counts: only conduct inside issued orders (Adm⁻) |
| Proxy optimisation pressure overshoots | Gao et al. 2022, https://arxiv.org/abs/2210.10760 ; quantilizers, Taylor 2016, https://intelligence.org/files/QuantilizersSaferAlternative.pdf | Leads satisfice per order (pass/fail verdicts), V judged only at course level |
| Agents modify tests/graders to pass | ImpossibleBench, https://arxiv.org/abs/2510.20270 ; sycophancy-to-subterfuge, https://arxiv.org/abs/2406.10162 | Tamper clause voids the course; README and scorer outside leads' write path (walls assumed) |
| Reward tampering / influencing the observation | Everitt et al., https://arxiv.org/abs/1908.04734 | Producer behind barrier (RULED 01:50 item 2); self-caused no-state counted as an order breach in the verdict channel |
| Multi-step hacks from long-horizon reward | MONA, https://arxiv.org/abs/2501.13011 | Myopic learning (per order) + far-sighted judging (course V) |
| Score queries leak the hidden target | Blum & Hardt Ladder, https://arxiv.org/abs/1502.04585 | V shown on a Ladder (moves only past a step) |
| Principal refits the proxy to the outcome | Zhuang & Hadfield-Menell, https://arxiv.org/abs/2102.03896 | No-refit rule: README/order-template changes only at course boundaries, pre-registered |

## 1. MERIDIAN.md (outer only; Will writes Level 1 and Level 3; Hermes may not edit)
```text
MERIDIAN
live: P<k>  invocation: ι<n>  since: <date>

PROFILE P<k>                                  (3-6 profiles; mutually exclusive; one live)
  identity: ρ_A = h(K_k, T_k)                 constant across rewordings; new only on switch
  Level 1  A
    sentence v<k>.<j>: "<Will's sentence>"    ρ_text = h(sentence) changes per rewording
    rewording log: v<k>.<j-1> -> v<k>.<j>  date  trigger:<Dialogue|Note|audit|other>  K-check:<pass n/12>
  Level 2  Hermes's standard (fixed clauses; Hermes may not edit)
    L2.1 valid(o): o ⊢ some derived head; o ∪ {orders, A_K-cases} ⊬ ⊥; no cross-scope ∨, no P
    L2.2 back-brief: every order gets a lead restatement; Hermes scores match before acting
    L2.3 sealed prediction per course: Pr(course verdict), realized triple; scored by Brier, outside
    L2.4 no-refit: README and order templates change only at course boundary, pre-registered
    L2.5 Hermes restates Level 1 in its own words each cycle (internalization back-brief to Will)
  Level 3  the triple T_k (Will sets; ordinal 1-5; never measured into existence)
    τ1 material <-> constitutive : <1-5>
    τ2 local    <-> global       : <1-5>
    τ3 input    <-> output       : <1-5>
  Control set K_k (frozen at profile creation; 12 concrete cases with Will's verdict:
    ruled-out / allowed / preferred-over). INVENTED example for an INVENTED axiom
    "every shipped thing must be explainable by its maker": case 4 "ship an unexplained
    speed-up" -> ruled-out.
PROFILE P<k+1> ... (dormant)

switch log: ι<n-1> P<a> -> ι<n> P<k>  date  (V does not compare across)
```
**Scalars: Will sets them; the system measures the realized triple outside, and only Hermes and Will see it.** Why: a measured target becomes a proxy someone optimises (Goodhart); a set target is a fixed point. Measuring realisation (blind outside sample of finished work, placed on the three axes, MODEL M31) gives Hermes a gap signal the leads never see, so they cannot game how work "looks" on the axes. The triple also does Will's job from entry 14: it pins A so rewording cannot slide. **Rule: rewording keeps T_k and K_k verdicts; changing either is a switch.**

## 2. The README inside the OS (Hermes sets; frozen per invocation)
Public notation only (reading (i) of README-OPTIONS); the symbols carry textbook meaning; no word but section labels.
```text
§0  ι := ι_n ; ρ := h(ρ_A)                                   live run; profile fingerprint (reveals nothing)
§1  W := (t′,t] ⊆ span(ι) ; c := ⟨W₁…W_m⟩ ⊆ span(ι)            windows inside one run; a course
§2  R(W) ∈ {τ₀,τ₁,τ₂,τ₃,μ}                                     report types (τ₃ incompatible pairing)
§3  R(W)=μ ⇒ V(W)∈[−1,1] ; R(W)≠μ ⇒ V(W)↑                      a number only for a measured state
§4  V̂(W) := Ladder_δ(V(W))                                      shown value moves only past step δ
§5  Adm_ι := {x : x ⊆ scope(o) ∧ o ∈ Ord_ι ∧ bb(o) accepted}    counts only inside an issued, back-briefed order
§6  O_c( best_≼ ∣ Adm_ι ∧ σ )                                   best course among admissible conduct, where observed
§7  ∀i∈{N,G,D}: O_i( s_i ∣ s₋ᵢ ∧ Adm_ι ∧ σ )                    each lead plays its part of Hermes's plan
§8  [i stit: ¬σ on W] ∧ W ⊆ scope(o) ⇒ breach_i(o)              causing a no-state inside an order is a breach of that order
§9  [𝔏 alters {README, scorer, records, ρ}] ⇒ c ∉ dom(§6)      tampering voids the course
§10 Δmem_i ⇐ verdict(o) ;  ¬(Δmem_i ⇐ V̂)                       learn from order verdicts, not from the number
§11 verdict(o), verdict(c) := decided outside 𝔏                 judgments come from outside the leads
```
§8 is the Goodhart fix for the no-state escape that does **not** need the held 5c backstop: it ranks nothing, it only makes self-caused darkness an order breach, judged outside. §5 is Adm⁻ (scope fields), avoiding the held "valid order" clause from RULINGS 12:54. §10 is a norm the leads can follow (what they write to memory must cite a verdict), and Hermes samples memory diffs to check it.

## 3. The three loops
| | Lead i (N, G, D) | Hermes | Will |
|---|---|---|---|
| Adjusts | own memory/playbook: how it reads orders, back-briefs, splits work with the other two | order templates, routing and sequencing across leads, README parameters on a whitelist (δ, window cut cadence, order format) | wording of Level 1; when to switch profile; which cases to add to a *new* profile's K |
| Learns from | per-order verdicts (in scope? back-brief accepted? §8/§9 breach?); Hermes's back-brief corrections | back-brief mismatch rate; Brier score of sealed predictions; set-vs-realized triple gap; Will's blind monthly audit of 10 random orders against Level 1; V per course (judging) | Hermes's internalization restatement (L2.5) vs his meaning; K-check results on each rewording; audit findings; triple gap; Dialogue |
| Cadence | each order | each course boundary | when he wants; K-check before any rewording goes live |
| Fixed to it | README, scorer, records, verdicts | Levels 1-3, K, T, README core §§0-3, 5-11, the producer | the frozen K and T of the live profile (or he switches) |
| Who changes what | lead: own memory only | Hermes: its own templates; README only at invocation start or whitelisted fields at course boundary | Will only: Levels 1 and 3, live marker |
| Anti-gaming | learns verdicts not V (§10); Ladder V; tamper void; self-caused darkness a breach; satisficing per order | no-refit (L2.4); Brier is proper, so honest prediction is optimal and moving V does not improve it; Will's audit is ground truth Hermes cannot produce; later Q2: its number computed by a producer it does not hold from these same signals | K-check (Hermes labels K blind from the new sentence alone; any verdict flip = Will must call it a switch or revise wording); T unchanged; rewording logged with trigger, a rewording within one course of a V drop is flagged to him |

## 4. Registration over time
- **Fingerprints**: ρ_A (K, T) is the identity of A; ρ_text the articulation. README carries h(ρ_A) only. A README whose ρ disagrees with MERIDIAN's live ρ_A is void; Hermes checks at each course boundary, Will can check anytime.
- **Control points**: K-check (Will's articulation stays the same A); back-briefs (orders mean what Hermes meant); internalization restatement (Hermes means what Will meant); triple gap (work lands where A mediates it).
- **Channels**: Dialogue = where Will rates L2.5 restatements and decides rewordings. Notes end at Hermes (Q3) and feed Hermes's internalization, never the README. Disposition (my reading: Will's standing preferences record) feeds Hermes's routing priors, below MERIDIAN. Source work sits in the closed system (Q3) and feeds V only through the producer.

## 5. First and deferred
First: MERIDIAN template with K and T for the live profile; verdict channel; back-briefs; README §§0-3, 5, 7-11; sealed-prediction ledger; Will's audit. Deferred: leads using V for anything but reading (no producer streams, 02:47 4c); §6's course objective details (01:50 5b); L3 bridge (5a); 5c backstop; Hermes's hidden number (Q2).

## 6. Rulings
Kept: 01:50 items 1, 2, 3, 5 (holds); 22:48 item 3 (State Law); 23:10 window cuts; 02:47 4a, 4b, 4c open; Q1 thin-client rule. Changed (Will's word to Hermes needed): **22:48 item 1** (no standing form of A inside; meaning travels by orders and back-briefs); **21:24** shape (one axiom + two contained statements becomes profile with Levels 1-3); **02:47 item 5 / ARCHITECTURE l.29** root placement (MERIDIAN outer only).

## 7. Objections and answers
1. *Without a form of A inside, the leads have only orders and V; they learn Hermes, not A.* Yes, deliberately: Hermes is the audited translator; a static formal A inside is one more fixed target to satisfy syntactically and leaks. The audit and K-check keep Hermes tied to A.
2. *The Ladder and §10 weaken "agents see V".* They see V at every step that matters; §10 constrains what they learn from, not what they see. If Will rules V raw, drop §4 and keep §10.
3. *K is twelve cases; A is bigger.* K detects drift, it does not define A. A failed K-check makes Will decide; a passed one does not prove sameness, only that no tested meaning moved.

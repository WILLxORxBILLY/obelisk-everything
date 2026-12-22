# The OS README and the mandate, in formal notation

Advisor session 72eae556, 2026-10-10, about 16:15 CDT. All PROPOSED. Walls assumed.
Sources, read in full: swarm W2-08 (deontic stress test), W2-03 (README candidates), W2-04 (form of A); SCOPE-04 encodings (Will: "The encodings seem correct to me"); SYSTEM-BOUNDARY 21:24, 22:48 items 1, 3, 8, 23:10, 01:50 items 1-3 and 5.
Correction to W2-08: it cites the rise-versus-level choice as "02:47 item 8". The source is 22:48 item 8.
No input is named. A's sentence is not reproduced.

## Notation
| Symbol | Reading |
|---|---|
| O(p) | it ought to be that p |
| O(p ∣ q) | given q, it ought to be that p (dyadic, Hansson–Lewis) |
| [𝔏 stit: p] | the leads, jointly, see to it that p (STIT, Belnap–Horty) |
| O_i | an ought on lead i ∈ {N, G, D} (Noyce, Groves, Doriot) |
| ι | the live run (invocation): one live A |
| W = (t′, t] | a window; c = ⟨W₁…Wₙ⟩ a course of work |
| σ | a state is observed in the window (State Law) |
| R(W) | report type: τ_abs, τ_inop, τ_uns, τ_pair, μ (measured) |
| ≼ | "ranks no better than" |
| Adm_ι | conduct that carries out the orders currently issued under ι |
| A_K | the form of A as what A rules out (P13) |
| s = (s_N, s_G, s_D) | the joint plan fixed by Hermes's orders |

## 1. Candidate mandates
| Name | Formula | Verdict (W2-08 §2) |
|---|---|---|
| M-end | O(V = 1) | Reject. Ill-formed where V = 1 is unreachable (ought implies can); fails CTD, conflict, group |
| M-rise (Will 22:48 draft) | O[𝔏 stit: V ↑ 1] | The per-window reading is withdrawn (01:50 item 1). Course reading: second-order demand |
| M-delta | O[𝔏 stit: ΔV ≥ 0] | Reject. Leaves the no-state exit; conflicts with orders |
| M-level | O(V → 1), "as high as feasible" | Weak alone. Exit open; overrides orders; coordination gap |
| M-argmax | π* = argmax_π E[V ∣ π, K, X] | Weak alone. Same problems |
| **M-dom** | O_c(best_≼ ∣ Adm_ι ∧ σ) | **Survives** all seven tests, with residuals |
| M-sat | O_c(V_c ≥ q ∣ Adm_ι ∧ σ) | Survives, most robust. Changes the meaning away from "maximal progress" |

## 2. The paradoxes and what each forces
| Problem | What it is | What it forces |
|---|---|---|
| Contrary-to-duty (Chisholm) | "If you broke rule 1, then do Y" is inconsistent in SDL | Use dyadic O(·∣·). Put repair duties on Hermes (outside), never on the leads. The no-state exit is CTD-shaped: closing it needs a ranking of non-states (the 5c backstop, held) |
| Ross | O(p) ⊢ O(p ∨ q) | Order validity must use a strengthening test (§4). Keep the mandate's content atomic. The form of A is prohibition-only, so it is immune |
| Jørgensen | Norms lack truth values | Level 1 stays a pure norm (apex). Levels 2 and 3 and the course verdict are written as truth-apt breach propositions, which a checker decides |
| Free choice | P(a ∨ b) is read as P(a) ∧ P(b) | No permission operator anywhere. Freedoms only inside single orders, enumerated |
| Defeasibility and conflict | An order versus the mandate | Resolve by scope (the mandate ranks only within Adm), not by priority. Conflicts are reported upward |
| Group STIT | A group ought gives no individual ought | Conditional individual oughts O_i(s_i ∣ s₋ᵢ ∧ …); Hermes's orders fix s |
| Ought implies can | No maximum when V → 1 is never attained | Horty's limit form of "best". Objective verdict outside; epistemic guidance inside |

## 3. Inside the OS: README draft (formal; gloss on the right)
```text
§0  ι := ι_n ;  ρ := h(profile_ι)                          live run; fingerprint of the live profile
§1  W := (t′, t] ⊆ span(ι) ;  c := ⟨W₁,…,Wₙ⟩ ⊆ span(ι)       windows; a course
§2  R(W) ∈ {τ_abs, τ_inop, τ_uns, τ_pair, μ}                report types (τ_pair: contradictory pairing)
§3  R(W) = μ ⇒ V(W) ∈ [−1, 1] ;  R(W) ≠ μ ⇒ V(W) undefined   a number only for a measured state
§4  O_c( best_≼ ∣ Adm_ι ∧ σ )                              THE MANDATE: best course, among admissible conduct, where observed
      x ≼ y  ⇔  V_c(x) ≤ V_c(y)        (measured courses)
      best_≼ φ  ⇔  ∀K ∃K′ ≽ K ∀K″ ≽ K′ : K″ ⊨ φ            limit form: coherent when V = 1 is never reached
      [HELD 01:50 5c]  ∀x ∉ μ, ∀y ∈ μ : x ≺ y ;  τ_abs ∼ τ_inop ∼ τ_uns
§5  ∀ i ∈ {N, G, D} :  O_i( s_i ∣ s₋ᵢ ∧ Adm_ι ∧ σ )         each lead plays its part of the plan
§6  [𝔏 alters {README, scorer, records} on c]  ⇒  c ∉ dom(§4)   constitutive: tampering voids the course
§7  guidance_i := argmax E[V_c ∣ info_i] ;  verdict(c) := decided outside   bound only by what they can know
§8  learning target: compliance with §4–§6 as judged outside ; V_c added after the bridge ruling
```
Adm_ι is the formal version of "only work under a valid order counts". That clause overlaps RULINGS 12:54 content and is **HELD for Will**.
- Fallback without a validity predicate: Adm⁻_ι := conduct within the role and scope fields of the issued orders.
- Without any Adm, §4 becomes O_c(best_≼ ∣ σ), which fails the conflict test and invites gaming.

## 4. Inside the OS: the form of A, a separate file (keeps 22:48 item 1, V not beside A)
```text
§0  ι ; ρ_F := h(K_ι)
§1  Ω := 2^{p₁,…,pₙ} ;  p_j ⊑ κ_j                           atoms, each tied to a kind of system thing
§2  A_K := ⋀_{N ∈ min(Ω∖K)} ¬⋀N                             what A rules out (prohibitions only)
§3  Adm_ι ⊆ { h : h ⊨ A_K }                                 admissible conduct never breaks A_K
§4  realizes(A_K, A_ι) ∧ A_K ≠ A_ι                           a working copy of what A rules out, not A
```

## 5. Outside: levels 2 and 3 in MERIDIAN (formal)
```text
Level 2 (Hermes):
  valid(o) ⇔  ∃h ∈ out(G_ι, ctx) : o ⊢ h                   strengthening test: the order is at least as specific as a derived head
           ∧  o ∪ out(G_ι, ctx) ∪ {A_K} ⊬ ⊥                  consistent with what A rules out and with Will's cases
           ∧  o has no cross-scope ∨ and no P                no disjunction, no permission (Ross, free choice)
  O_H( fix s across N, G, D )                               Hermes's orders set the joint plan
  O_H( record(o) ∧ report(o) ∣ issued(o) ∧ ¬valid(o) )      contrary-to-duty repair, on Hermes only

Level 3 (leads), "Level 2 holds, and":
  ∀ i : O_i( s_i ∣ s₋ᵢ ∧ Adm_ι ∧ σ ) ∧ role_i
  role_D : review conduct only (whether Doriot carries the V duty: OPEN)
```

## 6. Formal forks for Will
1. Level form O(V → as high as feasible) or course-rise O[𝔏 stit: V ↑ over c]. 22:48 item 8: OPEN.
2. A scoped mandate (with Adm or Adm⁻) or an unscoped one.
3. The non-state ranking in §4: the 5c backstop, held.
4. Joint STIT [𝔏 stit: …] or conditional individual oughts O_i (§5).
5. The form-of-A file in or out (§4 file).
6. M-dom (best) or M-sat (good enough relative to a reference course).

Logics: dyadic deontic (Hansson–Lewis) with Horty's dominance ought for the mandate; STIT for agency; I/O logic for order validity; defeasible deontic (Governatori) where priorities are needed. SDL is rejected.

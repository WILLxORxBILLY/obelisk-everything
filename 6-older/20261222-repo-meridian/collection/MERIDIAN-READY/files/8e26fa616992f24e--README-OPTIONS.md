# The OS README: section-by-section options

Advisor session 72eae556, 2026-10-10, about 16:05 CDT. All PROPOSED. Walls assumed (WILL-WORDS entry 9).

Premises:
- Will, 14:34 (a position, not a ruling): Hermes sets the README inside the OS. It carries the optimization function and V, with no human text. The leads take it as given, and their self-learning is tied to abiding by it.
- Invariants (entry 7): Will determines A in sentence form; the OS agents see V.
- MERIDIAN holds the A profiles and which one is live (entry 11).

Sources, read in full: W2-03 (three README candidates), W2-04, W1-09, FINAL-SYNTHESIS, SYSTEM-BOUNDARY 22:48 items 1-4, 23:10, 01:50 items 1-5, 02:47 item 4.

## Building blocks

| § | Block | What it does for the leads | Options | Record ties |
|---|---|---|---|---|
| 1 | Which run is live | Tells them when history resets (a switch of A) | (a) run number only; (b) run number plus a fingerprint of the live profile; (c) nothing | Switch = new invocation (M1; 23:10 refinement 1). A fingerprint registers the README to MERIDIAN without revealing it (W1-08, W1-09) |
| 2 | Windows and states | Tells them when a number exists | (a) bare codes for the report types; (b) the State Law's conditions over unnamed symbols | 22:48 item 3, RULED. (b) shows V is a product of two parts with a gate, which invites pushing the cheap part (W2-03 §1.4). Whether L2/L3 appear is OPEN (02:47 4c). An incompatible-pairing code is missing from every design (FINAL-SYNTHESIS rec 9) |
| 3 | V | The number itself | (a) every measured window at full precision; (b) rounded; (c) course-level only | Agents see V (invariant). No number where there is no state (22:48 item 4b). A finer, more frequent V lets the leads learn more about what V tracks (W2-06) |
| 4 | The duty (the optimization function) | What they must do with V | (a) "as high as feasible" over a course of work, measured windows only; (b) the same plus an empty marked slot for the course objective; (c) a filled objective | Course, not window (01:50 item 1, RULED). Applies only where a state is observed (01:50 item 3, RULED). The objective and the scoring rule are on hold (01:50 item 5), so (c) is not available yet. An empty slot gets read as "maximize" (W2-03 §1.4) |
| 5 | Who the duty is on | Joint or each lead | (a) the leads jointly; (b) each lead, by role; (c) joint, with role clauses | The test is on joint choices (01:50 item 2, RULED). Group "ought" logic has known problems (W1-03, W2-08) |
| 6 | The no-state escape | Stops "go dark when V is falling" | (a) flag the gap only; (b) every no-state ranks below every real score; (c) a backstop for disengagement | The backstop is OPEN and on hold (01:50 item 5c). (b) is one of the two clean fixes (PLAIN-GROUNDING §3) |
| 7 | Tampering | Interfering with the README, the scorer or the records voids the course | (a) include, with a named predicate; (b) include, with an opaque symbol (unusable); (c) omit and rely on the walls | Observation is out of the agents' reach (01:50 item 2). The name is English, so it raises the no-human-text question |
| 8 | Limits on what counts | Narrows which moves can earn V | (a) none; (b) a separate file of what A rules out, in code letters; (c) a fixed order format: role, scope, coded clause, back-brief | (b) keeps 22:48 item 1 (form of A in its own file). (c) is the most consistently followed (W1-05). "Only work under a valid order counts" overlaps RULINGS 12:54 content and is held (W3-06). Skalse 2022: restricted moves are necessary for an ungameable score, not sufficient |
| 9 | What their learning aims at | Will's "self-learning tied to abiding" | (a) abiding by §§4-8 (verdicts from outside); (b) V over courses; (c) (a) first, then (b) once the scoring rule is chosen | Learning on V alone is the most gameable setup (W1-04, W1-07). Verdicts must come from outside the leads (01:50 item 2) |
| 10 | Why it is taken as given | Authority | (a) every order cites the README's fingerprint; (b) the scorer applies it, not the leads | An agent does not treat a file as binding just because of where it sits (IHEval, via W1-05) |

## "No human text" (Will 14:34), three readings
- (i) **Public notation only.** Logic and maths symbols carry their textbook meaning, so the leads will understand the duty. W2-03 a-min is written this way.
- (ii) **Public notation plus a small controlled set of generic words** (role, scope, course). These read most reliably.
- (iii) **Pure opaque symbols.** Unreadable. Nothing orients the leads except V.

## Formal skeleton (W2-03 a-min with §6/§8 options; INVENTED values; no input named)

```text
§1  reg   ι = ι₇ ; ρ = <fingerprint of live profile>
§2  W ≔ (t′, t] ⊂ span(ι) ;  R(W) ∈ {τ₀, τ₁, τ₂, τ₃, μ}        τ₃: incompatible pairing
§3  R(W) = μ ⇒ V(W) ∈ [−1, 1] ;  R(W) ≠ μ ⇒ V(W) undefined
§4  c ≔ ⟨W₁…Wₙ⟩ ⊂ span(ι) ;  O_c[𝔏 stit : V as high as feasible over c] on {W ∈ c : R(W)=μ}
§5  𝔏 = {λ_N, λ_G, λ_D} jointly
§6  [option b] ∀ W ∉ μ, ∀ W′ ∈ μ : W ≺ W′
§7  𝔏 tampers(σ) ⇒ c ∉ dom(§4)
§8  [option c] ω ≔ ⟨id, ι, ρ, λ, Σ, δ, κ, c⟩ ; bb(ω) before acting
§9  learning target: §4–§8 as judged outside ; then V over c
```

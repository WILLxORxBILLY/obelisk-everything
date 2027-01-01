/-
AuditMidnight.lean -- audit of Link.lean (round 56) against `closure/midnight/MIDNIGHT-FOUNDATION.md`. Lean 4.15.0, core only. No `sorry`. Imports Link.
A history: what crossed, in order, and for each question one bit: was it new to B, or did B force it already? So this is the reply of W2, for every send, and also each send of B (B forces what it sends).
1. `even_with_replies`  whatever has crossed and whatever was replied: some other side, for whom all replies are just the same, forces everything now. So with W2 too A is never sure that a send is productive. W2 takes away the demand, and does not meet it.
2. `first_is_never_sure` the case of no history: so a known order rule alone does not start a play in which each send must be certified.
3. `any_cover`           labels of any kind: if every partner is covered by a label with one act that is right for all it covers, then the acts alone ("send t", "stop") cover as well, and there are no more of them than labels. So no other labels do better.
-/
import Link
namespace AuditMidnight
open Link
variable {X Q : Type} (ask : Q → X → Bool)
/-- what is left of U after these have crossed with the answers of x0 -/
def after (x0 : X) : (X → Prop) → List (Q × Bool) → X → Prop
  | U, [] => U
  | U, (q, _) :: l => after x0 (fun x => U x ∧ ask q x = ask q x0) l
/-- the replies are true of U: "new" just if U did not force it -/
def Said (x0 : X) : (X → Prop) → List (Q × Bool) → Prop
  | _, [] => True
  | U, (q, new) :: l => (new = true ↔ ¬ Forces ask U q) ∧ Said x0 (fun x => U x ∧ ask q x = ask q x0) l
theorem after_is (x0 : X) : ∀ (l : List (Q × Bool)) (U : X → Prop) (x : X), after ask x0 U l x ↔ U x ∧ ∀ e, e ∈ l → ask e.1 x = ask e.1 x0
  | [], _, _ => ⟨fun h => ⟨h, fun _ m => nomatch m⟩, fun h => h.1⟩
  | (q, b) :: l, U, x => by
    show after ask x0 _ l x ↔ _
    rw [after_is x0 l]
    constructor
    · rintro ⟨⟨u, a⟩, k⟩; exact ⟨u, fun e m => (List.mem_cons.1 m).elim (fun h => by rw [h]; exact a) (k e)⟩
    · rintro ⟨u, k⟩; exact ⟨⟨u, k (q, b) (List.mem_cons_self _ _)⟩, fun e m => k e (List.mem_cons_of_mem _ m)⟩
/-- only what is said of who is there matters -/
theorem said_of (x0 : X) : ∀ (l : List (Q × Bool)) (U W : X → Prop), U x0 → W x0 → (∀ x, W x → U x) → (∀ x, U x → (∃ e, e ∈ l ∧ ask e.1 x ≠ ask e.1 x0) → W x) → Said ask x0 U l → Said ask x0 W l
  | [], _, _, _, _, _, _, _ => trivial
  | (q, b) :: l, U, W, u0, w0, sub, dead, s => by
    have same : Forces ask U q ↔ Forces ask W q := by
      constructor
      · rintro ⟨v, f⟩; exact ⟨v, fun x w => f x (sub x w)⟩
      · rintro ⟨v, f⟩; refine ⟨v, fun x u => ?_⟩
        rcases Classical.em (ask q x = ask q x0) with a | a
        · rw [a]; exact f x0 w0
        · exact f x (dead x u ⟨(q, b), List.mem_cons_self _ _, a⟩)
    refine ⟨s.1.trans (not_congr same), said_of x0 l _ _ ⟨u0, rfl⟩ ⟨w0, rfl⟩ (fun x w => ⟨sub x w.1, w.2⟩) (fun x u ⟨e, m, n⟩ => ⟨dead x u.1 ⟨e, List.mem_cons_of_mem _ m, n⟩, u.2⟩) s.2⟩
/-- **With every reply told, still never sure.** x0: a case both hold open. -/
theorem even_with_replies {x0 : X} {B : X → Prop} (b0 : B x0) (l : List (Q × Bool)) (s : Said ask x0 B l) : ∃ B' : X → Prop, B' x0 ∧ Said ask x0 B' l ∧ ∀ q, Forces ask (after ask x0 B' l) q := by
  refine ⟨fun x => x = x0 ∨ (B x ∧ ∃ e, e ∈ l ∧ ask e.1 x ≠ ask e.1 x0), .inl rfl, said_of ask x0 l B _ b0 (.inl rfl) (fun x h => h.elim (fun e => by rw [e]; exact b0) fun h => h.1) (fun x u d => .inr ⟨u, d⟩) s, fun q => ⟨ask q x0, fun x h => ?_⟩⟩
  obtain ⟨u, k⟩ := (after_is ask x0 l _ x).1 h
  rcases u with u | ⟨_, e, m, n⟩
  · rw [u]
  · exact absurd (k e m) n
theorem first_is_never_sure {A : X → Prop} (ne : ∃ x, A x) : ∃ B, Partner ask A (fun _ => False) B ∧ ∀ q, Forces ask B q := never_sure ask ne
/-- **No other labels do better.** Fam: the partners. right c B: the act c is right for B. cover: what each label covers; act: one act that is right for all of it. -/
theorem any_cover {P Act : Type} {Fam : P → Prop} {right : Act → P → Prop} {k : Nat} (cover : Fin k → P → Prop) (act : Fin k → Act) (ok : ∀ i B, Fam B → cover i B → right (act i) B) (all : ∀ B, Fam B → ∃ i, cover i B) : ∀ B, Fam B → ∃ i, right (act i) B := fun B m => by
  obtain ⟨i, c⟩ := all B m; exact ⟨i, ok i B m c⟩
end AuditMidnight
#print axioms AuditMidnight.even_with_replies
#print axioms AuditMidnight.first_is_never_sure
#print axioms AuditMidnight.any_cover

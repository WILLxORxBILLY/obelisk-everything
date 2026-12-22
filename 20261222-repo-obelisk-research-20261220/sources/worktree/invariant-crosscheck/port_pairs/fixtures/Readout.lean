import Collective
open Return Closure
namespace Collective
variable {I : Type} (B : I → I → Bool) (y : I)
abbrev Rival := {S : I → Prop // (∀ z, S z → B z ≠ B y) ∧ ∃ z, S z}
def row : Option (Rival B y) → I → Prop
 | none => edge B y
 | some S => common (edge B) S.val
def panel (P : I → Prop) (w : Option (Rival B y)) (t : I) := P t ∧ row B y w t
def recovers (P : I → Prop) :=
  ∃ f : {r // ∃ w, panel B y P w = r} → Bool,
    ∀ w, f ⟨panel B y P w,w,rfl⟩ = Option.isSome w

theorem separation (P : I → Prop) :
    recovers B y P ↔ ∀ S : Rival B y, ¬ ∀ t, P t →
      (common (edge B) S.val t ↔ B y t = true) := by
  rw [recovers,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h S e
    have eq : panel B y P (some S) = panel B y P none := by
      funext t
      exact propext ⟨fun k => ⟨k.1,(e t k.1).mp k.2⟩,fun k => ⟨k.1,(e t k.1).mpr k.2⟩⟩
    exact Bool.false_ne_true (h _ _ eq).symm
  · intro h
    have n (S : Rival B y) (e : panel B y P (some S) = panel B y P none) : False := by
      apply h S
      intro t p
      have k := congrFun e t
      exact ⟨fun g => (show panel B y P none t from k.mp ⟨p,g⟩).2,
        fun g => (show panel B y P (some S) t from k.mpr ⟨p,g⟩).2⟩
    rintro (_|S) (_|T) e
    · rfl
    · exact (n T e.symm).elim
    · exact (n S e).elim
    · rfl

theorem recoverTest (s : ∀ a b, B a b = B b a) (d : ∀ a, B a a = false) :
    Outside.Closed B ↔ ∀ x y, B x y = true →
      (¬ recovers B y (fun t => B x t = false)) ∧
      ∀ u, B x u = true → recovers B y (fun t => B x t = false ∨ t = u) := by
  rw [iffTest B s d]
  simp only [separation]
  constructor
  · intro h x z p
    obtain ⟨⟨S,m,a⟩,r⟩ := h x z p
    exact ⟨fun k => k ⟨S,m.1,a⟩ m.2,fun u f T n =>
      r _ ⟨T.property.1,fun t l => n t (.inl l)⟩ T.property.2 u f (n u (.inr rfl))⟩
  · intro h x z p
    obtain ⟨a,r⟩ := h x z p
    constructor
    · apply Classical.byContradiction
      intro n
      exact a fun S k => n ⟨S.val,⟨S.property.1,k⟩,S.property.2⟩
    · intro S m b u f e
      apply r u f ⟨S,m.1,b⟩
      rintro t (l|l)
      · exact m.2 t l
      · subst t; exact e
end Collective
#print axioms Collective.recoverTest

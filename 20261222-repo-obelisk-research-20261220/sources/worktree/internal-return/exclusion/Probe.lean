import Obelisk.Recovery

namespace Exclusion
variable {X Y : Type}

-- Erasing the whole decision record is harmless exactly when it factors
-- through the retained record on the admissible states.
theorem rebuild {State Record Answer : Type}
    (obs : State → Record) (answer : State → Answer) :
    (∃ decode : {r // ∃ s, obs s = r} → Answer, ∀ s, decode ⟨obs s,s,rfl⟩ = answer s) ↔
    (∀ a b, obs a = obs b → answer a = answer b) :=
  Obelisk.recovery_iff_constant_on_fibres obs answer

theorem collision (m : X → Y) (goal : X → Bool) {a b : X}
    (eq : m a = m b) (diff : goal a ≠ goal b) :
    ¬ ∃ decideMark : Y → Bool, ∀ x, decideMark (m x) = goal x := by
  rintro ⟨d,hd⟩
  exact diff (by rw [← hd, ← hd b, eq])

theorem threeRoutes (hit : X → Y → Prop) (a b c : Y)
    (different : a ≠ b) (other : a ≠ c) (last : b ≠ c)
    (unique : ∀ x i j, hit x i → hit x j → i = j) :
    ∀ x, ∃ i j, i ≠ j ∧ ¬hit x i ∧ ¬hit x j := by
  intro x
  by_cases ha : hit x a
  · exact ⟨b,c,last,fun hb => different (unique x a b ha hb),fun hc => other (unique x a c ha hc)⟩
  by_cases hb : hit x b
  · exact ⟨a,c,other,ha,fun hc => last (unique x b c hb hc)⟩
  exact ⟨a,b,different,ha,hb⟩

theorem twoFail (routes hit : Y → Prop) (a b : Y)
    (only : ∀ y, routes y → y = a ∨ y = b) (erase : hit a) :
    ¬ ∃ i j, i ≠ j ∧ routes i ∧ routes j ∧ ¬hit i ∧ ¬hit j := by
  rintro ⟨i,j,h,hi,hj,si,sj⟩
  have ib : i = b := (only i hi).resolve_left (fun e => si (e.symm ▸ erase))
  have jb : j = b := (only j hj).resolve_left (fun e => sj (e.symm ▸ erase))
  exact h (ib.trans jb.symm)
end Exclusion
#print axioms Exclusion.rebuild
#print axioms Exclusion.collision
#print axioms Exclusion.threeRoutes
#print axioms Exclusion.twoFail

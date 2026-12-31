import Split
set_option autoImplicit false
namespace Patch
open Split
set_option maxRecDepth 6000
set_option maxHeartbeats 2000000

def q (a x : P) := reading a x 3 12
def roots : List P := [1,2,4,8,16,32,63]
theorem localPass : ∀ a, triple a → roots.all (fun i => !(q a i)) = true := by decide
theorem globalFail : ∀ a, triple a → (q a 7 || q a 21) = true := by decide

-- A common selector determines the seven signs. Requiring all seven
-- is one parity. No condition on only six or fewer can reject.
def accepts (b : P) (v : Bool) : Prop :=
  ∃ h : P, h = b ∧ par h = v
theorem sign (b : P) (v : Bool) : accepts b v ↔ par b = v := by
  simp [accepts]
theorem miss (b : P) (v : Bool) (i : Fin 6) :
    ∃ h : P, par h = v ∧ (h = b ∨ h = b ^^^ (1 <<< i.val)) := by
  have h : ∀ a : P, ∀ j : Fin 6, par (a ^^^ (1 <<< j.val)) = !(par a) := by decide
  cases e : par b <;> cases v
  · exact ⟨b,e,Or.inl rfl⟩
  · exact ⟨_,by rw [h b i,e];rfl,Or.inr rfl⟩
  · exact ⟨_,by rw [h b i,e];rfl,Or.inr rfl⟩
  · exact ⟨b,e,Or.inl rfl⟩

#print axioms localPass
#print axioms globalFail
#print axioms sign
#print axioms miss
end Patch

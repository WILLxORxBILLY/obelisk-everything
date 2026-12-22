import Far
namespace Physical.Far
open ChangeQuestion Return
set_option autoImplicit false

def detectsOrder (n : Nat) (w : Word) :=
  paired (machine n) (zero n) (combine edge) [1,0] w ≠
  paired (machine n) (zero n) (combine edge) [2] w

theorem location (n : Nat) (w : Word) :
    detectsOrder n w ↔ (go (machine n) (zero n) w).2.val = 2*n+2 := by
  let t := go (machine n) (zero n) w
  have e : go (machine n) (zero n) [1,0] = (some 2,⟨1,by omega⟩) := by
    change (some 2,shift 0 (⟨0,_⟩ : Level n)) = _
    simp [shift,show 1 < 2*n+3 by omega]
  have y : go (machine n) (zero n) [2] = (some 2,⟨0,by omega⟩) := rfl
  unfold detectsOrder paired
  rw [e,y]
  change xor (B (some 2) t.1) (decide (1+t.2.val = 2*n+3)) ≠
    xor (B (some 2) t.1) (decide (0+t.2.val = 2*n+3)) ↔ t.2.val = 2*n+2
  have z : 0+t.2.val ≠ 2*n+3 := by omega
  rw [decide_eq_false z]
  cases B (some 2) t.1 <;> simp <;> omega

theorem distance (n : Nat) : (∃ w, detectsOrder n w) ∧
    ∀ w, detectsOrder n w → 2*n+2 ≤ w.length := by
  constructor
  · obtain ⟨w,e⟩ := climb (⟨2*n+2,by omega⟩ : Level n)
    exact ⟨w,(location n w).mpr (by rw [e])⟩
  · intro w h
    have eq := (location n w).mp h
    have b := (path (zero n) w).2
    have z : (zero n).2.val = 0 := rfl
    omega

end Physical.Far
#print axioms Physical.Far.location
#print axioms Physical.Far.distance

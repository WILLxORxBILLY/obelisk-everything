import Outlet
namespace Removal
noncomputable section
variable {S E Y B : Type}
abbrev Arr (S : Type) := S → S → ℂ

def mark [DecidableEq B] (f : S → B) (a : Arr S) : Arr S :=
  fun s t => if f s = f t then a s t else 0

def erase [DecidableEq S] (a : Arr S) : Arr S := mark id a

/-- The overlap kernel of the outlet states, in surviving word coordinates. -/
def act (G a : Arr S) : Arr S := fun s t => G s t * a s t

theorem oneTest [DecidableEq S] (G : Arr S) (a : Arr S) (nz : ∀ s t, a s t ≠ 0) :
    act G a = erase a ↔ ∀ b, act G b = erase b := by
  refine ⟨?_, fun h => h a⟩
  intro h b
  funext s t
  have e := congrFun (congrFun h s) t
  simp only [act,erase,mark,id_eq] at e ⊢
  split_ifs at e ⊢ with eq
  · have g := mul_right_cancel₀ (nz s t) (e.trans (one_mul (a s t)).symm)
    rw [g,one_mul]
  · rw [(mul_eq_zero.mp e).resolve_right (nz s t),zero_mul]

theorem outletCriterion [DecidableEq S] {G : Arr S} (diag : ∀ s, G s s = 1) :
    (∀ a, act G a = erase a) ↔ ∀ s t, s ≠ t → G s t = 0 := by
  constructor
  · intro h s t ne
    have e := congrFun (congrFun (h (fun _ _ => 1)) s) t
    simpa [act,erase,mark,ne] using e
  · intro h a
    funext s t
    by_cases e : s = t
    · subst t; simp [act,erase,mark,diag]
    · simp [act,erase,mark,e,h _ _ e]

/-- V y e s is the amplitude from word s to arbitrary survivor y and outlet e.
No product form and no assumption about the survivor's state. -/
def reduced [Fintype S] [Fintype E] (V : Y → E → S → ℂ) (a : Arr S) : Arr Y :=
  fun y z => ∑ s, ∑ t, ∑ e, V y e s * a s t * star (V z e t)

theorem exported [Fintype S] [Fintype E] [DecidableEq B]
    (f : S → B) (readout : E → B) (V : Y → E → S → ℂ)
    (sharp : ∀ y e s, V y e s ≠ 0 → readout e = f s) (a : Arr S) :
    reduced V a = reduced V (mark f a) := by
  funext y z
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro t _
  apply Finset.sum_congr rfl
  intro e _
  by_cases h : f s = f t
  · simp [mark,h]
  by_cases l : V y e s = 0
  · simp [l]
  have r : V z e t = 0 := by
    by_contra v
    exact h ((sharp y e s l).symm.trans (sharp z e t v))
  simp [r]

/-- A record at the first differing leg suffices. The product represents
outlets released without reuse, with definite inputs kept calibrated. -/
theorem separateLegs {I : Type} [Fintype I] [DecidableEq (I → Bool)]
    (g : I → Arr (I → Bool)) (unit : ∀ i s, g i s s = 1)
    (distinct : ∀ i s t, s i ≠ t i → g i s t = 0) :
    ∀ a, act (fun s t => ∏ i, g i s t) a = erase a := by
  apply (outletCriterion (G := fun s t => ∏ i, g i s t) (by simp [unit])).mpr
  intro s t ne
  obtain ⟨i,hi⟩ : ∃ i, s i ≠ t i := by
    by_contra! h
    exact ne (funext h)
  exact Finset.prod_eq_zero (Finset.mem_univ i) (distinct i s t hi)

#print axioms oneTest
#print axioms outletCriterion
#print axioms exported
#print axioms separateLegs
end
end Removal

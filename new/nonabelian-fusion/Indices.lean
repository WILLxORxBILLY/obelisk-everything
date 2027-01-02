import Indicial
/- Local indicial intersection of the two null equations at a finite site.
No bit alphabet and no reality hypothesis on the candidate exponents. -/
set_option autoImplicit false
noncomputable section
namespace Indices
variable {K : Type} [Field K] [CharZero K]
def second (a e : K) := e^2-3*e+2-2*a
def third (a e : K) := 2*(e*(a-e+4)+2*(a-1)-e)
def allowed (a b : K) : Prop :=
  (a = 0 ∧ b = 0) ∨ (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0)
omit [CharZero K] in
theorem eliminate (a e : K) :
    third a e + (e+2)*second a e = e*(e-1)*(e-2) := by
  unfold third second
  ring

theorem localEq (a b : K) :
    second a (1+b-a) = 0 ∧ third a (1+b-a) = 0 ↔ allowed a b := by
  constructor
  · rintro ⟨s,t⟩
    have h := eliminate a (1+b-a)
    rw [s,t,mul_zero,add_zero,eq_comm] at h
    unfold allowed
    unfold second at s
    simp only [mul_eq_zero] at h
    rcases h with (h|h)|h
    · right; right; constructor <;> grind
    · left; constructor <;> grind
    · right; left; constructor <;> grind
  · rintro (⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩) <;> norm_num [second,third]

theorem chain (a : ℕ → K) (d : ℕ) :
    (∀ i ≤ d, second (a i) (1+a (i+1)-a i) = 0 ∧
      third (a i) (1+a (i+1)-a i) = 0) ↔
    ∀ i ≤ d, allowed (a i) (a (i+1)) := by
  simp only [localEq]

theorem extra :
    second (1:ℚ) (1+3-1) = 0 ∧ third (1:ℚ) (1+3-1) ≠ 0 ∧
    second (3:ℚ) (1+1-3) = 0 ∧ third (3:ℚ) (1+1-3) ≠ 0 := by
  norm_num [second,third]

#print axioms eliminate
#print axioms localEq
#print axioms chain
#print axioms extra
end Indices

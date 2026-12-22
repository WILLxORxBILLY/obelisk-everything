import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

noncomputable section
open scoped Real

abbrev KW2 := ℝ × ℝ

def D : KW2 := (Real.sqrt 2, -Real.sqrt 2)

def Pplus : KW2 := (1 / 2, 1 / 2) + (1 / (2 * Real.sqrt 2)) • D

def Pminus : KW2 := (1 / 2, 1 / 2) - (1 / (2 * Real.sqrt 2)) • D

theorem sqrt2_sq : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)

theorem sqrt2_ne : Real.sqrt 2 ≠ 0 := by positivity

theorem Pplus_eq : Pplus = (1, 0) := by
  ext <;> simp [Pplus, D] <;> field_simp [sqrt2_ne] <;> ring

theorem Pminus_eq : Pminus = (0, 1) := by
  ext <;> simp [Pminus, D] <;> field_simp [sqrt2_ne] <;> ring

theorem Pplus_sq : Pplus * Pplus = Pplus := by
  rw [Pplus_eq]; simp

theorem Pminus_sq : Pminus * Pminus = Pminus := by
  rw [Pminus_eq]; simp

theorem Pplus_mul_Pminus : Pplus * Pminus = 0 := by
  rw [Pplus_eq, Pminus_eq]; simp

theorem Pplus_add_Pminus : Pplus + Pminus = 1 := by
  rw [Pplus_eq, Pminus_eq]; simp

theorem D_sq : D * D = 2 := by
  ext <;> simp [D]

theorem eta_eq_one {η : KW2} (hηD : η * D = D) : η = 1 := by
  have h1 : η.1 * Real.sqrt 2 = Real.sqrt 2 := by
    simpa [D] using congrArg Prod.fst hηD
  have h2 : η.2 * (-Real.sqrt 2) = -Real.sqrt 2 := by
    simpa [D] using congrArg Prod.snd hηD
  have h1' : η.1 = 1 := by
    field_simp [sqrt2_ne] at h1
    linarith
  have h2' : η.2 = 1 := by
    field_simp [sqrt2_ne] at h2
    linarith
  ext <;> assumption

theorem no_off_diagonal (x : KW2) : x * Pplus ≠ Pminus := by
  rw [Pplus_eq, Pminus_eq]
  rintro h
  have h2 := congrArg Prod.snd h
  simp at h2

theorem idempotent_splits (x y : KW2)
    (hx : x * x = x) (hy : y * y = y) (hxy : x * y = 0)
    (hsum : x + y = 1) :
    (x = (1, 0) ∧ y = (0, 1)) ∨
    (x = (0, 1) ∧ y = (1, 0)) ∨
    (x = (0, 0) ∧ y = (1, 1)) ∨
    (x = (1, 1) ∧ y = (0, 0)) := by
  rcases x with ⟨a, b⟩
  rcases y with ⟨c, d⟩
  simp at hx hy hxy hsum
  have ha : a = 0 ∨ a = 1 := by
    have : a * (a - 1) = 0 := by nlinarith [hx.1]
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  have hb : b = 0 ∨ b = 1 := by
    have : b * (b - 1) = 0 := by nlinarith [hx.2]
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  have hc : c = 0 ∨ c = 1 := by
    have : c * (c - 1) = 0 := by nlinarith [hy.1]
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  have hd : d = 0 ∨ d = 1 := by
    have : d * (d - 1) = 0 := by nlinarith [hy.2]
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl h
    · exact Or.inr (sub_eq_zero.mp h)
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;>
    rcases hc with rfl | rfl <;> rcases hd with rfl | rfl <;> simp at hsum hxy ⊢

#print axioms Pplus_sq
#print axioms Pminus_sq
#print axioms Pplus_mul_Pminus
#print axioms Pplus_add_Pminus
#print axioms D_sq
#print axioms eta_eq_one
#print axioms no_off_diagonal
#print axioms idempotent_splits

end
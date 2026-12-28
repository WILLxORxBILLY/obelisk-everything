import Ceiling
open Finset
noncomputable section
namespace Cube.Front
variable {I : Type} [DecidableEq I] [Fintype I]
abbrev Table (I : Type) := Finset I → I → ℝ

def run (W : Table I) (f : Finset I → ℝ) : ℕ → Finset I → ℝ
  | 0,S => f S
  | n+1,S => ∑ i, W S i * run W f n (if i ∈ S then S.erase i else insert i S)

def sgn (x : ℝ) := if 0 ≤ x then (1:ℝ) else -1
lemma unit (x : ℝ) : |sgn x|=1 := by unfold sgn; split <;> simp
lemma recover (x : ℝ) : x*sgn x=|x| := by
  unfold sgn
  split_ifs with a
  · simp [abs_of_nonneg a]
  · simp [abs_of_neg (not_le.mp a)]

variable (G : Finset I → Prop) [DecidablePred G] (W : Table I)
def phase (S : Finset I) := ∏ i ∈ S, sgn (W ∅ i)
def terminal (k : ℕ) (S : Finset I) := if S.card=k ∧ G S then phase W S else 0
omit [DecidableEq I] [Fintype I] in
lemma terminalBound (k : ℕ) (S : Finset I) : |terminal G W k S| ≤ 1 := by
  unfold terminal
  split
  · simp [phase,abs_prod,unit]
  · simp

lemma vanish (down : ∀ A B, A ⊆ B → G B → G A) (k n : ℕ) (S : Finset I)
    (nearby : S.card+n ≤ k) (bad : S.card+n < k ∨ ¬G S) : run W (terminal G W k) n S = 0 := by
  induction n generalizing S with
  | zero =>
    rw [run,terminal,ite_eq_right]
    rintro ⟨e,h⟩
    rcases bad with a|a
    · omega
    · contradiction
  | succ n ih =>
    rw [run]
    refine sum_eq_zero fun i _ => mul_eq_zero_of_right _ ?_
    split_ifs with t
    · apply ih
      · rw [card_erase_of_mem t]; omega
      · left; rw [card_erase_of_mem t]; omega
    · apply ih
      · rw [card_insert_of_notMem t]; omega
      · rcases bad with a|a
        · left; rw [card_insert_of_notMem t]; omega
        · exact Or.inr (fun h => a (down S _ (subset_insert ..) h))

def ready (G : Finset I → Prop) [DecidablePred G] (S : Finset I) :=
  univ.filter fun i => i ∉ S ∧ G (insert i S)

theorem outward (down : ∀ A B, A ⊆ B → G B → G A)
    (locality : ∀ S i, i ∉ S → G (insert i S) → W S i = W ∅ i)
    (k : ℕ) (a : ℝ) (ha : 0 ≤ a)
    (budget : ∀ S : Finset I, S.card < k → G S → a ≤ ∑ i ∈ ready G S, |W ∅ i|)
    (n : ℕ) (S : Finset I) (size : S.card+n=k) (g : G S) :
    a^n ≤ phase W S * run W (terminal G W k) n S := by
  induction n generalizing S with
  | zero =>
    rw [run,terminal,ite_eq_left ⟨by omega,g⟩,pow_zero]
    have z : |phase W S|=1 := by simp [phase,abs_prod,unit]
    rw [← sq,← sq_abs,z,one_pow]
  | succ n ih =>
    rw [run,mul_sum,pow_succ]
    refine (mul_le_mul_of_nonneg_left (budget S (by omega) g) (pow_nonneg ha n)).trans ?_
    rw [mul_sum,ready,sum_filter]
    refine sum_le_sum fun i _ => ?_
    by_cases m : i ∈ S
    · rw [ite_eq_right (fun h => h.1 m),ite_eq_left m,
        vanish G W down k n _ (by rw [card_erase_of_mem m]; omega)
          (Or.inl (by rw [card_erase_of_mem m]; omega)),mul_zero,mul_zero]
    rw [ite_eq_right m]
    by_cases b : G (insert i S)
    · rw [ite_eq_left ⟨m,b⟩,locality _ _ m b]
      have h := mul_le_mul_of_nonneg_right
        (ih (insert i S) (by rw [card_insert_of_notMem m]; omega) b) (abs_nonneg (W ∅ i))
      have eq : phase W (insert i S) = sgn (W ∅ i)*phase W S := prod_insert m
      rw [eq] at h
      have sqs : (sgn (W ∅ i))^2=1 := by rw [← sq_abs,unit,one_pow]
      refine h.trans (le_of_eq ?_)
      rw [← recover]
      linear_combination phase W S * W ∅ i * run W (terminal G W k) n (insert i S) * sqs
    · rw [ite_eq_right (fun h => b h.2),vanish G W down k n _
        (by rw [card_insert_of_notMem m]; omega) (Or.inr b),mul_zero,mul_zero]

theorem certificate (empty : G ∅) (down : ∀ A B, A ⊆ B → G B → G A)
    (locality : ∀ S i, i ∉ S → G (insert i S) → W S i = W ∅ i)
    (k : ℕ) (a : ℝ) (ha : 0 ≤ a)
    (budget : ∀ S : Finset I, S.card < k → G S → a ≤ ∑ i ∈ ready G S, |W ∅ i|) :
    ∃ f : Finset I → ℝ, (∀ S, |f S| ≤ 1) ∧ a^k ≤ run W f k ∅ := by
  refine ⟨_,terminalBound G W k,?_⟩
  simpa [phase] using outward G W down locality k a ha budget k ∅ (by simp) empty
end Cube.Front

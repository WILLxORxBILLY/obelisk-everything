import Mathlib

/-! Count first. No probability measure on the words is used.
The first factor counts words over a+b different symbols classified by
how many positions were occupied by a member of the first class. -/
namespace OthernessCount
open Finset Real

def term (a b i : ℕ) := a^i * b^(a+b-i) * (a+b).choose i

theorem step (a b i : ℕ) (h : i < a+b) :
    term a b (i+1) * ((i+1)*b) = term a b i * ((a+b-i)*a) := by
  unfold term
  rw [show a+b-i = a+b-(i+1)+1 by omega, pow_succ b, pow_succ a]
  have c := Nat.choose_succ_right_eq (a+b) i
  rw [show a+b-i = a+b-(i+1)+1 by omega] at c
  linear_combination (norm := ring) a^i * b^(a+b-(i+1)) * a * b * c

theorem peak (a b : ℕ) (_ha : 0 < a) (hb : 0 < b) (i : ℕ) (hi : i ≤ a+b) :
    term a b i ≤ term a b a := by
  have up (j : ℕ) (hj : j < a) : term a b j ≤ term a b (j+1) := by
    apply le_of_mul_le_mul_right _ (show 0 < (j+1)*b by positivity)
    rw [step a b j (by omega)]
    exact Nat.mul_le_mul_left _ (Nat.mul_le_mul (by omega) (by omega) |>.trans
      (show a*b ≤ (a+b-j)*a by rw [Nat.mul_comm a b]; exact Nat.mul_le_mul_right _ (by omega)))
  have down (j : ℕ) (hj : a ≤ j) (hk : j < a+b) :
      term a b (j+1) ≤ term a b j := by
    apply le_of_mul_le_mul_right _ (show 0 < (j+1)*b by positivity)
    rw [step a b j hk]
    apply Nat.mul_le_mul_left
    rw [Nat.mul_comm (a+b-j)]
    exact Nat.mul_le_mul (by omega) (by omega)
  rcases le_total i a with e | e
  · suffices ∀ k : ℕ, k ≤ a → term a b k ≤ term a b a from this i e
    intro k hk
    induction hk using Nat.decreasingInduction with
    | self => exact le_rfl
    | of_succ j hj ih => exact (up j (by omega)).trans ih
  · induction i, e using Nat.le_induction with
    | base => exact le_rfl
    | succ j hj ih => exact (down j hj (by omega)).trans (ih (by omega))

theorem count_bounds (a b : ℕ) (ha : 0 < a) (hb : 0 < b) :
    let t := a^a * b^b * (a+b).choose a
    t ≤ (a+b)^(a+b) ∧ (a+b)^(a+b) ≤ (a+b+1)*t := by
  have whole : (a+b)^(a+b) = ∑ i ∈ range (a+b+1), term a b i := by
    simpa only [term,Nat.cast_id] using add_pow a b (a+b)
  have center : term a b a = a^a*b^b*(a+b).choose a := by
    simp [term]
  dsimp only
  rw [← center,whole]
  constructor
  · exact single_le_sum (f := term a b) (fun _ _ => Nat.zero_le _) (mem_range.mpr (by omega))
  · calc
      _ ≤ ∑ _i ∈ range (a+b+1), term a b a :=
        sum_le_sum (fun i h => peak a b ha hb i (by have := mem_range.mp h; omega))
      _ = _ := by simp

theorem expand (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
    (x+y)*binEntropy (x/(x+y)) = (x+y)*log (x+y) - x*log x - y*log y := by
  have pos : 0 < x+y := by linarith
  rw [binEntropy,show 1-x/(x+y) = y/(x+y) by field_simp; ring]
  rw [log_inv,log_inv,log_div hx.ne' pos.ne',log_div hy.ne' pos.ne']
  field_simp
  ring

theorem shannon_bounds (a b : ℕ) (ha : 0 < a) (hb : 0 < b) :
    let h := ((a:ℝ)+b)*binEntropy ((a:ℝ)/(a+b))
    let c := log ((a+b).choose a)
    c ≤ h ∧ h ≤ c + log ((a:ℝ)+b+1) := by
  have hp : 0 < (a+b).choose a := Nat.choose_pos (by omega)
  obtain ⟨l,u⟩ := count_bounds a b ha hb
  have L := Real.log_le_log (show (0:ℝ) < ↑(a^a*b^b*(a+b).choose a : ℕ) by positivity)
    (Nat.cast_le.mpr l : (↑(a^a*b^b*(a+b).choose a : ℕ):ℝ) ≤ ↑((a+b)^(a+b) : ℕ))
  have U := Real.log_le_log (show (0:ℝ) < ↑((a+b)^(a+b) : ℕ) by positivity)
    (Nat.cast_le.mpr u : (↑((a+b)^(a+b) : ℕ):ℝ) ≤ ↑((a+b+1)*(a^a*b^b*(a+b).choose a) : ℕ))
  push_cast at L U
  rw [log_mul (by positivity) (by positivity)] at U
  rw [log_mul (by positivity) (by positivity),log_mul (by positivity) (by positivity)] at L U
  simp only [log_pow,Nat.cast_add] at L U
  dsimp only
  rw [expand _ _ (by positivity) (by positivity)]
  constructor <;> linarith
/-- m distinct comparison patterns, each represented by one or two words.
The depth is the least d with m ≤ 2^d. -/
theorem depth_bounds (a b m : ℕ) (ha : 0 < a) (hb : 0 < b)
    (few : m ≤ (a+b).choose a) (many : (a+b).choose a ≤ 2*m) :
    let h := ((a:ℝ)+b)*binEntropy ((a:ℝ)/(a+b))
    let d := (Nat.clog 2 m : ℝ)*log 2
    h - log ((a:ℝ)+b+1) - log 2 ≤ d ∧ d ≤ h + log 2 := by
  have hp : 0 < (a+b).choose a := Nat.choose_pos (by omega)
  have hm : 0 < m := by omega
  have u : 2 ^ Nat.clog 2 m ≤ 2*m := by
    cases he : Nat.clog 2 m with
    | zero => simp; omega
    | succ k =>
      have h : 2 ^ k < m := Nat.pow_lt_of_lt_clog (by omega)
      rw [pow_succ]; omega
  have l := many.trans (Nat.mul_le_mul_left 2 (Nat.le_pow_clog (by decide : 1 < 2) m))
  have r := u.trans (Nat.mul_le_mul_left 2 few)
  have transfer (x y : ℕ) (hx : 0 < x) (e : x ≤ y) : log (x:ℝ) ≤ log (y:ℝ) :=
    Real.log_le_log (by positivity) (Nat.cast_le.mpr e)
  have L := transfer _ _ hp l
  have U := transfer _ _ (by positivity) r
  push_cast at L U
  rw [log_mul (by positivity) (by positivity),log_pow] at L
  rw [log_mul (by positivity) (by positivity),log_pow] at U
  obtain ⟨l₁,u₁⟩ := shannon_bounds a b ha hb
  dsimp only
  constructor <;> linarith
end OthernessCount
#print axioms OthernessCount.count_bounds
#print axioms OthernessCount.shannon_bounds
#print axioms OthernessCount.depth_bounds

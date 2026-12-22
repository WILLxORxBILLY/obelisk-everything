import SigningEdge
open Finset Filter Topology
open scoped InnerProductSpace
noncomputable section
namespace Cube.Both
variable {A : Type} [Fintype A]

theorem powerBound (n : ℕ) (v : Ket (Dim n)) (hv : ‖v‖ = 1)
    (u : A → Ket (Dim n)) (hu : ∀ a, branch (u a))
    (b : A → ℂ) (mix : v = ∑ a, b a • u a) (p : ℕ) (t : ℝ) (ht : 0 < t) :
    energy v ^ (2^p) ≤ (∑ a, ‖b a‖) * price n (2^p) t ^ (2^p) := by
  obtain ⟨c,hc,h,e⟩ := align v
  rw [← e]
  exact coherent _ (herm _ h) v hv u b mix p _ (fun a => branchBound n _ (hu a) _ hc h _ t ht)

def volume (n : ℕ) : ℝ := Fintype.card (X (Dim n))
lemma factor (n : ℕ) : count (Dim n) = volume n * (root n)^2 := by
  rw [count,volume,root,Real.sq_sqrt (by positivity),Fintype.card_prod,Nat.cast_mul]

lemma control (n k : ℕ) (s : ℝ) (hs : 0 < s)
    (size : 2*(k:ℝ)*((n:ℝ)+1)^3 ≤ volume n*s^2) :
    price n k (s/root n) ≤ volume n*root n*(productValue n+2*s) := by
  have hr : 0 < root n := by unfold root; positivity
  have e : (Fintype.card (Dim n):ℝ) = (n:ℝ)+1 := by simp [Dim]
  rw [price,factor,e]
  refine (add_le_add_right (mul_le_mul_of_nonneg_right size
    (show 0 ≤ (s/root n)⁻¹ by positivity)) _).trans (le_of_eq ?_)
  field_simp
  ring

theorem exponentialCost (n : ℕ) (v : Ket (Dim n)) (hv : ‖v‖ = 1)
    (u : A → Ket (Dim n)) (hu : ∀ a, branch (u a))
    (b : A → ℂ) (mix : v = ∑ a, b a • u a)
    (p : ℕ) (s : ℝ) (hs : 0 < s)
    (size : 2*((2^p:ℕ):ℝ)*((n:ℝ)+1)^3 ≤ volume n*s^2)
    (gain : productValue n + 3*s ≤ root n * payoff (edges (Dim n)) v) :
    ((productValue n+3*s)/(productValue n+2*s)) ^ (2^p) ≤ ∑ a, ‖b a‖ := by
  have hr : 0 < root n := by unfold root; positivity
  have hm : 0 < volume n := by unfold volume; positivity
  have hp : 0 ≤ productValue n := by unfold productValue; positivity
  have h := powerBound n v hv u hu b mix p (s/root n) (by positivity)
  have ub := control n _ s hs size
  have nn : 0 ≤ price n (2^p) (s/root n) := by unfold price count; positivity
  have l : volume n*root n*(productValue n+3*s) ≤ energy v := by
    rw [total,factor]
    refine (mul_le_mul_of_nonneg_left gain (show 0 ≤ volume n*root n by positivity)).trans (le_of_eq ?_)
    ring
  have L := (pow_le_pow_left₀ (by positivity) l (2^p)).trans
    (h.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ nn ub (2^p))
      (sum_nonneg fun i _ => norm_nonneg _)))
  rw [div_pow,div_le_iff₀ (by positivity)]
  rw [mul_pow,mul_pow (volume n * root n),mul_left_comm] at L
  exact le_of_mul_le_mul_left L (by positivity)
end Cube.Both

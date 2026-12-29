import Bridge
import Allocation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination

/-! The exact Bayes gap for any finite mixture of allocations. The
    archive's three original coordinates and Euclidean score are used. -/
set_option autoImplicit false
noncomputable section
namespace Dual
open GravityAllocation GravityBridge GravityProjection
variable {n K : ℕ} {I : Type} [Fintype I]

structure Law (I : Type) [Fintype I] (n K : ℕ) where
  p : I → ℝ
  pos : ∀ i, 0 ≤ p i
  total : ∑ i, p i = 1
  m : I → Fin n → ℕ
  cap : ∀ i, ∑ j, m i j ≤ K

variable (w : Law I n K)
def μ (j : Fin n) := ∑ i, w.p i * (w.m i j : ℝ)
def spread (j : Fin n) :=
  ∑ i, w.p i * (w.m i j : ℝ) * ((K:ℝ) - w.m i j)

def risk (x : Prediction 3 n) :=
  ∑ i, w.p i * allocatedScore x D L (w.m i)
def guess : Prediction 3 n := fun a j => D a * μ w j

private theorem moment (j : Fin n) (x u v : ℝ) :
    (∑ i, w.p i * GravityWalk.loss (w.m i j) 0 u v x) =
    (x-u*μ w j)^2 + (v^2+(3*(K:ℝ)-2)*u^2)*μ w j -
      3*u^2*spread w j - u^2*(μ w j)^2 := by
  have e (i : I) :
      w.p i * GravityWalk.loss (w.m i j) 0 u v x =
      w.p i * x^2 + (v^2+(3*(K:ℝ)-2)*u^2-2*u*x)*(w.p i*(w.m i j:ℝ)) -
      3*u^2*(w.p i*(w.m i j:ℝ)*((K:ℝ)-w.m i j)) := by
    rw [GravityWalk.squared_loss]
    ring
  simp only [e, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.sum_mul,
    ← Finset.mul_sum, w.total, μ, spread]
  ring

theorem expected (x : Prediction 3 n) :
    risk w x = (∑ a, ∑ j, (x a j - guess w a j)^2) +
      ∑ j, ((3*(K:ℝ)+3)*μ w j - 3*spread w j - (μ w j)^2) := by
  unfold risk allocatedScore allocatedCost guess
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  conv_lhs => arg 2; ext a; rw [Finset.sum_comm]
  simp only [moment]
  rw [Finset.sum_comm, Finset.sum_comm (f := fun a j => (x a j - D a * μ w j) ^ 2),
    ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  simp [Fin.sum_univ_succ, D, L]
  ring

theorem excess (x : Prediction 3 n) :
    risk w x - risk w (guess w) = ∑ a, ∑ j, (x a j - guess w a j)^2 := by
  rw [expected,expected]
  simp

theorem value (hn : 2 ≤ n) (r : ℝ) (mass : ∑ j, μ w j = r*K) :
    risk w (guess w) = (3*(K:ℝ)+3)*K*r - ((K:ℝ)^2/n)*r^2 -
      (3 * ∑ j, spread w j) - ∑ j, (μ w j - r*K/n)^2 := by
  have h : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  have e (j : Fin n) :
      (μ w j - r*K/n)^2 = (μ w j)^2 - 2*(r*K/n)*μ w j + (r*K/n)^2 := by ring
  rw [expected]
  simp only [sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, Finset.sum_const_zero, zero_add, e,
    Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, mass, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  field_simp
  ring

theorem gap (hn : 2 ≤ n) (r : ℝ) (mass : ∑ j, μ w j = r*K) :
    best n D L K - risk w (guess w) =
    (1-r)*((3*(K:ℝ)+3)*K - (1+r)*((K:ℝ)^2/n)) +
      3 * (∑ j, spread w j) + ∑ j, (μ w j - r*K/n)^2 := by
  rw [value w hn r mass]
  simp [best,GravityRadius.optimum,noise,D,L,Fin.sum_univ_succ]
  ring

private theorem each (j : Fin n) (i : I) :
    0 ≤ w.p i * (w.m i j : ℝ) * ((K:ℝ) - w.m i j) := by
  have hi : w.m i j ≤ K :=
    (Finset.single_le_sum (f:=w.m i) (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)).trans (w.cap i)
  exact mul_nonneg (mul_nonneg (w.pos i) (Nat.cast_nonneg _))
    (sub_nonneg.mpr (by exact_mod_cast hi))

private theorem positive (j : Fin n) : 0 ≤ spread w j :=
  Finset.sum_nonneg fun i _ => each w j i

theorem ceiling (hn : 2 ≤ n) (r : ℝ) (mass : ∑ j, μ w j = r*K) :
    risk w (guess w) ≤ (3*(K:ℝ)+3)*K*r - ((K:ℝ)^2/n)*r^2 := by
  rw [value w hn r mass]
  exact (sub_le_self _ (Finset.sum_nonneg fun _ _ => sq_nonneg _)).trans
    (sub_le_self _ (mul_nonneg (by norm_num) (Finset.sum_nonneg fun j _ => positive w j)))

theorem tight (hn : 2 ≤ n) (r : ℝ) (mass : ∑ j, μ w j = r*K) :
    risk w (guess w) = (3*(K:ℝ)+3)*K*r - ((K:ℝ)^2/n)*r^2 ↔
      (∀ i, 0 < w.p i → ∀ j, w.m i j = 0 ∨ w.m i j = K) ∧
      (∀ j, μ w j = r*K/n) := by
  rw [value w hn r mass]
  constructor
  · intro h
    have hs : 0 ≤ ∑ j, spread w j := Finset.sum_nonneg fun j _ => positive w j
    have ht : 0 ≤ ∑ j, (μ w j - r*K/n)^2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
    constructor
    · intro i hi j
      have hj := Finset.single_le_sum (f:=spread w) (fun l _ => positive w l) (Finset.mem_univ j)
      have hh := Finset.single_le_sum (f:=fun t => w.p t * (w.m t j : ℝ) * ((K:ℝ) - w.m t j))
        (fun t _ => each w j t) (Finset.mem_univ i)
      have eq : w.p i * (w.m i j : ℝ) * ((K:ℝ) - w.m i j) = 0 :=
        le_antisymm (hh.trans (hj.trans (by linarith))) (each w j i)
      rcases mul_eq_zero.mp eq with e|e
      · exact Or.inl (by exact_mod_cast (mul_eq_zero.mp e).resolve_left hi.ne')
      · exact Or.inr (by exact_mod_cast (sub_eq_zero.mp e).symm)
    · intro j
      have hj := Finset.single_le_sum (f:=fun l => (μ w l - r*K/n)^2)
        (fun _ _ => sq_nonneg _) (Finset.mem_univ j)
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp
        (le_antisymm (hj.trans (by linarith)) (sq_nonneg _)))
  · rintro ⟨h,g⟩
    have e (j : Fin n) : spread w j = 0 := by
      apply Finset.sum_eq_zero
      intro i _
      rcases (w.pos i).eq_or_lt with hi|hi
      · rw [← hi]; ring
      · rcases h i hi j with eq|eq <;> simp [eq]
    simp [e,g]

theorem strict (hn : 2 ≤ n) (hK : 0 < K) (r : ℝ) (hr : r < 1)
    (mass : ∑ j, μ w j = r*K) : risk w (guess w) < best n D L K := by
  have hn' : (2:ℝ) ≤ n := by exact_mod_cast hn
  have hK' : (0:ℝ) < K := by exact_mod_cast hK
  have hi : 1 + r ≤ (n:ℝ) := by linarith
  have e : (1+r)*((K:ℝ)^2/n) ≤ (K:ℝ)^2 := by
    rw [← mul_div_assoc]
    exact (div_le_iff₀ (by linarith : (0:ℝ)<n)).mpr
      ((mul_le_mul_of_nonneg_right hi (sq_nonneg _)).trans_eq (mul_comm _ _))
  rw [← sub_pos, gap w hn r mass]
  exact add_pos_of_pos_of_nonneg (add_pos_of_pos_of_nonneg
    (mul_pos (by linarith) (by nlinarith [sq_nonneg (K:ℝ)]))
    (mul_nonneg (by norm_num) (Finset.sum_nonneg fun j _ => positive w j)))
    (Finset.sum_nonneg fun _ _ => sq_nonneg _)

/-- The lower endpoint for a fixed curved mass. The indicator is
    allowed to mark additional zero placements. -/
theorem lower (g : I → ℝ) (r : ℝ) (hr : r ≤ 1)
    (ind : ∀ i, g i ^ 2 = g i)
    (active : ∀ i j, g i * (w.m i j : ℝ) = w.m i j)
    (prob : ∑ i, w.p i * g i = r)
    (mass : ∑ j, μ w j = r*K) :
    (6-r)*K*r ≤ risk w (guess w) := by
  let moments (j : Fin n) := ∑ i, w.p i * (w.m i j : ℝ)^2
  have cauchy (j : Fin n) : (μ w j)^2 ≤ r*moments j := by
    let u := μ w j
    have e (i t : I) : w.p t * ((w.m i j:ℝ)*g t - g i*(w.m t j:ℝ))^2 =
        (w.m i j:ℝ)^2*(w.p t*g t) - 2*(w.m i j:ℝ)*(w.p t*(w.m t j:ℝ)) +
        g i*(w.p t*(w.m t j:ℝ)^2) := by
      have h := active i j
      have k := active t j
      rw [sub_sq,mul_pow,mul_pow,ind,ind]
      linear_combination -2*w.p t*g t*(w.m t j:ℝ)*h - 2*w.p t*(w.m i j:ℝ)*k
    have f (i : I) : 0 ≤ r*(w.p i * (w.m i j:ℝ)^2) -
        2*u*(w.p i*(w.m i j:ℝ)) + moments j*(w.p i * g i) := by
      have h := mul_nonneg (w.pos i) (Finset.sum_nonneg (s:=Finset.univ)
        (fun t _ => mul_nonneg (w.pos t) (sq_nonneg ((w.m i j:ℝ)*g t - g i*(w.m t j:ℝ)))))
      simp only [e, Finset.sum_add_distrib, Finset.sum_sub_distrib,
        ← Finset.mul_sum, prob] at h
      unfold moments u μ
      linarith
    have h := Finset.sum_nonneg (s:=Finset.univ) (fun i _ => f i)
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, prob] at h
    unfold u μ moments at h
    unfold μ moments
    linarith
  have first (j : Fin n) : μ w j ≤ moments j := by
    apply Finset.sum_le_sum
    intro i _
    apply mul_le_mul_of_nonneg_left _ (w.pos i)
    exact_mod_cast Nat.le_self_pow (by decide : 2 ≠ 0) (w.m i j)
  have e (j : Fin n) : spread w j = K*μ w j - moments j := by
    unfold spread μ moments
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [expected]
  simp only [sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, Finset.sum_const_zero,
    zero_add]
  calc
    _ = ∑ j, (6-r)*μ w j := by rw [← Finset.mul_sum, mass]; ring
    _ ≤ _ := by
      apply Finset.sum_le_sum
      intro j _
      rw [e]
      linarith [cauchy j, mul_nonneg (show 0 ≤ 3-r by linarith) (sub_nonneg.mpr (first j))]

theorem packet (p : Law I 18 12) (mass : ∑ j, μ p j = (4/147:ℝ)*12) :
    risk p (guess p) ≤ 275056/21609 := by
  have h := ceiling p (by decide) (4/147) (by norm_num at mass ⊢; exact mass)
  norm_num at h ⊢
  exact h

#print axioms expected
#print axioms excess
#print axioms value
#print axioms gap
#print axioms ceiling
#print axioms tight
#print axioms strict
#print axioms lower
#print axioms packet
end Dual

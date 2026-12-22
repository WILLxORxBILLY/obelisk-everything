import Obelisk
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
open Finset
noncomputable section
namespace FilterReturn
variable {I J : Type} [Fintype I] [Fintype J]

/-- The two orders of the next letter. -/
theorem jordan (a b : ℝ) (e : Bool) :
    (a*b + (if e then -a*b else a*b))/2 = if e then 0 else a*b := by
  cases e <;> simp

theorem pairPartition (f : I → ℝ) (flip : I ≃ I) (g : I → ℝ)
    (h : ∀ i, f i + f (flip i) = 2*g i) :
    ∑ i, f i = ∑ i, g i := by
  have t := sum_congr (s₁:=univ) rfl (fun i _ => h i)
  rw [sum_add_distrib, ← mul_sum, Equiv.sum_comp flip f] at t
  linarith

/-- Each matched Bell factor has expansion in the four conjugate Paulis. -/
theorem bellPair (z x y : ℝ) :
    ((1+z)/2+(1-z)/2*x)*((1+z)/2+(1-z)/2*y) =
    ((1+z)/2)^2*(1+((1-z)/(1+z))*x+((1-z)/(1+z))*y+
        ((1-z)/(1+z))^2*x*y) ∨ 1+z=0 := by
  by_cases h : 1+z=0
  · exact Or.inr h
  left
  field_simp
  ring

theorem supportLoss {t x : ℝ} (pos : 0 ≤ x) (ht : 0 ≤ t) (small : t ≤ 1) :
    t^2*x ≤ t*x := by
  exact mul_le_mul_of_nonneg_right (by nlinarith) pos

/-- Randomly keep entire matched pairs, then use a purity budget on the restriction. -/
theorem subsetBound (p : J → ℝ) (x : I → ℝ) (hit : I → J → ℝ) (bound : J → ℝ)
    (hp : ∀ j, 0 ≤ p j)
    (budget : ∀ j, ∑ i, x i * hit i j ≤ bound j) :
    ∑ i, x i * (∑ j, p j * hit i j) ≤ ∑ j, p j * bound j := by
  simp_rw [mul_sum]
  rw [sum_comm]
  refine sum_le_sum fun j _ => ?_
  have c := mul_le_mul_of_nonneg_left (budget j) (hp j)
  rw [mul_sum] at c
  simpa only [mul_left_comm (p j)] using c

theorem matchedBudget (z t b : ℝ) (eq : (1+z)*t=1-z)
    (h : b ≤ 1+t) :
    ((1+z)/2)^2*b ≤ (1+z)/2 := by
  have u := mul_le_mul_of_nonneg_left h (sq_nonneg ((1+z)/2))
  have v := congrArg (fun y : ℝ => (1+z)*y) eq
  linarith

/-- Cauchy on the two matched halves, with no factorization between them. -/
theorem combine (p u v : I → ℝ) (C : ℝ) (hp : ∀ i, 0 ≤ p i)
    (hi : ∑ i, p i * (u i)^2 ≤ C) (hj : ∑ i, p i * (v i)^2 ≤ C) :
    ∑ i, p i * (u i*v i) ≤ C := by
  have h := sum_le_sum (s:=univ) fun i _ =>
    show 2 * (p i * (u i*v i)) ≤ p i*(u i)^2+p i*(v i)^2 by
      nlinarith [mul_nonneg (hp i) (sq_nonneg (u i-v i))]
  rw [← mul_sum,sum_add_distrib] at h
  linarith

theorem lowTail (p u v : I → ℝ) (s : Finset I) (w C : ℝ)
    (hp : ∀ i, 0 ≤ p i) (hn : ∀ i, 0 ≤ u i*v i)
    (hi : ∑ i, p i*(u i)^2 ≤ C) (hj : ∑ i, p i*(v i)^2 ≤ C)
    (hit : ∀ i ∈ s, w ≤ u i*v i) :
    (∑ i ∈ s, p i)*w ≤ C := by
  rw [sum_mul]
  exact (sum_le_sum (fun i hi' => mul_le_mul_of_nonneg_left (hit i hi') (hp i))).trans
    ((sum_le_sum_of_subset_of_nonneg (subset_univ s)
       (fun i _ _ => mul_nonneg (hp i) (hn i))).trans (combine p u v C hp hi hj))

omit [Fintype I] in
theorem peakCost (amplitude coeff : I → ℝ) (s : Finset I) (E P : ℝ)
    (peak : 1 ≤ (∑ i ∈ s, amplitude i * coeff i)^2)
    (readout : ∑ i ∈ s, amplitude i ^ 2 ≤ P)
    (norm : ∑ i ∈ s, coeff i ^ 2 ≤ E) :
    1 ≤ P * E := by
  have hp : 0 ≤ ∑ i ∈ s, amplitude i ^ 2 := by positivity
  exact peak.trans ((sum_mul_sq_le_sq_mul_sq s amplitude coeff).trans
    (mul_le_mul readout norm (by positivity) (hp.trans readout)))

theorem barrier (u v a b : I → ℝ) (s : Finset I) (w C E : ℝ)
    (w0 : 0 ≤ w) (hE : 0 ≤ E)
    (hn : ∀ i, 0 ≤ u i*v i)
    (hi : ∑ i, (a i)^2*(u i)^2 ≤ C)
    (hj : ∑ i, (a i)^2*(v i)^2 ≤ C)
    (hit : ∀ i ∈ s, w ≤ u i*v i)
    (peak : 1 ≤ (∑ i ∈ s, a i * b i)^2)
    (norm : ∑ i ∈ s, (b i)^2 ≤ E) :
    w ≤ C * E := by
  have p := peakCost a b s E _ peak (le_refl _) norm
  have t := lowTail (fun i => (a i)^2) u v s w C
    (fun i => sq_nonneg _) hn hi hj hit
  linarith [mul_le_mul_of_nonneg_right p w0,mul_le_mul_of_nonneg_right t hE]

theorem slope (t M d : ℝ) (gap : M/2-2*d = t*M/2) :
    -2*t*d - (M/2)*(-t+t^2/2) = M*t^2/4 := by
  linarith [congrArg (fun z : ℝ => t*z) gap]

theorem exponent (t M d E : ℝ) (gap : M/2-2*d = t*M/2)
    (h : Real.exp (-2*t*d) ≤ Real.exp ((M/2)*(-t+t^2/2))*E) :
    Real.exp (M*t^2/4) ≤ E := by
  rw [← slope _ _ _ gap,Real.exp_sub,div_le_iff₀ (Real.exp_pos _),mul_comm E]
  exact h

/-- A quadrature dual is a lower certificate on every polynomial majorant
in the moment span. -/
theorem rule (left : I → ℝ) (basis : J → I → ℝ) (coef : J → ℝ)
    (node weight : I → ℝ) (other : J → I → ℝ)
    (mom : ∀ j, ∑ i, left i * basis j i = ∑ i, weight i * other j i)
    (pos : ∀ i, 0 ≤ weight i)
    (major : ∀ i, node i ≤ ∑ j, coef j * other j i) :
    ∑ i, weight i * node i ≤ ∑ i, left i * (∑ j, coef j * basis j i) := by
  refine (sum_le_sum (s:=univ) (fun i _ => mul_le_mul_of_nonneg_left (major i) (pos i))).trans ?_
  simp_rw [mul_sum]
  rw [sum_comm,sum_comm (f:=fun i j => left i * (coef j * basis j i))]
  apply le_of_eq
  refine sum_congr rfl (fun j _ => ?_)
  simp_rw [mul_left_comm _ (coef j), ← mul_sum, mom]

theorem bracket (truth major minor : I → ℝ) (P Q : ℝ)
    (le1 : ∀ i, minor i ≤ truth i) (le2 : ∀ i, truth i ≤ major i)
    (p : ∑ i, major i = P) (q : ∑ i, minor i = Q) :
    Q ≤ ∑ i, truth i ∧ ∑ i, truth i ≤ P := by
  rw [← p,← q]
  exact ⟨sum_le_sum fun i _ => le1 i, sum_le_sum fun i _ => le2 i⟩

theorem unsignedCost {U R D G tail : ℝ} (g : 0 < G)
    (small : R + 2 < tail) (lower : tail ≤ R + 2*D*(D*U/G)) :
    G < D^2*U := by
  have h : 1 < D*(D*U/G) := by linarith
  rw [← mul_div_assoc,lt_div_iff₀ g] at h
  linarith

theorem repair {X Y Z : Type} (f : X → Y) (g : X → Z) (x y : X)
    (same : f x = f y) (diff : g x ≠ g y) :
    (¬ ∃ h : {v // ∃ z, f z = v} → Z, ∀ z, h ⟨f z,z,rfl⟩ = g z) ∧
    (∃ h : {v // ∃ z, (f z,g z) = v} → Z, ∀ z, h ⟨(f z,g z),z,rfl⟩ = g z) := by
  exact ⟨fun h => diff ((Obelisk.recovery_iff_constant_on_fibres f g).mp h x y same),
    ⟨fun z => z.val.2,fun _ => rfl⟩⟩


theorem kernelGap (w x : I → ℝ) (j : I) (hw : ∀ i, 0 ≤ w i)
    (pair : (∑ i, x i^2) * (∑ i, w i) < (x j)^2)
    (le : (x j)^2 ≤ (∑ i, x i^2) * (w j)) : False := by
  have t := single_le_sum (f:=w) (fun i _ => hw i) (mem_univ j)
  exact (not_lt_of_ge (le.trans (mul_le_mul_of_nonneg_left t (by positivity)))) pair

theorem kernelOptimal (u v : I → ℝ) (hu : 0 < ∑ i, u i^2)
    (peak : 1 ≤ ∑ i, u i * v i) :
    1 / (∑ i, u i^2) ≤ ∑ i, v i^2 := by
  rw [div_le_iff₀ hu,mul_comm]
  exact (show (1:ℝ) ≤ (∑ i, u i * v i)^2 by nlinarith).trans
    (sum_mul_sq_le_sq_mul_sq univ u v)

theorem kernelAttains (u : I → ℝ) (hu : 0 < ∑ i, u i^2) :
    ∑ i, (u i / (∑ j, u j^2))^2 = 1 / (∑ i, u i^2) := by
  simp_rw [div_pow, div_eq_mul_inv, ← sum_mul]
  field_simp

theorem polynomialTruncation (p q : I → ℝ) (e : ℝ)
    (error : ∀ i, |p i - q i| ≤ e) :
    ∑ i, (q i + e) ≤ (∑ i, p i) + 2*(Fintype.card I:ℝ)*e := by
  have s := sum_le_sum (s:=univ) fun i _ =>
    show q i + e ≤ p i + 2*e by linarith [(abs_le.mp (error i)).1]
  rw [sum_add_distrib (f:=p),sum_const,card_univ,nsmul_eq_mul] at s
  linarith

theorem squareTrace (p q : I → ℝ) (e : ℝ)
    (err : ∀ i, |p i - q i| ≤ e) :
    ∑ i, q i ^ 2 ≤ 2*(∑ i, p i ^ 2) + 2*(Fintype.card I:ℝ)*e^2 := by
  have h := sum_le_sum (s:=univ) fun i _ =>
    show q i ^ 2 ≤ 2 * p i^2 + 2 * e^2 by
      have b := abs_le.mp (err i)
      nlinarith [mul_nonneg (sub_nonneg.mpr b.2) (show 0 ≤ e+(p i-q i) by linarith),
        sq_nonneg (2*p i-q i)]
  rw [sum_add_distrib, ← mul_sum,sum_const,card_univ,nsmul_eq_mul] at h
  linarith

theorem cluster {x y : ℕ}
    (lo : 1 < (x : ℝ)) (hi : (x : ℝ) < 3)
    (lo' : 0 < (y : ℝ)) (hi' : (y : ℝ) < 2) :
    5 + 5*x = 15 ∧ 5 + 5*y = 10 := by
  have a : 1 < x := by exact_mod_cast lo
  have b : x < 3 := by exact_mod_cast hi
  have c : 0 < y := by exact_mod_cast lo'
  have d : y < 2 := by exact_mod_cast hi'
  omega

theorem cubeCollision :
    ¬ ∃ decode : ℕ → ℕ, decode 264 = 1404 ∧ decode 264 = 1788 := by
  rintro ⟨f,h,k⟩
  omega

theorem cubeDifference (b : ℝ) :
    (1788-2*(b-29)*264+12*(b^2-29^2)) -
    (1404-2*(b-29)*264+12*(b^2-29^2)) = 384 := by ring

theorem treeJensen (x : I → ℝ) (m : ℝ)
    (avg : ∑ i, x i = (Fintype.card I:ℝ)*m) :
    (Fintype.card I:ℝ) * Real.exp m ≤ ∑ i, Real.exp (x i) := by
  have h := sum_le_sum (s:=univ) fun i _ =>
    show (x i-m+1)*Real.exp m ≤ Real.exp (x i) by
      have z := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (x i-m)) (Real.exp_pos m).le
      rw [← Real.exp_add, sub_add_cancel] at z
      exact z
  rw [← sum_mul,sum_add_distrib,sum_sub_distrib,avg,sum_const,sum_const,
    card_univ,nsmul_eq_mul,nsmul_eq_mul] at h
  linarith

theorem treeWeight (n : ℕ) (a s : ℝ) (ha : 0 ≤ a) (h : a ≤ Real.exp s) :
    a^n ≤ Real.exp ((n:ℝ)*s) := by
  rw [Real.exp_nat_mul]
  exact pow_le_pow_left₀ ha h n

theorem twoSigns (x : ℝ) (n : ℕ) (a b : ℝ) (ha : x ≤ a) (hb : -x ≤ b)
    (pa : 0 ≤ a) (pb : 0 ≤ b) :
    |x|^n ≤ a^n + b^n := by
  rcases le_total 0 x with h|h
  · rw [abs_of_nonneg h]
    exact le_add_of_le_of_nonneg (pow_le_pow_left₀ h ha n) (pow_nonneg pb _)
  · rw [abs_of_nonpos h]
    exact le_add_of_nonneg_of_le (pow_nonneg pa _) (pow_le_pow_left₀ (neg_nonneg.mpr h) hb n)

theorem treeLog (x : ℝ) (n : ℕ) (hx : 0 ≤ x) :
    (1+x)^n ≤ Real.exp ((n:ℝ)*x) := by
  exact treeWeight n _ _ (by positivity) (by linarith [Real.add_one_le_exp x])

theorem rootError (ratio level correction denom width : ℝ)
    (hd : 0 < denom) 
    (h : ratio = denom*level + correction)
    (h1 : -width ≤ correction) (h2 : correction ≤ width) :
    |ratio / denom - level| ≤ width / denom := by
  rw [h, add_div,mul_div_cancel_left₀ _ hd.ne',add_sub_cancel_left, abs_div,
    abs_of_pos hd]
  exact div_le_div_of_nonneg_right (abs_le.mpr ⟨h1,h2⟩) hd.le

end FilterReturn
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms FilterReturn.jordan
#print axioms FilterReturn.pairPartition
#print axioms FilterReturn.bellPair
#print axioms FilterReturn.supportLoss
#print axioms FilterReturn.subsetBound
#print axioms FilterReturn.matchedBudget
#print axioms FilterReturn.combine
#print axioms FilterReturn.lowTail
#print axioms FilterReturn.peakCost
#print axioms FilterReturn.barrier
#print axioms FilterReturn.slope
#print axioms FilterReturn.exponent
#print axioms FilterReturn.rule
#print axioms FilterReturn.bracket
#print axioms FilterReturn.unsignedCost
#print axioms FilterReturn.repair
#print axioms FilterReturn.kernelGap
#print axioms FilterReturn.kernelOptimal
#print axioms FilterReturn.kernelAttains
#print axioms FilterReturn.polynomialTruncation
#print axioms FilterReturn.squareTrace
#print axioms FilterReturn.cluster
#print axioms FilterReturn.cubeCollision
#print axioms FilterReturn.cubeDifference
#print axioms FilterReturn.treeJensen
#print axioms FilterReturn.treeWeight
#print axioms FilterReturn.twoSigns
#print axioms FilterReturn.treeLog
#print axioms FilterReturn.rootError

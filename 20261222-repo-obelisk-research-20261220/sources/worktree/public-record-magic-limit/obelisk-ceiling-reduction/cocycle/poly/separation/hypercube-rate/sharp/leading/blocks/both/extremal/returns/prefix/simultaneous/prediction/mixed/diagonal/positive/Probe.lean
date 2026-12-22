import Obelisk
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
open Finset
noncomputable section
namespace Positive

variable {I : Type} [Fintype I]

theorem bernsteinGap (f : I → ℝ) (i : I) (h : ∀ j, 0 ≤ f j)
    (hi : 0 < f i) : 0 < ∑ j, f j :=
  sum_pos' (fun j _ => h j) ⟨i,mem_univ _,hi⟩

theorem prefixGap {d e f : ℝ} (a : 0 ≤ f) (b : 0 ≤ f+e)
    (_c : 0 ≤ f+e+d) (k : ℕ) :
    4^k*d + 36^k*e + 48^k*f ≥ 4^k*(f+e+d) := by
  have h : (4:ℝ)^k ≤ 36^k := pow_le_pow_left₀ (by norm_num) (by norm_num) _
  have g : (36:ℝ)^k ≤ 48^k := pow_le_pow_left₀ (by norm_num) (by norm_num) _
  have j := mul_nonneg (sub_nonneg.mpr h) b
  have m := mul_nonneg (sub_nonneg.mpr g) a
  linarith

theorem uniqueRay (p g : I → ℝ) (hp : ∀ i, 0 ≤ p i) (hg : ∀ i, 0 ≤ g i)
    (j : I) (a : 0 < p j) (b : 0 < g j) :
    0 < ∑ i, p i*g i :=
  bernsteinGap _ j (fun i => mul_nonneg (hp i) (hg i)) (mul_pos a b)

/-- Tangent estimate comparing the positive exponential with the even power. -/
theorem tangent {x b : ℝ} (hx : 0 < x) (hb : b*x ≥ 1) (hy : x ≤ 1) :
    -b*(1-x) ≤ Real.log x := by
  have h := Real.log_le_sub_one_of_pos (inv_pos.mpr hx)
  rw [Real.log_inv] at h
  have a : x⁻¹ ≤ b := (inv_le_iff_one_le_mul₀ hx).mpr (by linarith)
  have h1 := mul_le_mul_of_nonneg_right a (sub_nonneg.mpr hy)
  have z := inv_mul_cancel₀ hx.ne'
  rw [mul_sub,mul_one,z] at h1
  linarith

theorem gibbsToPower {β x c : ℝ} (k : ℕ) (hc : 0 < c)
    (h : 2*(k:ℝ) ≤ β*c) (hβ : 0 ≤ β)
    (u : x ≤ 1) :
    Real.exp (-β*(1-x)) ≤ x^(2*k) + Real.exp (-β*(1-c)) := by
  by_cases j : x < c
  · have h1 : -β*(1-x) ≤ -β*(1-c) := by nlinarith
    exact (Real.exp_le_exp.mpr h1).trans (le_add_of_nonneg_left (by rw [pow_mul]; positivity))
  · have hx := hc.trans_le (le_of_not_gt j)
    have a := Real.log_le_sub_one_of_pos (inv_pos.mpr hx)
    rw [Real.log_inv] at a
    have f : (2*(k:ℝ))*x⁻¹ ≤ β := by
      rw [← div_eq_mul_inv,div_le_iff₀ hx]
      exact h.trans (mul_le_mul_of_nonneg_left (le_of_not_gt j) hβ)
    have t := mul_le_mul_of_nonneg_right f (sub_nonneg.mpr u)
    rw [mul_assoc, mul_sub x⁻¹, mul_one, inv_mul_cancel₀ hx.ne'] at t
    have e : -β*(1-x) ≤ ((2*k:ℕ):ℝ) * Real.log x := by
      push_cast
      nlinarith [mul_le_mul_of_nonneg_left a (show 0 ≤ 2*(k:ℝ) by positivity)]
    have z := Real.exp_le_exp.mpr e
    rw [Real.exp_nat_mul,Real.exp_log hx] at z
    exact z.trans (le_add_of_nonneg_right (Real.exp_pos _).le)

theorem entropyBenefit {s β m p v : ℝ} (h : s ≥ v*m * (p*(-Real.log p)+p/2))
    (e : v*(-Real.log p) = 2*β) :
    v*m*p/2 ≤ s-2*β*m*p := by
  linarith [congrArg (fun z : ℝ => z*m*p) e]

theorem entropySide {z r m : ℝ} (h : m ≤ z+r) : m/2 ≤ z ∨ m/2 ≤ r := by
  by_cases j : m/2 ≤ z
  · exact Or.inl j
  · exact Or.inr (by linarith)

theorem entropyVariance (g : ℝ → ℝ) {v mean threshold : ℝ}
    (strict : StrictMonoOn g (Set.Icc 0 1))
    (hv : v ∈ Set.Icc (0:ℝ) 1) (hm : mean ∈ Set.Icc (0:ℝ) 1)
    (level : g v = threshold) (jensen : threshold ≤ g mean) : v ≤ mean := by
  by_contra! t
  linarith [strict hm hv t]

theorem traceSandwich (x : I → ℝ) (j : I) (n : ℕ) (h : ∀ i, 0 ≤ x i)
    (hj : ∀ i, x i ≤ x j) :
    x j ^ n ≤ ∑ i, x i ^ n ∧
    ∑ i, x i ^ n ≤ (Fintype.card I:ℝ)*x j ^ n := by
  constructor
  · exact single_le_sum (f := fun i => x i ^ n)
      (fun i _ => pow_nonneg (h i) n) (mem_univ j)
  · have g := sum_le_sum (s:=univ) fun i _ => pow_le_pow_left₀ (h i) (hj i) n
    simpa using g

theorem pressure {Z G a b : ℝ} (high : a ≤ G) (compare : G ≤ Z+b)
    (tail : b ≤ a/2) : a/2 ≤ Z := by linarith

theorem softSandwich (p w : I → ℝ) (S : Finset I) (a : ℝ)
    (hp : ∀ i, 0 ≤ p i) (hw : ∀ i, 0 ≤ w i) (hu : ∀ i, w i ≤ 1)
    (hn : ∑ i, p i = 1) (ha : 0 ≤ a)
    (small : ∀ i ∈ S, a ≤ w i) (big : ∀ i ∉ S, w i ≤ a) :
    a * ∑ i ∈ S, p i ≤ ∑ i, w i*p i ∧
    ∑ i, w i*p i ≤ ∑ i ∈ S, p i + a := by
  classical
  constructor
  · rw [mul_sum]
    exact (sum_le_sum fun i hi => mul_le_mul_of_nonneg_right (small i hi) (hp i)).trans
      (sum_le_sum_of_subset_of_nonneg (subset_univ S) (fun i _ _ => mul_nonneg (hw i) (hp i)))
  · calc
      _ ≤ ∑ i, ((if i ∈ S then p i else 0) + a*p i) := by
        refine sum_le_sum fun i _ => ?_
        by_cases h : i ∈ S
        · rw [ite_eq_left h]
          exact (mul_le_of_le_one_left (hp i) (hu i)).trans
            (le_add_of_nonneg_right (mul_nonneg ha (hp i)))
        · rw [ite_eq_right h,zero_add]
          exact mul_le_mul_of_nonneg_right (big i h) (hp i)
      _ = _ := by rw [sum_add_distrib,← mul_sum,hn,mul_one,← sum_filter]; simp

omit [Fintype I] in
theorem volume {n : ℕ} (p : I → ℝ) (S : Finset I) (a : ℝ)
    (h : ∀ i, p i ≤ a) (s : S.card ≤ n) (ha : 0 ≤ a) :
    ∑ i ∈ S, p i ≤ n*a := by
  have j := sum_le_sum (s:=S) (fun i _ => h i)
  rw [sum_const,nsmul_eq_mul] at j
  exact j.trans (mul_le_mul_of_nonneg_right (by exact_mod_cast s) ha)

theorem repair {X Y : Type} (f : X → Y) (x y : X) (s : X → Bool)
    (same : f x = f y) (diff : s x ≠ s y) :
    (¬ ∃ g : {v // ∃ z, f z = v} → Bool, ∀ z, g ⟨f z,z,rfl⟩ = s z) ∧
    (∃ g : {v // ∃ z, (f z,s z) = v} → Bool, ∀ z, g ⟨(f z,s z),z,rfl⟩ = s z) := by
  constructor
  · intro h
    exact diff ((Obelisk.recovery_iff_constant_on_fibres f s).mp h x y same)
  · exact ⟨fun z => z.val.2, fun _ => rfl⟩

theorem edgeSquare {x y a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    2*|x*y| ≤ x^2*(b/a) + y^2*(a/b) := by
  rw [abs_mul]
  have z := sq_nonneg (|x| * b - |y| * a)
  rw [sub_sq, mul_pow, mul_pow, sq_abs, sq_abs] at z
  field_simp
  nlinarith

theorem schur (w : I → I → ℝ) (v x : I → ℝ) (L : ℝ)
    (sym : ∀ i j, w i j = w j i)
    (pos : ∀ i, 0 < v i)
    (h : ∀ i, ∑ j, |w i j| * v j ≤ L * v i) :
    ∑ i, ∑ j, |w i j| * |x i * x j| ≤ L * ∑ i, x i ^ 2 := by
  let a (i j : I) := |w i j| * v j * (x i^2/v i)
  have hi (i : I) : ∑ j, a i j ≤ L*x i^2 := by
    dsimp [a]
    rw [← sum_mul]
    have z := mul_le_mul_of_nonneg_right (h i)
      (div_nonneg (sq_nonneg (x i)) (pos i).le)
    exact z.trans (le_of_eq (by have p := pos i; field_simp))
  have hp (i j : I) : 2 * (|w i j| * |x i*x j|) ≤ a i j + a j i := by
    have k := mul_le_mul_of_nonneg_left (edgeSquare (x:=x i) (y:=x j) (pos i) (pos j))
      (abs_nonneg (w i j))
    dsimp [a]
    rw [sym j i]
    convert k using 1 <;> ring
  have t := sum_le_sum (s:=univ) fun i _ => sum_le_sum (s:=univ) fun j _ => hp i j
  simp only [← mul_sum, sum_add_distrib] at t
  have g : (∑ i, ∑ j, a j i) = ∑ i, ∑ j, a i j := sum_comm
  have z := sum_le_sum (s:=univ) fun i _ => hi i
  rw [← mul_sum] at z
  linarith

theorem levelFive {a b d e : ℝ}
    (lo : 17245963/100000000 ≤ a) (hi : b ≤ 17245965/100000000)
    (err : e ≤ 14/100000000) (diag : d ≤ 17098430/100000000) :
    1724594/10000000 < a-e ∧ b+e < 1724599/10000000 ∧
    1474/1000000 < (a-e)-(d+e) := by
  exact ⟨by linarith, by linarith, by linarith⟩

theorem atom {m u : ℝ} (p : I → ℝ) (h : ∀ i, p i ≤ u)
    (nonneg : 0 ≤ m) : ∑ i, m * p i ≤ (Fintype.card I:ℝ) * m * u := by
  have g := sum_le_sum (s:=univ) fun i _ => mul_le_mul_of_nonneg_left (h i) nonneg
  simpa [mul_assoc] using g

theorem softFailure {L mass a tail : ℝ} (s : L ≤ mass + tail)
    (m : mass ≤ a/2) (t : tail ≤ a/2) : L ≤ a := by linarith


theorem exactBits {n k : ℕ} (f : (Fin n → Bool) → (Fin k → Bool))
    (h : ∃ g : {y // ∃ x, f x = y} → (Fin n → Bool), ∀ x, g ⟨f x,x,rfl⟩ = x) :
    n ≤ k := by
  have i : Function.Injective f :=
    fun _ _ e => (Obelisk.recovery_iff_constant_on_fibres f id).mp h _ _ e
  have t := Fintype.card_le_of_injective _ i
  simp only [Fintype.card_fun,Fintype.card_fin,Fintype.card_bool] at t
  exact (pow_le_pow_iff_right₀ (by norm_num : (1:ℕ) < 2)).mp t


theorem later (k : ℕ) {a b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h : a+b+c ≤ 0) :
    1728^k*a + 192^k*b + 144^k*c ≤ 1728^k*(a+b+c) ∧
    1728^k*(a+b+c) ≤ 0 := by
  have r : (192:ℝ)^k ≤ 1728^k := pow_le_pow_left₀ (by norm_num) (by norm_num) _
  have s : (144:ℝ)^k ≤ 1728^k := pow_le_pow_left₀ (by norm_num) (by norm_num) _
  constructor
  · linarith [mul_le_mul_of_nonneg_right r hb,mul_le_mul_of_nonneg_right s hc]
  · exact mul_nonpos_of_nonneg_of_nonpos (by positivity) h

theorem certificate {a b e : ℝ}
    (ha : 17245963334/100000000000 ≤ a) (hb : b ≤ 172459640/1000000000)
    (he : e ≤ 13318/100000000000) :
    17245950/100000000 < a-e ∧ b+e < 17245978/100000000 := by
  constructor <;> linarith


theorem momentBound (u : ℕ → ℝ) (n : ℕ) (v : ℝ) (hv : 0 ≤ v)
    (hu : ∀ j, 0 ≤ u j)
    (step : ∀ j < n, u (j+1) ≤ (2*(j:ℝ)+1)*v*u j) :
    u n ≤ (2*(n:ℝ)*v)^n*u 0 := by
  suffices ∀ k ≤ n, u k ≤ (2*(n:ℝ)*v)^k*u 0 from this n le_rfl
  intro k
  induction k with
  | zero => intro; simp
  | succ k ih =>
    intro hk
    have h : (k:ℝ)+1 ≤ n := by exact_mod_cast hk
    have e : (2*(k:ℝ)+1)*v ≤ 2*(n:ℝ)*v := by
      exact mul_le_mul_of_nonneg_right (by linarith) hv
    rw [pow_succ',mul_assoc]
    exact (step k hk).trans (mul_le_mul e (ih (by omega)) (hu k) (by positivity))

theorem selectPure {a b x y t : ℝ} (ha : 0 < a) (hb : 0 < b)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (h : x/a + y/b ≤ 3*t) :
    x ≤ 3*t*a ∧ y ≤ 3*t*b := by
  constructor
  · exact (div_le_iff₀ ha).mp ((le_add_of_nonneg_right (div_nonneg hy hb.le)).trans h)
  · exact (div_le_iff₀ hb).mp ((le_add_of_nonneg_left (div_nonneg hx ha.le)).trans h)

end Positive
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Positive.bernsteinGap
#print axioms Positive.prefixGap
#print axioms Positive.uniqueRay
#print axioms Positive.tangent
#print axioms Positive.gibbsToPower
#print axioms Positive.entropyBenefit
#print axioms Positive.entropySide
#print axioms Positive.entropyVariance
#print axioms Positive.traceSandwich
#print axioms Positive.pressure
#print axioms Positive.softSandwich
#print axioms Positive.volume
#print axioms Positive.repair
#print axioms Positive.edgeSquare
#print axioms Positive.schur
#print axioms Positive.levelFive
#print axioms Positive.atom
#print axioms Positive.softFailure
#print axioms Positive.exactBits
#print axioms Positive.later
#print axioms Positive.certificate
#print axioms Positive.momentBound
#print axioms Positive.selectPure

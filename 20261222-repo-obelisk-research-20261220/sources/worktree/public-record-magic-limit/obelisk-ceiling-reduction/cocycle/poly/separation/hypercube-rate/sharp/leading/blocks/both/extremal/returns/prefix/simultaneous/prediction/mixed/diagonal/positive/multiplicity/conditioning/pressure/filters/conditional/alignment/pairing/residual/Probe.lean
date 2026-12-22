import Obelisk
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
open Finset
noncomputable section
namespace Residual

-- Distinguish a change of grouping from taking absolute values.
def symm {A : Type} [Ring A] (h a : A) := h*a+a*h

theorem jordanPower {A : Type} [Ring A] (h : A) (k : ℕ) :
    symm h (h^k) = h^(k+1)+h^(k+1) := by
  unfold symm
  rw [← pow_succ',← pow_succ]

theorem conflict {A : Type} [Ring A] {h a : A} (p : h*a = -(a*h)) :
    symm h a = 0 := by unfold symm; rw [p,neg_add_cancel]

theorem accepted {A : Type} [Ring A] {h a : A} (p : h*a = a*h) :
    symm h a = h*a + h*a := by unfold symm; rw [p]

theorem cross {α : Type} [AddCommGroup α] (b : α → α → ℤ)
    (add : ∀ x y z, b (x+y) z = b x z * b y z)
    (diag : ∀ x, b x x = 1)
    (u v : α) (f : α → ℤ) (x : α) :
    b (x+u) v * f (x+u+v) = b u v * (b x v * f (x+v+u)) ∧
    b (x+u) u = b x u := by
  rw [add,add,diag,mul_one,add_right_comm x u v]
  exact ⟨by ring,rfl⟩

-- An odd cycle of crossed incidences can change a survivor sign.
theorem fourSwap {A : Type} [Ring A] (a b c d : A)
    (ab : a*b = b*a) (ac : a*c = -(c*a)) (ad : a*d = -(d*a))
    (bd : b*d = d*b) (cd : c*d = -(d*c)) :
    a*b*c*d = -(d*b*c*a) := by
  calc
    _ = -(b*c*a*d) := by rw [ab,mul_assoc b a c,ac,mul_neg,neg_mul,← mul_assoc]
    _ = b*c*d*a := by rw [mul_assoc (b*c) a d,ad,mul_neg,neg_neg,← mul_assoc]
    _ = _ := by rw [mul_assoc b c d,cd,mul_neg,neg_mul,← mul_assoc,bd]

theorem multiRecord :
    ¬ ∃ f : {z // ∃ _x : Bool, (0:ℕ) = z} → Bool, ∀ x : Bool, f ⟨0,x,rfl⟩ = x := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => (0:ℕ)) id).mp h
  exact (by decide : true ≠ false) (e true false rfl)

-- The coloring rule for a two-letter move through one controller.
theorem togglePair (c x y : Bool) (h : c = x) (g : c = y) :
    (!c) = (!y) ∧ (!(!c)) = c ∧ x = y := by simp [← h,← g]

theorem prepare (start target spare : Bool) :
    ∃ p q : Bool, (start ^^ p) = target ∧ (spare ^^ p ^^ q) = false := by
  cases start <;> cases target <;> cases spare <;> decide

theorem controller (site helper parity : Bool) :
    ∃ p q : Bool, helper ^^ p = site ∧ (parity ^^ p ^^ q) = false ∧
      (site ^^ parity ^^ p ^^ q ^^ true) = !site := by
  cases site <;> cases helper <;> cases parity <;> decide

-- Entrywise absolute block bounds
theorem aligned {I : Type} [Fintype I] (s : ℝ) (v : I → ℝ)
    (hs : |s|=1) (hv : ∀ i, 0 ≤ v i) :
    |∑ i, s*v i| = ∑ i, v i := by
  rw [← mul_sum,abs_mul,hs,one_mul,abs_of_nonneg (sum_nonneg fun i _ => hv i)]

theorem normBlock {I : Type} [Fintype I] (f g : I → ℝ)
    (h : ∀ i, |f i| ≤ g i) : |∑ i, f i| ≤ ∑ i, g i := by
  exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun i _ => h i)

theorem positiveComparison {I : Type} [Fintype I] (f g a b : I → ℝ)
    (h : ∀ i, |f i| ≤ g i) (k : ∀ i, |a i| ≤ b i) :
    |∑ i, f i*a i| ≤ ∑ i, g i*b i := by
  apply normBlock
  intro i
  rw [abs_mul]
  exact mul_le_mul (h i) (k i) (abs_nonneg _) ((abs_nonneg _).trans (h i))

-- A normalized walk started with at most R times the stationary law.
variable {I : Type} [Fintype I]
def step (P : I → I → ℝ) (p : I → ℝ) (y : I) := ∑ x, p x * P x y

theorem dominated (P : I → I → ℝ) (p s : I → ℝ) (R : ℝ)
    (pos : ∀ x y, 0 ≤ P x y) (stationary : ∀ y, step P s y = s y)
    (start : ∀ i, p i ≤ R*s i) (y : I) :
    step P p y ≤ R*s y := by
  conv_rhs => rw [← stationary y]
  unfold step
  rw [mul_sum]
  exact sum_le_sum fun i _ => by
    rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right (start i) (pos i y)

theorem goodPaths (t : ℕ) (p d : ℕ → ℝ) (err : ℝ)
    (base : p 0 = 1) (leak : ∀ i < t, p (i+1) ≥ p i - d i)
    (bound : ∀ i < t, d i ≤ err) : 1-t*err ≤ p t := by
  induction t with
  | zero => simp [base]
  | succ t ih =>
    have a := ih (fun i hi => leak i (Nat.lt_succ_of_lt hi))
      (fun i hi => bound i (Nat.lt_succ_of_lt hi))
    rw [Nat.cast_succ]
    linarith [leak t (Nat.lt_succ_self t),bound t (Nat.lt_succ_self t)]

theorem closePaths (p : I → ℝ) (mass : ℝ) (hp : 0 ≤ mass)
    (h : mass ≤ ∑ i,p i) :
    mass^2 ≤ (Fintype.card I:ℝ) * ∑ i,(p i)^2 := by
  have a := pow_le_pow_left₀ hp h 2
  have hs : 0 ≤ ∑ i, ∑ j, (p i - p j)^2 :=
    sum_nonneg fun _ _ => sum_nonneg fun _ _ => sq_nonneg _
  simp_rw [sub_sq, sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const,
    card_univ, nsmul_eq_mul] at hs
  simp_rw [← mul_sum, ← sum_mul] at hs
  rw [← mul_sum] at hs
  linarith

end Residual
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action

namespace Residual
theorem covariancePrice {d t m z w u v : ℝ} (hm : 0 < m)
    (opt : z+w-d/m+t*(u+v/m) ≤ z+w+t*u) : t*v ≤ d := by
  field_simp at opt
  linarith

theorem antitrade {a b v : ℝ} (ha : a ≤ 1) (hb : b ≤ 1)
    (h : (a*b)^2 ≤ v) : a+b ≤ 1+Real.sqrt v := by
  have t : a*b ≤ Real.sqrt v := Real.le_sqrt_of_sq_le h
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)]

theorem field {t v d V : ℝ} (dt : 0 < d) (ht : 0 < t)
    (opt : t*v ≤ d) (inc : d^2*V^2 ≤ d+2*v) :
    V ≤ Real.sqrt ((t+2)/(t*d)) := by
  apply Real.le_sqrt_of_sq_le
  rw [le_div_iff₀ (by positivity)]
  apply le_of_mul_le_mul_left _ dt
  nlinarith [mul_le_mul_of_nonneg_left inc ht.le]

theorem jordanUpper {t v d V m : ℝ} (dt : 0 < d) (ht : 0 < t)
    (opt : t*v ≤ d) (inc : d^2*V^2 ≤ d+2*v)
    (pair : 2*m ≤ 1 + Real.sqrt V + t) :
    m ≤ (1 + Real.sqrt (Real.sqrt ((t+2)/(t*d))) + t)/2 := by
  linarith [Real.sqrt_le_sqrt (field dt ht opt inc)]

theorem matchingBudget {k : ℕ} {u p : ℝ} {n : ℕ → ℝ}
    (base : n 0 = 1) (hp : 0 ≤ p)
    (step : ∀ i < k, n i * p ≤ n (i+1)) (endpt : n k ≤ u) : p^k ≤ u := by
  have t (j : ℕ) (hj : j ≤ k) : p^j ≤ n j := by
    induction j with
    | zero => simp [base]
    | succ j ih =>
      rw [pow_succ]
      exact (mul_le_mul_of_nonneg_right (ih (Nat.le_of_succ_le hj)) hp).trans (step j hj)
  exact (t k le_rfl).trans endpt

theorem blockCost {r k M g : ℝ} (pr : 0 < r) 
    (pm : 0 < M) (pg : 0 < g) (cap : 8*k*g ≤ M) :
    g/(8*r) ≤ (M*g/2-2*k*g^2)/(2*M*r) := by
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right cap pg.le]

theorem logCost {r b w signed : ℝ} (pr : 0 < r) (pb : 0 < b) (pw : 0 < w)
    (hs : signed = b/Real.sqrt r) :
    Real.log (w/signed) = Real.log w - Real.log b + Real.log r/2 := by
  rw [hs, Real.log_div pw.ne' (by positivity),Real.log_div pb.ne' (by positivity),
    Real.log_sqrt pr.le]
  ring

theorem bridge {m : ℕ} {x n d c a : ℝ} (hx : 0 ≤ x)
    (hc : 0 ≤ c) (hs : c*x^m ≤ a)
    (close : a^2 ≤ n*d) : c^2*x^(2*m) ≤ n*d := by
  rw [mul_comm 2 m,pow_mul,← mul_pow]
  exact (pow_le_pow_left₀ (mul_nonneg hc (pow_nonneg hx _)) hs 2).trans close
end Residual

namespace Residual
open Real
theorem poolRate {r k M g : ℝ} (pr : 0 < r) (pm : 0 < M) (pg : 0 < g)
    (cap : 16*k*g ≤ M) :
    g/(16*r) ≤ ((3/8)*(M*g/2)-2*k*g^2)/(M*r) := by
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right cap pg.le]

-- Every row of a powered Jordan operator has a second moment
-- bounded by the single physical moment under a coupling.
theorem coupling {I : Type} [Fintype I] (v : I → I → ℝ) (p a : I → ℝ)
    (hv : ∀ i j, 0 ≤ v i j) (row : ∀ i, ∑ j, v i j = p i)
    (col : ∀ j, ∑ i, v i j = p j) (w : I → I → ℝ)
    (cv : ∀ i j, w i j ≤ (a i + a j)/2) :
    (∑ i, ∑ j, v i j*w i j) ≤ ∑ i, p i * a i := by
  have first : (∑ i, ∑ j, v i j * a i) = ∑ i, p i * a i := by
    simp_rw [← sum_mul,row]
  have last : (∑ i, ∑ j, v i j * a j) = ∑ j, p j * a j := by
    rw [sum_comm]
    simp_rw [← sum_mul,col]
  have z : (∑ i, ∑ j, v i j*w i j) ≤
      ∑ i, ∑ j, (v i j*a i + v i j*a j)/2 := by
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    linarith [mul_le_mul_of_nonneg_left (cv i j) (hv i j)]
  simp_rw [div_eq_mul_inv, ← sum_mul, sum_add_distrib] at z
  linarith

theorem rowBound {I : Type} [Fintype I] (f : I → ℝ) (n t : ℝ)
    (size : (Fintype.card I:ℝ) ≤ n)
    (energy : ∑ i, (f i)^2 ≤ t) : (∑ i, |f i|)^2 ≤ n*t := by
  have h := closePaths (fun i => |f i|) (∑ i, |f i|)
    (sum_nonneg fun _ _ => abs_nonneg _) le_rfl
  simp_rw [sq_abs] at h
  exact h.trans (mul_le_mul size energy (sum_nonneg fun _ _ => sq_nonneg _)
    ((Nat.cast_nonneg _).trans size))

theorem rowRate {r k M C : ℝ} (hr : 0 < r) (hk : 0 < k) (hm : 0 < M) :
    (exp 1*M/k)^2*(C*k/(M*r)) = exp 1 ^2*C*(M/(r*k)) := by
  field_simp

def Decays (x : ℕ → ℝ) := ∀ ε : ℝ, 0 < ε → ∃ n, ∀ i ≥ n, x i < ε
def Grows (x : ℕ → ℝ) := ∀ K : ℝ, 0 < K → ∃ n, ∀ i ≥ n, K < x i

theorem threshold {w s : ℕ → ℝ} {c C : ℝ} (pc : 0 < c) (pC : 0 < C)
    (ps : ∀ i, 0 ≤ s i)
    (lower : ∀ K : ℝ, 0 < K → ∃ n, ∀ i ≥ n, s i ≤ K → c ≤ w i*(1+K))
    (upper : ∀ᶠ i in Filter.atTop, w i^2*s i ≤ C) :
    Decays w ↔ Grows s := by
  constructor
  · intro h K hk
    obtain ⟨n, hn⟩ := h (c/(1+K)) (by positivity)
    obtain ⟨m, hm⟩ := lower K hk
    refine ⟨max n m, fun i hi => ?_⟩
    by_contra! bad
    have g := (lt_div_iff₀ (by positivity : 0 < 1+K)).mp (hn i (le_trans (le_max_left _ _) hi))
    exact (not_lt.mpr (hm i (le_trans (le_max_right _ _) hi) bad)) g
  · intro h ε he
    obtain ⟨n, hn⟩ := h (C/ε^2) (by positivity)
    obtain ⟨m, hm⟩ := Filter.eventually_atTop.1 upper
    refine ⟨max n m, fun i hi => ?_⟩
    by_contra! bad
    have g := (div_lt_iff₀ (by positivity : 0 < ε^2)).mp (hn i (le_trans (le_max_left _ _) hi))
    have a := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ he.le bad 2) (ps i)
    linarith [hm i (le_trans (le_max_right _ _) hi)]
end Residual

namespace Residual
section Partition
variable {E A : Type} [Monoid A]

def keep (op : E → A) (side : E → Bool) (c : Bool) (x : E) : A :=
  if side x = c then op x else 1

-- The list is stored newest first. Each new letter commutes with its history.
def valid (op : E → A) : List E → Prop
  | [] => True
  | x::w => valid op w ∧ op x * (w.map op).prod = (w.map op).prod * op x

theorem splitValid (op : E → A) (side : E → Bool) (w : List E)
    (h : valid op w) :
    (w.map op).prod = (w.map (keep op side true)).prod *
      (w.reverse.map (keep op side false)).prod := by
  induction w with
  | nil => simp
  | cons x w ih =>
    rw [valid] at h
    have e := ih h.1
    cases s : side x
    · simp only [List.map_cons,List.prod_cons,List.reverse_cons,List.map_append,
        List.prod_append,List.map_nil,List.prod_nil,mul_one]
      rw [h.2,e]
      simp [keep,s,mul_assoc]
    · simp only [List.map_cons,List.prod_cons,List.reverse_cons,List.map_append,
        List.prod_append,List.map_nil,List.prod_nil,mul_one]
      rw [e]
      simp [keep,s,mul_assoc]

theorem samePart (op : E → A) (side : E → Bool)
    (bip : ∀ x y, side x = side y → op x * op y = op y * op x)
    (c : Bool) (x y : E) :
    keep op side c x * keep op side c y = keep op side c y * keep op side c x := by
  by_cases hx : side x = c
  · by_cases hy : side y = c
    · simp [keep,hx,hy,bip x y (hx.trans hy.symm)]
    · simp [keep,hx,hy]
  · simp [keep,hx]

theorem orderFree (f : E → A) (h : ∀ x y, f x * f y = f y * f x)
    {w u : List E} (perm : w.Perm u) :
    (w.map f).prod = (u.map f).prod := by
  induction perm with
  | nil => rfl
  | cons _ _ ih => simp [ih]
  | swap x y w =>
    simp only [List.map_cons,List.prod_cons]
    rw [← mul_assoc, h y x,mul_assoc]
  | trans _ _ a b => exact a.trans b

theorem bipartite (op : E → A) (side : E → Bool)
    (bip : ∀ x y, side x = side y → op x * op y = op y * op x)
    {w u : List E} (perm : w.Perm u) (h : valid op w) (g : valid op u) :
    (w.map op).prod = (u.map op).prod := by
  rw [splitValid op side w h, splitValid op side u g,
    orderFree _ (samePart op side bip true) perm,
    orderFree _ (samePart op side bip false) (List.reverse_perm w |>.trans (perm.trans (List.reverse_perm u).symm))]
end Partition
end Residual

namespace Residual
open Real
variable {I : Type} [Fintype I]
theorem weightedHarmonic (w h : I → ℝ) (M : ℝ) (pw : ∀ i, 0 ≤ w i)
    (ph : ∀ i, 0 < h i) (pm : 0 < M) (norm : ∑ i, w i = 1)
    (budget : ∑ i, w i * (1/h i) ≤ M) :
    -log M ≤ ∑ i, w i * log (h i) := by
  have a (i : I) : w i * (1 - log M - log (h i)) ≤ w i * (1/h i) / M := by
    have t := log_le_sub_one_of_pos (show 0 < 1/h i/M by have := ph i; positivity)
    rw [log_div (by have := ph i; positivity) pm.ne', log_div one_ne_zero (ph i).ne',log_one] at t
    rw [mul_div_assoc]
    exact mul_le_mul_of_nonneg_left (by linarith) (pw i)
  have g := sum_le_sum (s:=univ) fun i _ => a i
  simp_rw [mul_sub, mul_one, sum_sub_distrib, ← sum_mul, norm] at g
  have eq : ∑ i, w i * (1/h i) / M = (∑ i, w i * (1/h i))/M := by
    simp_rw [div_eq_mul_inv, ← sum_mul]
  rw [eq] at g
  linarith [(div_le_iff₀ pm).mpr (by linarith : ∑ i, w i * (1/h i) ≤ 1*M)]

theorem rmsCost {x y w : ℝ} (px : 0 < x) (py : 0 < y) :
    (x+y)/2 * (2*w/(x+y)) = w ∧
    (1/(2*x*y/(x+y))) = (1/x + 1/y)/2 := by
  constructor <;> field_simp
  ring

theorem rmsSweep (w h c g : I → ℝ) (L M : ℝ)
    (pl : 0 < L) (pm : 0 < M) (pw : ∀ i, 0 ≤ w i)
    (ph : ∀ i, 0 < h i) (pg : ∀ i, 0 < g i)
    (norm : ∑ i, w i = 1) (budget : ∑ i, w i * (1/h i) ≤ M)
    (cost : ∑ i, w i*c i = 1) (sweep : ∑ i, w i * g i ≤ 1)
    (coeff : ∀ i, log L + log (h i) - c i ≤ 2 * log (g i)) :
    L ≤ exp 1 * M := by
  have h₁ := weightedHarmonic w h M pw ph pm norm budget
  have h₂ (i : I) : w i * log L + w i * log (h i) - w i * c i ≤
      2*(w i*g i) - 2*w i := by
    linarith [mul_le_mul_of_nonneg_left (coeff i) (pw i),
      mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos (pg i)) (pw i)]
  have t := sum_le_sum (s:=univ) fun i _ => h₂ i
  rw [sum_sub_distrib,sum_add_distrib,← sum_mul,norm,cost,sum_sub_distrib,← mul_sum,← mul_sum,norm] at t
  apply (log_le_log_iff pl (mul_pos (exp_pos _) pm)).mp
  rw [log_mul (exp_pos _).ne' pm.ne', log_exp]
  linarith

theorem signedPrune {a b δ h ε : ℝ} (pos : 0 < δ) (tiny : δ < 1)
    (mass : ε ≤ a)
    (cost : a*Real.log (1/δ) + b ≤ h) :
    ε*Real.log (1/δ) + b ≤ h := by
  have l := log_nonneg ((le_div_iff₀ pos).mpr (by linarith : 1*δ ≤ (1:ℝ)))
  linarith [mul_le_mul_of_nonneg_right mass l]
end Residual

namespace Residual

theorem rmsWitness {I : Type} [Fintype I] (p u y : I → ℝ) (μ m : ℝ)
    (hp : ∀ i, 0 ≤ p i) (mass : ∑ i, p i = 1)
    (hμ : ∑ i, p i * u i = μ) (hm : ∑ i, p i * y i = m)
    (hu : ∑ i, p i * (u i)^2 ≤ Real.exp 1)
    (hy : ∑ i, p i * (y i)^2 ≤ 1)
    (cross : ∑ i, p i * (u i * y i) ≤ 1)
    (low : 0.6349418 ≤ m) : μ < 1.647639 := by
  let t : ℝ := 0.07733
  let a : ℝ := 1.69674
  have sq : 0 ≤ ∑ i, (p i * (u i)^2 + t^2 * (p i * (y i)^2) +
      a^2 * p i + 2*t * (p i * (u i*y i)) -
      2*a * (p i * u i) - 2*a*t * (p i*y i)) := by
    refine sum_nonneg fun i _ => ?_
    convert mul_nonneg (hp i) (sq_nonneg (u i + t*y i - a)) using 1
    ring
  simp only [sum_sub_distrib, sum_add_distrib, ← mul_sum, mass, hμ, hm] at sq
  dsimp [t, a] at sq
  linarith [Real.exp_one_lt_d9]

end Residual
#print axioms Residual.jordanPower
#print axioms Residual.conflict
#print axioms Residual.accepted
#print axioms Residual.cross
#print axioms Residual.fourSwap
#print axioms Residual.multiRecord
#print axioms Residual.togglePair
#print axioms Residual.prepare
#print axioms Residual.controller
#print axioms Residual.aligned
#print axioms Residual.normBlock
#print axioms Residual.positiveComparison
#print axioms Residual.dominated
#print axioms Residual.goodPaths
#print axioms Residual.closePaths
#print axioms Residual.covariancePrice
#print axioms Residual.antitrade
#print axioms Residual.field
#print axioms Residual.jordanUpper
#print axioms Residual.matchingBudget
#print axioms Residual.blockCost
#print axioms Residual.logCost
#print axioms Residual.bridge
#print axioms Residual.poolRate
#print axioms Residual.coupling
#print axioms Residual.rowBound
#print axioms Residual.rowRate
#print axioms Residual.threshold
#print axioms Residual.splitValid
#print axioms Residual.samePart
#print axioms Residual.orderFree
#print axioms Residual.bipartite
#print axioms Residual.weightedHarmonic
#print axioms Residual.rmsCost
#print axioms Residual.rmsSweep
#print axioms Residual.signedPrune
#print axioms Residual.rmsWitness

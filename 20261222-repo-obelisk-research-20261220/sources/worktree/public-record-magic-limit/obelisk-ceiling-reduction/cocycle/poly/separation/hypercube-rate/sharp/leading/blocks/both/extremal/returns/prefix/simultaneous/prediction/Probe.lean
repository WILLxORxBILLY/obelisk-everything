import Obelisk
import Conditioning
open Finset Prefix Cube Cube.Walk
open scoped InnerProductSpace
noncomputable section
namespace Predict

variable {J : Type} [Fintype J] [Nonempty J]
-- Linear-field obstruction at a penalized maximizer. Each uniform Z read
-- costs d/m on the opposite side, yet supplies a squared covariance gain.
theorem budget (m d t z w u v : ℝ)
    (hm : 0 < m)
    (opt : z + (w-d/m) + t*(u+v/m) ≤ z+w+t*u) :
    t*v ≤ d := by
  field_simp at opt
  linarith

theorem neighborVar (f : J → ℝ) :
    (av f)^2 ≤ av (fun i => (f i)^2) := meanSq f

-- A single star average anticommutes with the opposite bit.
theorem anti {a b v : ℝ} (ha : a ≤ 1) (hb : b ≤ 1)
    (ineq : (a*b)^2 ≤ v) : a+b ≤ 1 + Real.sqrt v := by
  have h : a*b ≤ Real.sqrt v := Real.le_sqrt_of_sq_le ineq
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)]

theorem trade (a b v : J → ℝ)
    (ha : ∀ i, a i ≤ 1) (hb : ∀ i, b i ≤ 1)
    (h : ∀ i, (a i*b i)^2 ≤ v i) :
    av a + av b ≤ 1 + Real.sqrt (av v) := by
  have t := mono (fun i => anti (ha i) (hb i) (h i))
  rw [plus,plus,const] at t
  have u := meanSq (fun i => Real.sqrt (v i))
  have e (i : J) := Real.sq_sqrt ((sq_nonneg _).trans (h i))
  simp only [e] at u
  linarith [Real.le_sqrt_of_sq_le u]

theorem charge {d t cost V : ℝ} (hd : 0 < d) (ht : 0 < t)
    (h : t*cost ≤ d) (inc : d^2*V^2 ≤ d+2*cost) :
    V ≤ Real.sqrt ((t+2)/(t*d)) := by
  apply Real.le_sqrt_of_sq_le
  rw [le_div_iff₀ (by positivity)]
  apply le_of_mul_le_mul_left _ hd
  nlinarith [mul_le_mul_of_nonneg_left inc ht.le]

theorem sumLimit (a b v : J → ℝ) (d t cost z : ℝ)
    (hd : 0 < d) (ht : 0 < t) (h : t*cost ≤ d)
    (inc : d^2*(av v)^2 ≤ d+2*cost)
    (ha : ∀ i, a i ≤ 1) (hb : ∀ i, b i ≤ 1)
    (hv : ∀ i, (a i*b i)^2 ≤ v i) (reward : z ≤ av a + av b + t) :
    z ≤ 1 + Real.sqrt (Real.sqrt ((t+2)/(t*d))) + t := by
  linarith [trade a b v ha hb hv,Real.sqrt_le_sqrt (charge hd ht h inc)]

-- Selecting a codeword from training blocks, and evaluating on test blocks.
omit [Fintype J] [Nonempty J] in
theorem selection {f g : J → ℝ} {a b : J} {u : ℝ}
    (close : ∀ i, |f i - g i| ≤ u) (opt : g a ≤ g b) :
    f a ≤ f b + 2*u := by
  linarith [(abs_le.mp (close a)).2,(abs_le.mp (close b)).1]
theorem combine {p q x y a b : ℝ} (P : p ≤ x+a) (Q : q ≤ y+b)
    (h : x+y ≤ 1) : p+q ≤ 1+a+b := by linarith

theorem riskSum {pz py u : ℝ}
    (h : (1-2*pz)+(1-2*py) ≤ 1+u) : (1-u)/2 ≤ pz+py := by linarith
theorem transposeRisk {pz py u : ℝ}
    (h : (1-2*pz)+(1-2*py) ≤ 1+u) : (1-u)/4 ≤ max pz py := by
  linarith [le_max_left pz py,le_max_right pz py]

-- A weighted matching sweep, allowing the left array to be restricted
-- by an adaptive query mask.
variable {D E : Type} [DecidableEq D] [Fintype D]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]
theorem adaptiveSweep (L R : X D → E)
    (supp : ∀ x y, ¬inc x y → ⟪L x,R y⟫_ℝ = 0)
    (c : ℝ) (t : D → X D → ℝ) (unit : ∀ i x, c^2+(t i x)^2=1)
    (l r : ℝ) (hl : ∑ x, ‖L x‖^2 ≤ l^2)
    (hr : ∑ x, ‖R x‖^2 ≤ r^2) (p : 0 < l) (q : 0 < r) :
    c^(Fintype.card D-1) * (∑ x, ∑ i, t i x * ⟪L x,R (flip x i)⟫_ℝ) ≤ l*r := by
  obtain ⟨A,B,n,_,_,h⟩ := sweep L R supp c t unit univ
  have e : ∑ x, ⟪L x,A x⟫_ℝ =
      c^(Fintype.card D-1) * ∑ x, ∑ i, t i x * ⟪L x,R (flip x i)⟫_ℝ := by
    simp_rw [h,card_univ,← mul_sum]
  have k : 0 ≤ ∑ x, ‖r • L x-l • A x‖^2 := by positivity
  simp only [norm_sub_sq_real,real_inner_smul_left,real_inner_smul_right,norm_smul,
    mul_pow,Real.norm_eq_abs,sq_abs,sum_sub_distrib,sum_add_distrib,← mul_sum] at k
  rw [sum_add_distrib] at n
  have z : 0 ≤ ∑ x, ‖B x‖^2 := by positivity
  have w : ∑ x, ‖A x‖^2 ≤ r^2 := by linarith
  rw [← e]
  apply le_of_mul_le_mul_left _ (mul_pos p q)
  nlinarith only [k,mul_le_mul_of_nonneg_left hl (sq_nonneg r),
    mul_le_mul_of_nonneg_left w (sq_nonneg l)]

theorem deficit {p g e b m : ℝ}
    (h : b^2-e ≤ m) (up : m ≤ p*g^2+(1-p)*b^2)
    (gap : g^2 < b^2) : p ≤ e/(b^2-g^2) := by
  rw [le_div_iff₀ (by linarith)]
  nlinarith

theorem bestBit (x y : ℕ) : (if x ≤ y then x else y) = min x y := by
  split <;> omega

def hide (_ : Bool) := ()
theorem lower {Y : Type} (f : Bool → Y)
    (recovers : ∃ g : {y // ∃ x, f x = y} → Bool, ∀ x, g ⟨f x,x,rfl⟩ = x) :
    f true ≠ f false := by
  intro h
  have z := (Obelisk.recovery_iff_constant_on_fibres f id).mp recovers true false h
  contradiction
theorem repair :
    ∃ g : {y // ∃ x : Bool, (hide x,x) = y} → Bool,
      ∀ x, g ⟨(hide x,x),x,rfl⟩ = x := by exact ⟨fun y => y.val.2,fun _ => rfl⟩

theorem dualStep {n : ℕ} (a b : Obelisk.BinarySign.Word n)
    (x : Obelisk.BinarySign.Mask n) (p : Fin 4) :
    (a.mul b).act x p = a.act (b.act x p).1 (b.act x p).2 :=
  Obelisk.BinarySign.compiled_action a b x p

-- For a regular d-cube, summing covariance squares over ordered pairs
-- inside stars costs at most twice all distinct pair entries, plus d diagonals.
omit [Nonempty J] in
theorem incidenceSquares {I : Type} [Fintype I] [DecidableEq I]
    (B : J → Finset I) (C : I → I → ℝ) (d : ℕ) (hd : ∀ j, (B j).card = d)
    (common : ∀ x y, x ≠ y → #{j | x ∈ B j ∧ y ∈ B j} ≤ 2)
    (diag : ∀ i, C i i ^ 2 ≤ 1) :
    (∑ j, ∑ x ∈ B j, ∑ y ∈ B j, C x y ^ 2) ≤
      Fintype.card J * (d:ℝ) + 2 * ∑ x, ∑ y, C x y ^ 2 := by
  let f := fun j x y => if x ∈ B j ∧ y ∈ B j then C x y ^ 2 else 0
  have eq (j : J) :
      ∑ x ∈ B j, ∑ y ∈ B j, C x y ^ 2 = ∑ x, ∑ y, f j x y := by
    simp only [f,ite_and,← ite_sum_zero,← sum_filter,filter_mem_eq_inter,univ_inter]
  simp_rw [eq]
  have e (x y : I) : ∑ j, f j x y ≤
      (if x = y then (∑ j, if x ∈ B j then (1:ℝ) else 0) else 0) + 2*C x y ^ 2 := by
    by_cases w : x = y
    · subst y
      rw [ite_eq_left rfl]
      apply le_add_of_le_of_nonneg _ (by positivity)
      apply sum_le_sum
      intro j _
      by_cases h : x ∈ B j
      · simpa [f,h] using diag x
      · simp [f,h]
    rw [ite_eq_right w,zero_add]
    simp only [f,← sum_filter,sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast common x y w) (sq_nonneg _)
  have h := sum_le_sum (s := univ) fun x _ => sum_le_sum (s := univ) fun y _ => e x y
  simp only [sum_add_distrib,sum_ite_eq,mem_univ,ite_true,← mul_sum] at h
  rw [sum_comm]
  simp_rw [sum_comm (s := (univ : Finset J)) (t := (univ : Finset I))]
  rw [sum_comm (f := fun x j => if x ∈ B j then (1:ℝ) else 0)] at h
  simpa [← sum_filter,filter_mem_eq_inter,hd] using h

theorem bothBranches (p q px qx py qy a b δ : ℝ)
    (l : p ≤ (px+py)/2) (r : q ≤ (qx+qy)/2)
    (u : px+qx ≤ 1+δ+a) (v : py+qy ≤ 1+δ+b) :
    p+q ≤ 1+δ+(a+b)/2 := by linarith

theorem forecast {ρ B G p m e r cut smooth : ℝ}
    (hr : 0 < r) (gap : G^2 < B^2)
    (power : (1-1/r)*B^2 ≤ ρ) (pinch : ρ - 2*B*cut ≤ e)
    (localize : e-smooth ≤ m)
    (branches : m ≤ p*G^2+(1-p)*B^2) :
    p ≤ (B^2/r+2*B*cut+smooth)/(B^2-G^2) := by
  apply deficit _ branches gap
  have h : (1-1/r)*B^2 = B^2-B^2/r := by field_simp
  linarith

theorem fixed5 {a b c d e : ℝ} (he : e ≤ 1/1000000000)
    (ha : 86444600/1000000000 ≤ a+e)
    (hb : b-e ≤ 66807427/1000000000)
    (hc : 76813673/1000000000 ≤ c+e)
    (hd : d-e ≤ 58853725/1000000000) :
    b < 7/100 ∧ 7/100 < a ∧ d < 7/100 ∧ 7/100 < c := by
  constructor
  · linarith
  exact ⟨by linarith,by linarith,by linarith⟩

-- Coordinates chosen from the two complementary lists.
theorem disjointFlip {I J : Type} (adj : I → J → Prop) (L : I → Prop) (R : J → Prop)
    (ok : ∀ i j, L i → R j → ¬adj i j) (i : I) (j : J)
    (e : adj i j) : ¬(L i ∧ R j) := by
  rintro ⟨x,y⟩
  exact ok i j x y e

theorem patch (f g a b x y h z scale : ℝ) (pos : 0 ≤ scale)
    (cov : f+g ≤ 1) (p : x ≤ f*scale+a) (q : y ≤ g*scale+b)
    (step : z ≤ x+y+h) : z ≤ scale+a+b+h := by
  linarith [mul_le_mul_of_nonneg_right cov pos]

-- Two pinching losses for the two coordinate lists use a common query budget.
theorem maskLoss {t u x z : ℝ} (ht : 0 ≤ t) (hu : 0 ≤ u)
    (c : t+u ≤ z) (h : x ≤ Real.sqrt t + Real.sqrt u)
    (h0 : 0 ≤ x) : x^2 ≤ 2*z := by
  nlinarith [sq_nonneg (Real.sqrt t-Real.sqrt u),
      Real.sq_sqrt ht,Real.sq_sqrt hu,pow_le_pow_left₀ h0 h 2]

theorem qcost {s t a b : ℝ} (h : t^2 ≤ a) (hs : 0 ≤ s) 
    (e : s ≤ t+b)  : s^2 ≤ a+2*t*b+b^2 := by
  nlinarith [pow_le_pow_left₀ hs e 2]

theorem physicalCut {B x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y)
    (bx : x ≤ B) (byy : y ≤ B) : x^2-y^2 ≤ 2*B*|x-y| := by
  calc
    _ = (x+y)*(x-y) := by ring
    _ ≤ (x+y)*|x-y| := mul_le_mul_of_nonneg_left (le_abs_self _) (by linarith)
    _ ≤ _ := mul_le_mul_of_nonneg_right (by linarith) (abs_nonneg _)

theorem hybridRisk {a e n : ℝ} (en : 0 ≤ e)
    (h : (1-n)/4 ≤ a) (u : a ≤ (1+n)/4+e) : |a-1/4| ≤ n/4+e := by
  rw [abs_le]
  constructor <;> linarith

theorem productLoss {r s : ℝ} (h : 1 ≤ r) (p : 0 ≤ s) (q : s^2 = 1-1/r) :
    r*(1-s)/2 ≤ 1/2 := by
  have e : 0 < r := by linarith
  have k : s ≤ 1 := by nlinarith [one_div_pos.mpr e]
  have j : r*s^2 = r-1 := by rw [q]; field_simp
  nlinarith [mul_le_mul_of_nonneg_left (show s^2 ≤ s by nlinarith) e.le]

end Predict
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Predict.budget
#print axioms Predict.neighborVar
#print axioms Predict.anti
#print axioms Predict.trade
#print axioms Predict.charge
#print axioms Predict.sumLimit
#print axioms Predict.selection
#print axioms Predict.combine
#print axioms Predict.riskSum
#print axioms Predict.transposeRisk
#print axioms Predict.adaptiveSweep
#print axioms Predict.deficit
#print axioms Predict.bestBit
#print axioms Predict.lower
#print axioms Predict.repair
#print axioms Predict.dualStep
#print axioms Predict.incidenceSquares
#print axioms Predict.bothBranches
#print axioms Predict.forecast
#print axioms Predict.fixed5
#print axioms Predict.disjointFlip
#print axioms Predict.patch
#print axioms Predict.maskLoss
#print axioms Predict.qcost
#print axioms Predict.physicalCut
#print axioms Predict.hybridRisk
#print axioms Predict.productLoss

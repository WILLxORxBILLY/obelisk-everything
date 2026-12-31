import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/- All worlds in Ω are attained. Weights need only be positive for the quadratic budget. -/
set_option autoImplicit false
namespace SignedReceipt
open Finset
open scoped Classical
noncomputable section

variable {Ω A B C : Type*} [Fintype Ω]

def same (r : Ω → A) (v : Ω → ℝ) := ∀ i j, r i = r j → v i = v j
def finer (r : Ω → A) (s : Ω → B) := ∀ i j, s i = s j → r i = r j
def join (r : Ω → A) (s : Ω → B) := fun i => (r i, s i)

def mass (w : Ω → ℝ) (r : Ω → A) (a : A) : ℝ :=
  ∑ i, if r i = a then w i else 0
def moment (w y : Ω → ℝ) (r : Ω → A) (a : A) : ℝ :=
  ∑ i, if r i = a then w i * y i else 0
def predict (w y : Ω → ℝ) (r : Ω → A) (i : Ω) : ℝ :=
  moment w y r (r i) / mass w r (r i)
def distSq (w u v : Ω → ℝ) : ℝ := ∑ i, w i * (u i - v i)^2
def U (w y : Ω → ℝ) (r : Ω → A) : ℝ := distSq w y (predict w y r)
def gain (w y : Ω → ℝ) (r : Ω → A) (s : Ω → B) : ℝ :=
  distSq w (predict w y s) (predict w y r)

variable {w : Ω → ℝ} (hw : ∀ i, 0 < w i)
include hw
theorem mass_pos (r : Ω → A) (i : Ω) : 0 < mass w r (r i) := by
  apply sum_pos' (fun j _ => ?_) ⟨i,mem_univ _,by simpa using hw i⟩
  split <;> first | exact (hw j).le | exact le_rfl

theorem zero_dist (u v : Ω → ℝ) : distSq w u v = 0 ↔ u=v := by
  have nn (i : Ω) (_ : i ∈ univ) := mul_nonneg (hw i).le (sq_nonneg (u i-v i))
  unfold distSq
  rw [sum_eq_zero_iff_of_nonneg nn]
  constructor
  · intro h
    funext i
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp (h i (mem_univ _))).resolve_left
      (hw i).ne'))
  · intro h
    simp [h]

theorem fixed (r : Ω → A) {v : Ω → ℝ} (hv : same r v) : predict w v r = v := by
  funext i
  apply (div_eq_iff (mass_pos hw r i).ne').mpr
  unfold moment mass
  rw [mul_sum]
  refine sum_congr rfl (fun j _ => ?_)
  split
  · rename_i h
    rw [hv j i h,mul_comm]
  · simp

omit hw in
theorem measurable (w y : Ω → ℝ) (r : Ω → A) : same r (predict w y r) := by
  intro i j h
  unfold predict
  rw [h]

theorem recover (y : Ω → ℝ) (r : Ω → A) : U w y r = 0 ↔ same r y := by
  unfold U
  rw [zero_dist hw]
  exact ⟨fun h => h.symm ▸ measurable w y r,fun h => (fixed hw r h).symm⟩

theorem cell (y : Ω → ℝ) (r : Ω → A) (a : A) :
    ∑ i, (if r i = a then w i * (y i - predict w y r i) else 0) = 0 := by
  by_cases h : ∃ i, r i = a
  · obtain ⟨i,rfl⟩ := h
    calc
      _ = moment w y r (r i) - mass w r (r i) * predict w y r i := by
        unfold moment mass
        rw [sum_mul, ← sum_sub_distrib]
        refine sum_congr rfl (fun j _ => ?_)
        split
        · rename_i hj
          rw [measurable w y r j i hj,mul_sub]
        · simp
      _ = 0 := by
        unfold predict
        rw [mul_div_cancel₀ _ (mass_pos hw r i).ne',sub_self]
  · push Not at h
    simp [h]

theorem ortho [Fintype A] (y : Ω → ℝ) (r : Ω → A) (v : A → ℝ) :
    ∑ i, w i * (y i - predict w y r i) * v (r i) = 0 := by
  have h : ∑ a, (∑ i, (if r i = a then w i * (y i - predict w y r i) else 0)) * v a = 0 := by
    simp [cell hw]
  simp_rw [sum_mul] at h
  rw [sum_comm] at h
  simpa [ite_mul] using h

theorem test [Fintype A] (y z : Ω → ℝ) (r : Ω → A) (hz : same r z) :
    ∑ i, w i * (y i - predict w y r i) * z i = 0 := by
  have h := ortho hw y r (fun a => moment w z r a / mass w r a)
  change ∑ i, w i * (y i - predict w y r i) * predict w z r i = 0 at h
  rwa [fixed hw r hz] at h

theorem projection [Fintype A] (y z : Ω → ℝ) (r : Ω → A) (hz : same r z) :
    distSq w y z = U w y r + distSq w (predict w y r) z := by
  have h := test hw y (fun i => predict w y r i-z i) r (by
    intro i j h
    dsimp
    rw [measurable w y r i j h,hz i j h])
  unfold U distSq
  let p := predict w y r
  have id (i : Ω) : w i * (y i-z i)^2 = w i * (y i-p i)^2 + w i * (p i-z i)^2 +
      2 * (w i * (y i-p i) * (p i-z i)) := by ring
  simp_rw [id]
  rw [sum_add_distrib,sum_add_distrib,← mul_sum]
  unfold p
  rw [h,mul_zero,add_zero]

theorem refine_one [Fintype B] (y : Ω → ℝ) {r : Ω → A} {s : Ω → B} (h : finer r s) :
    U w y r = U w y s + gain w y r s :=
  projection hw y (predict w y r) s (fun i j e => measurable w y r i j (h i j e))

theorem no_gain [Fintype B] (y : Ω → ℝ) {r : Ω → A} {s : Ω → B} (h : finer r s) :
    U w y r = U w y s ↔ predict w y s = predict w y r := by
  rw [refine_one hw y h, add_eq_left]
  exact zero_dist hw _ _

theorem nonneg (y : Ω → ℝ) (r : Ω → A) : 0 ≤ U w y r :=
  sum_nonneg (fun i _ => mul_nonneg (hw i).le (sq_nonneg _))

theorem decreasing [Fintype B] (y : Ω → ℝ) {r : Ω → A} {s : Ω → B} (h : finer r s) :
    U w y s ≤ U w y r := by
  rw [refine_one hw y h]
  exact le_add_of_nonneg_right (sum_nonneg (fun i _ => mul_nonneg (hw i).le (sq_nonneg _)))

theorem universal [Fintype A] [Fintype B] {r : Ω → A} {s : Ω → B} (h : finer r s) :
    (∀ y : Ω → ℝ, (∀ i, y i ^ 2 = 1) → U w y r = U w y s) ↔ finer s r := by
  constructor
  · intro hu i j hij
    let y (k : Ω) : ℝ := if s k = s i then 1 else -1
    have hy : same s y := by
      intro k l e
      simp [y,e]
    have z : U w y r = 0 := by
      rw [hu y (by intro k; unfold y; split <;> norm_num)]
      exact (recover hw y s).mpr hy
    have eq := (recover hw y r).mp z i j hij
    by_contra hn
    norm_num [y,Ne.symm hn] at eq
  · intro ht y _
    exact le_antisymm (decreasing hw y ht) (decreasing hw y h)

theorem stage [Fintype A] [Fintype B] (y : Ω → ℝ) (r : Ω → A) (s : Ω → B) :
    U w y r + gain w y s (join r s) = U w y s + gain w y r (join r s) := by
  have a := refine_one hw y (r:=r) (s:=join r s) (fun _ _ h => congrArg Prod.fst h)
  have b := refine_one hw y (r:=s) (s:=join r s) (fun _ _ h => congrArg Prod.snd h)
  linarith only [a,b]

theorem adaptive [Fintype A] (y : Ω → ℝ) (r : ℕ → Ω → A) (n : ℕ) :
    U w y (r 0) + ∑ j ∈ range n, gain w y (r (j+1)) (join (r j) (r (j+1))) =
    U w y (r n) + ∑ j ∈ range n, gain w y (r j) (join (r j) (r (j+1))) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,sum_range_succ]
    linarith only [ih,stage hw y (r n) (r (n+1))]

theorem adaptive_full [Fintype A] (y : Ω → ℝ) (r : ℕ → Ω → A) (n : ℕ)
    (step : ∀ j, finer (r j) (r (j+1))) :
    U w y (r 0) = U w y (r n) + ∑ j ∈ range n, gain w y (r j) (r (j+1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ]
    linarith only [ih,refine_one hw y (step n)]

theorem signed [Fintype A] (y : Ω → ℝ) (r : Ω → A)
    (sy : ∀ i, y i^2=1) (norm : ∑ i, w i=1) :
    U w y r + ∑ i, w i * (predict w y r i)^2 = 1 := by
  have h := projection hw y (fun _ => 0) r (fun _ _ _ => rfl)
  simpa [distSq,sy,norm] using h.symm

theorem defect [Fintype A] (y : Ω → ℝ) (r : Ω → A)
    (sy : ∀ i, y i^2=1) (norm : ∑ i, w i=1) :
    U w y r = ∑ i, w i * (1-(predict w y r i)^2) := by
  simp_rw [mul_sub,mul_one]
  rw [sum_sub_distrib,norm]
  linarith only [signed hw y r sy norm]

def mean (w y : Ω → ℝ) := ∑ i, w i * y i
def radiusSq (w y : Ω → ℝ) (r : Ω → A) := (mean w y)^2 + U w y r
def g (m : ℝ) := Real.binEntropy ((1-m)/2)
def Cnd (w y : Ω → ℝ) (r : Ω → A) := ∑ i, w i * g (predict w y r i)

omit hw in
theorem g_max (m : ℝ) : g m = Real.log 2 ↔ m = 0 := by
  rw [g,Real.binEntropy_eq_log_two]
  constructor <;> intro h <;> linarith

theorem radius [Fintype A] (y : Ω → ℝ) (r : Ω → A)
    (sy : ∀ i, y i^2=1) (norm : ∑ i, w i=1) :
    radiusSq w y r + distSq w (predict w y r) (fun _ => mean w y) = 1 := by
  have h := projection hw y (fun _ => mean w y) r (fun _ _ _ => rfl)
  have z : distSq w y (fun _ => mean w y) = 1 - (mean w y)^2 := by
    let m := mean w y
    have id (i : Ω) : w i * (y i-m)^2 = w i - 2 * (w i*y i) * m + w i * m^2 := by
      rw [sub_sq, sy]
      ring
    change ∑ i, w i * (y i-m)^2 = 1 - m^2
    simp_rw [id]
    rw [sum_add_distrib,sum_sub_distrib,← sum_mul,← sum_mul,← mul_sum,norm]
    change 1 - 2 * m * m + 1 * m^2 = _
    ring
  unfold radiusSq
  linarith only [z,h]

theorem condition_max (y : Ω → ℝ) (r : Ω → A) (norm : ∑ i, w i=1) :
    Cnd w y r = Real.log 2 ↔ predict w y r = fun _ => 0 := by
  have z : ∑ i, w i * (Real.log 2 - g (predict w y r i)) = Real.log 2 - Cnd w y r := by
    simp_rw [mul_sub]
    rw [sum_sub_distrib,← sum_mul,norm,one_mul]
    rfl
  have nn (i : Ω) (_ : i ∈ univ) : 0 ≤ w i * (Real.log 2 - g (predict w y r i)) :=
    mul_nonneg (hw i).le (sub_nonneg.mpr Real.binEntropy_le_log_two)
  rw [eq_comm,← sub_eq_zero,← z,sum_eq_zero_iff_of_nonneg nn]
  constructor
  · intro h
    funext i
    exact (g_max _).mp (sub_eq_zero.mp ((mul_eq_zero.mp (h i (mem_univ _))).resolve_left
      (hw i).ne')).symm
  · intro h i _
    rw [h,(g_max 0).mpr rfl,sub_self,mul_zero]

theorem circle [Fintype A] (y : Ω → ℝ) (r : Ω → A)
    (sy : ∀ i, y i^2=1) (norm : ∑ i, w i=1) :
    Cnd w y r = Real.log 2 ↔ mean w y = 0 ∧ radiusSq w y r = 1 := by
  rw [condition_max hw y r norm]
  have h := radius hw y r sy norm
  constructor
  · intro zero
    have μ := ortho hw y r (fun _ => 1)
    simp [zero] at μ
    change mean w y = 0 at μ
    exact ⟨μ,by simpa [distSq,zero,μ] using h⟩
  · rintro ⟨μ,one⟩
    rw [one,μ,add_eq_left] at h
    exact (zero_dist hw _ _).mp h

theorem apex (y : Ω → ℝ) (r : Ω → A) :
    g (Real.sqrt (radiusSq w y r)) = Real.log 2 ↔ mean w y = 0 ∧ same r y := by
  rw [g_max, radiusSq, Real.sqrt_eq_zero (add_nonneg (sq_nonneg _) (nonneg hw y r)),
    add_eq_zero_iff_of_nonneg (sq_nonneg _) (nonneg hw y r),sq_eq_zero_iff,recover hw]

/- Compression of signed multiplication on any retained coefficient. -/
omit hw in
theorem pull_out (y z : Ω → ℝ) (r : Ω → A) (hz : same r z) (i : Ω) :
    predict w (fun j => z j * y j) r i = z i * predict w y r i := by
  unfold predict moment
  rw [← mul_div_assoc,mul_sum]
  congr 1
  refine sum_congr rfl (fun j _ => ?_)
  split
  · rename_i e
    dsimp
    rw [hz j i e]
    ring
  · simp

def D (w y : Ω → ℝ) (r : Ω → A) (z : Ω → ℝ) :=
  predict w (fun i => y i * (z i * y i - predict w (fun j => z j * y j) r i)) r

theorem compressed (y z : Ω → ℝ) (r : Ω → A) (hz : same r z)
    (sy : ∀ i, y i ^ 2 = 1) (i : Ω) :
    D w y r z i = z i * (1-(predict w y r i)^2) := by
  let v (k : Ω) := z k * predict w y r k
  have hv : same r v := by
    intro a b e
    simp [v,hz a b e,measurable w y r a b e]
  have h : D w y r z i = predict w z r i - predict w (fun j => v j * y j) r i := by
    unfold D
    unfold predict
    rw [← sub_div]
    congr 1
    unfold moment
    rw [← sum_sub_distrib]
    refine sum_congr rfl (fun j _ => ?_)
    split
    · have hp := pull_out (w:=w) y z r hz j
      unfold predict moment at hp
      dsimp at hp ⊢
      rw [hp]
      unfold v predict moment
      linear_combination w j * z j * sy j
    · simp
  rw [h,fixed hw r hz,pull_out (w:=w) y v r hv]
  unfold v
  ring

/- Conditional information in nats. Cross entropy minus entropy of the finer prediction.
   The real logarithm is total. The theorem concerns nested records of a single law. -/
def kl (m n : ℝ) :=
  -(1-m)/2 * Real.log ((1-n)/2) - (1-(1-m)/2) * Real.log (1-(1-n)/2) - g m

def info (w y : Ω → ℝ) (r : Ω → A) (s : Ω → B) :=
  ∑ i, w i * kl (predict w y s i) (predict w y r i)

theorem chain [Fintype A] [Fintype B] (y : Ω → ℝ) {r : Ω → A} {s : Ω → B} (h : finer r s) :
    Cnd w y r = Cnd w y s + info w y r s := by
  let f (n : ℝ) := (Real.log ((1-n)/2) - Real.log (1-(1-n)/2))/2
  let v (i : Ω) := f (predict w y r i)
  have hv : same r v := fun i j e => congrArg f (measurable w y r i j e)
  have hs : same s v := fun i j e => hv i j (h i j e)
  have id (i : Ω) : w i * kl (predict w y s i) (predict w y r i) =
      w i * g (predict w y r i) - w i * g (predict w y s i) +
      w i * (y i - predict w y r i) * v i -
      w i * (y i - predict w y s i) * v i := by
    unfold kl v f g Real.binEntropy
    simp_rw [Real.log_inv]
    ring
  unfold info Cnd
  simp_rw [id]
  rw [sum_sub_distrib,sum_add_distrib,sum_sub_distrib,test hw y v r hv,test hw y v s hs]
  ring

theorem info_stage [Fintype A] [Fintype B] (y : Ω → ℝ) (r : Ω → A) (s : Ω → B) :
    Cnd w y r + info w y s (join r s) = Cnd w y s + info w y r (join r s) := by
  have a := chain hw y (r:=r) (s:=join r s) (fun _ _ h => congrArg Prod.fst h)
  have b := chain hw y (r:=s) (s:=join r s) (fun _ _ h => congrArg Prod.snd h)
  linarith only [a,b]

theorem info_adaptive [Fintype A] (y : Ω → ℝ) (r : ℕ → Ω → A) (n : ℕ) :
    Cnd w y (r 0) + ∑ j ∈ range n, info w y (r (j+1)) (join (r j) (r (j+1))) =
    Cnd w y (r n) + ∑ j ∈ range n, info w y (r j) (join (r j) (r (j+1))) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ,sum_range_succ]
    linarith only [ih,info_stage hw y (r n) (r (n+1))]

theorem upper {y : Ω → ℝ} (bound : ∀ i, y i ≤ 1)
    {r : Ω → A} {s : Ω → B} (h : finer r s) (i : Ω) :
    predict w y r i ≤ 1 ∧ (predict w y r i = 1 → predict w y s i = 1) := by
  have d : mass w r (r i) - moment w y r (r i) =
      ∑ j, (if r j = r i then w j * (1-y j) else 0) := by
    unfold mass moment
    rw [← sum_sub_distrib]
    refine sum_congr rfl (fun j _ => ?_)
    split <;> ring
  have nn (j : Ω) (_ : j ∈ univ) : 0 ≤ (if r j = r i then w j * (1-y j) else 0) := by
    split
    · exact mul_nonneg (hw j).le (sub_nonneg.mpr (bound j))
    · exact le_rfl
  unfold predict
  rw [div_le_iff₀ (mass_pos hw r i),div_eq_iff (mass_pos hw r i).ne',
    div_eq_iff (mass_pos hw s i).ne',one_mul,one_mul]
  constructor
  · exact sub_nonneg.mp (d.symm ▸ sum_nonneg nn)
  · intro e
    rw [e,sub_self,eq_comm,sum_eq_zero_iff_of_nonneg nn] at d
    unfold mass moment
    refine sum_congr rfl (fun j _ => ?_)
    split
    · rename_i hj
      have z := d j (mem_univ _)
      rw [ite_eq_left (h j i hj)] at z
      rw [← sub_eq_zero.mp ((mul_eq_zero.mp z).resolve_left (hw j).ne'),mul_one]
    · rfl

omit hw in
theorem pred_neg (w y : Ω → ℝ) (r : Ω → A) (i : Ω) :
    predict w (fun k => -y k) r i = -predict w y r i := by
  unfold predict moment
  simp [← neg_div, ← sum_neg_distrib]
  congr 1
  refine sum_congr rfl (fun j _ => ?_)
  split <;> simp

omit hw in
theorem tangent (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : b=0 → a=0) :
    0 ≤ a * Real.log a - a * Real.log b - (a-b) ∧
    (a * Real.log a - a * Real.log b - (a-b) = 0 → a=b) := by
  by_cases h : a=b
  · simp [h]
  suffices 0 < a * Real.log a - a * Real.log b - (a-b) from
    ⟨this.le,fun e => absurd e this.ne'⟩
  have bp : 0 < b := hb.lt_of_ne (fun e => h ((hs e.symm).trans e))
  rcases ha.eq_or_lt with rfl | ap
  · simpa using bp
  have t := Real.log_lt_sub_one_of_pos (div_pos bp ap)
    (fun e => h ((div_eq_one_iff_eq ap.ne').mp e).symm)
  rw [Real.log_div bp.ne' ap.ne'] at t
  have u := mul_lt_mul_of_pos_left t ap
  rw [mul_sub a (b/a),mul_div_cancel₀ _ ap.ne'] at u
  linarith only [u]

theorem supported {y : Ω → ℝ} (sy : ∀ i, y i^2=1) {r : Ω → A} {s : Ω → B}
    (h : finer r s) (i : Ω) :
    0 ≤ kl (predict w y s i) (predict w y r i) ∧
    (kl (predict w y s i) (predict w y r i) = 0 → predict w y s i = predict w y r i) := by
  have ub (j : Ω) : y j ≤ 1 := by nlinarith [sy j]
  have lb (j : Ω) : -y j ≤ 1 := by nlinarith [sy j]
  obtain ⟨a,x⟩ := upper hw ub h i
  obtain ⟨b,z⟩ := upper hw (y:=fun j => -y j) lb h i
  have c := (upper hw ub (r:=s) (s:=s) (fun _ _ e => e) i).1
  have d := (upper hw (y:=fun j => -y j) lb (r:=s) (s:=s) (fun _ _ e => e) i).1
  simp_rw [pred_neg] at b z d
  let u := (1-predict w y s i)/2
  let v := (1-predict w y r i)/2
  have m := tangent u v (by unfold u; linarith) (by unfold v; linarith) (by
    intro e
    unfold v at e
    unfold u
    linarith [x (by linarith)])
  have p := tangent (1-u) (1-v) (by unfold u; linarith) (by unfold v; linarith) (by
    intro e
    unfold v at e
    unfold u
    linarith [z (by linarith)])
  unfold kl g Real.binEntropy
  simp_rw [Real.log_inv]
  unfold u v at m p
  constructor
  · linarith only [m.1,p.1]
  · intro e
    have eq := m.2 (by linarith only [e,m.1,p.1])
    linarith only [eq]

theorem chain_zero [Fintype A] [Fintype B] {y : Ω → ℝ} (sy : ∀ i, y i^2=1)
    {r : Ω → A} {s : Ω → B} (h : finer r s) :
    Cnd w y r = Cnd w y s ↔ U w y r = U w y s := by
  rw [no_gain hw y h]
  constructor
  · intro e
    have z := chain hw y h
    rw [e,eq_comm,add_eq_left] at z
    unfold info at z
    rw [sum_eq_zero_iff_of_nonneg (fun i _ => mul_nonneg (hw i).le (supported hw sy h i).1)] at z
    funext i
    exact (supported hw sy h i).2 ((mul_eq_zero.mp (z i (mem_univ _))).resolve_left (hw i).ne')
  · intro e
    simp [Cnd,e]

theorem info_nonneg {y : Ω → ℝ} (sy : ∀ i, y i^2=1)
    {r : Ω → A} {s : Ω → B} (h : finer r s) : 0 ≤ info w y r s :=
  sum_nonneg (fun i _ => mul_nonneg (hw i).le (supported hw sy h i).1)

omit hw in
theorem bump {r : Ω → A} {s : Ω → B} (y : Ω → ℝ)
    (univlaw : ∀ w : Ω → ℝ, (∀ k, 0 < w k) → predict w y s = predict w y r)
    (i j : Ω) (e : r i = r j) (d : s i ≠ s j) :
    y i = predict (fun _ => 1) y r j := by
  let b (k : Ω) : ℝ := 1 + if k = i then 1 else 0
  let a (_ : Ω) : ℝ := 1
  have ha : ∀ k, 0 < a k := fun _ => zero_lt_one
  have hb : ∀ k, 0 < b k := by intro k; unfold b; split <;> norm_num
  have z : predict b y s j = predict a y s j := by
    have one (k : Ω) (hk : s k = s j) : b k = a k := by
      have ne : k ≠ i := fun h => d (h ▸ hk)
      simp [b,a,ne]
    have hm : moment b y s (s j) = moment a y s (s j) := by
      refine sum_congr rfl (fun k _ => ?_)
      split <;> first | rfl | rw [one k (by assumption)]
    have hn : mass b s (s j) = mass a s (s j) := by
      refine sum_congr rfl (fun k _ => ?_)
      split <;> first | rfl | rw [one k (by assumption)]
    rw [predict,predict,hm,hn]
  rw [univlaw b hb,univlaw a ha] at z
  have hm : moment b y r (r j) = moment a y r (r j) + y i := by
    have id (k : Ω) : (if r k = r j then b k * y k else 0) =
        (if r k = r j then a k * y k else 0) + if k = i then y i else 0 := by
      by_cases hk : k = i
      · simp [hk,e,b,a]; ring
      · simp [b,a,hk]
    unfold moment
    simp_rw [id]
    simp [sum_add_distrib]
  have hn : mass b r (r j) = mass a r (r j) + 1 := by
    have id (k : Ω) : (if r k = r j then b k else 0) =
        (if r k = r j then a k else 0) + if k = i then 1 else 0 := by
      by_cases hk : k = i
      · simp [hk,e,b,a]
      · simp [b,a,hk]
    unfold mass
    simp_rw [id]
    simp [sum_add_distrib]
  change y i = predict a y r j
  have u : moment a y r (r j) = predict a y r j * mass a r (r j) :=
    (div_eq_iff (mass_pos ha r j).ne').mp rfl
  have v : moment b y r (r j) = predict a y r j * mass b r (r j) :=
    (div_eq_iff (mass_pos hb r j).ne').mp z
  rw [hm,hn] at v
  linarith only [u,v]

theorem on_cell {y : Ω → ℝ} (u : Ω → C) (i : Ω)
    (h : ∀ k, u k = u i → y k = y i) : predict w y u i = y i := by
  apply (div_eq_iff (mass_pos hw u i).ne').mpr
  unfold moment mass
  rw [mul_sum]
  refine sum_congr rfl (fun k _ => ?_)
  split
  · rename_i he
    rw [h k he,mul_comm]
  · simp

omit hw in
theorem all_weights [Fintype B] {r : Ω → A} {s : Ω → B} (h : finer r s) (y : Ω → ℝ) :
    (∀ w : Ω → ℝ, (∀ k, 0 < w k) → U w y r = U w y s) ↔
      ∀ i j, r i = r j → s i ≠ s j → y i = y j := by
  constructor
  · intro hu i j e d
    have law := fun w hw => (no_gain (w:=w) hw y h).mp (hu w hw)
    rw [bump y law i j e d,bump y law j i e.symm d.symm]
    exact measurable _ _ _ _ _ e.symm
  · intro hp w hw
    rw [no_gain hw y h]
    funext i
    by_cases hc : ∃ j, r j = r i ∧ s j ≠ s i
    · obtain ⟨j,e,d⟩ := hc
      have constant (k : Ω) (hk : r k = r i) : y k = y i := by
        by_cases he : s k = s i
        · exact (hp k j (hk.trans e.symm) (fun v => d (v.symm.trans he))).trans (hp j i e d)
        · exact hp k i hk he
      exact (on_cell hw s i (fun k v => constant k (h k i v))).trans (on_cell hw r i constant).symm
    · push Not at hc
      have he (j : Ω) : s j = s i ↔ r j = r i := ⟨h j i,hc j⟩
      simp [predict,moment,mass,he]

#print axioms mass_pos
#print axioms zero_dist
#print axioms fixed
#print axioms measurable
#print axioms recover
#print axioms cell
#print axioms ortho
#print axioms test
#print axioms projection
#print axioms refine_one
#print axioms no_gain
#print axioms nonneg
#print axioms decreasing
#print axioms universal
#print axioms stage
#print axioms adaptive
#print axioms adaptive_full
#print axioms signed
#print axioms defect
#print axioms g_max
#print axioms radius
#print axioms condition_max
#print axioms circle
#print axioms apex
#print axioms pull_out
#print axioms compressed
#print axioms chain
#print axioms info_stage
#print axioms info_adaptive
#print axioms upper
#print axioms pred_neg
#print axioms tangent
#print axioms supported
#print axioms chain_zero
#print axioms info_nonneg
#print axioms bump
#print axioms on_cell
#print axioms all_weights
theorem normalize (r : Ω → A) (y : Ω → ℝ) :
    predict (fun k => w k / ∑ j, w j) y r = predict w y r := by
  funext i
  have pos := sum_pos' (s:=univ) (f:=w) (fun k _ => (hw k).le) ⟨i,mem_univ _,hw i⟩
  have mz : moment (fun k => w k / ∑ j, w j) y r (r i) =
      moment w y r (r i) / ∑ j, w j := by
    unfold moment
    rw [div_eq_mul_inv, sum_mul]
    refine sum_congr rfl (fun k _ => ?_)
    split <;> simp [div_eq_mul_inv, mul_right_comm]
  have ms : mass (fun k => w k / ∑ j, w j) r (r i) =
      mass w r (r i) / ∑ j, w j := by
    unfold mass
    rw [div_eq_mul_inv, sum_mul]
    refine sum_congr rfl (fun k _ => ?_)
    split <;> simp [div_eq_mul_inv]
  rw [predict,predict,mz,ms]
  field_simp

omit hw in
theorem all_probabilities [Fintype B] {r : Ω → A} {s : Ω → B} (h : finer r s) (y : Ω → ℝ) :
    (∀ w : Ω → ℝ, (∀ k, 0 < w k) → ∑ k, w k = 1 → U w y r = U w y s) ↔
      ∀ i j, r i = r j → s i ≠ s j → y i = y j := by
  rw [← all_weights h y]
  constructor
  · intro hu w hw
    rw [no_gain hw y h]
    funext i
    have pos := sum_pos' (s:=univ) (f:=w) (fun k _ => (hw k).le) ⟨i,mem_univ _,hw i⟩
    have hp (k : Ω) := div_pos (hw k) pos
    have z := (no_gain (w:=fun k => w k / ∑ j, w j) hp y h).mp
      (hu _ hp (by simp_rw [div_eq_mul_inv]; rw [← sum_mul,mul_inv_cancel₀ pos.ne']))
    rw [normalize hw,normalize hw] at z
    exact congrFun z i
  · intro hu w hw _
    exact hu w hw

#print axioms normalize
#print axioms all_probabilities

end
end SignedReceipt

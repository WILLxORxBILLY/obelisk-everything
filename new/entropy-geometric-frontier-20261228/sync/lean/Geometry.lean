import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! The conditional squared-radius theorem in natural entropy units.
Only the finite mean-vector and entropy assertions are in this file. -/
namespace SpinReceipt
noncomputable section
open Set Real
set_option autoImplicit false

def F (x : ℝ) := log 2 - binEntropy ((1 + √x) / 2)
def L (x : ℝ) := log ((1+x)/2) - log (1 - (1+x)/2)

@[simp] theorem F_zero : F 0 = 0 := by
  simp [F, one_div]

@[simp] theorem F_one : F 1 = log 2 := by
  norm_num [F]

private theorem L_deriv {x : ℝ} (hx : x ∈ Ioo 0 1) :
    deriv L x = 2 * (1/(1-x^2)) := by
  obtain ⟨h,k⟩ := hx
  have hd := ((hasDerivAt_id' x).const_add 1).div_const 2
  have hp : 0 < 1 + x := by linarith
  have hg : 0 < 1 - x := by linarith
  have hn : 0 < 1 - (1+x)/2 := by linarith
  have hs : 0 < 1 - x^2 := by nlinarith
  have H := hd.log (by dsimp; linarith)
  have J := (hd.const_sub 1).log (by dsimp; linarith)
  unfold L
  exact (H.sub J).deriv.trans (by
    rw [show 1-(1+x)/2 = (1-x)/2 by ring]
    field_simp
    ring)

private theorem L_convex : StrictConvexOn ℝ (Ico 0 1) L := by
  apply StrictMonoOn.strictConvexOn_of_deriv (convex_Ico _ _)
  · apply ContinuousOn.sub
    · apply ContinuousOn.log (by fun_prop)
      intro x hx
      dsimp
      linarith [hx.1]
    · apply ContinuousOn.log (by fun_prop)
      intro x hx
      dsimp
      linarith [hx.2]
  rw [interior_Ico]
  intro x hx y hy hxy
  rw [L_deriv hx, L_deriv hy]
  apply mul_lt_mul_of_pos_left _ (by norm_num)
  apply one_div_lt_one_div_of_lt
  · nlinarith [hy.1,hy.2]
  · nlinarith [hx.1]

private theorem ratio {f : ℝ → ℝ} {s : Set ℝ} (hs : StrictConvexOn ℝ s f)
    (hz : 0 ∈ s) (hf : f 0 = 0) {x y : ℝ} (hy : y ∈ s) (hx : 0 < x) (h : x < y) :
    f x / x < f y / y := by
  have hp := hx.trans h
  have k := hs.slope_strict_mono_adjacent hz hy hx h
  rw [hf, sub_zero, sub_zero] at k
  rw [div_lt_div_iff₀ hx (sub_pos.mpr h)] at k
  rw [div_lt_div_iff₀ hx hp]
  nlinarith

private theorem F_deriv {x : ℝ} (hx : x ∈ Ioo 0 1) :
    deriv F x = (L (√x) / √x) / 4 := by
  have hp := sqrt_pos.2 hx.1
  have hk : √x < 1 := (sqrt_lt' (by norm_num : (0:ℝ)<1)).2 (by linarith [hx.2])
  have hd := ((hasDerivAt_sqrt (ne_of_gt hx.1)).const_add 1).div_const 2
  have hu := hasDerivAt_binEntropy (p := (1 + √x)/2) (by linarith) (by linarith)
  have hv := (hu.comp x hd).const_sub (log 2)
  unfold F
  rw [show (fun x => log 2 - binEntropy ((1 + √x) / 2)) = _ from
    (rfl : _ = (fun x => log 2 - (binEntropy ∘ (fun y => (1 + √y)/2)) x)), hv.deriv]
  unfold L
  field_simp
  ring

theorem F_convex : StrictConvexOn ℝ (Icc 0 1) F := by
  apply StrictMonoOn.strictConvexOn_of_deriv (convex_Icc _ _)
  · unfold F
    fun_prop
  rw [interior_Icc]
  intro x hx y hy hxy
  rw [F_deriv hx,F_deriv hy]
  apply div_lt_div_of_pos_right _ (by norm_num)
  apply ratio L_convex (by norm_num [mem_Ico]) (by unfold L; rw [show 1-(1+(0:ℝ))/2 = (1+0)/2 by norm_num]; ring)
  · exact ⟨sqrt_nonneg _,(sqrt_lt' (by norm_num : (0:ℝ)<1)).2 (by linarith [hy.2])⟩
  · exact sqrt_pos.2 hx.1
  · exact sqrt_lt_sqrt hx.1.le hxy

theorem F_strict {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (hs : x+y ≤ 1) :
    F x + F y < F (x+y) := by
  have hm : x + y ∈ Icc (0:ℝ) 1 := ⟨by linarith, hs⟩
  have ra := ratio F_convex (by simp) F_zero hm hx (by linarith)
  have rb := ratio F_convex (by simp) F_zero hm hy (by linarith)
  have H := add_lt_add ((div_lt_iff₀ hx).mp ra) ((div_lt_iff₀ hy).mp rb)
  rwa [← mul_add, div_mul_cancel₀ _ (by linarith : x+y ≠ 0)] at H

theorem F_add {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hs : x+y ≤ 1) :
    F x + F y ≤ F (x+y) ∧ (F x + F y = F (x+y) ↔ x = 0 ∨ y = 0) := by
  rcases hx.eq_or_lt with h|h
  · simp [← h]
  rcases hy.eq_or_lt with k|k
  · simp [← k]
  have t := F_strict h k hs
  exact ⟨t.le, by simp [t.ne, h.ne', k.ne']⟩

/-- Positive weights on attained cells. -/
structure Law (ι : Type*) [Fintype ι] where
  w : ι → ℝ
  pos : ∀ i, 0 < w i
  norm : ∑ i, w i = 1

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

def Law.avg (p : Law ι) (x : ι → ℝ) := ∑ i, p.w i * x i

theorem Law.nonneg (p : Law ι) {x : ι → ℝ} (h : ∀ i, 0 ≤ x i) :
    0 ≤ p.avg x :=
  Finset.sum_nonneg (fun i _ => mul_nonneg (p.pos i).le (h i))

theorem Law.sub (p : Law ι) (x y : ι → ℝ) :
    p.avg (fun i => x i - y i) = p.avg x - p.avg y := by
  simp [avg, mul_sub, Finset.sum_sub_distrib]

theorem Law.const (p : Law ι) (r : ℝ) : p.avg (fun _ => r) = r := by
  rw [avg,← Finset.sum_mul,p.norm,one_mul]

theorem Law.mono (p : Law ι) {x y : ι → ℝ} (h : ∀ i, x i ≤ y i) :
    p.avg x ≤ p.avg y ∧ (p.avg x = p.avg y ↔ ∀ i, x i = y i) := by
  have le (i : ι) (_ : i ∈ Finset.univ) := mul_le_mul_of_nonneg_left (h i) (p.pos i).le
  refine ⟨Finset.sum_le_sum le, ?_⟩
  unfold avg
  rw [Finset.sum_eq_sum_iff_of_le le]
  exact ⟨fun g i => mul_left_cancel₀ (p.pos i).ne' (g i (Finset.mem_univ _)),
         fun g i _ => by rw [g i]⟩

theorem Law.jensen (p : Law ι) {x : ι → ℝ} (h : ∀ i, x i ∈ Icc (0:ℝ) 1) :
    F (p.avg x) ≤ p.avg (fun i => F (x i)) ∧
    (F (p.avg x) = p.avg (fun i => F (x i)) ↔ ∀ i, x i = p.avg x) := by
  have hr := fun i (_ : i ∈ Finset.univ) => h i
  constructor
  · simpa [avg,smul_eq_mul] using
      F_convex.convexOn.map_sum_le (fun i _ => (p.pos i).le) p.norm hr
  · simpa [avg,smul_eq_mul] using F_convex.map_sum_eq_iff (fun i _ => p.pos i) p.norm hr

def rad (v : κ → ℝ) := ∑ k, (v k)^2

theorem rad_nonneg (v : κ → ℝ) : 0 ≤ rad v :=
  Finset.sum_nonneg (fun _ _ => sq_nonneg _)

theorem rad_zero (v : κ → ℝ) : rad v = 0 ↔ v = 0 := by
  unfold rad
  simp only [Finset.sum_eq_zero_iff_of_nonneg
    (fun k (_ : k ∈ Finset.univ) => sq_nonneg (v k)),Finset.mem_univ,forall_true_left,
    sq_eq_zero_iff,funext_iff,Pi.zero_apply]

structure Cell (ι κ : Type*) [Fintype ι] [Fintype κ] where
  p : Law ι
  a : ι → κ → ℝ
  ball : ∀ i, rad (a i) ≤ 1

namespace Cell
variable (c : Cell ι κ)

def b (k : κ) := c.p.avg (fun i => c.a i k)
def v := c.p.avg (fun i => rad (c.a i - c.b))
def charge := c.p.avg (fun i => F (rad (c.a i))) - F (rad c.b)

theorem v_nonneg : 0 ≤ c.v := c.p.nonneg (fun _ => rad_nonneg _)

theorem v_zero : c.v = 0 ↔ ∀ i, c.a i = c.b := by
  have e := (c.p.mono (x := fun _ => 0) (y := fun i => rad (c.a i - c.b))
    (fun _ => rad_nonneg _)).2
  rw [c.p.const,eq_comm] at e
  simpa only [v,eq_comm (a := (0:ℝ)),rad_zero,sub_eq_zero] using e

theorem energy : c.p.avg (fun i => rad (c.a i)) = rad c.b + c.v := by
  have per (k : κ) : ∑ i, c.p.w i * (c.a i k)^2 =
      c.b k ^ 2 + ∑ i, c.p.w i * (c.a i k - c.b k)^2 := by
    have eq (i : ι) : c.p.w i * (c.a i k - c.b k)^2 =
        c.p.w i * c.a i k ^ 2 - 2 * c.b k * (c.p.w i * c.a i k) +
        c.p.w i * (c.b k)^2 := by ring
    simp_rw [eq]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
        ← Finset.sum_mul, c.p.norm]
    change _ = c.b k ^ 2 + (_ - 2 * c.b k * c.b k + 1 * (c.b k)^2)
    ring
  simp only [v, rad, Law.avg, Finset.mul_sum, Pi.sub_apply]
  rw [Finset.sum_comm]
  simp_rw [per]
  rw [Finset.sum_add_distrib]
  congr 1
  exact Finset.sum_comm

theorem capacity : rad c.b + c.v ≤ 1 := by
  rw [← c.energy]
  exact (c.p.mono (y := fun _ => 1) c.ball).1.trans_eq (c.p.const 1)

theorem fixed :
    F (rad c.b + c.v) - F (rad c.b) ≤ c.charge ∧
    (F (rad c.b + c.v) - F (rad c.b) = c.charge ↔
      ∀ i, rad (c.a i) = rad c.b + c.v) := by
  have h := c.p.jensen (x := fun i => rad (c.a i))
    (fun i => ⟨rad_nonneg _,c.ball i⟩)
  rw [c.energy] at h
  unfold charge
  exact ⟨by linarith [h.1],by rw [sub_left_inj];exact h.2⟩

theorem universal :
    F c.v ≤ c.charge ∧
    (F c.v = c.charge ↔ (c.b = 0 ∨ c.v = 0) ∧ ∀ i, rad (c.a i) = rad c.b + c.v) := by
  obtain ⟨h,k⟩ := F_add (rad_nonneg c.b) c.v_nonneg c.capacity
  obtain ⟨q,r⟩ := c.fixed
  rw [rad_zero] at k
  refine ⟨by linarith, ?_⟩
  rw [← k,← r]
  constructor
  · intro he
    constructor <;> linarith
  · rintro ⟨he,hf⟩
    linarith
end Cell


theorem Law.add (p : Law ι) (x y : ι → ℝ) :
    p.avg (fun i => x i + y i) = p.avg x + p.avg y := by
  simp [avg, mul_add, Finset.sum_add_distrib]

theorem Law.mul (p : Law ι) (u : ℝ) (x : ι → ℝ) :
    p.avg (fun i => u * x i) = u * p.avg x := by
  unfold avg
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intros
  ring

theorem Law.threshold (p : Law ι) {x y : ι → ℝ}
    (h : ∀ i, 0 ≤ x i ∧ x i ≤ y i ∧ y i ≤ 1) :
    ∃ t ∈ Icc (0:ℝ) 1, p.avg (fun i => max (x i) t) = p.avg y := by
  let f := fun t => p.avg (fun i => max (x i) t)
  have hc : Continuous f := by
    unfold f avg
    fun_prop
  have e : f 0 = p.avg x := by
    unfold f
    simp_rw [fun i => max_eq_left (h i).1]
  have d : f 1 = 1 := by
    unfold f
    simp_rw [fun i => max_eq_right ((h i).2.1.trans (h i).2.2)]
    exact p.const _
  apply intermediate_value_Icc (show (0:ℝ) ≤ 1 by norm_num) hc.continuousOn
  rw [mem_Icc,e,d]
  exact ⟨(p.mono (fun i => (h i).2.1)).1,
    (p.mono (y := fun _ => 1) (fun i => (h i).2.2)).1.trans_eq (p.const 1)⟩

private theorem tangent {t x y : ℝ} (ht : t ∈ Ioo 0 1)
    (hx : 0 ≤ x) (hxy : x ≤ y) (hy : y ≤ 1) (hne : y ≠ max x t) :
    F (max x t) + deriv F t * (y - max x t) < F y := by
  have hd : DifferentiableAt ℝ F t := by
    have hk : √t < 1 := (sqrt_lt' (by norm_num : (0:ℝ)<1)).2 (by linarith [ht.2])
    have hu := hasDerivAt_binEntropy (p := (1 + √t)/2) (by positivity) (by linarith)
    exact ((hu.comp t (((hasDerivAt_sqrt ht.1.ne').const_add 1).div_const 2)).const_sub
      (log 2)).differentiableAt
  have mt : t ∈ Icc (0:ℝ) 1 := ⟨ht.1.le,ht.2.le⟩
  have my : y ∈ Icc (0:ℝ) 1 := ⟨hx.trans hxy,hy⟩
  rcases le_or_gt x t with le|lt
  · rw [max_eq_right le] at hne ⊢
    rcases hne.lt_or_gt with l|g
    · have sl := F_convex.slope_lt_deriv my mt l hd
      rw [slope_def_field,div_lt_iff₀ (by linarith : 0 < t-y)] at sl
      nlinarith
    · have sl := F_convex.deriv_lt_slope mt my g hd
      rw [slope_def_field,lt_div_iff₀ (by linarith : 0 < y-t)] at sl
      nlinarith
  · rw [max_eq_left lt.le] at hne ⊢
    have sl := F_convex.deriv_lt_slope mt (y := x) ⟨hx,hxy.trans hy⟩ lt hd
    rw [slope_def_field] at sl
    have q := sl.trans (F_convex.slope_strict_mono_adjacent mt my lt
      (lt_of_le_of_ne hxy hne.symm))
    rw [lt_div_iff₀ (by linarith [lt_of_le_of_ne hxy hne.symm] : 0 < y-x)] at q
    linarith

theorem Law.fill (p : Law ι) {x y : ι → ℝ}
    (h : ∀ i, 0 ≤ x i ∧ x i ≤ y i ∧ y i ≤ 1)
    {t : ℝ} (ht : t ∈ Icc 0 1) (s : p.avg (fun i => max (x i) t) = p.avg y) :
    p.avg (fun i => F (max (x i) t)) ≤ p.avg (fun i => F (y i)) ∧
    (p.avg (fun i => F (max (x i) t)) = p.avg (fun i => F (y i)) ↔
      ∀ i, y i = max (x i) t) := by
  by_cases done : ∀ i, y i = max (x i) t
  · simp_rw [done, le_refl]
    simp
  have ti : t ∈ Ioo (0:ℝ) 1 := by
    constructor
    · refine lt_of_le_of_ne ht.1 ?_
      rintro rfl
      have m := (p.mono (x := fun i => max (x i) 0) (y := y) (fun i => by
        rw [max_eq_left (h i).1];exact (h i).2.1)).2.mp s
      exact done (fun i => (m i).symm)
    · refine lt_of_le_of_ne ht.2 ?_
      rintro rfl
      have m := (p.mono (x := y) (y := fun i => max (x i) 1)
        (fun i => le_max_of_le_right (h i).2.2)).2.mp s.symm
      exact done m
  let z i := max (x i) t
  let q i := F (z i) + deriv F t * (y i - z i)
  have lower : ∀ i, q i ≤ F (y i) := by
    intro i
    by_cases hi : y i = z i
    · simp [hi,q]
    exact (tangent ti (h i).1 (h i).2.1 (h i).2.2 hi).le
  obtain ⟨a,b⟩ := p.mono lower
  have strict : p.avg q < p.avg (fun i => F (y i)) := by
    apply lt_of_le_of_ne a
    intro he
    apply done
    intro i
    by_contra hi
    exact (tangent ti (h i).1 (h i).2.1 (h i).2.2 hi).ne (b.mp he i)
  have eqz : p.avg z = p.avg y := s
  unfold q at strict
  rw [p.add,p.mul,p.sub,eqz,sub_self,mul_zero,add_zero] at strict
  exact ⟨strict.le,iff_of_false strict.ne done⟩


/-- Attained old cells with their own conditional child laws. -/
structure Tree (ρ κ : Type*) [Fintype ρ] [Fintype κ] where
  law : Law ρ
  J : ρ → Type
  fin : ∀ i, Fintype (J i)
  c : ∀ i, @Cell (J i) κ (fin i) _

namespace Tree
variable {ρ : Type*} [Fintype ρ] (T : Tree ρ κ)
attribute [local instance] Tree.fin

def v := T.law.avg (fun i => (T.c i).v)
def chi := T.law.avg (fun i => (T.c i).charge)
def old (i : ρ) := rad (T.c i).b
def post (i : ρ) := T.old i + (T.c i).v

theorem feasible (i : ρ) :
    0 ≤ T.old i ∧ T.old i ≤ T.post i ∧ T.post i ≤ 1 :=
  ⟨rad_nonneg _, le_add_of_nonneg_right (T.c i).v_nonneg, (T.c i).capacity⟩

theorem exists_level :
    ∃ t ∈ Icc (0:ℝ) 1, T.law.avg (fun i => max (T.old i) t) = T.law.avg T.old + T.v := by
  obtain ⟨t,ht,h⟩ := T.law.threshold T.feasible
  unfold post at h
  rw [T.law.add] at h
  exact ⟨t,ht,h⟩

theorem price {t : ℝ} (ht : t ∈ Icc 0 1)
    (h : T.law.avg (fun i => max (T.old i) t) = T.law.avg T.old + T.v) :
    let bill := T.law.avg (fun i => F (max (T.old i) t) - F (T.old i))
    bill ≤ T.chi ∧
    (bill = T.chi ↔ ∀ i j, rad ((T.c i).a j) = max (T.old i) t) := by
  have hp : T.law.avg T.post = T.law.avg T.old + T.v := T.law.add _ _
  obtain ⟨q,r⟩ := T.law.fill T.feasible ht (h.trans hp.symm)
  obtain ⟨k,l⟩ := T.law.mono (x := fun i => F (T.post i) - F (T.old i))
    (y := fun i => (T.c i).charge) (fun i => (T.c i).fixed.1)
  rw [T.law.sub (fun i => F (T.post i)) (fun i => F (T.old i))] at k l
  dsimp only [chi]
  rw [T.law.sub (fun i => F (max (T.old i) t)) (fun i => F (T.old i))]
  constructor
  · exact le_trans (sub_le_sub_iff_right _ |>.mpr q) k
  constructor
  · intro hx
    have er := r.mp (by linarith)
    have el := l.mp (by linarith)
    intro i j
    exact (((T.c i).fixed.2.mp (el i)) j).trans (er i)
  · intro eq
    have er : ∀ i, T.post i = max (T.old i) t := by
      intro i
      unfold post old
      rw [← (T.c i).energy]
      simp_rw [eq i]
      exact (T.c i).p.const _
    have el := l.mpr (fun i => (T.c i).fixed.2.mpr
      (fun j => (eq i j).trans (er i).symm))
    rw [r.mpr er,el]

theorem fixedRadius {u : ℝ} (e : ∀ i, T.old i = u) :
    F (u + T.v) - F u ≤ T.chi ∧
    (F (u + T.v) - F u = T.chi ↔ ∀ i j, rad ((T.c i).a j) = u + T.v) := by
  obtain ⟨t,ht,h⟩ := T.exists_level
  have q := T.price ht h
  have eq : T.old = fun _ => u := funext e
  rw [eq,T.law.const,T.law.const] at h
  simpa only [eq,h,T.law.const] using q

theorem absolute :
    F T.v ≤ T.chi ∧ (F T.v = T.chi ↔
      (∀ i, (T.c i).v = T.v) ∧
      ∀ i, ((T.c i).b = 0 ∨ (T.c i).v = 0) ∧ ∀ j, rad ((T.c i).a j) = T.post i) := by
  obtain ⟨q,r⟩ := T.law.jensen (x := fun i => (T.c i).v) (fun i =>
    ⟨(T.c i).v_nonneg, by linarith [(T.c i).capacity,rad_nonneg (T.c i).b]⟩)
  obtain ⟨k,l⟩ := T.law.mono (x := fun i => F (T.c i).v) (y := fun i => (T.c i).charge)
    (fun i => (T.c i).universal.1)
  refine ⟨q.trans k, ?_⟩
  unfold v chi
  rw [← r]
  constructor
  · intro hx
    have el := l.mp (by linarith)
    exact ⟨by linarith,fun i => (T.c i).universal.2.mp (el i)⟩
  · rintro ⟨hr,he⟩
    exact hr.trans (l.mpr (fun i => (T.c i).universal.2.mpr (he i)))
end Tree


def fair : Law Bool where
  w := fun _ => 1/2
  pos := fun _ => by norm_num
  norm := by norm_num

theorem pair_radius (x y : κ → ℝ) :
    rad (x + y) = rad x + rad y + 2 * (∑ i, x i * y i) := by
  unfold rad
  rw [Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [Pi.add_apply]
  ring

theorem right_angle (x y : κ → ℝ) :
    rad (x+y) = rad (x-y) ↔ ∑ i, x i * y i = 0 := by
  have q : rad (-y) = rad y := by simp [rad]
  rw [sub_eq_add_neg,pair_radius,pair_radius,q]
  simp only [Pi.neg_apply,mul_neg,Finset.sum_neg_distrib]
  constructor <;> intro h <;> linarith

theorem realize_pair (x y : κ → ℝ) (h : rad x + rad y ≤ 1)
    (perp : ∑ i, x i * y i = 0) :
    ∃ c : Cell Bool κ, c.p = fair ∧ c.b = x ∧ c.v = rad y ∧
      c.charge = F (rad x + rad y) - F (rad x) := by
  let a : Bool → κ → ℝ := fun b => if b then x+y else x-y
  have e (i : Bool) : rad (a i) = rad x + rad y := by
    have q : rad (x+y) = rad x + rad y := by rw [pair_radius,perp];ring
    cases i
    · exact ((right_angle x y).mpr perp).symm.trans q
    · exact q
  let c : Cell Bool κ := ⟨fair,a,fun i => (e i).trans_le h⟩
  have b : c.b = x := by
    funext i
    simp [c,Cell.b,Law.avg,fair,a]
    ring
  have m : c.p.avg (fun i => rad (c.a i)) = rad x + rad y := by
    change c.p.avg (fun i => rad (a i)) = _
    simp_rw [e]
    exact c.p.const _
  rw [c.energy,b,add_right_inj] at m
  refine ⟨c,rfl,b,m,?_⟩
  have q := c.fixed.2.mpr (fun i => by rw [b,m];exact e i)
  rw [b,m] at q
  exact q.symm

#print axioms F_convex
#print axioms Cell.energy
#print axioms Cell.v_zero
#print axioms Tree.exists_level
#print axioms Tree.price
#print axioms Tree.fixedRadius
#print axioms Tree.absolute
#print axioms right_angle
#print axioms realize_pair
end
end SpinReceipt

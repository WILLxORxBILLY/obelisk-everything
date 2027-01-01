import Trade
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy

namespace C42
open Finset
open scoped Classical
noncomputable section
set_option maxHeartbeats 900000
variable {X O S A : Type*} [Fintype X]

def mass (r : X → O) (w : X → ℝ) (o : O) := ∑ i ∈ fibre r o, w i
def signed (w : X → ℝ) (q : X → Bool) (x : X) := if q x then w x else -w x
def names (r : X → O) := univ.image r
def measure (r : X → O) (w d : X → ℝ) (f : ℝ → ℝ → ℝ) :=
  ∑ o ∈ names r, f (mass r w o) (mass r d o)
def C (n a : ℝ) := n*(Real.binEntropy ((1 + a / n) / 2) / Real.log 2)
def U (n a : ℝ) := n - a^2/n

theorem sum_mass (r : X → O) (w : X → ℝ) :
    ∑ o ∈ names r, mass r w o = ∑ x, w x := by
  apply sum_image' w
  intro i _
  rfl

theorem sum_named (r : X → O) (f : O → ℝ) (w : X → ℝ) :
    ∑ o ∈ names r, mass r w o * f o = ∑ x, w x * f (r x) := by
  apply sum_image' (fun x => w x * f (r x))
  intro i _
  rw [mass,sum_mul]
  apply sum_congr rfl
  intro x h
  rw [(mem_filter.mp h).2]

theorem mass_pos (r : X → O) (w : X → ℝ) (hw : ∀ i, 0 < w i)
    (o : O) (h : o ∈ names r) : 0 < mass r w o := by
  obtain ⟨x,_,hx⟩ := mem_image.mp h
  exact sum_pos' (fun i _ => (hw i).le) ⟨x,mem_filter.mpr ⟨mem_univ _,hx⟩,hw x⟩

theorem bound_U {n : ℝ} (hn : 0 < n) (a : ℝ) :
    U n a ≤ n ∧ (U n a = n ↔ a = 0) := by
  exact ⟨sub_le_self _ (div_nonneg (sq_nonneg _) hn.le),by simp [U,div_eq_zero_iff,hn.ne']⟩

theorem bound_C {n : ℝ} (hn : 0 < n) (a : ℝ) :
    C n a ≤ n ∧ (C n a = n ↔ a = 0) := by
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  constructor
  · exact mul_le_of_le_one_right hn.le ((div_le_one hl).mpr Real.binEntropy_le_log_two)
  · unfold C
    rw [mul_eq_left₀ hn.ne',div_eq_iff hl.ne',one_mul,Real.binEntropy_eq_log_two]
    constructor
    · intro e
      have hv : a/n = 0 := by linarith
      exact (div_eq_zero_iff.mp hv).resolve_right hn.ne'
    · intro e; rw [e]; ring

theorem sharp (r : X → O) (w d : X → ℝ) (hw : ∀ i, 0 < w i)
    (f : ℝ → ℝ → ℝ) (hf : ∀ {n}, 0 < n → ∀ a, f n a ≤ n ∧ (f n a = n ↔ a = 0)) :
    measure r w d f = ∑ x, w x ↔ Balanced r d := by
  rw [← sum_mass r w,measure,sum_eq_sum_iff_of_le (fun j hj =>
    (hf (mass_pos r w hw j hj) (mass r d j)).1)]
  constructor
  · intro h o
    by_cases he : o ∈ names r
    · exact (hf (mass_pos r w hw o he) (mass r d o)).2.mp (h o he)
    · apply sum_eq_zero
      intro i hi
      exact (he (mem_image.mpr ⟨i,mem_univ _,(mem_filter.mp hi).2⟩)).elim
  · intro b o he
    exact (hf (mass_pos r w hw o he) (mass r d o)).2.mpr (b o)

theorem peaks (r : X → O) (w : X → ℝ) (hw : ∀ i, 0 < w i)
    (q : X → Bool) :
    (measure r w (signed w q) C = ∑ x, w x ↔ Balanced r (signed w q)) ∧
    (measure r w (signed w q) U = ∑ x, w x ↔ Balanced r (signed w q)) :=
  ⟨sharp r w _ hw C bound_C,sharp r w _ hw U bound_U⟩

theorem reusable_maximum (δ : A → X → Option X) (r : X → O) (k : ℕ)
    (w : X → ℝ) (hw : ∀ i, 0 < w i) (q : X → Bool) :
    (∃ s : X → Fin k, Stable δ (joint r s) ∧
      measure (joint r s) w (signed w q) C = ∑ x, w x ∧
      measure (joint r s) w (signed w q) U = ∑ x, w x) ↔
    (∀ o, width δ r o ≤ k) ∧ Balanced (future δ r) (signed w q) := by
  simp_rw [sharp _ _ _ hw C bound_C,sharp _ _ _ hw U bound_U,and_self]
  exact full_width δ r k _

end
end C42

namespace C42
open Finset
open scoped Classical
noncomputable section
set_option maxHeartbeats 900000
variable {X O S : Type*} [Fintype X]

def mean (r : X → O) (w d : X → ℝ) (x : X) := mass r d (r x) / mass r w (r x)

theorem readable (r : X → O) (w d : X → ℝ) : Covers r (mean r w d) := by
  intro x y h; simp [mean,h]

theorem cross (r : X → O) (w d : X → ℝ) (hw : ∀ x, 0 < w x)
    (b : X → ℝ) (hb : Covers r b) :
    ∑ x, w x * (mean r w d x * b x) = ∑ x, d x * b x := by
  obtain ⟨g,hg⟩ := (derive r b).mp hb
  have hb' : b = fun x => g (r x) := funext fun x => (hg x).symm
  rw [hb',← sum_named r g d]
  unfold mean
  rw [← sum_named r (fun o => mass r d o / mass r w o * g o) w]
  apply sum_congr rfl
  intro o ho
  rw [← mul_assoc,mul_div_cancel₀ _ (mass_pos r w hw o ho).ne']

theorem split (r : X → O) (w d : X → ℝ) (hw : ∀ x, 0 < w x) :
    measure r w d U = (∑ x, w x) - ∑ x, w x * (mean r w d x)^2 := by
  rw [measure,← sum_mass r w]
  unfold mean
  rw [← sum_named r (fun o => (mass r d o / mass r w o)^2) w,← sum_sub_distrib]
  apply sum_congr rfl
  intro o ho
  have h := mass_pos r w hw o ho
  unfold U
  field_simp

theorem discrepancy (r : X → O) (w d : X → ℝ) (hw : ∀ x, 0 < w x)
    (b : X → ℝ) (hb : Covers r b) :
    (∑ x, w x * (mean r w d x - b x)^2) =
    (∑ x, w x * (mean r w d x)^2) - 2 * (∑ x, d x * b x) +
      ∑ x, w x * (b x)^2 := by
  rw [← cross r w d hw b hb,mul_sum,← sum_sub_distrib,← sum_add_distrib]
  exact sum_congr rfl (fun _ _ => by ring)

theorem refine_loss (r : X → O) (s : X → S) (h : Covers r s)
    (w d : X → ℝ) (hw : ∀ x, 0 < w x) :
    measure s w d U - measure r w d U =
      ∑ x, w x * (mean r w d x - mean s w d x)^2 := by
  have hs : Covers r (mean s w d) := fun x y e => readable s w d _ _ (h x y e)
  rw [split r w d hw,split s w d hw,discrepancy r w d hw _ hs,
    ← cross s w d hw _ (readable s w d)]
  simp_rw [← sq]
  ring

theorem no_loss (r : X → O) (s : X → S) (h : Covers r s)
    (w d : X → ℝ) (hw : ∀ x, 0 < w x) :
    measure s w d U = measure r w d U ↔ mean r w d = mean s w d := by
  rw [← sub_eq_zero,refine_loss r s h w d hw,
    sum_eq_zero_iff_of_nonneg (fun i _ => mul_nonneg (hw i).le (sq_nonneg _))]
  exact ⟨fun hi => funext fun i => sub_eq_zero.mp (sq_eq_zero_iff.mp
    ((mul_eq_zero.mp (hi i (mem_univ _))).resolve_left (hw i).ne')),
    fun e i _ => by simp [e]⟩

def signVal (b : Bool) : ℝ := if b then 1 else -1

theorem F09 (r : X → O) (q : X → Bool) (w : X → ℝ) (hw : ∀ x, 0 < w x) :
    measure r w (signed w q) U =
      ∑ x, w x * (signVal (q x) - mean r w (signed w q) x)^2 := by
  let m := mean r w (signed w q)
  have hm : (∑ x, w x * (m x)^2) = ∑ x, signed w q x * m x := by
    simp_rw [sq]
    exact cross r w _ hw _ (readable _ _ _)
  rw [split r _ _ hw]
  change (∑ x, w x) - (∑ x, w x * (m x)^2) =
      ∑ x, w x * (signVal (q x) - m x)^2
  calc
    _ = (∑ x, w x) - 2 * (∑ x, signed w q x * m x) + (∑ x, w x * (m x)^2) := by
        rw [← hm];ring
    _ = _ := by
        rw [mul_sum,← sum_sub_distrib,← sum_add_distrib]
        apply sum_congr rfl
        intro i _
        cases b : q i <;> simp [signVal,signed,b] <;> ring

theorem zero_iff (r : X → O) (q : X → Bool) (w : X → ℝ) (hw : ∀ x, 0 < w x) :
    measure r w (signed w q) U = 0 ↔ Covers r q := by
  rw [F09 r q w hw,sum_eq_zero_iff_of_nonneg
      (fun i _ => mul_nonneg (hw i).le (sq_nonneg _))]
  constructor
  · intro he x y h
    have e (i : X) : signVal (q i) = mean r w (signed w q) i :=
      sub_eq_zero.mp (sq_eq_zero_iff.mp
        ((mul_eq_zero.mp (he i (mem_univ _))).resolve_left (hw i).ne'))
    have t := (e x).trans ((readable r w (signed w q) x y h).trans (e y).symm)
    cases a : q x <;> cases b : q y <;> first | rfl | norm_num [a,b,signVal] at t
  · intro h x _
    have e : mass r (signed w q) (r x) = mass r w (r x) * signVal (q x) := by
      rw [mass,mass,sum_mul]
      apply sum_congr rfl
      intro y hy
      have hn := h y x (mem_filter.mp hy).2
      cases b : q x <;> simp [signed,hn,b,signVal]
    have hn := mass_pos r w hw (r x) (mem_image.mpr ⟨x,mem_univ _,rfl⟩)
    rw [mean,e,mul_div_cancel_left₀ _ hn.ne',sub_self]
    ring
end
end C42

#print axioms C42.sum_mass
#print axioms C42.sum_named
#print axioms C42.mass_pos
#print axioms C42.bound_U
#print axioms C42.bound_C
#print axioms C42.sharp
#print axioms C42.peaks
#print axioms C42.reusable_maximum
#print axioms C42.readable
#print axioms C42.cross
#print axioms C42.split
#print axioms C42.discrepancy
#print axioms C42.refine_loss
#print axioms C42.no_loss
#print axioms C42.F09
#print axioms C42.zero_iff

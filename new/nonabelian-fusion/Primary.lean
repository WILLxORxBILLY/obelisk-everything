import Germ
/- F denotes the regular power series after extracting the primary exponents. -/
noncomputable section
set_option autoImplicit false
open Fibers Filter Topology
namespace Primary
variable {d : ℕ}

def value (F : Base d → Fiber d) (s : Base d) : Fiber d :=
  fun a => Germ.col s (Germ.support (top d)) a * F (coarse s) a

theorem equiv (F : Base d → Fiber d) (s : Base d) (g : Inertia d) :
    rotate g (value F s) = value F (baseAct g s) := by
  have e := Germ.action g s (top d)
  rw [phase_top,one_smul] at e
  ext a : 1
  unfold value
  rw [coarse_invariant,← e]
  change phase g a * (_ * _) = (phase g a * _) * _
  rw [mul_assoc]

theorem hol (F : Base d → Fiber d) (s : Base d) (a : AnalyticAt ℂ F (coarse s)) :
    AnalyticAt ℂ (value F) s := by
  have p (i : Fin d) := (ContinuousLinearMap.proj (R := ℂ)
    (φ := fun _ : Fin d => ℂ) i).analyticAt s
  have h : AnalyticAt ℂ (coarse (d := d)) s := AnalyticAt.pi fun i => (p i).pow 5
  let q (i : Ch d) := (ContinuousLinearMap.proj (R := ℂ)
    (φ := fun _ : Ch d => ℂ) i)
  exact AnalyticAt.pi fun i => ((q i).analyticAt _ |>.comp (Germ.hol s (Germ.support (top d)))).mul
    ((q i).analyticAt _ |>.comp (a.comp h))

theorem first (F : Base d → Fiber d) (norm : F 0 (top d) = 1) :
    value F 0 = ket (top d) := by
  ext a : 1
  unfold value
  rw [Germ.origin,show coarse (0 : Base d) = 0 by ext; simp [coarse]]
  by_cases e : a = top d <;> simp [ket,e,norm]

theorem glue {X ι : Type} [TopologicalSpace X] {A : Set X} {x : X}
    (hx : x ∈ closure A) (v w : X → ι → ℂ)
    (hv : ContinuousAt v x) (hw : ContinuousAt w x)
    (h : ∀ t ∈ A, ∃ c : ℂ, v t = c • w t)
    (a b : ι) (p : v x a ≠ 0) (q : w x b ≠ 0) :
    ∃ c : ℂ, c ≠ 0 ∧ v x = c • w x := by
  have u (i : ι) : v x i * w x b = v x b * w x i := by
    have f (j : ι) := (continuous_apply j).continuousAt.comp hv
    have g (j : ι) := (continuous_apply j).continuousAt.comp hw
    by_contra ne
    have nh := ((f i).mul (g b) |>.sub ((f b).mul (g i))).eventually_ne
      (sub_ne_zero.mpr ne)
    obtain ⟨y,hy,hh⟩ := (mem_closure_iff_frequently.mp hx).and_eventually nh |>.exists
    obtain ⟨c,e⟩ := h y hy
    apply hh
    change v y i * w y b - v y b * w y i = 0
    rw [e,Pi.smul_apply,Pi.smul_apply,smul_eq_mul,smul_eq_mul]
    ring
  have nz : v x b ≠ 0 := fun e => mul_ne_zero p q ((u a).trans (by rw [e,zero_mul]))
  refine ⟨_,div_ne_zero nz q,?_⟩
  ext i : 1
  rw [Pi.smul_apply,smul_eq_mul,div_mul_eq_mul_div,eq_div_iff q]
  exact u i

theorem exhaust {E : Type} [AddCommGroup E] [Module ℂ E]
    (U W : ℕ → Submodule ℂ E) (mono : Monotone U)
    (low : ∀ j, U j ≤ W j)
    (upper : ∀ j, W j ≤ Submodule.span ℂ {v | ∃ s a l : ℕ,
      s + 5*a + l ≤ j ∧ v ∈ U (s + 2*a + l)}) (j : ℕ) : W j = U j := by
  apply le_antisymm _ (low j)
  apply (upper j).trans
  apply Submodule.span_le.mpr
  rintro v ⟨s,a,l,b,h⟩
  exact mono (show s + 2*a + l ≤ j by omega) h

#print axioms equiv
#print axioms hol
#print axioms first
#print axioms glue
#print axioms exhaust
end Primary

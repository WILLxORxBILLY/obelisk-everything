import Match

/-! Test a counterfactual against fresh independent comparisons. Equations
are pointwise on attained cases. No stationary or symmetric actuator in
the identification theorem. -/
set_option autoImplicit false
noncomputable section
namespace Coincidence
open Finset Regroup
variable {I : Type*} [Fintype I] [Nonempty I] {p : I → ℝ}
variable {Ω : I → Type*} [∀ i, Nonempty (Ω i)]

def varying {A : Type*} (x : A → ℝ) := ∃ u v, x u ≠ x v

/-- Twice the signed equal-record filter divided by the global match
probability, minus the original sign. -/
def predicted (p m : I → ℝ) (X : ∀ i, Ω i → ℝ) (i : I) (w : Ω i) :=
  2 * p i * m i / mass p 2 - X i w

omit [Nonempty I] in
theorem common (hp : ∀ i, 0 < p i) (one : ∑ i, p i = 1)
    {b : ℝ} (s : ∀ i, p i ≠ mass p 2 → p i = b) :
    ∀ i j, p i = p j := by
  let a := mass p 2
  have ss : ∑ i, p i * (p i - a) = 0 := by
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, one, one_mul, ← sq]
    exact sub_self _
  have z : ∑ i, p i * (p i - a)^2 = 0 := by
    calc
      _ = ∑ i, p i * (p i - a) * (b - a) := by
        apply sum_congr rfl
        intro i _
        by_cases h : p i = a
        · simp [h]
        · rw [s i h]
          ring
      _ = 0 := by rw [← sum_mul, ss, zero_mul]
  have pos (i : I) : 0 ≤ p i * (p i - a)^2 := by have := hp i; positivity
  have e (i : I) : p i = a := by
    have e := (sum_eq_zero_iff_of_nonneg (fun i _ => pos i)).mp z i (mem_univ i)
    have u := (mul_eq_zero.mp e).resolve_left (hp i).ne'
    nlinarith
  exact fun i j => (e i).trans (e j).symm

theorem row {A : Type*} {x : A → ℝ} (s : A → A)
    (sign : ∀ w, x w = 1 ∨ x w = -1)
    (h : varying x) (k : ℝ) (fit : ∀ w, x (s w) = k - x w) :
    k = 0 := by
  obtain ⟨u,v,ne⟩ := h
  have a := fit u
  have b := fit v
  rcases sign u with h1|h1 <;> rcases sign v with h2|h2 <;>
    rcases sign (s u) with h3|h3 <;> rcases sign (s v) with h4|h4 <;> grind

theorem identify (hp : ∀ i, 0 < p i) (one : ∑ i, p i = 1)
    (m : I → ℝ) (X : ∀ i, Ω i → ℝ) (S : ∀ i, Ω i → Ω i)
    (sign : ∀ i w, X i w = 1 ∨ X i w = -1)
    (mean : ∀ i, ¬ varying (X i) → ∀ w, m i = X i w)
    {b : ℝ} (same : ∀ i, varying (X i) → p i = b) :
    (∀ i w, X i (S i w) = predicted p m X i w) ↔
    (∀ i j, p i = p j) ∧
      ∀ i, varying (X i) → m i = 0 ∧ ∀ w, X i (S i w) = -X i w := by
  have hα := mass_pos hp 2
  constructor
  · intro fit
    constructor
    · apply common hp one (b:=b)
      intro i ne
      apply same
      by_contra hc
      obtain ⟨w⟩ := (inferInstance : Nonempty (Ω i))
      have eq := fit i w
      unfold predicted at eq
      rw [← mean i hc (S i w), mean i hc w] at eq
      field_simp at eq
      rcases sign i w with e|e <;> rw [e] at eq <;> apply ne <;> linarith
    · intro i hv
      have eq := row (S i) (sign i) hv _ (fit i)
      have hpi := hp i
      have mz : m i = 0 := by
        change 2 * p i * m i / mass p 2 = 0 at eq
        field_simp at eq
        simpa [hpi.ne'] using eq
      exact ⟨mz,fun w => by simpa [predicted,mz] using fit i w⟩
  · rintro ⟨e,h⟩ i w
    by_cases a : varying (X i)
    · simpa [predicted,(h i a).1] using (h i a).2 w
    · have t := (Match.blind_filter hp one).mpr e i
      have u : p i = mass p 2 := by
        apply mul_left_cancel₀ (hp i).ne'
        exact (div_eq_iff hα.ne').mp t
      unfold predicted
      rw [← mean i a (S i w), ← mean i a w,u]
      field_simp
      ring

/-- Squared discrepancy on one occurrence. -/
def err (t m x y : ℝ) := ((x+y)/2 - t*m)^2
theorem split {t m x y : ℝ} (x2 : x^2=1) (y2 : y^2=1) :
    err t m x y = 1-((x-y)/2)^2-t*m*(x+y)+t^2*m^2 := by
  unfold err
  nlinarith

/-- For any coupling with the same two conditional means, average the
right hand side of split, writing q for the change probability. -/
theorem gap (t m q : ℝ) :
    1-q-t*m*(m+m)+t^2*m^2 = (1-m^2-q) + (t-1)^2*m^2 := by ring

theorem flat (t x : ℝ) (h : x^2=1) : err t x x x = (t-1)^2 := by
  unfold err
  rw [show (x+x)/2-t*x=(1-t)*x by ring,mul_pow,h]
  ring

theorem curved (t x y : ℝ) (hx : x^2=1) (hy : y^2=1) :
    err t 0 x y = 1 - ((x-y)/2)^2 := by
  simpa using split (t:=t) (m:=0) hx hy

theorem minimum {U π penalty : ℝ} (hu : 0 < U) (hl : 0 ≤ penalty)
    (cap : π ≤ 3988/4096) :
    U*(27/1024) ≤ penalty + U*(1-π) ∧
    (penalty + U*(1-π) = U*(27/1024) ↔ penalty = 0 ∧ π = 3988/4096) := by
  have h := mul_nonneg hu.le (sub_nonneg.mpr cap)
  refine ⟨by linarith, ?_⟩
  constructor
  · intro e
    have z : U*(3988/4096-π)=0 := by linarith
    have g := (mul_eq_zero.mp z).resolve_left hu.ne'
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl,rfl⟩
    ring

theorem packet :
    let d := ((269:ℝ)-17)/294
    let U := (8:ℝ)/294
    let t := d^2+U
    d=6/7 ∧ U=4/147 ∧ t=16/21 ∧ 64*U=3*t^2 ∧ U*(27/1024)=9/12544 := by
  norm_num

#print axioms common
#print axioms row
#print axioms identify
#print axioms split
#print axioms gap
#print axioms flat
#print axioms curved
#print axioms minimum
#print axioms packet
end Coincidence

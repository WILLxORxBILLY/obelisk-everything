import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic

/-! Dimensionless analytic core. The hypotheses linking records to wave speeds,
strain, action and pressure are stated and proved separately in Proof.md. -/
namespace Response
noncomputable section
open Set

/-- Perfect arrival order determines a time ratio without a time unit. -/
theorem order_ratio {a b : ℝ}
    (h : ∀ q : ℚ, a < q ↔ b < q) : a = b := by
  rcases lt_trichotomy a b with l | e | r
  · obtain ⟨q,u,v⟩ := exists_rat_btwn l
    exact False.elim ((not_lt.mpr v.le) ((h q).mp u))
  · exact e
  · obtain ⟨q,u,v⟩ := exists_rat_btwn r
    exact False.elim ((not_lt.mpr v.le) ((h q).mpr u))

/-- x is the phase-count ratio. Volume cube root is proportional to a. -/
theorem lap_ratio (a b K : ℝ) (ha : 0 < a) (hb : 0 < b) (hk : 0 < K) :
    (K/b^3*b)/(K/a^3*a) = (a/b)^2 := by
  field_simp

/-- L and T here are the squared speeds. -/
def response (L T : ℝ) := (1 + 3*L - 4*T)/2

theorem shape_elimination (h P u v : ℝ) (hp : 0 < P) :
    response (1+2*h*(u+v)/P) (1+h*v/P) = h*(3*u+v)/P := by
  unfold response; field_simp; ring

theorem shear_formula (α β : ℝ) :
    4 + α + β = 2 + 2 * (1 + (α + β)/2) := by ring

/-- Equal logarithmic slope forces proportional first derivatives.
We write G' and F' as variables rather than overloading derivative notation. -/
theorem affine_freedom {s : Set ℝ} (op : IsOpen s) (conn : IsPreconnected s)
    (F G P Q D : ℝ → ℝ)
    (f : ∀ x ∈ s, HasDerivAt F (P x) x)
    (g : ∀ x ∈ s, HasDerivAt G (Q x) x)
    (dp : ∀ x ∈ s, HasDerivAt P (D x * P x) x)
    (dq : ∀ x ∈ s, HasDerivAt Q (D x * Q x) x)
    (p : ∀ x ∈ s, 0 < P x) (q : ∀ x ∈ s, 0 < Q x)
    (a : ℝ) (ha : a ∈ s) :
    ∃ l b : ℝ, 0 < l ∧ ∀ x ∈ s, Q x = l*P x ∧ G x = l*F x+b := by
  have z : ∀ x ∈ s, HasDerivAt (Q / P) 0 x := by
    intro x hx
    have h := (dq x hx).div (dp x hx) (p x hx).ne'
    rw [show D x*Q x*P x - Q x*(D x*P x) = 0 by ring, zero_div] at h
    exact h
  let l := Q a / P a
  have r : ∀ x ∈ s, Q x = l * P x := by
    intro x hx
    have k : (Q / P) x = (Q / P) a := op.is_const_of_deriv_eq_zero conn
      (fun t ht => (z t ht).differentiableAt.differentiableWithinAt)
      (fun {t} ht => (z t ht).deriv) hx ha
    exact (div_eq_iff (p x hx).ne').mp k
  have w : ∀ x ∈ s, HasDerivAt (fun y => G y - l * F y) 0 x := by
    intro x hx
    have h := (g x hx).sub ((f x hx).const_mul l)
    rw [r x hx, sub_self] at h
    exact h
  refine ⟨l,G a - l*F a,div_pos (q a ha) (p a ha),?_⟩
  intro x hx
  have d : G x - l * F x = G a - l * F a :=
    op.is_const_of_deriv_eq_zero (f := fun y => G y - l*F y) conn
      (fun t ht => (w t ht).differentiableAt.differentiableWithinAt)
      (fun {t} ht => (w t ht).deriv) hx ha
  exact ⟨r x hx,by linarith⟩

theorem two_anchors {a b l k : ℝ} (ne : a ≠ b)
    (u : l*a+k=a) (v : l*b+k=b) : l = 1 ∧ k = 0 := by
  have h : (l-1)*(a-b)=0 := by nlinarith
  have r := sub_eq_zero.mp ((mul_eq_zero.mp h).resolve_right (sub_ne_zero.mpr ne))
  exact ⟨r,by rw [r] at u; linarith⟩

/-- Reference units w and V*. r is the ratio of radii at fixed charge. -/
def energy (l r : ℝ) := (1+4*l)/r^3 + 3*l*r + 7*(1-l)*r^3
theorem common_energy (l : ℝ) : energy l 1 = 8 := by unfold energy; ring

theorem slope (l : ℝ) : HasDerivAt (energy l) (18-30*l) 1 := by
  have h : HasDerivAt (fun x : ℝ => x) 1 1 := hasDerivAt_id' 1
  have j := (hasDerivAt_const (1:ℝ) (1+4*l)).div (h.pow 3) (by norm_num)
  have k := (j.add (h.const_mul (3*l))).add ((h.pow 3).const_mul (7*(1-l)))
  convert k using 1
  · rfl
  · norm_num; ring

theorem different_pressures :
    energy (3/5) 1 = energy 1 1 ∧
    -(deriv (energy (3/5)) 1)/3 = 0 ∧ -(deriv (energy 1) 1)/3 = 4 := by
  rw [common_energy,common_energy,(slope _).deriv,(slope _).deriv]
  norm_num

def front (l x : ℝ) := l / (l*(1+4*x^2))
theorem same_front {l : ℝ} (hl : 0 < l) (x : ℝ) :
    front l x = 1/(1+4*x^2) := by
  unfold front; field_simp

theorem no_decoder : ¬ ∃ decode : (ℝ → ℝ) → ℝ → ℝ,
    ∀ l : ℝ, 0 < l → decode (front l) (energy l 1) = -(deriv (energy l) 1)/3 := by
  rintro ⟨d,h⟩
  have e : front (3/5) = front 1 := by
    funext x
    rw [same_front (by norm_num), same_front (by norm_num)]
  have u := h (3/5) (by norm_num)
  have v := h 1 (by norm_num)
  rw [e, common_energy, different_pressures.2.1] at u
  rw [common_energy, different_pressures.2.2] at v
  linarith

#print axioms order_ratio
#print axioms lap_ratio
#print axioms shape_elimination
#print axioms shear_formula
#print axioms affine_freedom
#print axioms two_anchors
#print axioms common_energy
#print axioms slope
#print axioms different_pressures
#print axioms same_front
#print axioms no_decoder
end
end Response

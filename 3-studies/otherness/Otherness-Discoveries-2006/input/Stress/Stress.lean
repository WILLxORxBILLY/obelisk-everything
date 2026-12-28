import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Tactic

/-! Scalar part of the action, pressure, inverse problem and price arguments.
All variables below are real after dividing by common positive reference scales.
The differential geometry and the finite-space extraction proof are in the notes. -/
namespace ObeliskStress
open Real
noncomputable section

/-- The charge addition obstruction does not require testing x+x. -/
theorem pair_defect {x y z e : ℝ}
    (h : |z - x - y| ≤ e) (k : |y - x - z| ≤ e) : |x| ≤ e := by
  rw [abs_le] at *
  constructor <;> linarith

/-- Last squeezing step in the many-copy argument. -/
theorem packing {r c p : ℝ}
    (lo : ∀ n : ℕ, ((n:ℝ)*r - 4*r)*c ≤ (n:ℝ)*p)
    (hi : ∀ n : ℕ, (n:ℝ)*p ≤ ((n:ℝ)*r+1)*c) : p = r*c := by
  apply le_antisymm
  · by_contra! h
    obtain ⟨n, hn⟩ := exists_nat_gt (c/(p-r*c))
    have h' := (div_lt_iff₀ (sub_pos.mpr h)).mp hn
    linarith [hi n]
  · by_contra! h
    obtain ⟨n, hn⟩ := exists_nat_gt (4*r*c/(r*c-p))
    have h' := (div_lt_iff₀ (sub_pos.mpr h)).mp hn
    linarith [lo n]

/-- Orthogonal diagonal phases. Time coefficient A, traceless coefficient B. -/
def quadratic (A B x y : ℝ) := A/2*(x+y)^2+B/8*(x-y)^2

theorem phase_additivity (A B : ℝ) :
    (∀ x y : ℝ, quadratic A B x y =
      quadratic A B x 0 + quadratic A B 0 y) ↔ B=4*A := by
  constructor
  · intro h
    have k := h 1 1
    unfold quadratic at k
    linarith
  · rintro rfl x y
    unfold quadratic
    ring

/-- The hidden term can be made arbitrarily flat at zero. -/
def eta (z : ℝ) := z^2/(z^2+(1-z)^4)
def extra (n : ℕ) (a b z : ℝ) :=
  (eta z)^(n+1)*(a+(a+b)/2*(z-1))
def energy (n : ℕ) (a b r : ℝ) :=
  1/r^3+3*r+r^3*extra n a b (1/r^6)

theorem denominator (z : ℝ) : 0 < z^2+(1-z)^4 := by
  by_cases h : z = 0
  · rw [h]; norm_num
  · positivity

theorem flat_factor (n : ℕ) (a b z : ℝ) :
    extra n a b z = z^(2*(n+1)) *
      ((a+(a+b)/2*(z-1))/(z^2+(1-z)^4)^(n+1)) := by
  unfold extra eta
  rw [div_pow, pow_mul]
  ring

theorem low_rank (n : ℕ) (a b : ℝ) : extra n a b 0 = 0 := by
  simp [extra,eta]

theorem at_turn (n : ℕ) (a b : ℝ) : extra n a b 1 = a := by
  simp [extra,eta]

theorem same_readings (n : ℕ) (a b d : ℝ) :
    (∀ z : ℝ, z=0 ∨ z=1 → extra n a b z = extra n a d z) ∧
    energy n a b 1 = energy n a d 1 := by
  constructor
  · rintro z (rfl | rfl)
    · rw [low_rank,low_rank]
    · rw [at_turn,at_turn]
  · simp [energy,at_turn]

theorem eta_slope : HasDerivAt eta 0 1 := by
  have h := hasDerivAt_id' (1:ℝ)
  have k := (h.pow 2).div ((h.pow 2).add ((h.const_sub 1).pow 4)) (denominator 1).ne'
  convert k using 1
  · rfl
  · norm_num [Pi.pow_apply,Pi.add_apply]

theorem extra_slope (n : ℕ) (a b : ℝ) :
    HasDerivAt (extra n a b) ((a+b)/2) 1 := by
  have k := (eta_slope.pow (n+1)).mul
    ((((hasDerivAt_id' (1:ℝ)).sub_const 1).const_mul ((a+b)/2)).const_add a)
  convert k using 1
  · rfl
  · simp [eta]

set_option maxHeartbeats 1100000 in
theorem radius_slope (n : ℕ) (a b : ℝ) :
    HasDerivAt (energy n a b) (-3*b) 1 := by
  have h := hasDerivAt_id' (1:ℝ)
  have inv6 : HasDerivAt (fun x : ℝ => 1/x^6) (-6) 1 := by
    convert (h.pow 6).inv (by norm_num) using 1
    · ext x; simp
    · norm_num
  have inv3 : HasDerivAt (fun x : ℝ => 1/x^3) (-3) 1 := by
    convert (h.pow 3).inv (by norm_num) using 1
    · ext x; simp
    · norm_num
  have ha : HasDerivAt (extra n a b) ((a+b)/2) ((fun x : ℝ => 1/x^6) 1) := by
    simpa using extra_slope n a b
  have k := (inv3.add (h.const_mul 3)).add ((h.pow 3).mul (ha.comp 1 inv6))
  convert k using 1
  · rfl
  · simp only [one_pow, div_one, at_turn, Pi.pow_apply, Function.comp_apply]
    ring

/-- No fixed-volume decoder of pressure can even use both retained values. -/
theorem no_decoder (n : ℕ) :
    ¬ ∃ f : ℝ → ℝ → ℝ, ∀ b : ℝ, 0 ≤ b → b ≤ 4 →
      f (extra n 4 b 0) (energy n 4 b 1) = deriv (energy n 4 b) 1 := by
  rintro ⟨f,h⟩
  have h0 := h 0 (by norm_num) (by norm_num)
  have h4 := h 4 (by norm_num) (by norm_num)
  rw [low_rank,(radius_slope n 4 0).deriv,(same_readings n 4 0 4).2] at h0
  rw [low_rank,(radius_slope n 4 4).deriv] at h4
  linarith

/-- K=κu a₀² and L=Λa₀². r and p are densities divided by u. -/
def fits (r p K L : ℝ) : Prop := 3-L=K*r ∧ -1+L=K*p
theorem field_solution {r p K L : ℝ} (h : 0 < r+p) :
    fits r p K L ↔ K=2/(r+p) ∧ L=3-K*r := by
  unfold fits
  constructor
  · rintro ⟨h1,h2⟩
    refine ⟨(eq_div_iff h.ne').mpr ?_, by linarith⟩
    linarith
  · rintro ⟨k,l⟩
    have x := (eq_div_iff h.ne').mp k
    constructor <;> linarith

theorem fixed_energy (b : ℝ) (hb : 0 ≤ b) (hc : b ≤ 4) :
    fits 8 b (2/(8+b)) (3-16/(8+b)) ∧
    1/6 ≤ 2/(8+b) ∧ 2/(8+b) ≤ 1/4 ∧ |b| ≤ 8 := by
  have hp : 0 < 8+b := by linarith
  rw [field_solution hp, le_div_iff₀ hp, div_le_iff₀ hp, abs_of_nonneg hb]
  refine ⟨⟨rfl,?_⟩,by linarith,by linarith,by linarith⟩
  ring

theorem zero_cosmological (d : ℝ) (hd : 0 ≤ d) :
    fits (6+d) (-(6+d)/3) (3/(6+d)) 0 ∧ |-(6+d)/3| ≤ 2+d := by
  have hp : 0 < 6+d := by linarith
  refine ⟨⟨?_,?_⟩,?_⟩
  · field_simp
    ring
  · field_simp
    ring
  · rw [abs_le]
    constructor <;> linarith

theorem no_floor (eps : ℝ) (hp : 0 < eps) :
    ∃ d K : ℝ, 0 ≤ d ∧ 0 < K ∧ K < eps ∧ fits (6+d) (-(6+d)/3) K 0 := by
  let d := 3/eps
  have hd : 0 < d := by unfold d; positivity
  refine ⟨d, 3/(6+d),hd.le,by positivity,?_,(zero_cosmological d hd.le).1⟩
  rw [div_lt_iff₀ (by positivity : 0 < 6+d)]
  have he : eps*d=3 := by unfold d; field_simp
  linarith

#print axioms pair_defect
#print axioms packing
#print axioms phase_additivity
#print axioms denominator
#print axioms flat_factor
#print axioms low_rank
#print axioms at_turn
#print axioms same_readings
#print axioms eta_slope
#print axioms extra_slope
#print axioms radius_slope
#print axioms no_decoder
#print axioms field_solution
#print axioms fixed_energy
#print axioms zero_cosmological
#print axioms no_floor
end
end ObeliskStress

import ObeliskV6.Forms.BoundaryResponse
import ObeliskV6.Bridges.MemoryHolonomy
import ObeliskV6.Bridges.LorentzCone

/-!
# A one-way two-port update on the Obelisk Hermitian cone

All coordinates and gains are rational. The underlying matrices, Gaussian
rationals, Pauli X, spinor outer product, dagger action, determinant and
positive semidefiniteness predicate come from Obelisk. The choice of the
upper port and the interpretation of the new coordinates are explicit inputs.
The map is positive for nonnegative gain. No preservation of trace, dynamics
for the gain, spacetime identification or gravitational equation is assumed.
-/

set_option autoImplicit false

namespace Port

open ObeliskV6.Forms.Gauss
open ObeliskV6.Forms.HarmonicQuadruple (M2)
open ObeliskV6.Forms.Hermitian
open ObeliskV6.Bridges.LorentzCone (lorentz dagger)

def H (a b p q : Rat) : MC := ⟨rq a, ⟨p, -q⟩, ⟨p, q⟩, rq b⟩
def Pplus : MC := outer 1 0
def Pminus : MC := outer 0 1
def J : MC := Pplus.mul Xc
def addM (A B : MC) : MC := ⟨A.a + B.a, A.b + B.b, A.c + B.c, A.d + B.d⟩
def Φ (s : Rat) (A : MC) : MC := addM A (smulM (rq s) (lorentz J A))

theorem chart (a b p q : Rat) :
    H a b p q = herm ((a+b)/2) p q ((a-b)/2) := by
  simp only [H, herm, rq, M2.mk.injEq, GQ.mk.injEq]
  grind

theorem upper : Pplus = (⟨1,0,0,0⟩ : MC) := by
  simp [Pplus, outer, GQ.ext_iff] <;> grind

theorem ports :
    J = (⟨0, 1, 0, 0⟩ : MC) ∧ J.mul J = (⟨0, 0, 0, 0⟩ : MC) ∧
    J.mul (dagger J) = Pplus ∧ (dagger J).mul J = Pminus := by
  simp [J, upper, Pminus, Xc, outer, dagger, M2.mul, GQ.ext_iff] <;> grind

theorem selector (A : MC) : lorentz J A = smulM A.d Pplus := by
  rw [ports.1]
  rw [upper]
  simp only [lorentz, dagger, smulM, M2.mul, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp <;> grind

theorem update (s a b p q : Rat) :
    Φ s (H a b p q) = H (a + s*b) b p q := by
  unfold Φ
  rw [selector]
  rw [upper]
  simp only [H, addM, smulM, rq, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp <;> grind

theorem compose (s t : Rat) (A : MC) :
    Φ s (Φ t A) = Φ (s+t) A := by
  simp only [Φ, selector, upper, addM, smulM, rq, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp <;> grind

theorem determinant (a b p q : Rat) :
    detM (H a b p q) = rq (a*b - p*p - q*q) := by
  simp only [H, detM, rq]
  ext <;> simp <;> grind

theorem determinant_shift (s a b p q : Rat) :
    detM (Φ s (H a b p q)) = detM (H a b p q) + rq (s*b*b) := by
  rw [update, determinant, determinant]
  ext <;> simp [rq] <;> grind

/-- In the chosen variables τ = V and ρ = R + V. -/
theorem advanced_form (s V R p q : Rat) :
    -detM (Φ s (herm V p q (R+V))) =
      rq (2*V*R + (1-s)*R*R + p*p + q*q) := by
  change -detM (Φ s (H (V+(R+V)) (V-(R+V)) p q)) = _
  rw [update, determinant]
  ext <;> simp [rq] <;> grind

/-- Obelisk positivity, expressed in the two diagonal coordinates. -/
def Cone (a b p q : Rat) : Prop := PSD ((a+b)/2) p q ((a-b)/2)

theorem cone_iff (a b p q : Rat) :
    Cone a b p q ↔ 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ a*b-p*p-q*q := by
  unfold Cone
  constructor
  · intro h
    have h₁ := h 1 0 0 0
    have h₂ := h 0 0 1 0
    have hd := (psd_iff _ _ _ _).mp h
    simp only [hval] at h₁ h₂
    grind
  · rw [psd_iff]
    grind

/-- A gain preserves the whole cone exactly when nonnegative.
The reverse implication can be tested on the lower projector alone. -/
theorem positive_iff (s : Rat) :
    (∀ a b p q, Cone a b p q → Cone (a+s*b) b p q) ↔ 0 ≤ s := by
  constructor
  · intro h
    have h₀ := h 0 1 0 0 ((cone_iff _ _ _ _).mpr (by grind))
    have := ((cone_iff _ _ _ _).mp h₀).1
    grind
  · intro hs a b p q h
    rw [cone_iff] at h ⊢
    have h₁ := Rat.mul_nonneg hs h.2.1
    have h₂ := Rat.mul_nonneg h₁ h.2.1
    grind

/-- A general rational linear change confined to the upper diagonal entry. -/
def altered (α β u v a b p q : Rat) : Rat :=
  a + (α*a + β*b + u*p + v*q)

theorem affine_test {β u : Rat} (h : ∀ t : Rat, 0 ≤ β + u*t) : u = 0 := by
  by_cases hu : u = 0
  · exact hu
  · have := h ((-β-1)/u)
    have eq : β + u*((-β-1)/u) = -1 := by grind
    rw [eq] at this
    grind

/-- Positivity of the whole map and fixing the upper projector force the
one-way shear. No positivity hypothesis on the increment is required.
It suffices to test the lower port and the rank-one inputs with b = 1. -/
theorem forced (α β u v : Rat) :
    (altered α β u v 1 0 0 0 = 1 ∧
     ∀ a b p q, Cone a b p q → Cone (altered α β u v a b p q) b p q) ↔
    α = 0 ∧ 0 ≤ β ∧ u = 0 ∧ v = 0 := by
  constructor
  · rintro ⟨fix, pos⟩
    unfold altered at fix
    have ha : α = 0 := by grind
    have test : ∀ p q : Rat, 0 ≤ β + u*p + v*q := by
      intro p q
      have h : Cone (p*p+q*q) 1 p q := by
        rw [cone_iff]
        have := sqnn p
        have := sqnn q
        grind
      have hd := ((cone_iff _ _ _ _).mp (pos _ _ _ _ h)).2.2
      unfold altered at hd
      grind
    exact ⟨ha, by have := test 0 0; grind,
      affine_test (β := β) (fun t => by have := test t 0; grind),
      affine_test (β := β) (fun t => by have := test 0 t; grind)⟩
  · rintro ⟨rfl, hb, rfl, rfl⟩
    constructor
    · unfold altered
      grind
    · intro a b p q h
      have eq : altered 0 β 0 0 a b p q = a + β*b := by unfold altered; grind
      rw [eq]
      exact (positive_iff β).mpr hb _ _ _ _ h

theorem forced_update {α β u v : Rat} (fix : altered α β u v 1 0 0 0 = 1)
    (pos : ∀ a b p q, Cone a b p q → Cone (altered α β u v a b p q) b p q) :
    0 ≤ β ∧ ∀ a b p q, H (altered α β u v a b p q) b p q = Φ β (H a b p q) := by
  obtain ⟨rfl, hb, rfl, rfl⟩ := (forced _ _ _ _).mp ⟨fix, pos⟩
  refine ⟨hb, ?_⟩
  intro a b p q
  rw [update]
  have eq : altered 0 β 0 0 a b p q = a + β*b := by unfold altered; grind
  rw [eq]

open ObeliskV6.Forms.BoundaryResponse (Nb Tm)
open ObeliskV6.Bridges.MemoryHolonomy (embed)

/-- The rational boundary element is exactly the one-way selector. -/
theorem boundary : embed Nb = J := by
  rw [ports.1]
  simp [embed, Nb, GQ.ofRat, GQ.ext_iff] <;> grind

def liftInt (M : M2 Int) : MC :=
  embed ⟨(M.a : Rat), (M.b : Rat), (M.c : Rat), (M.d : Rat)⟩

/-- The two signs below are opposite shear amplitudes, not the two
representatives of a single projective matrix. -/
def glide (t : Rat) : MC := addM Ic (smulM (rq t) J)

theorem glide_form (t : Rat) : glide t = (⟨1,rq t,0,1⟩ : MC) := by
  simp [glide, addM, Ic, smulM, ports.1, rq, GQ.ext_iff] <;> grind

theorem modular : liftInt Tm = glide 1 := by
  rw [glide_form]
  simp [liftInt, Tm, embed, GQ.ofRat, rq, GQ.ext_iff] <;> grind

theorem glide_inverse (t : Rat) :
    (glide t).mul (glide (-t)) = Ic ∧ (glide (-t)).mul (glide t) = Ic := by
  simp [glide_form, M2.mul, Ic, rq, GQ.ext_iff] <;> grind

/-- Average the two outputs as unnormalised forms. The mixed terms cancel.
Each shear separately preserves determinant. -/
theorem sign_average (t : Rat) (A : MC) :
    smulM (rq (1/2)) (addM (lorentz (glide t) A) (lorentz (glide (-t)) A)) =
      Φ (t*t) A := by
  unfold Φ
  rw [selector, upper, glide_form, glide_form]
  simp only [lorentz, dagger, M2.mul, addM, smulM, rq, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp <;> grind

theorem modular_average (A : MC) :
    smulM (rq (1/2)) (addM (lorentz (liftInt Tm) A) (lorentz (glide (-1)) A)) =
      Φ 1 A := by
  rw [modular, sign_average, show (1:Rat)*1 = 1 by grind]

theorem glide_preserves_det (t : Rat) (A : MC) :
    detM (lorentz (glide t) A) = detM A := by
  apply ObeliskV6.Bridges.LorentzCone.lorentz_det_one
  rw [glide_form]
  ext <;> simp [detM, rq] <;> grind

/-- The weighted mean of two shear outputs factors into a positive update
and a determinant-preserving shear by the mean amplitude. The gain is
the variance when 0 ≤ w ≤ 1. The identity holds for every rational w. -/
theorem two_point (w t u : Rat) (A : MC) :
    addM (smulM (rq w) (lorentz (glide t) A))
      (smulM (rq (1-w)) (lorentz (glide u) A)) =
    lorentz (glide (w*t+(1-w)*u)) (Φ (w*(1-w)*(t-u)*(t-u)) A) := by
  unfold Φ
  rw [selector, upper, glide_form, glide_form, glide_form]
  simp only [lorentz, dagger, M2.mul, addM, smulM, rq, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext <;> simp <;> grind

theorem two_point_det (w t u a b p q : Rat) :
    detM (addM (smulM (rq w) (lorentz (glide t) (H a b p q)))
      (smulM (rq (1-w)) (lorentz (glide u) (H a b p q)))) =
      detM (H a b p q) + rq (w*(1-w)*(t-u)*(t-u)*b*b) := by
  rw [two_point, glide_preserves_det, determinant_shift]

#print axioms chart
#print axioms upper
#print axioms ports
#print axioms selector
#print axioms update
#print axioms compose
#print axioms determinant
#print axioms determinant_shift
#print axioms advanced_form
#print axioms cone_iff
#print axioms positive_iff

#print axioms affine_test
#print axioms forced
#print axioms forced_update

#print axioms boundary
#print axioms glide_form
#print axioms modular
#print axioms glide_inverse
#print axioms sign_average
#print axioms modular_average

#print axioms glide_preserves_det
#print axioms two_point
#print axioms two_point_det

end Port

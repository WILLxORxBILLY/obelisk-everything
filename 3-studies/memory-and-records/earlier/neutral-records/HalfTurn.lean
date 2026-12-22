import Neutral

namespace GravityFusion
noncomputable section

/-- The laboratory 00 entry for ONE charge is the same in the two
directions. This follows from a spatial rotation of an isolated preparation
when the beams are rotational images and the background is isotropic. -/
def halfTurnTest (H : Multiset Port → M) : Prop :=
  delta H 0 (false,false) 0 0 = delta H 0 (true,false) 0 0

/-- Sharp equivalence on equal-energy beams. No matching of neutral
products and no transformation of a charge sign is assumed. -/
theorem halfTurnIff (p : Bool → V) (H : Multiset Port → M)
    (pos : ∀ i, 0 < p i 0) (equalE : p false 0 = p true 0)
    (side : ∀ w i, walls (beam p i) (delta H w i))
    (react : ∀ w i, parallelOnly (beam p) w i → channel (beam p) H w i (mate i)) :
    halfTurnTest H ↔ ∃ κ : ℝ, ∀ w, H w = H 0 + κ • total (beam p) w := by
  constructor
  · intro rot
    have good : ∀ i, 0 < beam p i 0 := fun i => pos i.1
    let k (i : Port) := gain (beam p i) (delta H 0 i)
    have eq (i : Port) : k i = k (mate i) :=
      (step good side (react 0 i (by simp [parallelOnly]))).1
    have turn : k (false,false) = k (true,false) :=
      congrArg₂ (fun a b : ℝ => a / b) rot equalE
    apply extendGain (beam p) H (k (false,false)) good side
    · rintro ⟨(_|_),(_|_)⟩
      · rfl
      · exact (eq (false,true)).trans turn.symm
      · exact turn.symm
      · exact (eq (false,false)).symm
    · exact fun w i _ par => ⟨mate i,react w i par⟩
  · rintro ⟨k,h⟩
    have one (i : Port) : delta H 0 i 0 0 = k * p i.1 0 := by
      unfold delta
      rw [h (i ::ₘ 0),add_sub_cancel_left]
      have single : total (beam p) (i ::ₘ 0) = stress (beam p i) := by simp [total]
      rw [single]
      change k * (p i.1 0 * p i.1 0 / p i.1 0) = _
      rw [mul_div_cancel_right₀ _ (pos i.1).ne']
    unfold halfTurnTest
    rw [one,one]
    exact congrArg (k * ·) equalE

#print axioms halfTurnIff
end
end GravityFusion

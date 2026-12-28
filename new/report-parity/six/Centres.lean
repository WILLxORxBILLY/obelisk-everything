import Incidence
import SixLift

/-! Compatibility of the unsigned gap frame with square bits.
    Preserving such bits is an explicit hypothesis, never an execution rule. -/
namespace Six
set_option maxHeartbeats 4000000
local instance {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

/-- The unsigned data are exactly the data used in the lift. -/
theorem bridge : Q = SixLift.Q SixLift.bothQ ∧ B = SixLift.B ∧ add = SixLift.add := by
  exact ⟨funext (by decide : ∀ x, Q x = SixLift.Q SixLift.bothQ x),rfl,rfl⟩

def bank (v : V) := (v == zero) || Q v
def respects (f : V → Bool) (g : V) := ∀ h, f (turn g h) = f h

/-- The directions preserving the seven cases are exactly the seven cases. -/
theorem bank_turns : ∀ g, respects bank g ↔ g = zero ∨ Q g = true := by
  unfold respects
  decide

/-- Exactly the nonzero negative-square labels can act by a transvection
    without changing the square function. Here
    "respects" tests the reading on every label. -/
theorem turn_criterion (f : V → Bool) (hf : SixLift.Refines f) (g : V) :
    respects f g ↔ g = zero ∨ f g = true := by
  rw [funext (SixLift.classify f hf)]
  exact (by unfold respects; decide :
    ∀ r g, respects (SixLift.Q r) g ↔ g = zero ∨ SixLift.Q r g = true)
    (SixLift.readSquares f) g

theorem selected_by_turns (f : V → Bool) (hf : SixLift.Refines f) :
    (∀ g, respects bank g → respects f g) ↔ f = Q := by
  constructor
  · intro h
    rw [bridge.1]
    apply (SixLift.selected_squares_iff f hf).mp
    have pos (v : V) (nz : v ≠ zero) (hv : Q v = true) : f v = true :=
      ((turn_criterion f hf v).mp (h v ((bank_turns v).mpr (.inr hv)))).resolve_left nz
    exact ⟨pos _ (by decide) (by decide),pos _ (by decide) (by decide),
      pos _ (by decide) (by decide),pos _ (by decide) (by decide)⟩
  · rintro rfl g hg
    exact (turn_criterion _ hf g).mpr ((bank_turns g).mp hg)

/-- A common central sign plus the specified commutator does not, on
    its own, require preservation of the square reading by these turns. -/
theorem signed_test {b : V → V → Bool} (law : SixLift.SignLaw b) :
    (∀ g, respects bank g → respects (fun x => b x x) g) ↔ (fun x => b x x) = Q :=
  selected_by_turns _ (SixLift.forced_polar law)

/-- No quadratic refinement is invariant under all 15 transpositions
    when the seventh point is no longer part of the data. -/
theorem no_full_invariance (f : V → Bool) (hf : SixLift.Refines f) :
    ¬ ∀ i j, respects f (edge i j) := by
  intro inv
  have all (g : V) (hg : g ≠ zero) : f g = true := by
    obtain ⟨i,j,_,he⟩ := coverage g hg
    have k : respects f g := he ▸ inv i j
    exact ((turn_criterion f hf g).mp k).resolve_left hg
  exact SixLift.not_all_negative f hf all

/-- Choose any affine origin and normalize the translated indicator to vanish there. -/
def atOrigin (o v : V) := xor (Q (add o v)) (Q o)
theorem origins : ∀ o v, atOrigin o v = SixLift.Q (add SixLift.bothQ o) v := by decide
theorem different : ∀ o p, (∀ v, atOrigin o v = atOrigin p v) → o = p := by decide

theorem from_origin (f : V → Bool) (hf : SixLift.Refines f) :
    ∃ o, f = atOrigin o ∧ ∀ p, f = atOrigin p → o = p := by
  let o := add SixLift.bothQ (SixLift.readSquares f)
  have e : f = atOrigin o := by
    funext v
    rw [origins, show add SixLift.bothQ o = SixLift.readSquares f from
      (by decide : ∀ r, add SixLift.bothQ (add SixLift.bothQ r) = r) _]
    exact SixLift.classify f hf v
  exact ⟨o,e,fun p he => different o p (congrFun (e.symm.trans he))⟩

/-- Ten origins outside the six-set and six inside it. -/
theorem sizes :
    (SixLift.labels.filter (fun o => !(Q o))).length = 10 ∧
    (SixLift.labels.filter Q).length = 6 ∧
    ∀ o, (SixLift.labels.filter (atOrigin o)).length = if Q o then 10 else 6 := by decide

/-- The standard two-dihedral refinement also has six negative labels.
    It amounts to changing the origin by the all-ones vector. -/
theorem different_origin :
    atOrigin SixLift.bothQ = SixLift.Q SixLift.bothD ∧
    atOrigin SixLift.bothQ ≠ Q :=
  ⟨funext (by decide : ∀ v, atOrigin SixLift.bothQ v = SixLift.Q SixLift.bothD v),
   fun h => (by decide : atOrigin SixLift.bothQ (pt 0) ≠ Q (pt 0)) (congrFun h _)⟩

#print axioms bridge
#print axioms bank_turns
#print axioms turn_criterion
#print axioms selected_by_turns
#print axioms signed_test
#print axioms no_full_invariance
#print axioms origins
#print axioms different
#print axioms from_origin
#print axioms sizes
#print axioms different_origin
end Six

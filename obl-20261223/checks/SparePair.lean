/- Agent-written, 2027-01-02, revised after review. Every signed program in real words, on the shared i-wire (DERIVATION step 39;
contact/SPAREPAIR.md; the i-wire itself is the shared-i work, START items 27 to 29).
In any ring, let J square to -1 and commute with the words a, b, g, x of the other wires (J is X Z of a spare wire).
1. Sending i to J keeps products and squares: (J a)(J b) = -(a b) and (J a)(J a) = -(a a) (spare_product, spare_square);
   it keeps every comparison: if b a = s (a b) with s central, then b (J a) = s ((J a) b) (spare_compare).
2. Both orientations work: -J squares to -1 and commutes with the same words (orientation).
3. For even g (g g = 1), the odd actor J g has a live real turn: (J g)(J g) = -1, so (1 + J g)(1 - J g) = 2 (even_actor_live),
   and it turns a word x other to g: (1 + J g) x (1 - J g) = 2 (J g x) (spare_turn_acts); g's own turn stays dead (RealTurns.lean turn_dead).
4. For a, b even and other (a a = 1, b b = 1, a b = -(b a)), the lift of (a, J a b) squares to 2 (silent_lift_real). -/
set_option autoImplicit false
open Lean.Grind
namespace SparePair
variable {R : Type} [Ring R]

theorem spare_product (J a b : R) (hJ : J * J = -1) (ca : a * J = J * a) :
    (J * a) * (J * b) = -(a * b) := by
  have : (J * a) * (J * b) = (J * J) * (a * b) := by
    rw [Semiring.mul_assoc, ← Semiring.mul_assoc a J b, ca, Semiring.mul_assoc, ← Semiring.mul_assoc J J]
  rw [this, hJ]; grind

theorem spare_square (J a : R) (hJ : J * J = -1) (ca : a * J = J * a) : (J * a) * (J * a) = -(a * a) :=
  spare_product J a a hJ ca

theorem spare_compare (J a b s : R) (cb : b * J = J * b) (cs : ∀ y : R, s * y = y * s) (h : b * a = s * (a * b)) :
    b * (J * a) = s * ((J * a) * b) := by
  calc b * (J * a) = J * (b * a) := by rw [← Semiring.mul_assoc, cb, Semiring.mul_assoc]
    _ = J * (s * (a * b)) := by rw [h]
    _ = s * (J * (a * b)) := by rw [← Semiring.mul_assoc, ← cs J, Semiring.mul_assoc]
    _ = s * ((J * a) * b) := by rw [Semiring.mul_assoc J a b]

theorem orientation (J a : R) (hJ : J * J = -1) (ca : a * J = J * a) : (-J) * (-J) = -1 ∧ a * (-J) = (-J) * a := by
  constructor
  · have e1 : (-J) * (-J) = -(J * (-J)) := by grind
    have e2 : J * (-J) = -(J * J) := by grind
    rw [e1, e2, hJ]; grind
  · have : a * (-J) = -(a * J) := by grind
    rw [this, ca]; grind

theorem even_actor_live (J g : R) (hJ : J * J = -1) (cg : g * J = J * g) (hg : g * g = 1) :
    (J * g) * (J * g) = -1 ∧ (1 + J * g) * (1 - J * g) = 2 := by
  have sq : (J * g) * (J * g) = -1 := by rw [spare_square J g hJ cg, hg]
  refine ⟨sq, ?_⟩
  have : (1 + J * g) * (1 - J * g) = 1 - (J * g) * (J * g) := by grind
  rw [this, sq]; grind

theorem spare_turn_acts (J g x : R) (hJ : J * J = -1) (cg : g * J = J * g) (cx : x * J = J * x) (hg : g * g = 1)
    (a : x * g = -(g * x)) : (1 + J * g) * x * (1 - J * g) = 2 * ((J * g) * x) := by
  have anti : x * (J * g) = -((J * g) * x) := by
    rw [← Semiring.mul_assoc, cx, Semiring.mul_assoc, a, Semiring.mul_assoc]; grind
  have e : (J * g) * x * (J * g) = x := by
    rw [Semiring.mul_assoc, anti, show J * g * -(J * g * x) = -((J * g) * ((J * g) * x)) by grind, ← Semiring.mul_assoc,
      (even_actor_live J g hJ cg hg).1]; grind
  have : (1 + J * g) * x * (1 - J * g) = x + (J * g) * x - x * (J * g) - (J * g) * x * (J * g) := by grind
  rw [this, anti, e]; grind

theorem silent_lift_real (J a b : R) (hJ : J * J = -1) (ca : a * J = J * a) (cb : b * J = J * b)
    (ha : a * a = 1) (hb : b * b = 1) (h : a * b = -(b * a)) : (a + J * (a * b)) * (a + J * (a * b)) = 2 := by
  have cab : (a * b) * J = J * (a * b) := by rw [Semiring.mul_assoc, cb, ← Semiring.mul_assoc, ca, Semiring.mul_assoc]
  have s1 : (J * (a * b)) * (J * (a * b)) = 1 := by
    rw [spare_square J (a * b) hJ cab]
    have : (a * b) * (a * b) = a * (b * a) * b := by simp only [Semiring.mul_assoc]
    rw [this, show b * a = -(a * b) by rw [h]; grind, show a * -(a * b) * b = -((a * a) * (b * b)) by simp only [Semiring.mul_assoc]; grind,
      ha, hb]; grind
  have s2 : a * (J * (a * b)) + (J * (a * b)) * a = 0 := by
    have x1 : a * (a * b) = b := by rw [← Semiring.mul_assoc, ha, Semiring.one_mul]
    have x2 : a * b * a = -b := by
      have e : -(b * a) * a = -((b * a) * a) := by grind
      rw [h, e, Semiring.mul_assoc, ha, Semiring.mul_one]
    have t1 : a * (J * (a * b)) = J * b := by rw [← Semiring.mul_assoc, ca, Semiring.mul_assoc, x1]
    have t2 : (J * (a * b)) * a = J * (-b) := by rw [Semiring.mul_assoc, x2]
    rw [t1, t2]; grind
  have : (a + J * (a * b)) * (a + J * (a * b)) = a * a + (J * (a * b)) * (J * (a * b)) + (a * (J * (a * b)) + (J * (a * b)) * a) := by
    grind
  rw [this, ha, s1, s2]; grind
end SparePair
#print axioms SparePair.spare_product
#print axioms SparePair.spare_square
#print axioms SparePair.spare_compare
#print axioms SparePair.orientation
#print axioms SparePair.even_actor_live
#print axioms SparePair.spare_turn_acts
#print axioms SparePair.silent_lift_real

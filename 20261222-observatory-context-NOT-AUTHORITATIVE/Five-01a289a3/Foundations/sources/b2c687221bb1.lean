import EndTable

/-! Two records on the four visible labels. The update uses just XOR,
activity, and inequality. A lift across the centre is a separate test. -/
namespace TwistStudy.Memory.Two
open Circuit
set_option maxHeartbeats 5000000
def chi (y a : V) := y != 0 && a != 0 && y != a
def lo (y : V) := y.val % 2 == 1
def hi (y : V) := y.val / 2 == 1
def pairing (y a : V) := (lo y && hi a) ^^ (hi y && lo a)

theorem alternating :
    (∀ y a, chi y a = pairing y a) ∧
    (∀ y, pairing y y = false) ∧
    (∀ y z a, pairing (xor y z) a = (pairing y a ^^ pairing z a)) ∧
    (∀ y a b, pairing y (xor a b) = (pairing y a ^^ pairing y b)) ∧
    (∀ y, (∀ a, pairing y a = false) ↔ y = 0) ∧
    (∀ a, (∀ y, pairing y a = false) ↔ a = 0) := by decide +kernel

def s (a y : V) := xor y (if chi y a then a else 0)
def turn (y : V) := s 1 (s 2 y)
def back (y : V) := s 2 (s 1 y)
theorem generated :
    (∀ a y, s a (s a y) = y) ∧
    (∀ a, a ≠ 0 → ∃ y, s a y ≠ y) ∧
    (∀ a y z, s a (xor y z) = xor (s a y) (s a z)) ∧
    (∀ y, turn (turn y) = back y ∧ back (back y) = turn y ∧
      turn (turn (turn y)) = y ∧ back (back (back y)) = y ∧
      (turn y = y ↔ y = 0) ∧ (back y = y ↔ y = 0)) ∧
    back 1 = 3 ∧ back 3 = 2 ∧ back 2 = 1 ∧
    turn 1 = 2 ∧ turn 2 = 3 ∧ turn 3 = 1 := by decide +kernel

-- Coordinates r^i m^e mod the centre are (i mod 2,e).
def vis (x : E) : V := ⟨x.val%2 + 2*(x.val/4),by omega⟩
theorem quotient :
    (∀ t x y, vis (prod t x y) = xor (vis x) (vis y)) ∧
    (∀ t x, (∀ y, prod t x y = prod t y x) ↔ vis x = 0) ∧
    (∀ t x y, vis x = vis y ↔ x = y ∨ x = prod t 2 y) ∧
    (∀ v, ∃ x, vis x = v) := by decide +kernel

def Lifts (op : Law) (p : V → V) :=
  ∃ f : E → E, (∀ x y, f (op x y) = op (f x) (f y)) ∧
    (∀ x y, f x = f y → x = y) ∧ (∀ y, ∃ x, f x = y) ∧
    ∀ x, vis (f x) = p (vis x)

theorem obstruction :
    (∀ x, vis x = 1 → D x x = 2) ∧
    (∀ x, vis x = 2 ∨ vis x = 3 → D x x = 0) ∧
    (∀ x, vis x ≠ 0 → H x x = 2) := by decide +kernel

theorem impossible (p : V → V) (h : p 1 = 2 ∨ p 1 = 3) : ¬ Lifts D p := by
  rintro ⟨f,hom,inj,_,proj⟩
  have z : f 0 = 0 := (by decide : ∀ a, a = D a a → a = 0) _ (hom 0 0)
  have e : f 2 = f 0 := by
    change f (D 1 1) = f 0
    rw [hom,z]
    apply obstruction.2.1
    rw [proj]; exact h
  exact (by decide : (2:E) ≠ 0) (inj 2 0 e)

theorem lift_iff (t : Bool) :
    (Lifts (prod t) turn ↔ t = true) ∧ (Lifts (prod t) back ↔ t = true) := by
  cases t
  · exact ⟨iff_of_false (impossible turn (by decide)) (by decide),
      iff_of_false (impossible back (by decide)) (by decide)⟩
  · exact ⟨iff_of_true ⟨cycleMap,by decide +kernel⟩ rfl,
      iff_of_true ⟨fun a => cycleMap (cycleMap a),by decide +kernel⟩ rfl⟩

#print axioms alternating
#print axioms generated
#print axioms quotient
#print axioms obstruction
#print axioms impossible
#print axioms lift_iff
end TwistStudy.Memory.Two

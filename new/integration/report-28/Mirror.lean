import Std
namespace Integration28

-- The alphabet threshold uses two simultaneous balance conditions.
theorem opposite (a b c d : Nat) (s : a + b = c + d) (t : a + c = b + d) :
    a = d ∧ b = c := by omega

-- Heavy empty coefficient. Multiply by a common denominator first.
theorem absorb (dist error : Nat) (h : 9*dist ≤ dist + 10*error) :
    4*dist ≤ 5*error := by omega

theorem sphere (l : Int) :
    (100*l-1)^2 + l*20^2 = (100*l+1)^2 := by grind

-- No simplification or commutation of unrelated symbols is assumed.
theorem path {X : Type} (read : List Nat → X) (app : X → Nat → X)
    (h : ∀ xs a, read (xs ++ [a]) = app (read xs) a)
    (xs ys : List Nat) : read (xs ++ ys) = ys.foldl app (read xs) := by
  induction ys generalizing xs with
  | nil => simp
  | cons a ys ih =>
    have g := ih (xs ++ [a])
    rw [h] at g
    simpa using g

-- Qubit writer on signed paths. s=old, r=output row, x=old work bit.
def parity (s r x z : Bool) := (s && r) ^^ (z && x && !r)
def carried (r x shift : Bool) := x ^^ (!r && shift)
theorem backward : ∀ r x t : Bool, carried r (carried r x t) t = x := by decide
theorem cancellation : ∀ s x z : Bool,
 (parity s false x z ^^ parity (!s) false x z) ≠
 (parity s true x z ^^ parity (!s) true x z) := by decide

-- The finite-list OR part, independent of the game reduction.
theorem listDecision {A : Type} (wins : Prop) (cases : List A)
    (test : A → Bool) (low high : A → Prop)
    (yes : wins → ∃ a ∈ cases, low a)
    (no : ¬wins → ∀ a ∈ cases, high a)
    (l : ∀ a, low a → test a = true) (h : ∀ a, high a → test a = false) :
    cases.any test = true ↔ wins := by
  rw [List.any_eq_true]
  constructor
  · rintro ⟨a, ha, t⟩
    by_cases w : wins
    · exact w
    · rw [h a (no w a ha)] at t
      contradiction
  · intro w
    obtain ⟨a, ha, r⟩ := yes w
    exact ⟨a, ha, l a r⟩

-- Slacks in integer units. The loss polynomial is 2/d^11 + 6/d^4.
theorem margin (d : Nat) (hd : 16 ≤ d) : 2*(2+6*d^7) < d^11 := by
  have h4 : 16^4 ≤ d^4 := Nat.pow_le_pow_left hd 4
  have h7 : 16^7 ≤ d^7 := Nat.pow_le_pow_left hd 7
  have h := Nat.mul_le_mul_right (d^7) h4
  rw [show 11 = 4+7 from rfl, Nat.pow_add]
  omega

def reflect (i : Nat) := if i ≤ 6 then i else 13-i
theorem mass : 5415*20^2 + (541500-1)^2 = (541500+1)^2 := by decide
theorem mirror : ∀ i : Fin 6, reflect (13-(i.val+1)) = i.val+1 := by decide
theorem twist : reflect 12 = 1 := by decide
theorem grid : decide (8*16^2 ≤ 16^6) = true := by decide
theorem pure : 3^2 + 4^2 = 5^2 := by decide
theorem loss : decide (156 ≤ 16^2) = true := by decide
theorem sign : ∀ s r x z : Bool, (parity s r x z ^^ parity (!s) r x z) = r := by decide
#print axioms path
#print axioms sphere
#print axioms margin
#print axioms listDecision
end Integration28

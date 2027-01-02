import Std
namespace Calibration
abbrev D := Fin 16

def pair (x y : D) : Bool :=
  let a := x.val
  let b := y.val
  ((a % 2)*(b/2%2)+(a/2%2)*(b%2)+(a/4%2)*(b/8%2)+(a/8%2)*(b/4%2))%2 == 1

def add (a b : D) : D := Fin.ofNat 16 (a.val ^^^ b.val)

def act (a x : D) : D :=
  let z := if pair a x then add a x else x
  if !pair a 8 && pair 8 x then add z (add a 8) else z

theorem failure : pair 1 4 = false ∧ act 1 4 = 13 ∧ act 1 4 ≠ 4 := by decide
theorem reversible : ∀ a x : D, a ≠ 0 → act a (act a x) = x ∧
    pair a (act a x) = pair a x ∧ act a a = a ∧ (x ≠ 0 → act a x ≠ 0) := by
  decide +kernel
theorem positive : ∀ a b x : D, pair a b = true →
    pair a (act b (act a x)) = pair b x := by
  decide +kernel
#print axioms failure
#print axioms reversible
#print axioms positive
end Calibration

import Std
namespace Service36

-- 1,2,3 are nonzero grades in the hot plane. The six labels use compiler.py order.
def w : List Nat := [0,3,4, 0,3,4, 0,3,4, 2,5,1, 2,5,1, 2,5,1]
def tick (p : Nat × Nat) (c : Nat) : Nat × Nat :=
  if c ≥ 4 then p else
  if c%2 = 0 then (p.1, p.1 ^^^ p.2) else (p.1 ^^^ p.2,p.2)
def trace (p : Nat × Nat) : List Nat → List ((Nat × Nat) × Nat)
  | [] => []
  | c::r => (p,c) :: trace (tick p c) r
def rows := trace (3,1) w

theorem closed : w.foldl tick (3,1) = (3,1) := by decide +kernel
theorem duties : (rows.map fun e => (e.1.2,e.2)).Nodup ∧
  (rows.all fun e => e.1.2 > 0 && e.1.2 ≤ 3 && e.2 < 6) = true ∧
  rows.length = 18 := by decide +kernel
theorem visits : ∀ i j : Fin 3, i ≠ j →
  (rows.filter fun e => e.1 == (i.val+1,j.val+1)).length = 3 := by decide +kernel

-- A fresh split starts aligned. Until a departure (0 or 2), the reply agrees.
-- The first command after a departure touches the opposite name exactly here.
def contact (p q r s : Nat) : Bool :=
  if p == 0 then q == 3 || q == 4 || q == 5
  else if p == 2 then q == 1 || q == 4 || q == 5
  else if q == 0 then r == 3 || r == 4 || r == 5
  else if q == 2 then r == 1 || r == 4 || r == 5
  else (r == 0 && (s == 3 || s == 4 || s == 5)) ||
       (r == 2 && (s == 1 || s == 4 || s == 5))
def atStep (i : Nat) := w[i%18]!
theorem exposure : ∀ i : Fin 18, atStep i.val ≠ atStep (i.val+1) ∧
  contact (atStep i.val) (atStep (i.val+1)) (atStep (i.val+2)) (atStep (i.val+3)) = true :=
  by decide +kernel

-- Three consecutive departures leave no choice for the third letter.
theorem immediate (a b c : Bool) (f : a ≠ b) (g : b ≠ c) : a = c := by
  cases a <;> cases b <;> cases c <;> simp_all

#print axioms closed
#print axioms duties
#print axioms visits
#print axioms exposure
#print axioms immediate
end Service36

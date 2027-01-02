import Arrow
open Arrow Obelisk
namespace Reveal

-- false is A, true is B. Center clock bit 0, endpoint 1.
def next (i : Fin 6) (b : Bool) : Fin 6 :=
  if (i.val % 2 == 1) == b then i + 1 else i + 5

theorem reach : ∀ i : Fin 6, ∀ b : Bool,
    let j := next i b
    let k := next j (!b)
    let l := next k b
    let m := next l (!b)
    l = i + 3 ∧ m ≠ i ∧ m ≠ j ∧ m ≠ k ∧ m ≠ l := by decide +kernel

theorem immediate : ∀ i : Fin 6, ∀ b : Bool, next (next i b) b = i := by decide +kernel

-- The only way to switch labels within a fixed arc is through the center.
def near (c i : Fin 6) := i=c ∨ i=c+1 ∨ i=c+5
instance (c i : Fin 6) : Decidable (near c i) := by unfold near; infer_instance

set_option maxHeartbeats 2000000 in
theorem middle : ∀ c i : Fin 6, ∀ b : Bool,
    near c i → near c (next i b) → near c (next (next i b) (!b)) →
    next i b = c := by decide +kernel

variable {X : Type}
theorem clock (switchTime : X → Nat) (phase : X → Bool)
    (toggles : ∀ x, phase x = (switchTime x % 2 == 1)) :
    Rec switchTime phase := by
  apply (recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  rw [toggles x,toggles y,e]

-- Opposite vertices are recognized from matching intersections.
theorem commonRead {V Q : Type} (view : X → V × V) (p : X → Q)
    (has : V → Q → Prop)
    (hit : ∀ x, has (view x).1 (p x) ∧ has (view x).2 (p x))
    (unique : ∀ x q, has (view x).1 q → has (view x).2 q → p x = q) :
    Rec view p := by
  apply (recovery_iff_constant_on_fibres _ _).mpr
  intro x y e
  have a := hit y
  rw [← e] at a
  exact unique x _ a.1 a.2

def trapped (i : Fin 6) := i = 0 ∨ i = 1 ∨ i = 5
instance (i : Fin 6) : Decidable (trapped i) := by unfold trapped; infer_instance
def site (k : Fin 4) : Fin 6 := if k=1 then 1 else if k=3 then 5 else 0
def move (k : Fin 4) : Bool := k.val >= 2
def advance (s : Fin 6 × Fin 4) : Fin 6 × Fin 4 := (next s.1 (move s.2),s.2+1)
theorem period : ∀ i : Fin 6, ∀ k : Fin 4,
    advance (advance (advance (advance (i,k)))) = (i,k) := by decide +kernel
theorem before : ∀ k : Fin 4, trapped (site k) ∧
    next (site k) (move k) = site (k+1) := by decide +kernel

-- Every possible phase of a single override still misses the initial antipode.
theorem single : ∀ k : Fin 4, ∀ b : Bool,
    let u := (next (site k) b,k+2)
    let v := advance u
    let w := advance v
    let z := advance w
    (u.1 ≠ 2 ∧ v.1 ≠ 2 ∧ w.1 ≠ 2 ∧ z.1 ≠ 2 ∧
     u.1 ≠ 3 ∧ v.1 ≠ 3 ∧ w.1 ≠ 3 ∧ z.1 ≠ 3) ∨
    (u.1 ≠ 4 ∧ v.1 ≠ 4 ∧ w.1 ≠ 4 ∧ z.1 ≠ 4 ∧
     u.1 ≠ 3 ∧ v.1 ≠ 3 ∧ w.1 ≠ 3 ∧ z.1 ≠ 3) := by decide +kernel
#print axioms reach
#print axioms immediate
#print axioms middle
#print axioms clock
#print axioms commonRead
#print axioms period
#print axioms before
#print axioms single
end Reveal

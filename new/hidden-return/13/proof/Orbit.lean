import Std

namespace Orbit
-- A11. The three allowed (Y,X) vertices in positive order.
inductive Corner where
  | north | west | east
open Corner
def y : Corner → Int | north => 1 | west => -1 | east => 1
def x : Corner → Int | north => 1 | west => 1 | east => -1
def phase : Corner → Nat | north => 0 | west => 1 | east => 2
def pot : Corner → Int | north => 0 | west => 2 | east => -2
def area (u v : Corner) := y u * x v - x u * y v

-- A potential certifies all nine edges and identifies the equality edges.
theorem edge (u v : Corner) :
    3 * area u v ≤ 4 + pot v - pot u ∧
    (3 * area u v = 4 + pot v - pot u → (phase u + 1) % 3 = phase v) := by
  cases u <;> cases v <;> decide

def score (a : Nat → Corner) : Nat → Int
  | 0 => 0
  | n+1 => score a n + area (a n) (a (n+1))

theorem path (a : Nat → Corner) (n : Nat) :
    3 * score a n ≤ 4 * n + pot (a n) - pot (a 0) ∧
    (3 * score a n = 4 * n + pot (a n) - pot (a 0) →
      (phase (a 0) + n) % 3 = phase (a n)) := by
  induction n with
  | zero =>
    have h : phase (a 0) < 3 := by cases a 0 <;> decide
    simp [score,Nat.mod_eq_of_lt h]
  | succ n ih =>
    rw [score]
    have e := edge (a n) (a (n+1))
    constructor
    · omega
    intro eq
    have p := ih.2 (by omega)
    have q := e.2 (by omega)
    omega

theorem triangle (a : Nat → Corner) (n : Nat) (closed : a n=a 0) :
    3 * score a n ≤ 4 * n ∧ (3 * score a n = 4 * n → 3 ∣ n) := by
  have h := path a n
  rw [closed] at h
  constructor
  · omega
  intro eq
  have := h.2 (by omega)
  omega

-- A11. The forced quarter rotation, without granting an inverse command.
def quarter (a b : Int) : Nat → Int × Int
  | 0 => (a,b)
  | n+1 => let v := quarter a b n; (v.2,-v.1)

theorem quarter_four (a b : Int) (n : Nat) : quarter a b (n+4) = quarter a b n := by
  simp [quarter]

theorem quarter_residue (a b : Int) (n : Nat) : quarter a b n = quarter a b (n%4) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases q : n<4
    · rw [Nat.mod_eq_of_lt q]
    have h := ih (n-4) (by omega)
    rw [show (n-4)%4=n%4 by omega] at h
    have r := quarter_four a b (n-4)
    rw [show n-4+4=n by omega] at r
    exact r.trans h

theorem four (a b : Int) (n : Nat) (ha : a ≠ 0) :
    quarter a b n = (a,b) ↔ 4 ∣ n := by
  rw [quarter_residue]
  have : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
  rcases this with h|h|h|h <;> rw [h] <;> simp [quarter] <;> omega

-- A8. A filtered periodic signal cannot recur from too short a run of zeros.
theorem impulse {α : Type} (s : Nat → α) (z : α) (d period : Nat)
    (first : s 0 ≠ z) (ret : s period=s 0) (pos : 0<period)
    (blank : ∀ j, 0<j → j≤d → s j=z)
    (predict : ∀ i, (∀ j, j<d → s (i+j)=z) → s (i+d)=z) : False := by
  have h : ∀ i, 0<i → s i=z := by
    intro i
    induction i using Nat.strongRecOn with
    | ind i ih =>
      intro hp
      by_cases c : i≤d
      · exact blank i hp c
      have p := predict (i-d) (by
        intro j hj
        exact ih _ (by omega) (by omega))
      rw [Nat.sub_add_cancel (by omega : d≤i)] at p
      exact p
  exact first (ret.symm.trans (h period pos))

#print axioms edge
#print axioms path
#print axioms triangle
#print axioms quarter_four
#print axioms quarter_residue
#print axioms four
#print axioms impulse
end Orbit

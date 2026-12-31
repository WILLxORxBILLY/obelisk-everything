import Std

namespace Installed
set_option autoImplicit false

abbrev V := BitVec 6
def b (x : V) (i : Nat) (a : V) : V := if x.getLsbD i then a else 0
def D (x : V) : V := b x 0 32 ^^^ b x 1 16 ^^^ b x 2 8 ^^^
  b x 3 52 ^^^ b x 4 10 ^^^ b x 5 9
def B (x : V) : V := b x 0 36 ^^^ b x 1 20 ^^^ b x 2 11 ^^^
  b x 3 4 ^^^ b x 4 2 ^^^ b x 5 1
def F (x : V) : V := b x 0 1 ^^^ b x 1 1 ^^^ b x 2 2 ^^^
  b x 3 4 ^^^ b x 4 8 ^^^ b x 5 8
def N (x : V) : V := D x ^^^ x
def h (x : V) : Bool := x.getLsbD 0 ^^ x.getLsbD 1 ^^ x.getLsbD 4 ^^ x.getLsbD 5

theorem fixed (x : V) : D x = x ↔ x = 0 ∨ x = 51 := by
  revert x
  decide

theorem fixedSensor (x : V) : h (D x) = h x := by
  revert x
  decide

theorem unit : (D 63 ^^^ B 63) = 51 ∧ D 51 = 51 ∧ B 51 = 51 ∧ F 51 = 0 := by decide

def powN : Nat → V → V
  | 0, x => x
  | n+1, x => N (powN n x)

set_option maxRecDepth 8000 in
set_option maxHeartbeats 3000000 in
theorem fifth : ∀ x : V, powN 5 x = if h x then 51 else 0 := by decide

theorem closed (W : V → Prop) (diff : ∀ x : V, W x → W (N x))
    (x : V) (hx : W x) (nz : x ≠ 0) : W 51 := by
  have aux : ∀ (n : Nat) (z : V), W z → z ≠ 0 → powN n z = 0 → W 51 := by
    intro n
    induction n with
    | zero =>
      intro z _ ne e
      exact False.elim (ne e)
    | succ k ih =>
      intro z hz ne e
      by_cases c : N z = 0
      · have f : D z = z := (show ∀ u : V, N u = 0 → D u = u from by decide) z c
        exact (Or.resolve_left ((fixed z).mp f) ne) ▸ hz
      · have shift : ∀ (m : Nat) (a : V), powN m (N a) = powN (m+1) a := by
          intro m
          induction m with
          | zero => intro a; rfl
          | succ n I => intro a; exact congrArg N (I a)
        exact ih _ (diff z hz) c ((shift k z).trans e)
  apply aux 6 x hx nz
  change N (powN 5 x) = 0
  rw [fifth]
  split <;> decide

theorem lift {E : Type} (zero : E) (J : (V × E) → (V × E) → Bool)
    (A : (V × E) → (V × E))
    (iso : ∀ x y, J (A x) (A y) = J x y)
    (read : ∀ x, J (51, zero) x = h x.1)
    (embed : V → E) (ez : embed 0 = zero)
    (graph : ∀ x : V, A (x,zero) = (D x, embed (F x)))
    (x : V × E) : h (A x).1 = h x.1 := by
  have f : A (51,zero) = (51,zero) := by
    rw [graph 51, unit.2.1, unit.2.2.2, ez]
  have e := iso (51,zero) x
  rw [f, read, read] at e
  exact e

#print axioms fixed
#print axioms fixedSensor
#print axioms unit
#print axioms fifth
#print axioms closed
#print axioms lift
end Installed

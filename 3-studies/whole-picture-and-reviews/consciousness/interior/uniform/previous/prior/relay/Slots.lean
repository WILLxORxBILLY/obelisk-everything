import Roles
import Positive
namespace Slots
open Persistent Roles Arbitrary
set_option maxHeartbeats 20000000
set_option synthInstance.maxSize 4096
-- The four elements of the kernel are 0=identity, 2=C², 3=AB/C, 1=BA/C.
-- Either Klein (false), or cyclic (true).
def mul (cy : Bool) (a b : V) : V := if cy then a+b else xor a b
def tau (i : V) : V := if i = 1 then 3 else if i = 3 then 1 else i
def tab (l m n x : V) : V := if x = 0 then 0 else if x = 1 then l else if x = 2 then m else n

def constraints (cy : Bool) (a : V) (alpha : V → V) : Prop :=
  let k := mul cy
  let b := tau a
  let beta := tau ∘ alpha ∘ tau
  a ≠ 0 ∧ alpha 0 = 0 ∧ alpha a = a ∧ (∀ i, alpha (alpha i) = i) ∧
  k (k 3 (alpha (beta 1))) 2 = k (alpha b) a ∧
  k (alpha 3) (beta a) ≠ k 1 a

theorem unique (cy : Bool) (a : V) (alpha : V → V)
    (ok : constraints cy a alpha) : cy = false ∧ a = 2 ∧ alpha = id := by
  have ex : ∀ d : Bool, ∀ x i j k : V, constraints d x (tab i j k) →
      d = false ∧ x = 2 ∧ i = 1 ∧ j = 2 ∧ k = 3 := by
    unfold constraints
    decide +kernel
  have h0 : alpha 0 = 0 := ok.2.1
  have all : ∀ i : V, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by decide +kernel
  have h : alpha = tab (alpha 1) (alpha 2) (alpha 3) := by
    funext x
    rcases all x with rfl|rfl|rfl|rfl <;> first | exact h0 | rfl
  have spec := ex cy a (alpha 1) (alpha 2) (alpha 3) (h ▸ ok)
  obtain ⟨d,z,i,j,k⟩ := spec
  refine ⟨d,z,?_⟩
  funext x
  rcases all x with rfl|rfl|rfl|rfl <;> simp [h0,i,j,k]

-- Reconstruct each product of two fresh letters after unique.
def entry (x y : V) : V :=
  if x = 0 ∨ y = 0 then 0 else if x = y then 2
  else if (x,y) = (1,2) ∨ (x,y) = (2,3) ∨ (x,y) = (3,1) then 3 else 1

theorem table : ∀ a b : V, entry a b = delta a b := by decide +kernel

-- Role exchange has an actual witness on the resulting history model.
def E (p : Pair) : Pair := (flip p.1,tau p.2)
attribute [local instance] Arbitrary.allPair
theorem compatible :
    (∀ p : Pair, E (E p) = p ∧ profile (E p).1 = (profile p.1).swap) ∧
    (∀ p : Pair, ∀ a b : V, E (push p (F a b)) = push (E p) (F (flip b) (flip a))) ∧
    (∀ p q : Pair, E (BoundaryTransport.join p q) =
        BoundaryTransport.join (E p) (E q)) := by decide +kernel

-- Exchange is distinct from a program internal to the strict write calculus.
theorem externalExchange : ¬ executable Positive.model E := by
  intro device
  have h := fixed Positive.model E device (0,1) rfl
  exact (by decide +kernel : E (0,1) ≠ (0,1)) h
#print axioms unique
#print axioms table
#print axioms compatible
#print axioms externalExchange
end Slots

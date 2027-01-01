import Std
namespace Atlas
set_option maxHeartbeats 3000000
theorem wall (f : α → Bool) (add : α → α → α)
    (lin : ∀ x y, f (add x y) = (f x ^^ f y))
    (pool : α → α → α)
    (stable : ∀ x y, f x = false → f y = false → f (pool x y) = false)
    (x y : α) (hx : f x = false) (hy : f y = false) :
    f (add x y) = false ∧ f (pool x y) = false := by
  simp [lin,hx,hy,stable x y hx hy]

-- Invisibility at every adaptive finite depth, including initial probes.
inductive Policy (Q A : Type) where
 | done (v : Bool)
 | ask (q : Q) (next : A → Policy Q A)
def run (reply : S → Q → A × S) (s : S) : Policy Q A → Bool
 | .done v => v
 | .ask q k => run reply (reply s q).2 (k (reply s q).1)
theorem indist (r : S → Q → A × S) (R : S → S → Prop)
    (h : ∀ x y, R x y → ∀ q, (r x q).1 = (r y q).1 ∧ R (r x q).2 (r y q).2)
    (p : Policy Q A) (x y : S) (u : R x y) : run r x p = run r y p := by
  induction p generalizing x y with
  | done v => rfl
  | ask q k ih =>
    simp only [run, (h x y u q).1]
    exact ih _ _ _ (h x y u q).2

def X (z : Bool × Bool) := (!z.1,z.2)
def Z (z : Bool × Bool) := (z.1,z.2 ^^ z.1)
theorem cross (x s : Bool) : X (Z (X (Z (x,s)))) = (x,!s) := by
  cases x <;> cases s <;> decide

-- Every edge in these fifteen parity expressions occurs twice.
theorem parity (e : Nat → Nat) :
    (e 8 + e 18 + e 12 + e 6) +
    (e 8 + e 19 + e 15 + e 7) +
    (e 12 + e 22 + e 15 + e 11) +
    (e 3 + e 20 + e 13 + e 1) +
    (e 3 + e 21 + e 16 + e 2) +
    (e 13 + e 27 + e 16 + e 11) +
    (e 4 + e 23 + e 9 + e 0) +
    (e 4 + e 24 + e 17 + e 2) +
    (e 9 + e 28 + e 17 + e 7) +
    (e 5 + e 25 + e 10 + e 0) +
    (e 5 + e 26 + e 14 + e 1) +
    (e 10 + e 29 + e 14 + e 6) +
    (e 23 + e 27 + e 25 + e 22) +
    (e 20 + e 28 + e 26 + e 19) +
    (e 21 + e 29 + e 24 + e 18) = 2 * (e 0 + e 1 + e 2 + e 3 + e 4 + e 5 + e 6 + e 7 + e 8 + e 9 + e 10 + e 11 + e 12 + e 13 + e 14 + e 15 + e 16 + e 17 + e 18 + e 19 + e 20 + e 21 + e 22 + e 23 + e 24 + e 25 + e 26 + e 27 + e 28 + e 29) := by omega
theorem obstruction (e : Nat → Nat)
    (h0 : (e 8 + e 18 + e 12 + e 6) % 2 = 1)
    (h1 : (e 8 + e 19 + e 15 + e 7) % 2 = 1)
    (h2 : (e 12 + e 22 + e 15 + e 11) % 2 = 1)
    (h3 : (e 3 + e 20 + e 13 + e 1) % 2 = 1)
    (h4 : (e 3 + e 21 + e 16 + e 2) % 2 = 1)
    (h5 : (e 13 + e 27 + e 16 + e 11) % 2 = 1)
    (h6 : (e 4 + e 23 + e 9 + e 0) % 2 = 1)
    (h7 : (e 4 + e 24 + e 17 + e 2) % 2 = 1)
    (h8 : (e 9 + e 28 + e 17 + e 7) % 2 = 1)
    (h9 : (e 5 + e 25 + e 10 + e 0) % 2 = 1)
    (h10 : (e 5 + e 26 + e 14 + e 1) % 2 = 1)
    (h11 : (e 10 + e 29 + e 14 + e 6) % 2 = 1)
    (h12 : (e 23 + e 27 + e 25 + e 22) % 2 = 1)
    (h13 : (e 20 + e 28 + e 26 + e 19) % 2 = 1)
    (h14 : (e 21 + e 29 + e 24 + e 18) % 2 = 1)
    : False := by
  have v := parity e
  omega
#print axioms parity
#print axioms obstruction
#print axioms cross
#print axioms indist
#print axioms wall
end Atlas

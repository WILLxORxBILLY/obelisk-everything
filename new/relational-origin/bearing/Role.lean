import Std
namespace Bearing
-- Any prospective deterministic continuation factors through its input.
theorem collision {S D : Type} (f : S → D) (a b : S) (s : a = b) :
    f a = f b := congrArg f s
theorem diagonal {S : Type} (f : S → S → Bool)
    (opposite : ∀ x y, f x y = !(f y x)) (x : S) : False := by
  have p := opposite x x
  cases h : f x x <;> rw [h] at p <;> contradiction
-- Pair update on two charge-zero exterior components in a hyperbolic plane.
structure E where
  a : Bool
  b : Bool
deriving DecidableEq
def q (u : E) := u.a && u.b
def total (u v : E) : E := ⟨u.a ^^ v.a,u.b ^^ v.b⟩
def pair (u v : E) := (u.a && v.b) ^^ (u.b && v.a)
theorem polar (u v : E) :
    q (total u v) = ((q u ^^ q v) ^^ pair u v) := by
  rcases u with ⟨a,b⟩; rcases v with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide
theorem makes (u v : E) (hu : q u = false) (hv : q v = false)
    (h : pair u v = true) : q (total v u) = true := by
  rw [polar,hv,hu]
  simp only [pair] at h ⊢
  rw [Bool.and_comm v.a, Bool.and_comm v.b, Bool.xor_comm (u.b && v.a), h]
  decide
-- A local act with an actor perpendicular to the retained polar reference.
theorem stable (bit hit across : Bool) (z : across = false) :
    (bit ^^ (hit && across)) = bit := by simp [z]
-- The unmarked endpoint has zero XOR. Replace the endpoint by itself
-- plus the resident. Strip one more fixed actor to shorten the parity test.
theorem strip (a b m e : Bool) (h : m = ((a ^^ b) ^^ e)) :
    ((a ^^ b) ^^ m) = e ∧ (a ^^ (m ^^ b)) = e := by
  subst m; cases a <;> cases b <;> cases e <;> decide
-- Binary ambiguity after a bare role exchange. The joint reply is identical.
theorem noLocal (p v : Bool) (f : Bool → Bool → Bool) :
    ¬(f p v = true ∧ f p v = false) := by simp_all
-- One writer to an independent actor grows the dependency by one.
theorem arity (j : Bool) (n : Nat) :
    n + j.toNat = n ↔ j = false := by cases j <;> simp

#print axioms diagonal
#print axioms polar
#print axioms makes
#print axioms stable
#print axioms strip
#print axioms noLocal
#print axioms arity
end Bearing

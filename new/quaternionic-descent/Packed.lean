import Std

namespace Ground
variable {V : Type}

-- Operator identities on the support. a,b,c,d are the top left two
-- by two entries of a signed square and z is the central inversion.
theorem cancelSquare (a b c d z : V → V)
    (ia : ∀ x, a (a x) = x) (id' : ∀ x, d (d x) = x)
    (za : ∀ x, z (a x) = a (z x))
    (opposite : ∀ x, a (c (b (d x))) = z (a (b (c (d x))))) :
    ∀ x, c (b x) = z (b (c x)) := by
  intro x
  have h := opposite (d x)
  rw [id',za] at h
  have h' := congrArg a h
  rw [ia,ia] at h'
  exact h'

theorem bothPairs (a b c d z : V → V)
    (ia : ∀ x, a (a x) = x) (ib : ∀ x, b (b x) = x)
    (ic : ∀ x, c (c x) = x) (id' : ∀ x, d (d x) = x)
    (za : ∀ x, z (a x) = a (z x)) (zb : ∀ x, z (b x) = b (z x))
    (ab : ∀ x, a (b x) = b (a x)) (cd : ∀ x, c (d x) = d (c x))
    (pq : ∀ x, a (c (b (d x))) = b (d (a (c x))))
    (neg : ∀ x, a (c (b (d x))) = z (a (b (c (d x))))) :
    (∀ x, c (b x) = z (b (c x))) ∧ (∀ x, d (a x) = z (a (d x))) := by
  refine ⟨cancelSquare a b c d z ia id' za neg, cancelSquare b a d c z ib ic zb ?_⟩
  intro x
  rw [← pq,neg,cd,ab]

-- No commutative table can satisfy both signs without a fixed point of z.
theorem noScalar (b c z : V → V) (fixed : ∀ x, z x ≠ x)
    (anti : ∀ x, c (b x) = z (b (c x))) (x : V) : c (b x) ≠ b (c x) := by
  rw [anti]
  exact fixed _

-- Pulling a logical question back through a letter then a prefix.
-- K may denote a single Kraus path. Only the matching equations are used.
theorem transport {X Y Z : Type} (K : X → Y) (L : Y → Z)
    (A : X → X) (B : Y → Y) (C : Z → Z)
    (early : ∀ v, B (K v) = K (A v))
    (late : ∀ v, C (L (K v)) = L (K (A v))) :
    ∀ v, C (L (K v)) = L (B (K v)) := by
  intro v
  rw [early,late]

-- Two opposite predicted bits with identical downstream law.
theorem noBypass (x y : Bool) : (x == y) ≠ (x == !y) := by
  cases x <;> cases y <;> decide

#print axioms cancelSquare
#print axioms bothPairs
#print axioms noScalar
#print axioms transport
#print axioms noBypass
end Ground

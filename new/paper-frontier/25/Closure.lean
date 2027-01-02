import Std
import Std.Tactic.BVDecide
namespace CircuitProof
def test (a b c d e f : Bool) : Bool :=
  (((((a != b) != c) != d) != e) != f)

-- The two grades have the following incidences after sorting their twelve edges.
theorem obstruction (a b c d e f g h i j k l twist : Bool) :
    test (test i j k l twist false)
         (test d e g l twist false)
         (test d f h i twist false)
         (test a b g k false false)
         (test a c h j false false)
         (test b c e f false false) = twist := by
  unfold test
  bv_decide

theorem second (a b c d e f g h i j k l twist : Bool) :
    test (test i j k l twist false)
         (test d e g l twist false)
         (test d f h i twist false)
         (test a b e j false false)
         (test a c f k false false)
         (test b c g h false false) = twist := by
  unfold test
  bv_decide

-- The abstract lifting direction, given a binary spanning certificate.
theorem lift {M N : Type} (boundary : M → N) (mix : N → Bool → N)
    (probe : N → Bool) (neutral : ∀ x, mix x false = x)
    (certificate : ∀ x b, probe (mix (boundary x) b) = b)
    (y : N) (span : ∃ x b, y = mix (boundary x) b) :
    (∃ x, y = boundary x) ↔ probe y = false := by
  constructor
  · rintro ⟨x, rfl⟩
    simpa [neutral] using certificate x false
  · intro h
    obtain ⟨x, b, rfl⟩ := span
    rw [certificate] at h
    exact ⟨x, by rw [h, neutral]⟩

-- Accounting for any adaptive sequence with rank gain at most one per query.
inductive Reach : Nat → Nat → Nat → Prop where
  | start (r : Nat) : Reach r 0 r
  | infer {r n a b} : Reach r n a → b ≤ a → Reach r n b
  | read {r n a b} : Reach r n a → b ≤ a+1 → Reach r (n+1) b

theorem price {r n k} (t : Reach r n k) : k ≤ r+n := by
  induction t with
  | start => omega
  | infer => omega
  | read => omega
theorem zero {n} (t : Reach 1541 n 2379) : 838 ≤ n := by
  have := price t
  omega
theorem one {n} (t : Reach 0 n 1841) : 1841 ≤ n := by
  have := price t
  omega

-- A five-square cycle would give five pairwise intersecting two-sets.
-- With at most five faces, four distinct partners of any face use one slot
-- each. A family of five pairwise intersecting, distinct pairs is a star.
theorem star {α : Type} (a b c d e : α)
    (h : b ≠ c) (p : d=b ∨ e=b) (q : d=c ∨ e=c)
    (_r : d ≠ a ∧ e ≠ a) : (d=b ∧ e=c) ∨ (d=c ∧ e=b) := by
  rcases p with h₁|h₁ <;> rcases q with h₂|h₂
  · exact (h (h₁.symm.trans h₂)).elim
  · exact Or.inl ⟨h₁,h₂⟩
  · exact Or.inr ⟨h₂,h₁⟩
  · exact (h (h₁.symm.trans h₂)).elim
#print axioms obstruction
#print axioms second
#print axioms lift
#print axioms price
#print axioms zero
#print axioms one
#print axioms star
end CircuitProof

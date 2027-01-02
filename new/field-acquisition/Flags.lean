import Std
namespace ReturnFlags

-- A missing interval is open at both jump indices.
theorem missing (i j c : Nat) : (¬ (i ≤ c ∨ c ≤ j)) ↔ j+1 ≤ c ∧ c < i := by omega

-- A slot already assigned to a live interval cannot also contribute
-- a different missing vector at this cut.
theorem reuse (a b c d i : Nat) (apart : b < c) (first : a ≤ i ∧ i ≤ b) :
    ¬ (c ≤ i ∧ i ≤ d) := by omega

theorem twoSides (i k h : Nat) (left : h ≤ i) (right : h+i ≤ k) : h ≤ k/2 := by omega

-- If every permitted correction vanishes under the forbidden functional,
-- the candidate must already hit it.
theorem nextColumn {V : Type} (add : V → V → V) (f : V → Bool) (x : V)
    (space : V → Prop) (zero : V) (hz : space zero) (fz : f zero = false)
    (lin : ∀ u v, f (add u v) = (f u ^^ f v))
    (full : f x = false → ∃ v, space v ∧ f v = true) :
    ∃ v, space v ∧ f (add x v) = true := by
  cases h : f x with
  | true => exact ⟨zero,hz,by rw [lin,h,fz]; rfl⟩
  | false =>
    obtain ⟨v,hv,hit⟩ := full h
    exact ⟨v,hv,by rw [lin,h,hit]; rfl⟩

-- With denominator D^2 there are < D^2/2 pair contributions and
-- at most 2D singleton contributions.
theorem countBound (pairs D : Nat) (size : D ≥ 4)
    (few : 2*pairs < D*D) : pairs + 2*D < D*D := by
  have h := Nat.mul_le_mul_right D size
  omega

theorem descend (a b c : Nat) (equal : a+b = 2*c) : min a b ≤ c := by omega

theorem room (t h d k : Nat) (wide : k = 2*t+1) (codim : h+d ≥ k)
    (need : d < t) : 2*(t-d)+1 ≤ h ∧ h-(t-d) ≥ 2 := by omega

theorem exactGap (t m cost : Nat) (upper : cost ≤ 2*(m+1+t))
    (lower : 2*(m+1+t) ≤ cost) : cost-2*(m+1) = 2*t := by omega

#print axioms missing
#print axioms reuse
#print axioms twoSides
#print axioms nextColumn
#print axioms countBound
#print axioms descend
#print axioms room
#print axioms exactGap
end ReturnFlags

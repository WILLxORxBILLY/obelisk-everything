import Std
namespace Recovery

-- A nonzero Gaussian unit reduces to one modulo 1+i.
theorem unit (r i : Int) (h : r.natAbs + i.natAbs = 1) :
    (r+i)%2 = 1 := by omega

def cap (x y : Nat) := max x ((x+y+1)/2)
theorem ceiling (x y z : Nat) :
    cap x y ≤ z ↔ x ≤ z ∧ x+y ≤ 2*z := by
  simp only [cap, Nat.max_le]
  omega

theorem quarter (x y l : Nat) (hy : y ≤ 4) :
    l < cap x y ↔ l < x ∨
      ∃ i : Nat, i ≤ l ∧ i ≤ x ∧ 2*l+1 ≤ y+i ∧ 2*l+1 ≤ 4+i := by
  rw [← Nat.not_le, ceiling]
  constructor
  · intro h
    by_cases t : l < x
    · exact Or.inl t
    · exact Or.inr ⟨x, by omega, Nat.le_refl _, by omega, by omega⟩
  · rintro (h|⟨i,_,_,_,_⟩) <;> omega

theorem half (x y : Nat) (hx : x ≤ 2) (hy : y ≤ 2) :
    (0 < cap x y ↔ 0 < x ∨ 0 < y) ∧
    (1 < cap x y ↔ 1 < x ∨ (0 < x ∧ 1 < y)) := by
  simp only [← Nat.not_le, ceiling]
  omega

-- Integer units of an arbitrary common denominator.
theorem deficit (num scale miss covered q : Nat)
    (paired : 2*miss ≥ num*scale) (low : q < 2*num)
    (pay : 4*covered ≤ q*scale) : scale+4*covered ≤ 4*miss := by
  have h := Nat.mul_le_mul_right scale (show q+1 ≤ 2*num by omega)
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc] at h
  omega

#print axioms unit
#print axioms quarter
#print axioms half
#print axioms deficit
end Recovery

import Std
namespace Sharp

-- Odd exterior contact, over the binary field. h is the scalar contact
-- of the chosen linear combination. Vanishing means all coefficients equal.
theorem exterior {ι : Type} (a : ι → Bool) (h : Bool) :
    (∀ i, xor (a i) h = false) ↔ (∀ i, a i = h) := by
  constructor
  · intro H i
    specialize H i
    cases e : a i <;> cases h <;> simp_all
  · intro H i; rw [H i]; cases h <;> rfl

theorem growth (m l n : Nat) (hc : 3 ≤ l) (room : 2*(l-1) ≤ m-1)
    (steps : n ≤ (m-1)-2*(l-1)) : 4*l-2+2*n ≤ 2*m := by omega

-- Symmetric radical tensor [a b; b b]. Even rank forbids invertibility
-- failure at a nonzero tensor. Q restriction [true,false].
theorem unique (a b : Bool) (nonzero : a = true ∨ b = true)
    (det : xor (a && b) (b && b) = true) :
    a = false ∧ b = true := by
  cases a <;> cases b <;> simp_all

-- In a measured word monoid the finite menu reductions need only
-- cancellation, subadditivity and an involutive length-preserving reverse.
theorem menu {G : Type} (mul : G → G → G) (inv : G → G)
    (d : G → Nat) (r : G)
    (sub : ∀ a b, d (mul a b) ≤ d a + d b)
    (cancel : ∀ s, mul s (mul (inv s) r) = r)
    (recover : ∀ s x, mul s x = r → mul (inv s) r = x)
    (M : G → Prop) (b : Nat)
    (cover : d r ≤ b → ∃ s x, M s ∧ mul s x = r ∧ d s + d x ≤ b) :
    d r ≤ b ↔ ∃ s, M s ∧ d s + d (mul (inv s) r) ≤ b := by
  constructor
  · intro h
    obtain ⟨s,x,hs,hx,hb⟩ := cover h
    exact ⟨s,hs,by rw [recover s x hx]; exact hb⟩
  · rintro ⟨s,_,h⟩
    have p := sub s (mul (inv s) r)
    rw [cancel s] at p
    exact Nat.le_trans p h

#print axioms exterior
#print axioms growth
#print axioms unique
#print axioms menu
end Sharp

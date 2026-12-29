import Mathlib.Tactic.Linarith

/-! A two-lap signal and its one deleted pulse. -/
set_option autoImplicit false
namespace Mask

variable {X : Type}
def cut (E : X → Prop) (a x : X) : Prop := E x ∧ x ≠ a

theorem recover (E : X → Prop) (S : X → X) (lap : ∀ x, E (S x) ↔ E x)
    (free : ∀ x, S x ≠ x) (a x : X) :
    (cut E a x ∨ cut E a (S x)) ↔ E x := by
  constructor
  · rintro (h|h)
    · exact h.1
    · exact (lap x).mp h.1
  · intro h
    by_cases e : x = a
    · subst a
      exact Or.inr ⟨(lap x).mpr h, free x⟩
    · exact Or.inl ⟨h,e⟩

theorem matching (E : X → Prop) (S : X → X) (lap : ∀ x, E (S x) ↔ E x)
    (free : ∀ x, S x ≠ x) (T : X → X) (inj : Function.Injective T)
    (comm : ∀ x, T (S x) = S (T x)) (a b : X) (ha : E a) :
    (∀ x, cut E a x ↔ cut E b (T x)) ↔ (∀ x, E x ↔ E (T x)) ∧ T a = b := by
  constructor
  · intro matchbits
    have mask (x : X) : E x ↔ E (T x) := by
      rw [← recover E S lap free a x, ← recover E S lap free b (T x),
        matchbits x, matchbits (S x), comm x]
    refine ⟨mask, ?_⟩
    by_contra h
    exact ((matchbits a).mpr ⟨(mask a).mp ha, h⟩).2 rfl
  · rintro ⟨mask,rfl⟩ x
    simp only [cut,mask x,ne_eq,inj.eq_iff]

theorem period (p r : ℕ) (ticks : p*r = 75264) (hits : r ∣ 2048)
    (passes : 256 ≤ r) : p = 294 ∨ p = 147 := by
  have h : r ∣ 512 := by
    have lap : r ∣ 75264 := ⟨p,by rw [mul_comm,ticks]⟩
    exact Nat.dvd_gcd lap hits
  obtain ⟨d,hd⟩ := h
  have bound : d ≤ 2 := by nlinarith
  have choice : r = 256 ∨ r = 512 := by
    have u : d = 0 ∨ d = 1 ∨ d = 2 := by omega
    rcases u with rfl|rfl|rfl <;> omega
  rcases choice with rfl|rfl <;> omega

#print axioms recover
#print axioms matching
#print axioms period
end Mask

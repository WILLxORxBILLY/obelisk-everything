import Std
set_option autoImplicit false

namespace Descent

theorem pureBound (o e k l : Nat) (ho : o ≤ k) (he : e ≤ k)
    (hl : 2 * (o+e) ≤ l) :
    min o e ≤ min k (l / 4) := by omega

theorem runBound (a b : Nat) (h : a ≤ b+1) (g : b ≤ a+1) :
    min a b = (a+b)/2 := by omega

theorem attain (l k : Nat) :
    4 * min k (l/4) ≤ l ∧ (min k (l/4) < k → l < 4 * (min k (l/4)+1)) := by omega

theorem toggle (x y sx sy : Nat) (hx : x ≤ 1) (hy : y ≤ 1)
    (now : sx + x = sy + y) (later : sx + (1-x) = sy + (1-y)) :
    x = y := by omega

theorem readCarry (x y z : Bool) :
    2 * ((x && y) ^^ ((x ^^ y) && z)).toNat + (x ^^ y ^^ z).toNat =
    x.toNat + y.toNat + z.toNat := by
  cases x <;> cases y <;> cases z <;> decide

-- Split injection through an auxiliary object forces a retract.
theorem retract {U V W : Type} (f : U → V) (g : V → W) (r : W → U)
    (h : ∀ u, r (g (f u)) = u) :
    ∃ p : V → U, ∀ u, p (f u) = u := by
  exact ⟨fun v => r (g v), h⟩

-- Changed rows have injective old destinations. From any such row, every
-- other changed row must occupy its new destination.
theorem onlyTwo {R C : Type} (old new : R → C)
    (inj : ∀ i j, old i = old j → i = j)
    (forced : ∀ i j, i ≠ j → old j = new i)
    (i j : R) (diff : i ≠ j) :
    new i = old j ∧ new j = old i ∧ ∀ k : R, k = i ∨ k = j := by
  refine ⟨(forced i j diff).symm,(forced j i (Ne.symm diff)).symm,?_⟩
  intro k
  by_cases h : k = i
  · exact Or.inl h
  · exact Or.inr (inj k j ((forced i k (Ne.symm h)).trans (forced i j diff).symm))

-- Nonzero support on both diagonals means all four positions must allow vacuum.
theorem rectangleSupport (vac tau : Fin 4 → Prop) :
    (tau 0 ∧ vac 1 ∧ vac 2 ∧ tau 3) ∧ (vac 0 ∧ tau 1 ∧ tau 2 ∧ vac 3) ↔
    ∀ i : Fin 4, vac i ∧ tau i := by
  constructor
  · rintro ⟨⟨a,b,c,d⟩,e,f,g,h⟩ i
    match i with
    | 0 => exact ⟨e,a⟩
    | 1 => exact ⟨b,f⟩
    | 2 => exact ⟨c,g⟩
    | 3 => exact ⟨h,d⟩
  · intro q
    exact ⟨⟨(q 0).2,(q 1).1,(q 2).1,(q 3).2⟩,(q 0).1,(q 1).2,(q 2).2,(q 3).1⟩

#print axioms pureBound
#print axioms runBound
#print axioms attain
#print axioms toggle
#print axioms readCarry
#print axioms retract
#print axioms onlyTwo
#print axioms rectangleSupport
end Descent

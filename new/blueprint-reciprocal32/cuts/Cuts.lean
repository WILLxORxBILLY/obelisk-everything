import Std
namespace Cuts

-- A port permutation closed by unique nonloop reciprocity.
theorem reciprocal {X K : Type} (key dest : X → K) (r : X → X)
    (stay : ∀ x, key x = dest x → r x = x)
    (toKey : ∀ x, key (r x) = dest x)
    (toDest : ∀ x, dest (r x) = key x)
    (unique : ∀ x y, key x ≠ dest x → key y = key x → dest y = dest x → y = x) :
    ∀ x, r (r x) = x := by
  intro x
  by_cases h : key x = dest x
  · rw [stay x h, stay x h]
  · apply unique x _ h
    · rw [toKey, toDest]
    · rw [toDest, toKey]

-- One arbitrary useful Boolean view forces equality under two-point transitivity.
theorem recover {X : Type} (cmd : (X → X) → Prop) (v : X → Bool)
    (trans : ∀ i j u w, i ≠ j → u ≠ w → ∃ f, cmd f ∧ f i = u ∧ f j = w)
    (live : ∃ u w, v u ≠ v w)
    (i j : X) (agree : ∀ f, cmd f → v (f i) = v (f j)) : i = j := by
  obtain ⟨u,w,h⟩ := live
  by_cases e : i = j
  · exact e
  · obtain ⟨f,hf,a,b⟩ := trans i j u w e (fun h' => h (congrArg v h'))
    have t := agree f hf
    rw [a,b] at t
    exact (h t).elim

-- F18 transvection by a pair mask in either Gram model.
theorem pairTurn (x y : Bool) :
    (xor x (xor x y), xor y (xor x y)) = (y,x) := by
  cases x <;> cases y <;> rfl

theorem sharedIndex {X : Type} (f : X → X) (ind : Function.Injective f)
    (i j k : X) (hne : j ≠ k) (x : X) :
    ((x = f i ∨ x = f j) ∧ (x = f i ∨ x = f k)) ↔ x = f i := by
  constructor
  · rintro ⟨h,g⟩
    rcases h with h|h
    · exact h
    rcases g with g|g
    · exact g
    · exact (hne (ind (h.symm.trans g))).elim
  · intro h
    exact ⟨Or.inl h, Or.inl h⟩

-- Finite arithmetic ingredients of the order lower bound.
def trial (p : Nat) : Bool :=
  (List.range 41).all (fun j => p % (j+2) != 0 || p < (j+2)*(j+2))

theorem checks :
    trial 1787 ∧ trial 61 ∧ 1787 < 43^2 ∧
    2^1786 % 1787 = 1 ∧ 2^893 % 1787 ≠ 1 ∧
    2^94 % 1787 ≠ 1 ∧ 2^38 % 1787 ≠ 1 ∧
    2^60 % 61 = 1 ∧ 2^30 % 61 ≠ 1 ∧ 2^20 % 61 ≠ 1 ∧ 2^12 % 61 ≠ 1 := by
  decide +kernel

theorem orbitCost (d : Nat)
    (account : (∃ x y : Nat, 0 < x ∧ 0 < y ∧ 1786*x + 60*y ≤ d)
                ∨ (∃ x y : Nat, 0 < x ∧ 1786*x = 60*y ∧ 1786*x ≤ d)) :
    1846 ≤ d := by
  omega

#print axioms reciprocal
#print axioms recover
#print axioms pairTurn
#print axioms sharedIndex
#print axioms checks
#print axioms orbitCost
end Cuts

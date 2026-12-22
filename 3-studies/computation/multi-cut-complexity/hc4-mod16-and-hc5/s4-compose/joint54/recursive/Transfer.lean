import Obelisk
import ObeliskV6.Analysis.Record.PanelCost
import Mathlib.Data.Fintype.Pigeonhole
namespace RawFlag
open Obelisk.BinarySign
abbrev K := ZMod 2
-- Any two dual weights with identical evaluations on the generators
-- agree on every column a common lift can supply.
theorem spanTransfer {X I : Type} [AddCommGroup X] [Module K X]
    (B : I → X) (u v : X →ₗ[K] K) (h : ∀ i, u (B i) = v (B i))
    (x : X) (hx : x ∈ Submodule.span K (Set.range B)) : u x = v x := by
  have le : Submodule.span K (Set.range B) ≤ LinearMap.ker (u - v) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    exact LinearMap.mem_ker.mpr (sub_eq_zero.mpr (h i))
  exact sub_eq_zero.mp (LinearMap.mem_ker.mp (le hx))

theorem budget {n m : Nat} (h : m < n)
    (Y : (Fin n → Bool) → Fin m → Bool) :
    ∃ x y, x ≠ y ∧ Y x = Y y := by
  apply Fintype.exists_ne_map_eq_of_card_lt
  simp only [Fintype.card_fun,Fintype.card_bool,Fintype.card_fin]
  exact Nat.pow_lt_pow_right (by decide) h

theorem flag {X I : Type} [AddCommGroup X] [Module K X] {n m : Nat}
    (h : m < n) (B : I → X) (z : Fin m → X) (R : Submodule K X)
    (test : (Fin n → Bool) → X →ₗ[K] K)
    (kills : ∀ x, ∀ t ∈ R, test x t = 0)
    (detect : ∀ x y, (∀ i, test x (B i) = test y (B i)) → x = y)
    (common : ∀ i, ∃ a ∈ R, B i - a ∈ Submodule.span K (Set.range z)) : False := by
  let Y : (Fin n → Bool) → Fin m → Bool := fun x j => decide (test x (z j) = 0)
  obtain ⟨x,y,ne,e⟩ := budget h Y
  have same : ∀ j, test x (z j) = test y (z j) := by
    intro j
    have q : ∀ a b : K, decide (a = 0) = decide (b = 0) → a = b := by decide
    exact q _ _ (congrFun e j)
  apply ne
  apply detect
  intro i
  obtain ⟨a,ha,r⟩ := common i
  have g := spanTransfer z _ _ same _ r
  rwa [map_sub,map_sub,kills x a ha,kills y a ha,sub_zero,sub_zero] at g

theorem counts : 28 < 32 ∧ 6 < 7 ∧ 7 < 8 := by decide
theorem earlierProduct : ∀ g l s : Bool,
    ((g ^^ l ^^ s) && true) ^^ ((g ^^ l) && false) ^^ l ^^ s = g := by decide
theorem firstPair : ∀ g l t s : Bool,
    ((g ^^ l) && t) ^^ ((g ^^ l ^^ s) && (!t)) ^^ l ^^ (s && (!t)) = g := by decide
theorem concrete : ∃ p q : Bool, crossing p q = true ∧ crossing p false = false := by
  exact ⟨true,true,rfl,rfl⟩
#print axioms spanTransfer
#print axioms budget
#print axioms flag
#print axioms counts
#print axioms earlierProduct
#print axioms firstPair
#print axioms concrete
end RawFlag

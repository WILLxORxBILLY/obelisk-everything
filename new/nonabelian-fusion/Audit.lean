import Std
set_option autoImplicit false
namespace Audit

-- The disk differential has zero cost k-1 in fifths at a root.
theorem noRamification (k : Nat) (positive : 0 < k)
    (character : k % 5 = 1 ∨ k % 5 = 4) (cost : k-1 < 2) :
    k = 1 := by omega

theorem residue :
    ∀ s r v : Fin 5, s + 3*r + v = 1 → s + r = 4 → 2*v = 0 →
    s = 3 ∧ r = 1 ∧ v = 0 := by decide

def hit (x : BitVec 4) : Bool := decide (x.toNat ≤ 8)
theorem boundaryFormula : ∀ r s t u : Bool,
  ((!r) ^^ ((r ^^ (r && s)) && ((!t) && (!u)))) =
  (!(r && s) && !(r && t) && !(r && u)) := by decide

theorem noHiddenTranslation :
    ∀ a : BitVec 4, (∀ x : BitVec 4, hit x = hit (x ^^^ a)) → a = 0 := by decide

-- Normalize projective lifts at a common representative. Composition
-- and pointwise equality here do not require a choice of scalar section.
theorem liftLaw {H G X : Type} (mulH : H → H → H) (mulG : G → G → G)
    (act : G → X → X) (p : G → H) (lift : H → G) (x : X)
    (comp : ∀ a b y, act (mulG a b) y = act a (act b y))
    (hom : ∀ a b, p (mulG a b) = mulH (p a) (p b))
    (rightInv : ∀ a, p (lift a) = a) (fix : ∀ a, act (lift a) x = x)
    (unique : ∀ g h, p g = h → act g x = x → g = lift h) :
    ∀ a b, mulG (lift a) (lift b) = lift (mulH a b) := by
  intro a b
  apply unique
  · rw [hom, rightInv, rightInv]
  · rw [comp, fix, fix]

#print axioms noRamification
#print axioms residue
#print axioms boundaryFormula
#print axioms noHiddenTranslation
#print axioms liftLaw
end Audit

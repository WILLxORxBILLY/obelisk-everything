import ClassProduct
import Queries

/-! Both tables share a cyclic subgroup, two cosets and inversion.
Derive the entire multiplication from those normal-form data and
associativity. Cycling the three nonzero central cosets is an extra test. -/
open ObeliskV6.Bridges.QuaternionClass (Q mul)
namespace TwistStudy.Memory
set_option maxHeartbeats 10000000
set_option maxRecDepth 8000
abbrev Law := E → E → E

-- Normal coordinates r^i m^e. Left and right multiplication by rotations
-- specify inversion and the normal forms. The odd-odd block is unknown.
def Extension (op : Law) :=
  (∀ a b c, op (op a b) c = op a (op b c)) ∧
  (∀ a b : E, a.val < 4 ∨ b.val < 4 → op a b = D a b) ∧ (op 4 4).val < 4

theorem examples (t : Bool) : Extension (prod t) := by
  refine ⟨assoc t,?_⟩
  cases t <;> decide +kernel

theorem rigidity (op : Law) (h : Extension op) : op = D ∨ op = H := by
  obtain ⟨as,known,even⟩ := h
  have mid := as 4 4 4
  rw [known _ _ (Or.inl even),known 4 _ (Or.inr even)] at mid
  have choice : op 4 4 = 0 ∨ op 4 4 = 2 :=
    (by decide : ∀ k : E, k.val < 4 → D k 4 = D 4 k → k = 0 ∨ k = 2) _ even mid
  have force (t : Bool) (sq : op 4 4 = prod t 4 4) : op = prod t := by
    have fixed (a b : E) (e : a.val < 4 ∨ b.val < 4) : op a b = prod t a b :=
      (known a b e).trans ((examples t).2.1 a b e).symm
    have form : ∀ a : E, ¬ a.val < 4 → ∃ i : E, i.val < 4 ∧ D i 4 = a := by decide
    have last (a : E) : op a 4 = prod t a 4 := by
      by_cases e : a.val < 4
      · exact fixed _ _ (.inl e)
      obtain ⟨i,hi,rfl⟩ := form a e
      rw [← known i 4 (.inl hi),as,sq,fixed i _ (.inl hi),fixed i 4 (.inl hi),assoc]
    funext a b
    by_cases e : b.val < 4
    · exact fixed _ _ (.inr e)
    obtain ⟨i,hi,rfl⟩ := form b e
    rw [← known i 4 (.inl hi),← as,last,fixed a i (.inr hi),fixed i 4 (.inl hi),assoc]
  exact choice.imp (force false) (force true)

def toQ (a : E) := mul (powI ⟨a.val%4,by omega⟩) (sec (shift a))
theorem quaternion :
    (∀ a b, toQ (H a b) = mul (toQ a) (toQ b)) ∧
    (∀ a b, toQ a = toQ b → a = b) ∧ (∀ q, ∃ a, toQ a = q) := by decide +kernel

-- Any homomorphism of the original operations into H loses the sign.
theorem sign_lost (f : E → E) (hom : ∀ a b, f (D a b) = H (f a) (f b)) :
    f 2 = f 0 := by
  have unit : f 0 = 0 := (by decide : ∀ a, a = H a a → a = 0) _ (hom 0 0)
  have p : H (f 4) (f 4) = 0 := (hom 4 4).symm.trans unit
  have q : H (f 7) (f 7) = 0 := (hom 7 7).symm.trans unit
  change f (D (D 4 7) (D 4 7)) = f 0
  rw [hom,hom,unit]
  exact (by decide : ∀ a b, H a a = 0 → H b b = 0 → H (H a b) (H a b) = 0) _ _ p q

def Cycles (op : Law) := ∃ f : E → E, (∀ a b, f (op a b) = op (f a) (f b)) ∧
  (∀ a b, f a = f b → a = b) ∧ (∀ a, f (f (f a)) = a) ∧
  ∀ a, a ≠ 0 → a ≠ 2 → f a ≠ a ∧ f a ≠ op 2 a

def cycleMap (a : E) : E := [0,4,2,6,5,1,7,3][a.val]!
theorem cycles_H : Cycles H := by
  exact ⟨cycleMap,by decide +kernel⟩

theorem no_cycles_D : ¬ Cycles D := by
  rintro ⟨f,hom,inj,_,p⟩
  have u : f 0 = 0 := (by decide : ∀ a, a = D a a → a = 0) _ (hom 0 0)
  have ne : D (f 1) (f 1) ≠ 0 := by
    rw [← hom,← u]
    exact fun e => (by decide : D 1 1 ≠ 0) (inj _ _ e)
  obtain ⟨l,r⟩ := p 1 (by decide) (by decide)
  exact ne ((by decide : ∀ a, a ≠ 1 → a ≠ D 2 1 → D a a = 0) _ l r)

theorem selection (op : Law) (h : Extension op) : Cycles op ↔ op = H := by
  constructor
  · intro c; exact (rigidity op h).resolve_left (fun e => no_cycles_D (e ▸ c))
  · rintro rfl; exact cycles_H

#print axioms rigidity
#print axioms quaternion
#print axioms sign_lost
#print axioms selection
end TwistStudy.Memory

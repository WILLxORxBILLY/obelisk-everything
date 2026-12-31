import Std
namespace Disclosure
set_option autoImplicit false

-- P is the polar law determined on the plane of the actual pivot.
-- W is the recovered span of all residual labels. There is no assumption
-- that a rival uses the issuer's particular basis of W.
variable {V : Type} {P W : V → Prop}

def AddPair (add : V → V → V) (B : V → V → Bool) : Prop :=
  (∀ x y z, B (add x y) z = (B x z ^^ B y z)) ∧
  (∀ x y z, B x (add y z) = (B x y ^^ B x z))

def CrossZero (P W : V → Prop) (B : V → V → Bool) : Prop :=
  ∀ p w, P p → W w → B p w = false ∧ B w p = false

theorem issuer {add : V → V → V} {B C : V → V → Bool}
    (span : ∀ x, ∃ p w, P p ∧ W w ∧ x = add p w)
    (b : AddPair add B) (c : AddPair add C)
    (piv : ∀ x y, P x → P y → B x y = C x y)
    (res : ∀ x y, W x → W y → B x y = C x y)
    (ib : CrossZero P W B) (ic : CrossZero P W C) :
    B = C := by
  funext x y
  obtain ⟨p,w,hp,hw,rfl⟩ := span x
  obtain ⟨q,v,hq,hv,rfl⟩ := span y
  simp only [b.1,b.2,c.1,c.2,piv p q hp hq,res w v hw hv,
    (ib p v hp hv).1,(ic p v hp hv).1,(ib q w hq hw).2,(ic q w hq hw).2]

theorem four_rows :
    (16 + 15*8) + (4-1)*((4-1)*(4-2)*2^4) = 424 := by decide

#print axioms issuer
#print axioms four_rows
end Disclosure

import OnePair
/- Direct check of the width-one lower bound for ZeroBudget.obl.
   A free bit built from u and v has the form c + αu + βv over GF(2).
   Use the actual emitted columns of OnePair. Every such bit has a
   collision with respect to j. No final decoder can resolve one. -/
namespace Cert_OnePair

def oneBit (c α β : Bool) (k : Fin 4) : Bool :=
  xor c (xor (α && dreads_6 k 0) (β && dreads_6 k 1))

theorem no_free_bit :
    ∀ c α β : Bool, ∃ x y : Fin 4, oneBit c α β x = oneBit c α β y ∧
       dtgt_6 x ≠ dtgt_6 y := by decide

theorem no_decoder (c α β : Bool) (decode : Bool → Bool) :
    ¬ (∀ x, decode (oneBit c α β x) = dtgt_6 x) := by
  intro h
  obtain ⟨x, y, eq, ne⟩ := no_free_bit c α β
  exact ne ((h x).symm.trans ((congrArg decode eq).trans (h y)))

theorem live_formula :
    ObeliskDictionary.changeNatLists read_r read_s =
      ObeliskDictionary.otherNatLists [1,1,1]
        (ObeliskDictionary.otherNatLists read_r read_s) := by decide

#print axioms no_free_bit
#print axioms no_decoder
#print axioms live_formula
end Cert_OnePair

import Clearing
namespace LocalReturn
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
def bits (i : Fin 7) : Bool × Bool × Bool :=
  (i.val.testBit 0,i.val.testBit 1,i.val.testBit 2)

-- Scope: the seven proper subsets of the three requests. The return
-- observation can include any deterministic continuation from the endpoint.
theorem recordPrice {Y : Type} (read : Fin 7 → Y) (clean : ∀ i j, read i = read j) :
    ¬ Reads read id ∧
    Reads (fun i => (read i,bits i)) id ∧
    (∀ (Z : Type) (g : Fin 7 → Z), Reads (fun i => (read i,g i)) id →
       ∀ i j, g i = g j → i = j) ∧
    ∀ g : Fin 7 → Fin 4, ¬ Reads (fun i => (read i,g i)) id := by
  have inject (Z : Type) (g : Fin 7 → Z) (h : Reads (fun i => (read i,g i)) id)
      (i j : Fin 7) (e : g i = g j) : i = j :=
    (Obelisk.recovery_iff_constant_on_fibres _ _).mp h i j (Prod.ext (clean _ _) e)
  refine ⟨?_,?_,inject,?_⟩
  · intro h
    exact (by decide : (0 : Fin 7) ≠ 1)
      ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h 0 1 (clean _ _))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro i j h
    exact (by decide : ∀ i j : Fin 7, bits i = bits j → i = j) i j (congrArg Prod.snd h)
  · intro g h
    have d (i j : Fin 7) (e : i ≠ j) : g i ≠ g j := fun q => e (inject _ g h _ _ q)
    have impossible : ∀ a b c d e : Fin 4, a ≠ b → a ≠ c → a ≠ d → a ≠ e →
        b ≠ c → b ≠ d → b ≠ e → c ≠ d → c ≠ e → d ≠ e → False := by
      intro a b c d e u v w x y z l m n o
      have nod : [a,b,c,d,e].Nodup := by
        simp [List.nodup_cons,u,v,w,x,y,z,l,m,n,o]
      have small := nod.length_le_of_subset (show [a,b,c,d,e] ⊆ List.finRange 4 from
        fun {_} _ => List.mem_finRange _)
      simp at small
    exact impossible (g 0) (g 1) (g 2) (g 3) (g 4) (d _ _ (by decide)) (d _ _ (by decide))
      (d _ _ (by decide)) (d _ _ (by decide)) (d _ _ (by decide)) (d _ _ (by decide))
      (d _ _ (by decide)) (d _ _ (by decide)) (d _ _ (by decide)) (d _ _ (by decide))

import Obelisk
import ObeliskV6.Analysis.Record.PanelCost
import Mathlib.Data.Fintype.Pigeonhole
namespace Gram
abbrev K := ZMod 2
abbrev Z := Fin 32 → K
abbrev Short := Fin 6 → K
abbrev Middle := Fin 18 → K

-- L x, the row b(x,-), and the six cross coefficients against L y.
-- The row b(x,-) can be encoded directly by the eighteen coefficients of b(x).
theorem bound (Q : Z → Z → K) (L C : Z → Short) (B : Z → Middle)
    (u : Short → Z → K) (v : Middle → Z → K) (w : Short → Short → K)
    (fac : ∀ x y, Q x y = u (L x) y + v (B x) y + w (C x) (L y)) :
    ¬ Function.Injective Q := by
  let enc : Z → Short × Middle × Short := fun x => (L x,B x,C x)
  have size : Fintype.card (Short × Middle × Short) < Fintype.card Z := by
    simp only [Short, Middle, Z, K, Fintype.card_prod, Fintype.card_fun,
      Fintype.card_fin, ZMod.card]
    decide
  obtain ⟨x,y,h,e⟩ := Fintype.exists_ne_map_eq_of_card_lt enc size
  have l : L x = L y := congrArg Prod.fst e
  have b : B x = B y := congrArg (fun z => z.2.1) e
  have c : C x = C y := congrArg (fun z => z.2.2) e
  intro i
  apply h
  apply i
  funext z
  rw [fac x,fac y,l,b,c]

theorem inverse {A B : Type} (q : A → B) (r : B → A)
    (h : ∀ x, r (q x) = x) : Function.Injective q := by
  intro x y e
  exact (h x).symm.trans ((congrArg r e).trans (h y))

theorem exampleZero : ∃ Q : Z → Z → K, ¬ Function.Injective Q := by
  exact ⟨fun _ _ => 0,bound _ (fun _ => 0) (fun _ => 0) (fun _ => 0)
    (fun _ _ => 0) (fun _ _ => 0) (fun _ _ => 0) (by intros; simp)⟩
#print axioms bound
#print axioms inverse
#print axioms exampleZero
end Gram

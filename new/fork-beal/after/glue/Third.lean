import Dense
namespace Glue.Third
open Glue.Dense
set_option autoImplicit false

def diag (i j : Fin 3) := decide (i = j ∧ i ≠ 0)
def columns : List (Fin 3 × Bool) :=
  [(0,false),(0,true),(1,false),(1,true),(2,false),(2,true)]
def L (_ : Fin 3) (_ : Fin 3 × Bool) := true
def R (j : Fin 3) (h : Fin 3 × Bool) := decide (j = h.1)
def l (i : Fin 3) (h : Fin 3 × Bool) := diag i h.1 ^^ h.2
def r (_ : Fin 3) (h : Fin 3 × Bool) := h.2

theorem third : (∀ i j, mass L R i j columns = 2) ∧
    (∀ i j h, R j h = true → (l i h ^^ r j h) = diag i j) ∧
    (∀ i j t, R j (j,t) = true ∧ l i (j,t) ≠ l i (j,!t) ∧ r j (j,t) ≠ r j (j,!t)) := by
  refine ⟨by decide,?_,by decide⟩
  rintro i j ⟨b,t⟩ h
  have a : j = b := by simpa [R] using h
  simp [l,r,a]

theorem no_product :
    ¬ ∃ u v : Fin 3 → Bool, ∀ i j, center diag 0 0 i j = (u i && v j) := by
  rintro ⟨u,v,eq⟩
  have h1 : true = (u 1 && v 1) := eq 1 1
  have h2 : true = (u 2 && v 2) := eq 2 2
  have h3 : false = (u 1 && v 2) := eq 1 2
  exact (by decide : ∀ a b c d : Bool, true = (a && b) → true = (c && d) →
    false = (a && d) → False) _ _ _ _ h1 h2 h3

theorem no_additive :
    ¬ ∃ f g : Bool → Bool, ∀ a b, (a && b) = (f a ^^ g b) := by
  rintro ⟨f,g,h⟩
  exact (by decide : ∀ a b c d : Bool, false = (a ^^ c) → false = (a ^^ d) →
    false = (b ^^ c) → true = (b ^^ d) → False)
    _ _ _ _ (h false false) (h false true) (h true false) (h true true)

#print axioms third
#print axioms no_product
#print axioms no_additive
end Glue.Third

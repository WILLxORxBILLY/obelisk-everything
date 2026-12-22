import EighthCorrection
open Finset
namespace QB.Space
variable {V : Type} [Fintype V] (A : Space V) (h g : V → ℤ)
structure Frame (q : ℤ) (e a b j : V) (S : Finset V) : Prop where
  ga : g a = -1
  gb : g b = -1
  ge : g e = -1
  gj : g j = 1
  ab : A.b a b = -1
  ea : A.b e a = 1
  eb : A.b e b = 1
  ej : A.b e j = -1
  aj : A.b a j = 1
  bj : A.b b j = 1
  zero : A.z ∈ S
  add : ∀ x y, x ∈ S → y ∈ S → A.add x y ∈ S
  gs : ∀ x, x ∈ S → g x = 1
  sa : ∀ x, x ∈ S → A.b x a = 1
  sb : ∀ x, x ∈ S → A.b x b = 1
  se : ∀ x, x ∈ S → A.b x e = 1
  sj : ∀ x, x ∈ S → A.b x j = 1
  ss : ∀ x y, x ∈ S → y ∈ S → A.b x y = 1
  card : 8*(S.card : ℤ) = q
  flat : ∀ x, A.ins h g x = 1 ∧ x ≠ e ↔
    ∃ s ∈ S, x = A.add a s ∨ x = A.add b s ∨
      x = A.add a (A.add j s) ∨ x = A.add b (A.add j s)
end QB.Space

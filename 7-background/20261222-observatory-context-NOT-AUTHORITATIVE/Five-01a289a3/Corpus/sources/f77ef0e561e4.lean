import BasisFrame
open Finset QB QB.Space
namespace Orbit
structure Chart (V : Type) [Fintype V] (q : ℤ) where
  A : Space V
  h : V → ℤ
  g : V → ℤ
  e : V
  a : V
  b : V
  j : V
  S : Finset V
  r : Fin 3 → V
  big : 16 ≤ q
  size : (Fintype.card V : ℤ) = q^2
  hu : UnitS h
  c : A.Corrected h g q e
  f : A.Frame h g q e a b j S
  rg : ∀ i, g (r i) = 1
  ra : ∀ i, A.b a (r i) = -1
  rb : ∀ i, A.b b (r i) = -1
  re : ∀ i, A.b e (r i) = 1
  rj : ∀ i, A.b j (r i) = 1
  rs : ∀ i s, s ∈ S → A.b s (r i) = 1
  rr : ∀ i k, i ≠ k → A.b (r i) (r k) = -1
  sum : A.add a b = A.add (r 0) (A.add (r 1) (r 2))
  cover : ∀ x, g x = 1 → A.b a x = -1 → A.b b x = -1 →
    A.b e x = 1 → A.b j x = 1 → (∀ s ∈ S, A.b s x = 1) →
    ∃ i, A.add (r i) x ∈ S
end Orbit

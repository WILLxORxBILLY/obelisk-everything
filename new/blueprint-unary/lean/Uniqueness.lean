import Std

/-!
Integer uniqueness of a reconstructed answer from modular images. There
is no formal assumption of existence or correctness of a CRT program.
-/
namespace Unary29

def Separate : List Nat → Prop
  | [] => True
  | p::ps => Nat.Coprime p ps.prod ∧ Separate ps

theorem together {ps : List Nat} {z : Nat} (ok : Separate ps)
    (h : ∀ p ∈ ps, p ∣ z) : ps.prod ∣ z := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    rw [List.prod_cons]
    rw [Separate] at ok
    exact ok.1.mul_dvd_of_dvd_of_dvd (h p (by simp))
      (ih ok.2 (fun q hq => h q (by simp [hq])))

theorem diffDiv {p x y : Nat} (h : x % p = y % p) : p ∣ x-y := by
  have a := Nat.mod_add_div x p
  have b := Nat.mod_add_div y p
  have z : x-y = p*(x/p)-p*(y/p) := by omega
  rw [z]
  exact Nat.dvd_sub (Nat.dvd_mul_right _ _) (Nat.dvd_mul_right _ _)

theorem scaledDiv {p x y f : Nat} (hf : Nat.Coprime p f)
    (h : (f*x) % p = (f*y) % p) : p ∣ x-y := by
  have d := diffDiv h
  rw [← Nat.mul_sub] at d
  exact hf.dvd_of_dvd_mul_left d

theorem boundedBy {ps : List Nat} {x y : Nat} (ok : Separate ps)
    (hx : x < ps.prod) (h : ∀ p ∈ ps, p ∣ x-y) : x ≤ y := by
  apply Nat.le_of_not_gt
  intro bad
  have a := Nat.le_of_dvd (by omega : 0 < x-y) (together ok h)
  omega

theorem uniqueScaled {ps : List Nat} {x y : Nat} {f : Nat → Nat}
    (ok : Separate ps) (hx : x < ps.prod) (hy : y < ps.prod)
    (hf : ∀ p ∈ ps, Nat.Coprime p (f p))
    (e : ∀ p ∈ ps, (f p * x) % p = (f p * y) % p) : x = y := by
  exact Nat.le_antisymm
    (boundedBy ok hx fun p h => scaledDiv (hf p h) (e p h))
    (boundedBy ok hy fun p h => scaledDiv (hf p h) (e p h).symm)

theorem uniquePower {ps : List Nat} {x y r : Nat}
    (ok : Separate ps) (hx : x < ps.prod) (hy : y < ps.prod)
    (hf : ∀ p ∈ ps, Nat.Coprime p 3)
    (e : ∀ p ∈ ps, (3^r*x) % p = (3^r*y) % p) : x = y := by
  exact uniqueScaled (f := fun _ => 3^r) ok hx hy
    (fun p h => (hf p h).pow_right r) e

end Unary29

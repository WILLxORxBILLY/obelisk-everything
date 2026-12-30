import SignCost
namespace Slots
open Passage.Promise Passage.Promise.Guard
set_option autoImplicit false

variable {n t p : ℕ}
/-- True is a positive literal. The all-zero code uses positive z₀. -/
abbrev Tag (p t : ℕ) := Fin t → Word p × Bool
def corner (p t : ℕ) : Tag p t := fun _ => (fun _ => false,false)
def clause (a : Tag p t) (z : Word p → Bool) :=
  z (fun _ => false) = false ∧ ∃ i, z (a i).1 = !(a i).2

theorem active (a : Tag p t) :
    (∃ z, clause a z) ↔ a ≠ corner p t := by
  classical
  constructor
  · rintro ⟨z,h,i,g⟩ rfl
    simp [corner,h] at g
  · intro h
    have e : ∃ i, a i ≠ (corner p t) i := by
      by_contra! no
      exact h (funext no)
    obtain ⟨i,u⟩ := e
    refine ⟨fun x => if x = (fun _ => false) then false else !(a i).2, by simp, i, ?_⟩
    by_cases w : (a i).1 = fun _ => false
    · have l : (a i).2 = true := by
        by_contra! e
        exact u (Prod.ext w (by simpa [corner] using e))
      simp [w,l]
    simp [w]

theorem fixed (G : Plain n) (a : Tag p t) :
    (∃ u z, Holds G u ∧ clause a z) ↔ (∃ u, Holds G u) ∧ a ≠ corner p t := by
  constructor
  · rintro ⟨u,z,h,g⟩
    exact ⟨⟨u,h⟩,(active a).mp ⟨z,g⟩⟩
  · rintro ⟨⟨u,h⟩,w⟩
    obtain ⟨z,r⟩ := (active a).mpr w
    exact ⟨u,z,h,r⟩

theorem invisible (G : Plain n) (dead : ¬ ∃ u, Holds G u) (a : Tag p t)
    (u : Word n) (z : Word p → Bool) (s : Bool) :
    (s = false ∨ Holds G u ∧ clause a z) ↔ s = false := by
  simp [show ¬ Holds G u from fun h => dead ⟨_,h⟩]

/-- A constructive small coefficient covering every residue modulo odd q. -/
theorem rotate (q r : ℕ) (odd : q%2 = 1) (small : r < q) :
    ∃ b c : ℕ, b < q ∧ c ≤ 1 ∧ 2*b = r + c*q := by
  by_cases e : r%2 = 0
  · exact ⟨r/2,0,by omega,by decide,by simp; omega⟩
  exact ⟨(r+q)/2,1,by omega,by decide,by rw [one_mul]; omega⟩

theorem pad (u q m : ℕ) (odd : q%2 = 1) (lo : (q-1)*(q+2) ≤ u)
    (hi : u ≤ (q-1)*(q+2) + (m-1)*(q+2)) (big : 3 ≤ q) :
    ∃ a b : ℕ, a ≤ q + 2*m + 2 ∧ b < q ∧ u = a*q + b*(q+2) := by
  have qp : 0 < q := by omega
  obtain ⟨b,c,bl,cl,e⟩ := rotate q (u%q) odd (Nat.mod_lt u qp)
  have h : u%q + (u/q)*q = u := by rw [Nat.mul_comm (u/q),Nat.mod_add_div]
  have l := (Nat.mul_le_mul_right (q+2) (show b ≤ q-1 by omega)).trans lo
  have formula : (u/q)*q + b*(q+2) = u + (b+c)*q := by
    rw [Nat.mul_add b, Nat.add_mul, Nat.mul_comm b 2]
    omega
  have le : b+c ≤ u/q := by
    by_contra! g
    have := Nat.mul_lt_mul_of_pos_right g qp
    omega
  let a := u/q - (b+c)
  have out : u = a*q + b*(q+2) := by
    unfold a
    rw [Nat.sub_mul]
    omega
  refine ⟨a,b,?_,bl,out⟩
  have ub : (q-1)*(q+2) + (m-1)*(q+2) ≤ (q+2*m+2)*q := by
    have w := Nat.mul_le_mul_right (q+2) (show q-1 ≤ q by omega)
    have v := Nat.mul_le_mul (show m-1 ≤ m by omega) (show q+2 ≤ 2*q by omega)
    rw [Nat.mul_add q, Nat.mul_comm q 2] at w
    rw [← Nat.mul_assoc, Nat.mul_comm m 2] at v
    rw [Nat.add_mul, Nat.add_mul]
    omega
  by_contra! g
  have := Nat.mul_lt_mul_of_pos_right g qp
  omega

#print axioms active
#print axioms fixed
#print axioms invisible
#print axioms rotate
#print axioms pad
end Slots

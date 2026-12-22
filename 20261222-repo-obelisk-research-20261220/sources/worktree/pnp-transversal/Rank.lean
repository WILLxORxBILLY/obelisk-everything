import Rec
open Finset
namespace Exposure

-- If two states have identical terminal inputs and weights, then all their
-- translates have identical selector differences up to one affine offset.
variable {V : Type} [AddCommGroup V]
theorem translate {d : Nat} (L : V →+ (Fin d → ZMod 2))
    (f : V → ZMod 2) (a : V →+ ZMod 2) (g : (Fin d → ZMod 2) → ZMod 2)
    (eqn : ∀ x, f x = a x + g (L x)) {x y : V}
    (same : L x = L y) (tie : f x = f y) (z : V) : f (x+z) = f (y+z) := by
  rw [eqn, eqn, same] at tie
  have aa := add_right_cancel tie
  rw [eqn,eqn,map_add,map_add,map_add,map_add,aa,same]

-- Index the detected coordinates in chronological order. A nonempty
-- zero sum is impossible by testing its latest member.
theorem independentCount {n d : Nat} (v : Fin n → Fin d → ZMod 2)
    (sep : ∀ (s : Finset (Fin n)) (i : Fin n), i ∈ s →
      (∀ j ∈ s, j ≤ i) → ∑ j ∈ s, v j ≠ 0) : n ≤ d := by
  have hi : LinearIndependent (ZMod 2) v := by
    rw [Fintype.linearIndependent_iff]
    intro c hc i
    by_contra h
    let s := univ.filter (fun j => c j ≠ 0)
    have mem : i ∈ s := by simp [s,h]
    have ne : s.Nonempty := ⟨i,mem⟩
    apply sep s (s.max' ne) (max'_mem _ _) (fun j hj => le_max' _ _ hj)
    rw [← hc]
    calc
      _ = ∑ j ∈ univ, (if c j ≠ 0 then v j else 0) := by rw [← sum_filter]
      _ = _ := by
        apply sum_congr rfl
        intro j _
        have cases' : ∀ b : ZMod 2, b = 0 ∨ b = 1 := by decide
        rcases cases' (c j) with h0 | h1
        · simp [h0]
        · simp [h1]
  simpa using hi.fintype_card_le_finrank

theorem average {h q : Nat} {P : Type} [Fintype P] [Nonempty P]
    (hit : P → Fin (6*h) → ℕ)
    (cap : ∀ p, ∑ e, hit p e ≤ 3*q)
    (bal : ∀ e, 2 * ∑ p, hit p e = Fintype.card P) : h ≤ q := by
  have b := Finset.sum_le_sum (s := univ) (fun p _ => cap p)
  rw [sum_comm] at b
  have t := Nat.mul_le_mul_left 2 b
  rw [mul_sum] at t
  simp_rw [bal] at t
  simp only [sum_const,card_univ,Fintype.card_fin,smul_eq_mul] at t
  have ii : h*(6*Fintype.card P) ≤ q*(6*Fintype.card P) := by
    convert t using 1 <;> ring
  exact Nat.le_of_mul_le_mul_right ii (by positivity)

#print axioms translate
#print axioms independentCount
#print axioms average
end Exposure

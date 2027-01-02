import Closure

namespace Obelisk.Transfer
open Module Submodule Obelisk.Closure
variable {K V U : Type} [Field K] [AddCommGroup V] [Module K V]
    [AddCommGroup U] [Module K U]
    {op : V → V → V} {mul : U → U → U}
    {A B : Submodule K V} {n : ℕ}

/-- Straight-line computations respect multiplicative linear restriction. -/
theorem restrictSteps (ρ : V →ₗ[K] U) (p : ∀ x y, ρ (op x y) = mul (ρ x) (ρ y))
    (s : Steps op n A B) : Steps mul n (A.map ρ) (B.map ρ) := by
  induction s with
  | done => exact .done _
  | @gate A B n x y hx hy _ ih =>
    rw [Submodule.map_sup, map_span, Set.image_singleton, p] at ih
    exact .gate (x := ρ x) (y := ρ y) ⟨x,hx,rfl⟩ ⟨y,hy,rfl⟩ ih

variable [FiniteDimensional K V] [FiniteDimensional K U]

/-- Rank paid on the unrestricted domain plus rank lost to the clean slice.
The kernel is taken *inside the final trace*, even with mixed wires. -/
theorem bill (ρ : V →ₗ[K] U) (p : ∀ x y, ρ (op x y) = mul (ρ x) (ρ y))
    (s : Steps op n A B) (T : Submodule K U) (out : T ≤ B.map ρ)
    (b : ℕ) (lower : ∀ j C, Steps mul j (A.map ρ) C → T ≤ C → b ≤ j) :
    b + finrank K (A.map ρ) + finrank K (LinearMap.ker (ρ.comp B.subtype)) ≤
      n + finrank K A := by
  have h := restrictSteps ρ p s
  have m := increasing h
  have sub := finrank_mono m
  let j := finrank K (B.map ρ) - finrank K (A.map ρ)
  have reach := (exact_test (op:=mul) (A:=A.map ρ) (W:=T) (n:=j)).2
    ⟨B.map ρ,m,out,by dsimp [j]; omega,fun X hx _ st => out.trans (inside h le_rfl hx st)⟩
  obtain ⟨l,lj,C,steps,tar⟩ := reach
  have h₁ := lower l C steps tar
  have h₂ := budget s
  have h₃ := (ρ.comp B.subtype).finrank_range_add_finrank_ker
  have e : LinearMap.range (ρ.comp B.subtype) = B.map ρ := by
    ext y
    constructor
    · rintro ⟨x,rfl⟩
      exact ⟨x.val,x.property,rfl⟩
    · rintro ⟨x,hx,rfl⟩
      exact ⟨⟨x,hx⟩,rfl⟩
  rw [e] at h₃
  dsimp [j] at lj
  omega

theorem correction {b n m k r : ℕ} (trace : b + (n+1) + r ≤ k + (m+1))
    (err : m ≤ r) : n + b ≤ k := by omega

/-- Zero and the single-bit errors separate all error-coordinate coefficients. -/
theorem independent {I : Type} [Fintype I] [DecidableEq I] (a : I → K)
    (vanish : ∀ i : I, ∑ j : I, a j * (if i = j then 1 else 0) = 0) :
    ∀ i, a i = 0 := by
  intro i
  simpa using vanish i

#print axioms restrictSteps
#print axioms bill
#print axioms correction
#print axioms independent
end Obelisk.Transfer

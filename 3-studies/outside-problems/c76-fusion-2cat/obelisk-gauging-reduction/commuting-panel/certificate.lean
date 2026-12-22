namespace Panel
variable {X Y : Type} [AddCommGroup X] [AddCommGroup Y] [Fintype X] [Fintype Y]
open scoped Classical
noncomputable def weight (P : X →+ Y →+ K) (B : X →+ Y) (x : X) : ℤ :=
  if valid P B x then 1 else 0
noncomputable def together (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y) (x : X) : ℤ :=
  if d x + d x = 0 then weight P B x else 0
omit [Fintype Y] in
theorem equalHalves (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y)
    (u : X) (hu : d u + d u ≠ 0) (v : valid P B u) :
    (∑ x, weight P B x) = 2 * ∑ x, together P d B x := by
  have parity : ∀ a b : K, b + b ≠ 0 →
      ((a+b)+(a+b) = 0 ↔ a+a ≠ 0) := by decide +kernel
  have eq (x : X) : weight P B x = together P d B x + together P d B (x+u) := by
    have vx : valid P B (x+u) ↔ valid P B x := by
      unfold valid
      simp only [map_add,AddMonoidHom.add_apply,
        add_add_add_comm (P x _) (P u _) (P x _) (P u _),
        add_add_add_comm (B x) (B u) (B x) (B u),v.1,v.2,add_zero]
    unfold together weight
    simp only [map_add,parity _ _ hu,vx]
    by_cases h : d x + d x = 0 <;> simp [h]
  calc
    _ = ∑ x, (together P d B x + together P d B (x+u)) :=
      Finset.sum_congr rfl (fun x _ => eq x)
    _ = _ := by
      rw [Finset.sum_add_distrib,two_mul]
      exact congrArg _ (Equiv.sum_comp (Equiv.addRight u) (together P d B))
-- Counts use a common Z/4 lift for both binary offset sets.
-- The extra tag contributes the factor 4 on the split side.
theorem oneReflection (P : X →+ Y →+ K) (d : X →+ K) (B : X →+ Y)
    (split : ∃ x, d x = 1)
    (area : ∀ x z, P x (B z) = P z (B x))
    (sameI : ∀ y, joined P d y → free P y)
    (sameJ : ∀ y, free P y → (∃ x, (∀ z, P x z = 0) ∧ y = B x) →
      ∃ w, d w = 0 ∧ (∀ z, P w z + P w z = 0) ∧ y + y = B w + B w)
    (h : (↑(∑ x, together P d B x) : ZMod 5) ≠ 0) :
    let s := (4 * ∑ x, weight P B x : ℤ)
    let j := ∑ x, together P d B x
    s = 8*j ∧ (↑(4*j-s) : ZMod 5) ≠ 0 ∧ (↑(4*s-j) : ZMod 5) ≠ 0 := by
  obtain ⟨u,hu,hp,hb⟩ := twoAxes P d B split area sameI sameJ
  have eq := equalHalves P d B u hu ⟨hp,hb⟩
  have ar : ∀ a : ZMod 5, a ≠ 0 →
    4*a-4*(2*a) ≠ 0 ∧ 4*(4*(2*a))-a ≠ 0 := by decide +kernel
  dsimp only
  rw [eq]
  refine ⟨by ring,?_⟩
  push_cast at h ⊢
  exact ar _ h

-- Signed turn area before reduction to Z/4. Closed paths telescope.
theorem areaStep (ux vx uz vz : ℤ) :
    (vx*uz - vz*ux) - (ux*vz - uz*vx) = 2*((ux+vx)*uz-(uz+vz)*ux) := by ring
theorem areaSum {ι : Type} [Fintype ι] (a b δ : ι → ℤ)
    (closed : ∑ i, δ i = 0) (turn : ∀ i, δ i = 2 * (a i - b i)) :
    ∑ i, a i = ∑ i, b i := by
  simp_rw [turn] at closed
  rw [← Finset.mul_sum, Finset.sum_sub_distrib] at closed
  omega
end Panel

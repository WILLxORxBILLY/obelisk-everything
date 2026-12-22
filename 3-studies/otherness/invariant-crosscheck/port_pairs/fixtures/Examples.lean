import Readout
open CoreRows Return Closure Collective
namespace Examples
abbrev K (n : Nat) (i j : Fin n) := decide (i ≠ j)
theorem rigid {n : Nat} (x : Fin n) : needed (edge (K n)) x ∧ essential (edge (K n)) x := by
  have h : essential (edge (K n)) x := by
    intro S m
    apply Classical.byContradiction
    intro k
    have a := (m x).mp (fun z p => by
      have e : z ≠ x := fun i => k (i ▸ p)
      simp [edge,K,e])
    simp [edge,K] at a
  exact ⟨fun S m => ⟨x,h S m,fun _ a => a,fun _ a => a⟩,h⟩

theorem notClosed {n : Nat} (x y : Fin n) (p : x ≠ y) (r : n = 2 ∨ 4 ≤ n) :
    ¬ Outside.Closed (K n) := by
  intro c
  obtain ⟨z,h⟩ := c x y (by simp [K,p])
  have a : z ≠ x := by
    intro k
    have g := h x
    simp [K,k,Ne.symm p] at g
  have b : z ≠ y := by
    intro k
    have g := h y
    simp [K,k,p] at g
  have v : ∀ t : Fin n, t = x ∨ t = y ∨ t = z := by
    intro t
    by_cases i : t = x
    · exact .inl i
    by_cases j : t = y
    · exact .inr (.inl j)
    have g := h t
    simp [K,Ne.symm i,Ne.symm j] at g
    exact .inr (.inr g.symm)
  rcases r with e|e
  · omega
  · have v0 := v ⟨0,by omega⟩
    have w (i : Nat) (l : i < n) : i = x.val ∨ i = y.val ∨ i = z.val := by
      simpa only [Fin.ext_iff] using v ⟨i,l⟩
    have u0 := w 0 (by omega)
    have u1 := w 1 (by omega)
    have u2 := w 2 (by omega)
    have u3 := w 3 (by omega)
    omega

theorem collectiveK4 (x y : Fin 4) (p : x ≠ y) :
    (∃ a b : Fin 4, a ≠ b ∧ a ≠ x ∧ a ≠ y ∧ b ≠ x ∧ b ≠ y) ∧
    ∀ t, common (edge (K 4)) (fun z => z ≠ x ∧ z ≠ y) t ↔
      (K 4 x t ^^ K 4 y t) = true := by
  constructor
  · exact (show ∀ i j : Fin 4, ∃ a b : Fin 4,
      a ≠ b ∧ a ≠ i ∧ a ≠ j ∧ b ≠ i ∧ b ≠ j by decide) x y
  intro t
  by_cases a : t = x
  · subst t
    simp [common,edge,K,Ne.symm p]
    exact fun _ a _ => a
  by_cases b : t = y
  · subst t
    simp [common,edge,K,p]
  have n : ¬ common (edge (K 4)) (fun z => z ≠ x ∧ z ≠ y) t := by
    intro h
    have g := h t ⟨a,b⟩
    simp [edge,K] at g
  simp [n,K,Ne.symm a,Ne.symm b]
end Examples
#print axioms Examples.rigid
#print axioms Examples.notClosed
#print axioms Examples.collectiveK4

import GhostParity
open GhostParity Matrix
-- control: "every process commutes with one ghost parity" is refuted, not provable, on the boundary cell
example : ¬ ∃ κ, IsGhostParity cell κ ∧ κ * bdry = bdry * κ := no_ghost_parity_commutes_with_bdry
-- control: the main theorem applied to ALL processes on the cell gives a negative process
example : ∃ A : Matrix (Fin 2) (Fin 2) ℂ, Prob cell A < 0 := by
  by_contra h
  push Not at h
  obtain ⟨κ, hκ, hw⟩ := (no_negative_probability_iff_ghost_parity cell_herm cell_unit ⊤ (fun _ _ => trivial)).1 (fun A _ => h A)
  exact unrestricted_cell_fails ⟨κ, hκ, fun A => hw A trivial⟩
#check @no_negative_probability_iff_ghost_parity

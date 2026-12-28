import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch
theorem capMenu (s t : Fin 2 → Prop) :
    SameFuture (fun _ : Unit => fun _ : Fin 2 => True) s t ↔
      ((∃ i, s i) ↔ ∃ i, t i) := by
  have h : Irredundant (fun _ : Unit => fun _ : Fin 2 => True) := by
    intro i j ne
    exact (ne (Subsingleton.elim i j)).elim
  rw [memory_iff h]
  simp [Hit]
#print axioms capMenu
#check Obelisk.recovery_iff_constant_on_fibres

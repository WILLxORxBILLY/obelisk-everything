import Obelisk
import Polar
import Repair
open QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit.Polar
variable {V I : Type} {A : Space V} {p : I → V}

/-- What row equality says before any spanning argument. -/
theorem silentDefect (A : Space V) (p : I → V) (i j k : I) :
    tableSum (gram A p) i j k ↔
    ∀ t, A.b (p t) (A.add (A.add (p i) (p j)) (p k)) = 1 := by
  unfold tableSum
  rw [funext_iff]
  apply forall_congr'
  intro t
  rw [A.mul,A.mul,A.sym (p t) (p i),A.sym (p t) (p j),A.sym (p t) (p k),
      ←polarEntry,←polarEntry,←polarEntry]
  unfold plus
  cases (gram A p).D i t <;> cases (gram A p).D j t <;> cases (gram A p).D k t <;> decide

namespace Hidden
/-- Two independent symplectic pairs. -/
def base : Table (Fin 4) where
  D i j := decide (i.val / 2 = j.val / 2 ∧ i ≠ j)
  sym i j := by simp [eq_comm]
  diag i := by simp

def third (b : Bool) := if b then base.add (base.add (base.row 0) (base.row 1)) (base.row 2)
  else base.add (base.row 0) (base.row 1)

def points (b : Bool) (i : Fin 3) := if i = 0 then base.row 0 else if i = 1 then base.row 1 else third b

def obs (b : Bool) := (gram base.space (points b)).D
def answer (b : Bool) := base.add (points b 0) (points b 1) = points b 2

theorem sameRows (b : Bool) : obs b = fun i j => decide (i ≠ j) := by
  funext i j
  change decide (sign (base.B _ _) = -1) = _
  have index (i : Fin 3) : i = 0 ∨ i = 1 ∨ i = 2 := by omega
  rcases index i with rfl|rfl|rfl <;> rcases index j with rfl|rfl|rfl <;>
    cases b <;> simp [points,third,Table.Ba,Table.Br,Table.Balt] <;> decide

theorem distinguish (b : Bool) : answer b ↔ b = false := by
  cases b
  · exact iff_of_true rfl rfl
  refine iff_of_false (fun h => ?_) (by decide)
  have k := congrFun (congrArg Subtype.val h) 3
  exact (by decide : (base.add (base.row 0) (base.row 1)).val 3 ≠ (third true).val 3) k

theorem collision :
    ¬ (∃ d : {v // ∃ x, obs x = v} → Prop, ∀ x, d ⟨obs x,x,rfl⟩ = answer x) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  have v := h false true ((sameRows _).trans (sameRows _).symm)
  have w := (distinguish false).mpr rfl
  rw [v,distinguish] at w
  contradiction

theorem repair (n : ℕ) : Repair.Joint obs answer (Fin n) ↔ 2 ≤ n := by
  unfold Repair.Joint
  simp only [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · rintro ⟨a,h⟩
    have inj : Function.Injective a := by
      intro x y eq
      have v := h x y (Prod.ext ((sameRows _).trans (sameRows _).symm) eq)
      have t : (x = false) ↔ (y = false) := by rw [←distinguish,←distinguish,v]
      cases x <;> cases y <;> simp_all
    simpa using Fintype.card_le_of_injective _ inj
  intro h
  obtain ⟨a⟩ := Function.Embedding.nonempty_of_card_le (α := Bool) (β := Fin n) (by simpa)
  exact ⟨a,fun _ _ eq => congrArg answer (a.injective (congrArg Prod.snd eq))⟩
end Hidden
end Orbit.Polar
end

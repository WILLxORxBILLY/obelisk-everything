import Selector
import Words

/-!
# One interface between the setpoint test and signed multiplication

Fix the slot convention (x,y) ↦ (y,m x y). The two output requirements
below refer directly to the front end's step and the existing Word.mul.
The labels of the two cuts are separate inputs to cell membership.
-/
namespace AxiomBackend
open Selector
open Words (eval Xs Zs Multiplies)
attribute [local instance] Words.endSign

variable {S : Type} (m : S → S → S)

def Signed (s : S → S) : Prop :=
  Multiplies (Xs s) (Zs s) ∧ Function.Injective (eval (Xs s) (Zs s))

theorem signed_iff (s : S → S) : Signed s ↔ OneLaw.Graded.Process.collision s :=
  ⟨fun h => (Words.process_iff s).2.mp h.2,
   fun h => ⟨(Words.process_iff s).1, (Words.process_iff s).2.mpr h⟩⟩

def Joint : Prop := (∃! r, Presents m r) ∧ Signed (T m)

/-- Exact combined target. Distinct labels are automatic if two different
    valid cuts are already supplied. No order is an input. -/
theorem joint_iff :
    Joint m ↔ (Selects m ∧ Symmetric m ∧ Associates m) ∧ ∃ x y : S, x ≠ y := by
  constructor
  · rintro ⟨r,h⟩
    have laws := (exact_basis m).mpr r
    exact ⟨laws, (collision_iff m laws.1 laws.2.1).mp ((signed_iff _).mp h)⟩
  · rintro ⟨laws,h⟩
    exact ⟨(exact_basis m).mp laws, (signed_iff _).mpr ((collision_iff m laws.1 laws.2.1).mpr h)⟩

theorem with_cuts (lo hi : S) (distinct : lo ≠ hi) : Joint m ↔ Laws m :=
  ⟨fun h => ((joint_iff _).mp h).1,
   fun h => (joint_iff _).mpr ⟨h,lo,hi,distinct⟩⟩

/-- Explicit witnesses for all four independent deletions. -/
theorem deletions :
    (Symmetric meet ∧ Associates meet ∧ (∃ x y : Bool × Bool, x ≠ y) ∧ ¬ Joint meet) ∧
    (Selects right ∧ Associates right ∧ (∃ x y : Bool, x ≠ y) ∧ ¬ Joint right) ∧
    (Selects cyclic ∧ Symmetric cyclic ∧ Signed (T cyclic) ∧ ¬ Joint cyclic) ∧
    (Laws (fun x _ : Unit => x) ∧ ¬ Joint (fun x _ : Unit => x)) := by
  have a := drop_selects
  have b := drop_symmetric
  have c := drop_associates
  refine ⟨⟨a.2.1, a.2.2.1, ⟨(true,true),(false,true),by decide⟩,
      fun h => a.1 ((joint_iff meet).mp h).1.1⟩,
    ⟨b.1, b.2.2.1, ⟨true,false,by decide⟩,fun h => b.2.1 ((joint_iff right).mp h).1.2.1⟩,
    ⟨c.1, c.2.1, (signed_iff _).mpr collision_without_order.2.1,
      fun h => c.2.2.1 ((joint_iff cyclic).mp h).1.2.2⟩,
    ⟨⟨fun _ _ => .inl rfl,fun _ _ => rfl,fun _ _ _ => rfl⟩,?_⟩⟩
  intro h
  obtain ⟨x,y,e⟩ := ((joint_iff _).mp h).2
  exact e (Subsingleton.elim x y)

/-- The cuts may be labels inside a larger carrier. -/
def Cell (lo hi x y : S) : Prop :=
  le m lo x ∧ lo ≠ x ∧ le m x y ∧ le m y hi

/-- Same carrier, same process at every point, same signed action, different
    cell at (1,2) if either cut moves. This is an obstruction to recovering
    the chosen cuts from the dynamics alone. -/
theorem need_cuts :
    Joint (min : Nat → Nat → Nat) ∧ Cell min 0 2 (1:Nat) 2 ∧
    ¬ Cell min 0 1 (1:Nat) 2 ∧ ¬ Cell min 1 2 (1:Nat) 2 := by
  refine ⟨(joint_iff _).mpr ⟨⟨?_, Nat.min_comm, Nat.min_assoc⟩, 0, 1, by decide⟩,
    ?_, ?_, ?_⟩
  · intro x y
    rcases Nat.le_total x y with h|h
    · exact .inl (Nat.min_eq_left h)
    · exact .inr (Nat.min_eq_right h)
  all_goals unfold Cell le; decide

/-- The actual rational instance, including the original cell test. -/
theorem locked {Θ : Type} (p : Obelisk.Pt Rat Θ) :
    Joint (min : Rat → Rat → Rat) ∧
    T (min : Rat → Rat → Rat) = OneLaw.Setpoints.step ∧
    (Cell min 0 1 (Obelisk.pairX p) (Obelisk.pairY p) ↔ Obelisk.IsCell p) := by
  have h : T (min : Rat → Rat → Rat) = OneLaw.Setpoints.step := by
    funext ⟨x,y⟩
    refine Prod.ext rfl ?_
    simp only [T, OneLaw.Setpoints.step]
    split
    · exact min_eq_right (by grind)
    · exact min_eq_left (by grind)
  have laws := (of_step _ h).1
  refine ⟨(with_cuts _ 0 1 (by decide)).mpr laws,h,?_⟩
  have hp := Obelisk.isCell_ofPair_iff (Obelisk.pairX p) (Obelisk.pairY p) p.θ
  rw [Obelisk.ofPair_pair] at hp
  rw [hp, Cell, ← (of_step _ h).2, ← (of_step _ h).2, ← (of_step _ h).2]
  rw [lt_iff_le_and_ne, and_assoc]

#print axioms signed_iff
#print axioms joint_iff
#print axioms with_cuts
#print axioms deletions
#print axioms need_cuts
#print axioms locked
end AxiomBackend

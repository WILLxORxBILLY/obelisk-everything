import Probe
import Mathlib.Data.Fintype.EquivFin
namespace Cycle
abbrev Block := Bool × Bool × D
def number (i j : Bool) : D := if i then (if j then 3 else 2) else (if j then 1 else 0)
def pack (x : Block) : D × D := (number x.1 x.2.1, x.2.2)
theorem pack_injective : Function.Injective pack := by
  unfold Function.Injective
  decide

theorem balanced (r : Block → D × D) (h : Works r) : Function.Surjective r := by
  have g := (criterion _).mp h
  have k : Fintype.card Block = Fintype.card (D × D) := by decide
  exact ((Fintype.bijective_iff_injective_and_card r).mpr ⟨g,k⟩).2

theorem mate (x y u v : D) (e : x.val ^^^ y.val = u.val ^^^ v.val) :
    (∀ i j : Bool, (if i then y else x) = (if j then v else u) →
        (if !i then y else x) = (if !j then v else u)) := by
  have m : ∀ a b c d : D, a.val ^^^ b.val = c.val ^^^ d.val →
    ∀ i j : Bool, (if i then b else a) = (if j then d else c) →
      (if !i then b else a) = (if !j then d else c) := by decide
  exact m x y u v e

/-- A fixed answer pair is compatible exactly when the two local values match. -/
theorem rectangle (r : Block → D × D) (answer : D × D) (x y u v : D)
    (link : ∀ i j : Bool, (∃ k, r (i,j,k) = answer) ↔
      (if i then y else x) = (if j then v else u))
    (e : x.val ^^^ y.val = u.val ^^^ v.val) : ¬Works r := by
  intro h
  obtain ⟨⟨i,j,k⟩,t⟩ := balanced r h answer
  have c := (link i j).mp ⟨k,t⟩
  obtain ⟨l,b⟩ := (link (!i) (!j)).mpr (mate x y u v e i j c)
  have hi : i = !i := congrArg Prod.fst ((criterion _).mp h (t.trans b.symm))
  cases i <;> contradiction

theorem restrictWorks {X Y R S : Type} {r : X → R} (f : Y → X) (s : Y → S)
    (hf : Function.Injective f) (hs : ∀ a b, s a = s b → r (f a) = r (f b))
    (h : Works r) : Works s :=
  (criterion _).mpr fun {a b} t => hf ((criterion _).mp h (hs a b t))
end Cycle
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cycle.pack_injective
#print axioms Cycle.balanced
#print axioms Cycle.mate
#print axioms Cycle.rectangle
#print axioms Cycle.restrictWorks

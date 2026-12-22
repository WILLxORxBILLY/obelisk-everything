import Signal

namespace PortChoice
open Obelisk.One PortPairs PortPairs.Line
noncomputable section

def inverseAt (a : ℚ) : Pt → Pt
  | none => some 0
  | some x => if x = 0 then none else some (a^2/x)

theorem inverse_law (a : ℚ) (ne : a ≠ 0) :
    s table (some (-a)) (some a) = inverseAt a := by
  have distinct : (some (-a) : Pt) ≠ some a := by
    intro e
    have z := Option.some.inj e
    exact ne (by linarith)
  funext x
  apply (spec distinct _ _).mpr
  cases x with
  | none => simp only [Harm,d,inverseAt]; ring
  | some x =>
    by_cases hx : x = 0
    · subst x; simp only [Harm,d,inverseAt,ite_true]; ring
    · simp only [Harm,d,inverseAt,ite_eq_right hx]
      field_simp
      ring

def first : Act table := pair table (show (some (-(1:ℚ)) : Pt) ≠ some 1 by decide)
def tangent : Act table := pair table (show (none : Pt) ≠ some 1 by decide)
def second : Act table := pair table (show (some (-(2:ℚ)) : Pt) ≠ some 2 by decide)
def mirror : Act table := pair table (show (none : Pt) ≠ some 0 by decide)

theorem formulas :
    first.val = inverseAt 1 ∧ second.val = inverseAt 2 ∧
    tangent.val = Universal.Models.G 1 ∧ mirror.val = Universal.Models.F :=
  ⟨inverse_law _ (by decide),inverse_law _ (by decide),reflect _,reflect_zero⟩

theorem common_mirror : OrderFree first mirror ∧ OrderFree second mirror := by
  have m := of_triple (show (none : Pt) ≠ some 0 by decide)
    (show (none : Pt) ≠ some 1 by decide) (by decide)
  apply (witness rational_model m first second (show (none : Pt) ≠ some 0 by decide)).mpr
  rw [formulas.1,formulas.2.1]
  exact ⟨rfl,rfl⟩

theorem zero_case (x : Pt) : first.val x ≠ mirror.val x :=
  disjoint rational_model (of_triple (show (none : Pt) ≠ some 0 by decide)
    (show (none : Pt) ≠ some 1 by decide) (by decide)) first mirror common_mirror.1 x

theorem single_case (x : Pt) : first.val x = tangent.val x ↔ x = some 1 := by
  rw [formulas.1,formulas.2.2.1]
  cases x with
  | none => simp [inverseAt,Universal.Models.G]
  | some x =>
    by_cases hx : x = 0
    · simp [hx,inverseAt,Universal.Models.G]
    simp only [inverseAt,ite_eq_right hx,Universal.Models.G,Option.map_some,
      Option.some.injEq,div_eq_iff hx]
    constructor
    · intro e
      have eq : (x-1)^2 = 0 := by linarith
      exact sub_eq_zero.mp (sq_eq_zero_iff.mp eq)
    · rintro rfl; ring

theorem paired_case (x : Pt) :
    first.val x = second.val x ↔ x = some 0 ∨ x = none := by
  rw [formulas.1,formulas.2.1]
  cases x with
  | none => simp [inverseAt]
  | some x =>
    by_cases hx : x = 0
    · simp [inverseAt,hx]
    simp only [inverseAt,ite_eq_right hx,Option.some.injEq,reduceCtorEq,or_false,
      div_left_inj₀ hx]
    exact ⟨fun h => (show False by linarith).elim,fun h => (hx h).elim⟩

end
end PortChoice
-- PRINT
#print axioms PortChoice.inverse_law
#print axioms PortChoice.formulas
#print axioms PortChoice.common_mirror
#print axioms PortChoice.zero_case
#print axioms PortChoice.single_case
#print axioms PortChoice.paired_case

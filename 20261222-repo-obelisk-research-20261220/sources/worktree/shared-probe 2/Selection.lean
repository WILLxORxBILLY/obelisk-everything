import Forced

/-! If the right probe can depend on the right question, any single-trial
answer pair has an explanation with different probes, even when x = y. -/
set_option autoImplicit false
namespace SharedProbe.Charge
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

def displace (y : G) (z : G × G) : G × G :=
  if z.1 = z.2 then (z.1, add z.2 (if y = zero then gX else y)) else z

theorem evasion (y p q : G) :
    let z := displace y (p,q)
    z.1 = p ∧ z.1 ≠ z.2 ∧ chiB y z.2 = chiB y q := by
  revert y p q
  decide +kernel

theorem selected (w : Table) (y : G) :
    ∃ v : Table, v.length = w.length ∧ matched v = 0 ∧
      ∀ x r s, histogram v x y r s = histogram w x y r s := by
  refine ⟨w.map (displace y),List.length_map _,?_,?_⟩
  · induction w with
    | nil => rfl
    | cons z w ih =>
      have e : (displace y z).1 ≠ (displace y z).2 := (evasion y z.1 z.2).2.1
      unfold matched at ih ⊢
      rw [List.map_cons,List.filter_cons,ite_eq_right (by simpa using e),ih]
  · intro x r s
    induction w with
    | nil => rfl
    | cons z w ih =>
      have a : (displace y z).1 = z.1 := (evasion y z.1 z.2).1
      have b : chiB y (displace y z).2 = chiB y z.2 := (evasion y z.1 z.2).2.2
      unfold histogram at ih ⊢
      simp only [List.map_cons,List.filter_cons,a,b]
      split <;> simp only [List.length_cons,ih]

/-- Concrete population where only a fraction is forced. Initially five
matches. Adding gX to the last four right entries leaves only one. -/
def exampleA : Table := (zero,zero) :: block zero
def exampleB : Table := (zero,zero) :: block gX

theorem five_records :
    same exampleA exampleB ∧ matched exampleA = 5 ∧ matched exampleB = 1 ∧
    score exampleA gX = 32 ∧ ∀ w, same exampleA w → 1 ≤ matched w := by
  refine ⟨by unfold same; decide, by decide, by decide, by decide, ?_⟩
  have h := (forced_iff exampleA).mpr ⟨gX,by decide⟩
  exact h

end SharedProbe.Charge
#print axioms SharedProbe.Charge.evasion
#print axioms SharedProbe.Charge.selected
#print axioms SharedProbe.Charge.five_records

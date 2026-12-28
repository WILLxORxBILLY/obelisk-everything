import Exhaust
/-! Combined normalized theorem using exactly the same zero decoder. -/
namespace Otherness.Sharp
set_option maxHeartbeats 0
set_option maxRecDepth 20000

def square (f : Table) (t : Test) : List Int :=
  [f t.i t.k,f t.i t.l,f t.j t.k,f t.j t.l]

def accepts (f : Table) (t : Test) : Prop :=
  silent (square f t) ↔ silent (square model t)

theorem equivalence (c : Choice) (t : Test) :
    accepts (entry c) t ↔ dark c t = dark target t := by
  change (silent (grid c t) ↔ silent (grid target t)) ↔ _
  rw [← square_exact, ← square_exact]
  cases dark c t <;> cases dark target t <;> decide

theorem upper {f : Table} (h : Normal f)
    (ha : accepts f ab_ab) (hb : accepts f as_as) (hs : accepts f st_st)
    (ht : accepts f as_bt) : f = model := by
  obtain ⟨c,rfl⟩ := exhaust h
  obtain ⟨a,b,s,t⟩ := target_answers
  have hc := (four_suffice c).mp
    ⟨((equivalence c _).mp ha).trans a, ((equivalence c _).mp hb).trans b,
      ((equivalence c _).mp hs).trans s, ((equivalence c _).mp ht).trans t⟩
  rw [hc]

theorem lower (u v w : Test) :
    ∃ c : Choice, (∀ e : Int → Int, ¬∀ i j, e (entry c i j) = model i j) ∧
      (∀ r i (word : List Letter), silent (word.map (line c r i)) ↔ silent (word.map (line target r i))) ∧
      accepts (entry c) u ∧ accepts (entry c) v ∧ accepts (entry c) w := by
  obtain ⟨c,h,a,b,d⟩ := three_fail u v w
  exact ⟨c,fun e he => h (no_renaming e he),every_line c,
    (equivalence c u).mpr a,(equivalence c v).mpr b,(equivalence c w).mpr d⟩

end Otherness.Sharp
#print axioms Otherness.Sharp.upper
#print axioms Otherness.Sharp.lower

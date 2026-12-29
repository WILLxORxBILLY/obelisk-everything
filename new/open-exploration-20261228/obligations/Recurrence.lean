import Antichain
set_option autoImplicit false

namespace Recurrence
open Enacted Persistence Antichain
variable {V : Type} {add : V → V → V} {B : V → V → Bool} {all : List V} {zero : V}

/-- From an arbitrary past, can one more common preparation separate s and t? -/
theorem revive (W : World add B all zero) (h0 : ∀ v, B v zero = false)
    {h s t : List (V × V)} (a : live B h) (b : live B s) (c : live B t) :
    (∃ u, live B u ∧ Q add B all ((h ++ u) ++ s) ≠ Q add B all ((h ++ u) ++ t)) ↔
      ∃ y, y ≠ zero ∧ score add B s y ≠ score add B t y := by
  constructor
  · rintro ⟨u,d,diff⟩
    apply Classical.byContradiction
    intro none
    apply diff
    funext y
    by_cases z : y = zero
    · subst y
      rw [nothing_no h0,nothing_no h0]
    have e : score add B s y = score add B t y := by
      apply Classical.byContradiction
      intro ne
      exact none ⟨y,z,ne⟩
    rw [Bool.eq_iff_iff,answer W (app (app a d) b) z,answer W (app (app a d) c) z]
    change 0 < score add B ((h ++ u) ++ s) y ↔ 0 < score add B ((h ++ u) ++ t) y
    rw [sum,sum (h ++ u) t,e]
  · rintro ⟨y,z,ne⟩
    obtain ⟨u,d,e⟩ := shiftable W h0 z
      (-score add B h y - min (score add B s y) (score add B t y))
    refine ⟨u,d,?_⟩
    intro eq
    have q := congrFun eq y
    rw [Bool.eq_iff_iff,answer W (app (app a d) b) z,answer W (app (app a d) c) z] at q
    change 0 < score add B ((h ++ u) ++ s) y ↔ 0 < score add B ((h ++ u) ++ t) y at q
    rw [sum,sum (h ++ u) t,sum h u] at q
    omega

/-- The same preparation problem has the same answer after every past. -/
theorem independent (W : World add B all zero) (h0 : ∀ v, B v zero = false)
    {h k s t : List (V × V)} (a : live B h) (a' : live B k)
    (b : live B s) (c : live B t) :
    (∃ u, live B u ∧ Q add B all ((h ++ u) ++ s) ≠ Q add B all ((h ++ u) ++ t)) ↔
    (∃ u, live B u ∧ Q add B all ((k ++ u) ++ s) ≠ Q add B all ((k ++ u) ++ t)) := by
  rw [revive W h0 a b c,revive W h0 a' b c]

#print axioms revive
#print axioms independent
end Recurrence

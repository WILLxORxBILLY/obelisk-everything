import Reuse
namespace LocalTest
open Persistent Arbitrary Reuse
variable {X : Type}

-- true means constructed, false means the fresh letter. Order stays hidden.
def read (p q r : X) (i : Bool × Bool) :=
  if i.1 then (if i.2 then p else q) else r

theorem criterion (p q r : X) :
    (∃ d : {y // ∃ i, read p q r i = y} → Bool,
      ∀ i, d ⟨read p q r i,i,rfl⟩ = i.1) ↔ p ≠ r ∧ q ≠ r := by
  rw [Obelisk.recovery_iff_constant_on_fibres (read p q r) Prod.fst]
  constructor
  · intro h
    exact ⟨fun e => Bool.noConfusion (h (true,true) (false,false) e),
      fun e => Bool.noConfusion (h (true,false) (false,false) e)⟩
  · rintro ⟨u,v⟩ ⟨a,b⟩ ⟨c,d⟩
    cases a <;> cases b <;> cases c <;> cases d <;> simp [read,u,v,Ne.symm u,Ne.symm v]

theorem unmarked (p q r : X) (order : p ≠ q) :
    ((p = r) ↔ (q = r)) ↔ p ≠ r ∧ q ≠ r := by
  constructor
  · intro h
    exact ⟨fun e => order (e.trans (h.mp e).symm),fun e => order ((h.mpr e).trans e.symm)⟩
  · rintro ⟨u,v⟩
    simp [u,v]

#print axioms criterion
#print axioms unmarked
end LocalTest

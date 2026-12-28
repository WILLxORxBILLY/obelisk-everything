import Formation
open Orbit Orbit.P Orbit.W
namespace MonoidAudit
-- The eight maps on the canonical representatives
inductive M | idn | sa | sb | sc | ab | ac | ret | ar deriving DecidableEq
open M
def act : M → W → W
| idn => fun x => x
| sa => step a
| sb => step b
| sc => step c
| ab => fun x => step b (step a x)
| ac => fun x => step c (step a x)
| ret => fun x => step b (step b x)
| ar => fun x => step b (step b (step a x))
def mul : P → M → M
| a,idn => sa
| b,idn => sb
| c,idn => sc
| a,sa => idn
| b,sa => ab
| c,sa => ac
| a,sb => ac
| b,sb => ret
| c,sb => ab
| a,sc => ab
| b,sc => ac
| c,sc => ret
| a,ab => sc
| b,ab => ar
| c,ab => sb
| a,ac => sb
| b,ac => sc
| c,ac => ar
| a,ret => ar
| b,ret => sb
| c,ret => sc
| a,ar => ret
| b,ar => ab
| c,ar => ac
theorem table (u : P) (m : M) (x : W) : step u (act m x) = act (mul u m) x := by
  cases u <;> cases m <;> cases x <;> rfl
theorem closed (w : List P) (m : M) : ∃ k, ∀ x, run step (act m x) w = act k x := by
  induction w generalizing m with
  | nil => exact ⟨m, fun _ => rfl⟩
  | cons u w ih =>
    obtain ⟨k,h⟩ := ih (mul u m)
    refine ⟨k,fun x => ?_⟩
    change run step (step u (act m x)) w = _
    rw [table,h]
theorem projection (w : List P)
    (idem : ∀ x, run step (run step x w) w = run step x w)
    (moves : ∃ x, run step x w ≠ x) :
    ∀ x, run step x w = step b (step b x) := by
  obtain ⟨m,h⟩ := closed w idn
  change ∀ x, run step x w = act m x at h
  obtain ⟨x,hx⟩ := moves
  rw [h] at hx
  have p := idem start
  have q := idem atB
  simp only [h] at p q
  cases m <;> first | contradiction | exact h
#print axioms table
#print axioms closed
#print axioms projection
end MonoidAudit

/- Agent-written, 2026-12-26. Why "free only after passing it on" can not end in a ring. Written before run 8.
The rule (me.py since run 7, from Stop.carry): one who holds more than one port may say free at one only after the question
has come back free at its others. In a row the two ends hold one port each, so they may begin. In a ring every holder holds
two ports. Then every free needs an earlier free. -/
import Init
set_option autoImplicit false
namespace Ring
/-- Free t p: a free to the question is put at port p at time t -/
theorem no_first_free {P : Type} (Free : Nat → P → Prop)
    (needs : ∀ t p, Free t p → ∃ t' p', t' < t ∧ Free t' p') : ∀ t p, ¬ Free t p := by
  intro t
  induction t using Nat.strongRecOn with
  | _ t ih =>
    intro p h
    obtain ⟨t', p', lt, h'⟩ := needs t p h
    exact ih t' lt p' h'
/-- In a row, one who holds a single port needs nothing before it: there a free can begin -/
theorem row_can_begin {P : Type} (Free : Nat → P → Prop) (t : Nat) (p : P) (h : Free t p) : ∃ t p, Free t p := ⟨t, p, h⟩
end Ring
#print axioms Ring.no_first_free

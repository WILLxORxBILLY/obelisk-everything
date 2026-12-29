import Name
open WhatIsCounted Bridge Fixation Preservation
namespace Participation

variable {S : Nat → Prop} {h t : List Act} {ok : Act → Prop} {q : Act} {i j : Item}

def Uses (i : Item) (w : List Act) := ∃ r ∈ w, r.1 = i ∨ r.2 = i

theorem noEarlier (e : Allowed S ok (h ++ [q])) (fresh : q ∉ h) :
    NoUse (Suffix.result q) (h ++ [q]) := by
  have first : Allowed S ok h := ((runs_append h [] [q]).mp e).1
  have no : ¬ present S h (Suffix.result q) := fresh
  intro r m
  have k : ready S ok h r := by
    rcases List.mem_append.mp m with u|u
    · exact Past.old_ready first u
    · rw [List.mem_singleton.mp u];exact (Past.next_iff first _).mp e
  exact ⟨fun f => no (f ▸ k.1),fun f => no (f ▸ k.2.1)⟩

-- An arbitrary permitted prefix can still be followed by a complete
-- named derivation. The goal alone never specifies the next act.
theorem postpone (run : Runs S ok h t) (goal : Can S ok j) :
    Runs S ok h (t ++ Past.causes j) ∧ present S (h ++ (t ++ Past.causes j)) j := by
  obtain ⟨f,g⟩ := Past.realize _ goal
  rw [runs_append,← List.append_assoc]
  exact ⟨⟨run,runs_mono (by simp) f⟩,present_mono (fun _ m => List.mem_append.mpr (.inr m)) _ g⟩

theorem inevitable (e : Allowed S ok h) (unseen : NoUse i h) (goal : Can S ok j) :
    (∀ t, Runs S ok h t → present S (h ++ t) j → Uses i t) ↔ Uses i (Past.causes j) := by
  constructor
  · intro all
    obtain ⟨l,m⟩ := postpone (Past.nilRuns h) goal
    exact all _ l m
  · rintro ⟨p,m,w⟩ t run made
    have v := Past.necessary j _ ((Past.suffix_iff e t).mpr run) made p m
    rcases List.mem_append.mp v with old|new
    · exact (w.elim (unseen _ old).1 (unseen _ old).2).elim
    · exact ⟨p,new,w⟩

theorem named (e : Allowed S ok (h ++ [q])) (fresh : q ∉ h) (goal : Can S ok j) :
    (∀ t, Runs S ok (h ++ [q]) t → present S (h ++ [q] ++ t) j →
      Uses (Suffix.result q) t) ↔ Uses (Suffix.result q) (Past.causes j) :=
  inevitable e (noEarlier e fresh) goal

variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
variable (seed : Nat → P n)
local notation "pos" => positive D seed

include sym diag
-- The delaying prefix can have unbounded derivation depth, even when
-- the target is a literal descendant of the fresh item.
theorem delay (r : Allowed S pos (h ++ [q])) (goal : Can S pos j) (d : Nat) :
    ∃ t, NoUse (Suffix.result q) t ∧ Runs S pos (h ++ [q]) (t ++ Past.causes j) ∧
      present S (h ++ [q] ++ (t ++ Past.causes j)) j ∧
      ∃ k, present S (h ++ [q] ++ t) k ∧ d ≤ depth k := by
  have f := Past.old_ready r (p:=q) (by simp)
  obtain ⟨run,no,high⟩ := Participation.reverse D sym diag seed (u:=q.1) (v:=q.2)
    f.2.2 f.1 f.2.1 d
  obtain ⟨l,m⟩ := postpone run goal
  exact ⟨_,no,l,m,high⟩

end Participation
#print axioms Participation.noEarlier
#print axioms Participation.postpone
#print axioms Participation.inevitable
#print axioms Participation.named
#print axioms Participation.delay

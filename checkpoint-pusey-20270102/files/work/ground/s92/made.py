f='/home/user/obelisk-everything/framework-20261223/checks/TwoIsForced.lean'
s=open(f,encoding='utf8').read(); assert 'any_view_made' not in s
a="end AnyView\n"; assert s.count(a)==1
new='''/-! ### The same, asked only of what can be made
Above, the view answers on every expression, also on [u, v] with u and v of one meaning, which never fire. Here such expressions play no part. -/
/-- put a made thing in the place of each expression; what is made stays as it is -/
def fix : Th → Th
  | .x => .x
  | .y => .y
  | .made u v => if mean (fix u) = mean (fix v) then fix u else .made (fix u) (fix v)
theorem third_self (p : M) : third p p = p := by cases p <;> rfl
theorem fix_mean (d : Th) : mean (fix d) = mean d := by
  induction d with
  | x => rfl
  | y => rfl
  | made u v iu iv =>
    unfold fix; by_cases e : mean (fix u) = mean (fix v)
    · rw [if_pos e]; show _ = third _ _; rw [← iu, ← iv, ← e, third_self]
    · rw [if_neg e]; show third _ _ = third _ _; rw [iu, iv]
theorem fix_made (d : Th) : Made (fix d) := by
  induction d with
  | x => exact .x
  | y => exact .y
  | made u v iu iv =>
    unfold fix; by_cases e : mean (fix u) = mean (fix v)
    · rw [if_pos e]; exact iu
    · rw [if_neg e]; exact .fire _ _ iu iv e
theorem fix_same (d : Th) (m : Made d) : fix d = d := by
  induction m with
  | x => rfl
  | y => rfl
  | fire u v _ _ o iu iv => unfold fix; rw [iu, iv, if_neg o]
/-- a run of firings that can take place from a thing of meaning p: each entry is made, and other to what is there -/
def Can : List (Bool × Th) → M → Prop
  | [], _ => True
  | (false, v) :: l, p => Made v ∧ p ≠ mean v ∧ Can l (third p (mean v))
  | (true, v) :: l, p => Made v ∧ mean v ≠ p ∧ Can l (third (mean v) p)
/-- one meaning, and the view answers alike after every run of firings that can take place -/
def OneStateMade (d e : Th) : Prop := mean d = mean e ∧ ∀ l, Can l (mean d) → W (onward l d) = W (onward l e)
theorem to_fix (l : List (Bool × Th)) : ∀ d e : Th, Made (fix d) → OneStateMade W (fix d) (fix e) → W (fix (onward l d)) = W (fix (onward l e)) := by
  induction l with
  | nil => exact fun d e _ h => h.2 [] trivial
  | cons a l ih =>
    intro d e md h
    obtain ⟨side, v⟩ := a
    cases side with
    | false =>
      refine ih (.made d v) (.made e v) (fix_made _) ?_
      show OneStateMade W (if _ then _ else _) (if _ then _ else _)
      by_cases o : mean (fix d) = mean (fix v)
      · rw [if_pos o, if_pos (h.1.symm.trans o)]; exact h
      · rw [if_neg o, if_neg (fun k => o (h.1.trans k))]
        exact ⟨by show third _ _ = third _ _; rw [h.1], fun k c => h.2 ((false, fix v) :: k) ⟨fix_made v, o, c⟩⟩
    | true =>
      refine ih (.made v d) (.made v e) (fix_made _) ?_
      show OneStateMade W (if _ then _ else _) (if _ then _ else _)
      by_cases o : mean (fix v) = mean (fix d)
      · rw [if_pos o, if_pos (o.trans h.1)]; exact ⟨rfl, fun _ _ => rfl⟩
      · rw [if_neg o, if_neg (fun k => o (k.trans h.1.symm))]
        exact ⟨by show third _ _ = third _ _; rw [h.1], fun k c => h.2 ((true, fix v) :: k) ⟨fix_made v, o, c⟩⟩
/-- **The one demand, asked only of made things and of firings that can take place.** -/
structure GoesWithTurnsMade : Prop where
  second : ∀ c u v, Made c → Made u → Made v → mean u ≠ mean v → OneStateMade W (turned c (.made u v)) (.made (turned c u) (turned c v))
  first : ∀ c u v, Made c → Made u → Made v → mean u ≠ mean v → OneStateMade W (turnedFirst c (.made u v)) (.made (turnedFirst c u) (turnedFirst c v))
theorem turn_ne (c : M) {p r : M} (o : p ≠ r) : (if p = c then p else third p c) ≠ (if r = c then r else third r c) := by
  revert o; cases c <;> cases p <;> cases r <;> decide
theorem turn_ne' (c : M) {p r : M} (o : p ≠ r) : (if p = c then p else third c p) ≠ (if r = c then r else third c r) := by
  revert o; cases c <;> cases p <;> cases r <;> decide
theorem goes_fix (h : GoesWithTurnsMade W) : GoesWithTurns (fun d => W (fix d)) := by
  have ft : ∀ c d, fix (turned c d) = turned (fix c) (fix d) := fun c d => by
    unfold turned; rw [fix_mean, fix_mean]
    by_cases e : mean d = mean c
    · rw [if_pos e, if_pos e]
    · rw [if_neg e, if_neg e]; show (if _ then _ else _) = _; rw [if_neg (by rw [fix_mean, fix_mean]; exact e)]
  have ft' : ∀ c d, fix (turnedFirst c d) = turnedFirst (fix c) (fix d) := fun c d => by
    unfold turnedFirst; rw [fix_mean, fix_mean]
    by_cases e : mean d = mean c
    · rw [if_pos e, if_pos e]
    · rw [if_neg e, if_neg e]; show (if _ then _ else _) = _; rw [if_neg (by rw [fix_mean, fix_mean]; exact fun k => e k.symm)]
  have fm : ∀ u v, mean u ≠ mean v → fix (.made u v) = .made (fix u) (fix v) := fun u v o => by
    show (if _ then _ else _) = _; rw [if_neg (by rw [fix_mean, fix_mean]; exact o)]
  have mt : ∀ c d, mean (turned c d) = if mean d = mean c then mean d else third (mean d) (mean c) := fun c d => by unfold turned; split <;> rfl
  have mt' : ∀ c d, mean (turnedFirst c d) = if mean d = mean c then mean d else third (mean c) (mean d) := fun c d => by unfold turnedFirst; split <;> rfl
  constructor
  · intro c u v o
    have o2 : mean (turned c u) ≠ mean (turned c v) := by rw [mt, mt]; exact turn_ne _ o
    have k := h.second (fix c) (fix u) (fix v) (fix_made c) (fix_made u) (fix_made v) (by rw [fix_mean, fix_mean]; exact o)
    rw [← fm u v o, ← ft, ← ft, ← ft, ← fm _ _ o2] at k
    exact ⟨by rw [← fix_mean, k.1, fix_mean], fun l => to_fix W l _ _ (fix_made _) k⟩
  · intro c u v o
    have o2 : mean (turnedFirst c u) ≠ mean (turnedFirst c v) := by rw [mt', mt']; exact turn_ne' _ o
    have k := h.first (fix c) (fix u) (fix v) (fix_made c) (fix_made u) (fix_made v) (by rw [fix_mean, fix_mean]; exact o)
    rw [← fm u v o, ← ft', ← ft', ← ft', ← fm _ _ o2] at k
    exact ⟨by rw [← fix_mean, k.1, fix_mean], fun l => to_fix W l _ _ (fix_made _) k⟩
theorem onward_made (l : List (Bool × Th)) : ∀ d, Made d → Can l (mean d) → Made (onward l d) := by
  induction l with
  | nil => exact fun d m _ => m
  | cons a l ih =>
    intro d m c
    obtain ⟨side, v⟩ := a
    cases side with
    | false => exact ih _ (.fire _ _ m c.1 c.2.1) c.2.2
    | true => exact ih _ (.fire _ _ c.1 m c.2.1) c.2.2
/-- **12b. One demand is enough, asked only of what can be made.** -/
theorem any_view_made (h : GoesWithTurnsMade W) (u v u' v' : Th) (md : Made (.made u v)) (me : Made (.made u' v'))
    (a : mean (.made u v) = mean (.made u' v')) (b : rd (.made u v) = rd (.made u' v')) : OneStateMade W (.made u v) (.made u' v') := by
  refine ⟨a, fun l c => ?_⟩
  have k := (any_view (fun d => W (fix d)) (goes_fix W h) u v u' v' md me a b).2 l
  have k' : W (fix (onward l (.made u v))) = W (fix (onward l (.made u' v'))) := k
  rw [fix_same _ (onward_made l _ md c), fix_same _ (onward_made l _ me (by rw [← a]; exact c))] at k'; exact k'
end AnyView
'''
s=s.replace(a,new); b="#print axioms TwoIsForced.any_view\n"; assert s.count(b)==1
s=s.replace(b,b+"#print axioms TwoIsForced.any_view_made\n")
open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/s92/Two4.lean','w',encoding='utf8').write(s)

import Raw

/-! The Bounded Erasure Theorem. A bounded record of any reference law
admits an implementation that one fixed word erases from every state.
Immediate answer repetition survives if present in the reference. -/
namespace ChangeQuestion.Erase
open Return
set_option autoImplicit false
variable {Q S : Type}

abbrev State (Q : Type) := Option (Raw.Tape Q)
def root (Q : Type) : State Q := some (.inl [])

def Within (n : Nat) : State Q → Prop
  | none => True
  | some a => Raw.Within n a

variable (M : Machine Q S) (s : S) (n : Nat)
noncomputable section
open Classical

/-- Follow the reference on a bounded tape. At the end of the tape,
retain the most recent question and answer until a different question
comes. Then answer zero forever. -/
def machine : Machine Q (State Q) where
  answer i p := match p with
    | none => false
    | some (.inl w) => M.answer i (go M s w)
    | some (.inr a) => if i = a.1 then a.2 else false
  step i p := match p with
    | none => none
    | some (.inl w) =>
      if w.length ≤ n then some (.inl (w ++ [i]))
      else some (.inr (i,M.answer i (go M s w)))
    | some (.inr a) => if i = a.1 then some (.inr a) else none

theorem stays (w : List Q) : go (machine M s n) none w = none := by
  induction w with
  | nil => rfl
  | cons _ _ ih => exact ih

theorem repeats (h : Raw.Allowed true M) : Raw.Allowed true (machine M s n) := by
  intro _ i p
  rcases p with (_|w|a)
  · rfl
  · by_cases l : w.length ≤ n
    · simp [machine,l,Return.append,go,h rfl]
    · simp [machine,l]
  · by_cases e : i = a.1 <;> simp [machine,e]

theorem preserved (p : State Q) (i : Q) : Within n ((machine M s n).step i p) := by
  rcases p with (_|w|a)
  · trivial
  · by_cases l : w.length ≤ n <;> simp [machine,l,Within,Raw.Within]
  · by_cases e : i = a.1 <;> simp [machine,e,Within,Raw.Within]

theorem bounded (w : List Q) : Within n (go (machine M s n) (root Q) w) := by
  have aux (u : List Q) (p : State Q) (h : Within n p) :
      Within n (go (machine M s n) p u) := by
    induction u generalizing p with
    | nil => exact h
    | cons i _ ih => exact ih _ (preserved M s n p i)
  exact aux w _ (by simp [root,Within,Raw.Within])

theorem path (u w : List Q) (h : u.length + w.length ≤ n + 1) :
    go (machine M s n) (some (.inl u)) w = some (.inl (u ++ w)) := by
  induction w generalizing u with
  | nil => simp [go]
  | cons i w ih =>
    rw [List.length_cons] at h
    have e : (machine M s n).step i (some (.inl u)) = some (.inl (u ++ [i])) := by
      simp [machine,show u.length ≤ n by omega]
    rw [go,e,ih _ (by simp; omega)]
    simp

theorem raw (w : List Q) (h : w.length ≤ n + 1) (i : Q) :
    (machine M s n).answer i (go (machine M s n) (root Q) w) = M.answer i (go M s w) := by
  rw [root,path M s n [] w (by simpa using h),List.nil_append]
  rfl

theorem through (w : List Q) (h : w.length ≤ n + 2) :
    Agrees M (machine M s n) s (root Q) w := by
  intro u i j v e
  rw [e,List.length_append,List.length_cons,List.length_cons] at h
  have b := raw M s n (u ++ [i]) (by simp; omega) j
  rw [Return.append,Return.append,go,go,go,go] at b
  rw [diff,diff,b,raw _ _ _ _ (by omega)]

theorem hold (x : Q) (b : Bool) (k : Nat) :
    go (machine M s n) (some (.inr (x,b))) (List.replicate k x) = some (.inr (x,b)) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.replicate_succ,go]
    simpa [machine] using ih

theorem spend (x : Q) (w : List Q) (k : Nat) (h : n + 1 < w.length + k) (pos : 0 < k) :
    ∃ b, go (machine M s n) (some (.inl w)) (List.replicate k x) = some (.inr (x,b)) := by
  induction k generalizing w with
  | zero => omega
  | succ k ih =>
    rw [List.replicate_succ,go]
    by_cases l : w.length ≤ n
    · have e : (machine M s n).step x (some (.inl w)) = some (.inl (w ++ [x])) := by
        simp [machine,l]
      rw [e]
      exact ih _ (by simp; omega) (by omega)
    · have e : (machine M s n).step x (some (.inl w)) =
          some (.inr (x,M.answer x (go M s w))) := by simp [machine,l]
      rw [e]
      exact ⟨_,hold M s n x _ k⟩

theorem erased (x z : Q) (d : x ≠ z) (p : State Q) :
    go (machine M s n) p (List.replicate (n+2) x ++ [z]) = none := by
  have finish (b : Bool) : go (machine M s n) (some (.inr (x,b))) [z] = none := by
    simp [go,machine,Ne.symm d]
  rcases p with (_|w|⟨i,b⟩)
  · exact stays _ _ _ _
  · obtain ⟨a,h⟩ := spend M s n x w (n+2) (by omega) (by omega)
    rw [Return.append,h,finish]
  · by_cases e : x = i
    · subst i
      rw [Return.append,hold,finish]
    · rw [List.replicate_succ,List.cons_append,go]
      have t : (machine M s n).step x (some (.inr (i,b))) = none := by simp [machine,e]
      rw [t,stays]

theorem after_reset (x z : Q) (d : x ≠ z) (p : State Q) (u v : List Q) :
    go (machine M s n) p (u ++ (List.replicate (n+2) x ++ [z]) ++ v) = none := by
  rw [Return.append,Return.append,erased _ _ _ _ _ d,stays]
end

end ChangeQuestion.Erase
#print axioms ChangeQuestion.Erase.stays
#print axioms ChangeQuestion.Erase.repeats
#print axioms ChangeQuestion.Erase.preserved
#print axioms ChangeQuestion.Erase.bounded
#print axioms ChangeQuestion.Erase.path
#print axioms ChangeQuestion.Erase.raw
#print axioms ChangeQuestion.Erase.through
#print axioms ChangeQuestion.Erase.hold
#print axioms ChangeQuestion.Erase.spend
#print axioms ChangeQuestion.Erase.erased
#print axioms ChangeQuestion.Erase.after_reset
